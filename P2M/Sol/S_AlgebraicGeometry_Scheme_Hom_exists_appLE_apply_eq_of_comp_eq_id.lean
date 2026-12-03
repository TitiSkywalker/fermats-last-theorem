import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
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
import Mathlib.ModelTheory.Graph
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ENatToNat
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
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.AlgebraicGeometry.Morphisms.Affine
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Bicategory.Adjunction.Cat
import Mathlib.CategoryTheory.Bicategory.Functor.LocallyDiscrete
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.ModelTheory.Satisfiability
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_AlgebraicGeometry_TwoAffineOpenCover
import P2M.Util
namespace P2MW.S_AlgebraicGeometry_Scheme_Hom_exists_appLE_apply_eq_of_comp_eq_id

set_option autoImplicit false

p2m_open "CategoryTheory CategoryTheory.Limits AlgebraicGeometry AlgebraicGeometry.Scheme.TwoAffineOpenCover"

universe u

theorem solution
    {B B' : Type u} [CommRing B] [CommRing B']
    {X Y : Scheme.{u}} (gY : Y ⟶ Spec (CommRingCat.of B)) (gX : X ⟶ Spec (CommRingCat.of B'))
    (φ : X ⟶ Y) (k : Y ⟶ X) (hk : k ≫ φ = 𝟙 Y)
    (p : B' →+* B) (hkp : k ≫ gX = gY ≫ Spec.map (CommRingCat.ofHom p))
    (U : Y.Opens) :
    ∃ hle : U ≤ k ⁻¹ᵁ (φ ⁻¹ᵁ U),
      (∀ m : Γ(Y, U), (k.appLE (φ ⁻¹ᵁ U) U hle).hom ((φ.appLE U (φ ⁻¹ᵁ U) le_rfl).hom m) = m) ∧
      (letI := algebraOfHom gY U
       letI := algebraOfHom gX (φ ⁻¹ᵁ U)
       ∀ x : B', (k.appLE (φ ⁻¹ᵁ U) U hle).hom (algebraMap B' Γ(X, φ ⁻¹ᵁ U) x) = algebraMap B Γ(Y, U) (p x)) := by
  classical
  have hpre : k ⁻¹ᵁ (φ ⁻¹ᵁ U) = U := by
    rw [← Scheme.Hom.comp_preimage, hk]; rfl
  refine ⟨hpre.ge, ?_, ?_⟩
  · intro m
    have hc : φ.appLE U (φ ⁻¹ᵁ U) le_rfl ≫ k.appLE (φ ⁻¹ᵁ U) U hpre.ge = 𝟙 _ := by
      rw [Scheme.Hom.appLE_comp_appLE]
      have gen : ∀ (ψ : Y ⟶ Y), ψ = 𝟙 Y → ∀ (h : U ≤ ψ ⁻¹ᵁ U), ψ.appLE U U h = 𝟙 _ := by
        rintro ψ rfl h
        simp only [Scheme.Hom.appLE]
        rw [show (homOfLE h).op = 𝟙 (Opposite.op U) from Subsingleton.elim _ _]
        erw [Y.presheaf.map_id]
        exact Category.id_comp _
      exact gen _ hk _
    have := congrArg (fun f => f.hom m) hc
    simpa only [CommRingCat.hom_comp, RingHom.coe_comp, Function.comp_apply, CommRingCat.hom_id, RingHom.id_apply] using this
  · letI := algebraOfHom gY U
    letI := algebraOfHom gX (φ ⁻¹ᵁ U)
    intro x
    rw [algebraMap_algebraOfHom, algebraMap_algebraOfHom, ← CommRingCat.comp_apply, Scheme.Hom.appLE_comp_appLE]
    have gen : ∀ (ψ : Y ⟶ Spec (CommRingCat.of B')), ψ = gY ≫ Spec.map (CommRingCat.ofHom p) → ∀ (h : U ≤ ψ ⁻¹ᵁ ⊤),
        (ψ.appLE ⊤ U h).hom ((Scheme.ΓSpecIso (CommRingCat.of B')).inv x) =
          (gY.appLE ⊤ U le_top).hom ((Scheme.ΓSpecIso (CommRingCat.of B)).inv (p x)) := by
      rintro ψ rfl h
      rw [← Scheme.Hom.appLE_comp_appLE gY (Spec.map (CommRingCat.ofHom p)) ⊤ ((Spec.map (CommRingCat.ofHom p)) ⁻¹ᵁ ⊤) U
        le_rfl le_top, ← Scheme.Hom.app_eq_appLE, CommRingCat.comp_apply]
      congr 1
      have nat := Scheme.ΓSpecIso_inv_naturality (CommRingCat.ofHom p)
      have := congrArg (fun f => f.hom x) nat
      simp only [CommRingCat.hom_comp, RingHom.coe_comp, Function.comp_apply, CommRingCat.hom_ofHom] at this
      exact this.symm
    exact gen _ hkp _
