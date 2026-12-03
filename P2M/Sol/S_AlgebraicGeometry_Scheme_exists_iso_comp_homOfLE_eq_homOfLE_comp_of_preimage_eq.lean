import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.AlgebraicGeometry.Geometrically.Connected
import Mathlib.AlgebraicGeometry.Morphisms.SchemeTheoreticallyDominant
import Mathlib.AlgebraicGeometry.Morphisms.UniversallyInjective
import Mathlib.AlgebraicGeometry.Morphisms.WeaklyEtale
import Mathlib.AlgebraicGeometry.Sites.Fpqc
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.ExtremalEpi
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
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
import Mathlib.AlgebraicGeometry.EffectiveEpi
import Mathlib.AlgebraicGeometry.Geometrically.Basic
import Mathlib.AlgebraicGeometry.Morphisms.Etale
import Mathlib.AlgebraicGeometry.Morphisms.UniversallyOpen
import Mathlib.AlgebraicGeometry.Sites.SheafQuasiCompact
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Sites.EffectiveEpimorphic
import Mathlib.CategoryTheory.Subobject.Lattice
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RingHom.PurelyInseparable
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_Scheme_exists_iso_comp_homOfLE_eq_homOfLE_comp_of_preimage_eq

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

theorem solution
    {Y Y' : Scheme.{u}} (V : Y.Opens) (V' : Y'.Opens) (φ : (V : Scheme.{u}) ≅ (V' : Scheme.{u}))
    (Z : Y.Opens) (Z' : Y'.Opens) (hZ : Z ≤ V) (hZ' : Z' ≤ V')
    (hφ : φ.hom ⁻¹ᵁ (V'.ι ⁻¹ᵁ Z') = V.ι ⁻¹ᵁ Z) :
    ∃ τ : (Z : Scheme.{u}) ≅ (Z' : Scheme.{u}),
      τ.hom ≫ Y'.homOfLE hZ' = Y.homOfLE hZ ≫ φ.hom ∧
      τ.inv ≫ Y.homOfLE hZ = Y'.homOfLE hZ' ≫ φ.inv := by

  have hsurj : Function.Surjective φ.hom.base := fun x => ⟨φ.inv.base x, Scheme.inv_hom_apply φ x⟩

  have hφset : φ.hom.base ⁻¹' (V'.ι.base ⁻¹' (Z' : Set Y')) = V.ι.base ⁻¹' (Z : Set Y) := by
    have h := congrArg (fun W : (↑V : Scheme.{u}).Opens => (W : Set (↑V : Scheme.{u}))) hφ
    simp only [Scheme.Hom.coe_preimage] at h
    exact h

  have hrangeLE : Set.range (Y.homOfLE hZ).base = V.ι.base ⁻¹' (Z : Set Y) := by
    ext v
    constructor
    · rintro ⟨z, rfl⟩
      show V.ι.base ((Y.homOfLE hZ).base z) ∈ (Z : Set Y)
      rw [← Scheme.Hom.comp_apply, Scheme.homOfLE_ι]
      have : Z.ι.base z ∈ Set.range Z.ι.base := ⟨z, rfl⟩
      rwa [Scheme.Opens.range_ι] at this
    · intro hv
      have hv' : V.ι.base v ∈ Set.range Z.ι.base := by rw [Scheme.Opens.range_ι]; exact hv
      obtain ⟨z, hz⟩ := hv'
      refine ⟨z, Scheme.Hom.injective V.ι ?_⟩
      rw [← Scheme.Hom.comp_apply, Scheme.homOfLE_ι, hz]

  have hrange : Set.range (Y.homOfLE hZ ≫ φ.hom ≫ V'.ι).base = Set.range Z'.ι.base := by
    rw [Scheme.Opens.range_ι]
    have h1 : Set.range (Y.homOfLE hZ ≫ φ.hom ≫ V'.ι).base =
        V'.ι.base '' (φ.hom.base '' Set.range (Y.homOfLE hZ).base) := by
      ext y
      simp only [Set.mem_range, Set.mem_image, Scheme.Hom.comp_apply]
      constructor
      · rintro ⟨z, rfl⟩; exact ⟨_, ⟨_, ⟨z, rfl⟩, rfl⟩, rfl⟩
      · rintro ⟨_, ⟨_, ⟨z, rfl⟩, rfl⟩, rfl⟩; exact ⟨z, rfl⟩
    rw [h1, hrangeLE, ← hφset, Set.image_preimage_eq _ hsurj, Set.image_preimage_eq_inter_range,
      Scheme.Opens.range_ι]
    exact Set.inter_eq_left.mpr hZ'
  haveI : IsOpenImmersion (Y.homOfLE hZ ≫ φ.hom ≫ V'.ι) := inferInstance
  set τ := IsOpenImmersion.isoOfRangeEq (Y.homOfLE hZ ≫ φ.hom ≫ V'.ι) Z'.ι hrange with hτ
  have h1 : τ.hom ≫ Y'.homOfLE hZ' = Y.homOfLE hZ ≫ φ.hom := by
    rw [← cancel_mono V'.ι, Category.assoc, Scheme.homOfLE_ι, hτ, IsOpenImmersion.isoOfRangeEq_hom_fac,
      Category.assoc]
  refine ⟨τ, h1, ?_⟩
  rw [← cancel_epi τ.hom, Iso.hom_inv_id_assoc, ← Category.assoc, h1, Category.assoc, Iso.hom_inv_id,
    Category.comp_id]

end S_AlgebraicGeometry_Scheme_exists_iso_comp_homOfLE_eq_homOfLE_comp_of_preimage_eq
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_Scheme_exists_iso_comp_homOfLE_eq_homOfLE_comp_of_preimage_eq.lean
section
set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u
theorem AlgebraicGeometry.Scheme.exists_iso_comp_homOfLE_eq_homOfLE_comp_of_preimage_eq
    {Y Y' : Scheme.{u}} (V : Y.Opens) (V' : Y'.Opens) (φ : (V : Scheme.{u}) ≅ (V' : Scheme.{u}))
    (Z : Y.Opens) (Z' : Y'.Opens) (hZ : Z ≤ V) (hZ' : Z' ≤ V')
    (hφ : φ.hom ⁻¹ᵁ (V'.ι ⁻¹ᵁ Z') = V.ι ⁻¹ᵁ Z) :
    ∃ τ : (Z : Scheme.{u}) ≅ (Z' : Scheme.{u}),
      τ.hom ≫ Y'.homOfLE hZ' = Y.homOfLE hZ ≫ φ.hom ∧
      τ.inv ≫ Y.homOfLE hZ = Y'.homOfLE hZ' ≫ φ.inv := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Scheme_exists_iso_comp_homOfLE_eq_homOfLE_comp_of_preimage_eq.solution

end
