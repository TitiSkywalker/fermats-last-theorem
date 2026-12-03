import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.AlgebraicGeometry.Morphisms.WeaklyEtale
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.CompleteLat
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.NormNum.Irrational
import Mathlib.Tactic.NormNum.IsCoprime
import Mathlib.Tactic.NormNum.IsSquare
import Mathlib.Tactic.NormNum.LegendreSymbol
import Mathlib.Tactic.NormNum.ModEq
import Mathlib.Tactic.NormNum.NatFib
import Mathlib.Tactic.NormNum.NatLog
import Mathlib.Tactic.NormNum.NatSqrt
import Mathlib.Tactic.NormNum.Ordinal
import Mathlib.Tactic.NormNum.Parity
import Mathlib.Tactic.NormNum.Prime
import Mathlib.Tactic.NormNum.RealSqrt
import Lean.Meta.Inductive
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Morphisms.Etale
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Category.BddLat
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_exists_smooth_maximal_and_image_eq_of_iso_over

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

theorem solution
    {X S : Scheme.{u}} (f : X ⟶ S) (n : ℕ)
    (hdim : ∀ V : X.Opens, Smooth (V.ι ≫ f) → SmoothOfRelativeDimension n (V.ι ≫ f)) :
    ∃ U : X.Opens, SmoothOfRelativeDimension n (U.ι ≫ f) ∧
      (∀ V : X.Opens, Smooth (V.ι ≫ f) → V ≤ U) ∧
      (∀ w : X ≅ X, w.hom ≫ f = f → w.hom ''ᵁ U = U) ∧
      (∀ w : X ≅ X, w.hom ≫ f = f → ∀ (T : Scheme.{u}) (ε : T ⟶ X),
        Set.range ε.base ⊆ (U : Set X) → Set.range (ε ≫ w.hom).base ⊆ (U : Set X)) := by
  classical

  let ι : Type u := {V : X.Opens // Smooth (V.ι ≫ f)}
  let U : X.Opens := ⨆ V : ι, V.1
  have hU_max : ∀ V : X.Opens, Smooth (V.ι ≫ f) → V ≤ U :=
    fun V hV => le_iSup (fun V : ι => V.1) ⟨V, hV⟩

  have hres : ∀ {Y : Scheme.{u}} (g : Y ⟶ X) [IsOpenImmersion g] (V : X.Opens),
      Smooth (V.ι ≫ f) → Smooth ((g ⁻¹ᵁ V).ι ≫ g ≫ f) := by
    intro Y g _ V hV
    have e : (g ⁻¹ᵁ V).ι ≫ g ≫ f = (g ∣_ V) ≫ V.ι ≫ f := by
      rw [← Category.assoc, ← morphismRestrict_ι, Category.assoc]
    rw [e]
    exact IsZariskiLocalAtSource.comp hV _

  have hU_smooth : Smooth (U.ι ≫ f) := by
    apply IsZariskiLocalAtSource.of_iSup_eq_top (fun V : ι => U.ι ⁻¹ᵁ V.1)
    · rw [← Scheme.Hom.preimage_iSup]
      exact U.ι_preimage_self
    · intro V
      exact hres U.ι V.1 V.2

  have hpre_le : ∀ w : X ≅ X, w.hom ≫ f = f → w.hom ⁻¹ᵁ U ≤ U := by
    intro w hw
    show w.hom ⁻¹ᵁ (⨆ V : ι, V.1) ≤ U
    rw [Scheme.Hom.preimage_iSup]
    refine iSup_le fun V => hU_max _ ?_
    have h := hres w.hom V.1 V.2
    rwa [hw] at h

  have hpre : ∀ w : X ≅ X, w.hom ≫ f = f → w.hom ⁻¹ᵁ U = U := by
    intro w hw
    have hw' : w.inv ≫ f = f := by rw [Iso.inv_comp_eq, hw]
    have h1 : w.inv ⁻¹ᵁ U ≤ U := hpre_le w.symm hw'
    refine le_antisymm (hpre_le w hw) ?_
    intro x hx
    show w.hom.base x ∈ (U : Set X)
    apply h1
    show (w.hom ≫ w.inv).base x ∈ (U : Set X)
    rw [Iso.hom_inv_id]
    exact hx
  refine ⟨U, hdim U hU_smooth, hU_max, ?_, ?_⟩
  ·
    intro w hw
    have hw' : w.inv ≫ f = f := by rw [Iso.inv_comp_eq, hw]
    ext x
    constructor
    · rintro ⟨y, hy, rfl⟩
      have h : (y : X) ∈ w.hom ⁻¹ᵁ U := by rw [hpre w hw]; exact hy
      exact h
    · intro hx
      refine ⟨w.inv.base x, ?_, ?_⟩
      · have h : x ∈ w.symm.hom ⁻¹ᵁ U := by rw [hpre w.symm hw']; exact hx
        exact h
      · show (w.inv ≫ w.hom).base x = x
        rw [Iso.inv_hom_id]
        rfl
  ·
    intro w hw T ε hε
    rintro _ ⟨t, rfl⟩
    have ht : ε.base t ∈ U := hε ⟨t, rfl⟩
    have h2 : ε.base t ∈ w.hom ⁻¹ᵁ U := by rw [hpre w hw]; exact ht
    exact h2

end S_AlgebraicGeometry_exists_smooth_maximal_and_image_eq_of_iso_over
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_exists_smooth_maximal_and_image_eq_of_iso_over.lean
section
set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry
universe u in

theorem AlgebraicGeometry.exists_smooth_maximal_and_image_eq_of_iso_over
    {X S : Scheme.{u}} (f : X ⟶ S) (n : ℕ)
    (hdim : ∀ V : X.Opens, Smooth (V.ι ≫ f) → SmoothOfRelativeDimension n (V.ι ≫ f)) :
    ∃ U : X.Opens, SmoothOfRelativeDimension n (U.ι ≫ f) ∧
      (∀ V : X.Opens, Smooth (V.ι ≫ f) → V ≤ U) ∧
      (∀ w : X ≅ X, w.hom ≫ f = f → w.hom ''ᵁ U = U) ∧
      (∀ w : X ≅ X, w.hom ≫ f = f → ∀ (T : Scheme.{u}) (ε : T ⟶ X),
        Set.range ε.base ⊆ (U : Set X) → Set.range (ε ≫ w.hom).base ⊆ (U : Set X)) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_exists_smooth_maximal_and_image_eq_of_iso_over.solution

end
