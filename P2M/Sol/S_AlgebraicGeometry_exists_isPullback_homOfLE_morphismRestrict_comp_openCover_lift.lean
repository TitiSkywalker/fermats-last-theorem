import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.AlgebraicGeometry.Restrict
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Monoidal.Mon
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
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
import Mathlib.AlgebraicGeometry.Cover.Open
import Mathlib.AlgebraicGeometry.Over
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Monoidal.Braided.Basic
import Mathlib.CategoryTheory.Monoidal.CoherenceLemmas
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Factorial.DoubleFactorial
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.ContinuousMap.Polynomial
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_exists_isPullback_homOfLE_morphismRestrict_comp_openCover_lift

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

theorem solution
    {A₀ Ak Y : Scheme.{u}} (U : A₀.Opens) (g : (U : Scheme.{u}) ⟶ Y)
    (O : A₀.Opens → Y.Opens) (hO : ∀ W : A₀.Opens, g ⁻¹ᵁ O W = U.ι ⁻¹ᵁ W)
    (i₀ : Ak ⟶ A₀) (W : A₀.Opens) (hW : W ≤ U) :
    ∃ aW : (↑(i₀ ⁻¹ᵁ W) : Scheme.{u}) ⟶ ↑(O W),
      aW ≫ (O W).ι = Ak.homOfLE (i₀.preimage_mono hW) ≫ (i₀ ∣_ U) ≫ g ∧
      IsPullback (Ak.homOfLE (i₀.preimage_mono hW)) aW ((i₀ ∣_ U) ≫ g) (O W).ι := by
  set φ : (↑(i₀ ⁻¹ᵁ U) : Scheme.{u}) ⟶ Y := (i₀ ∣_ U) ≫ g with hφ
  have hK : IsPullback (φ ⁻¹ᵁ O W).ι (φ ∣_ O W) φ (O W).ι := (isPullback_morphismRestrict φ (O W)).flip

  have hrange : Set.range (φ ⁻¹ᵁ O W).ι.base = Set.range (Ak.homOfLE (i₀.preimage_mono hW)).base := by
    rw [Scheme.Opens.range_ι]
    ext y
    constructor
    · intro hy
      refine ⟨⟨y.1, ?_⟩, ?_⟩
      · change φ.base y ∈ O W at hy
        rw [hφ, Scheme.Hom.comp_apply] at hy
        have hy' : (i₀ ∣_ U).base y ∈ g ⁻¹ᵁ O W := hy
        rw [hO] at hy'
        change ((U.ι).base ((i₀ ∣_ U).base y)) ∈ W at hy'
        rw [← Scheme.Hom.comp_apply, morphismRestrict_ι, Scheme.Hom.comp_apply] at hy'
        exact hy'
      · exact Subtype.ext (Scheme.homOfLE_apply _ _)
    · rintro ⟨x, rfl⟩
      change φ.base (Ak.homOfLE _ x) ∈ O W
      rw [hφ, Scheme.Hom.comp_apply]
      show (i₀ ∣_ U).base ((Ak.homOfLE (i₀.preimage_mono hW)).base x) ∈ g ⁻¹ᵁ O W
      rw [hO]
      change ((U.ι).base ((i₀ ∣_ U).base ((Ak.homOfLE (i₀.preimage_mono hW)).base x))) ∈ W
      rw [← Scheme.Hom.comp_apply, morphismRestrict_ι, Scheme.Hom.comp_apply, ← Scheme.Hom.comp_apply _ (i₀ ⁻¹ᵁ U).ι,
        Scheme.homOfLE_ι]
      exact x.2
  let e : (↑(φ ⁻¹ᵁ O W) : Scheme.{u}) ≅ ↑(i₀ ⁻¹ᵁ W) :=
    IsOpenImmersion.isoOfRangeEq (φ ⁻¹ᵁ O W).ι (Ak.homOfLE (i₀.preimage_mono hW)) hrange
  have he : e.hom ≫ Ak.homOfLE (i₀.preimage_mono hW) = (φ ⁻¹ᵁ O W).ι :=
    IsOpenImmersion.isoOfRangeEq_hom_fac _ _ _
  have he' : e.inv ≫ (φ ⁻¹ᵁ O W).ι = Ak.homOfLE (i₀.preimage_mono hW) := by
    rw [← he, Iso.inv_hom_id_assoc]
  refine ⟨e.inv ≫ (φ ∣_ O W), ?_, ?_⟩
  · rw [Category.assoc, morphismRestrict_ι, ← Category.assoc, he']
  · refine hK.of_iso e (Iso.refl _) (Iso.refl _) (Iso.refl _) ?_ ?_ ?_ ?_
    · rw [Iso.refl_hom, Category.comp_id, he]
    · rw [Iso.refl_hom, Category.comp_id, Iso.hom_inv_id_assoc]
    · simp [hφ]
    · simp

end S_AlgebraicGeometry_exists_isPullback_homOfLE_morphismRestrict_comp_openCover_lift
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_exists_isPullback_homOfLE_morphismRestrict_comp_openCover_lift.lean
section
set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u
theorem AlgebraicGeometry.exists_isPullback_homOfLE_morphismRestrict_comp_openCover_lift
    {A₀ Ak Y : Scheme.{u}} (U : A₀.Opens) (g : (U : Scheme.{u}) ⟶ Y)
    (O : A₀.Opens → Y.Opens) (hO : ∀ W : A₀.Opens, g ⁻¹ᵁ O W = U.ι ⁻¹ᵁ W)
    (i₀ : Ak ⟶ A₀) (W : A₀.Opens) (hW : W ≤ U) :
    ∃ aW : (↑(i₀ ⁻¹ᵁ W) : Scheme.{u}) ⟶ ↑(O W),
      aW ≫ (O W).ι = Ak.homOfLE (i₀.preimage_mono hW) ≫ (i₀ ∣_ U) ≫ g ∧
      IsPullback (Ak.homOfLE (i₀.preimage_mono hW)) aW ((i₀ ∣_ U) ≫ g) (O W).ι := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_exists_isPullback_homOfLE_morphismRestrict_comp_openCover_lift.solution

end
