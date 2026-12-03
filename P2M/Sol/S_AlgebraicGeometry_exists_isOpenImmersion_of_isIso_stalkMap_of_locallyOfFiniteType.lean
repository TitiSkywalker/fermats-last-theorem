import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.AlgebraicGeometry.Geometrically.Connected
import Mathlib.AlgebraicGeometry.Morphisms.SchemeTheoreticallyDominant
import Mathlib.AlgebraicGeometry.Morphisms.WeaklyEtale
import Mathlib.AlgebraicGeometry.Sites.Fpqc
import Mathlib.AlgebraicGeometry.SpreadingOut
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Normed.Group.SemiNormedGrp.Kernels
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.ExtremalEpi
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.GradedObject
import Mathlib.CategoryTheory.Groupoid.Discrete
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
import Mathlib.AlgebraicGeometry.EffectiveEpi
import Mathlib.AlgebraicGeometry.Geometrically.Basic
import Mathlib.AlgebraicGeometry.Morphisms.Etale
import Mathlib.AlgebraicGeometry.Morphisms.UniversallyOpen
import Mathlib.AlgebraicGeometry.Sites.SheafQuasiCompact
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Shift.Basic
import Mathlib.CategoryTheory.Sites.EffectiveEpimorphic
import Mathlib.CategoryTheory.Subobject.Lattice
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

namespace P2MW.S_AlgebraicGeometry_exists_isOpenImmersion_of_isIso_stalkMap_of_locallyOfFiniteType

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry TopologicalSpace

namespace LocalIsoGC4

end LocalIsoGC4

theorem solution
    {X Y : Scheme.{u}} (f : X ⟶ Y) [LocallyOfFiniteType f] [IsLocallyNoetherian Y]
    (x : X) [IsIso (f.stalkMap x)] :
    ∃ U : X.Opens, x ∈ U ∧ IsOpenImmersion (U.ι ≫ f) := by
  haveI : IsLocallyNoetherian X := LocallyOfFiniteType.isLocallyNoetherian f

  obtain ⟨V, hV, g, hg1, hg2⟩ := spread_out_of_isGermInjective (sX := 𝟙 Y) (sY := f) (x := f x) (y := x)
    rfl (inv (f.stalkMap x)) (by simp [TopCat.Presheaf.stalkSpecializes_refl])
  rw [Category.comp_id] at hg2

  let W₀ : X.Opens := f ⁻¹ᵁ V
  have hxW₀ : x ∈ W₀ := hV
  have hrange : Set.range (W₀.ι ≫ f) ⊆ Set.range V.ι := by
    rintro _ ⟨w, rfl⟩
    rw [Scheme.Opens.range_ι]
    exact w.2
  let fV : (W₀ : Scheme.{u}) ⟶ V := IsOpenImmersion.lift V.ι (W₀.ι ≫ f) hrange
  have hfV : fV ≫ V.ι = W₀.ι ≫ f := IsOpenImmersion.lift_fac _ _ _
  let k : (W₀ : Scheme.{u}) ⟶ X := fV ≫ g

  have hk₀ : W₀.fromSpecStalkOfMem x hxW₀ ≫ k = W₀.fromSpecStalkOfMem x hxW₀ ≫ W₀.ι := by
    have h1 : W₀.fromSpecStalkOfMem x hxW₀ ≫ fV = Spec.map (f.stalkMap x) ≫ V.fromSpecStalkOfMem (f x) hV := by
      rw [← cancel_mono V.ι, Category.assoc, hfV, Scheme.Opens.fromSpecStalkOfMem_ι_assoc, Category.assoc,
        Scheme.Opens.fromSpecStalkOfMem_ι, Scheme.SpecMap_stalkMap_fromSpecStalk]
    change W₀.fromSpecStalkOfMem x hxW₀ ≫ fV ≫ g = _
    rw [← Category.assoc, h1, Category.assoc, ← hg1, ← Category.assoc, ← Spec.map_comp, IsIso.inv_hom_id,
      Spec.map_id, Category.id_comp, Scheme.Opens.fromSpecStalkOfMem_ι]
  have hk : (W₀ : Scheme.{u}).fromSpecStalk ⟨x, hxW₀⟩ ≫ k = (W₀ : Scheme.{u}).fromSpecStalk ⟨x, hxW₀⟩ ≫ W₀.ι := by
    have := hk₀
    simp only [Scheme.Opens.fromSpecStalkOfMem, Category.assoc] at this
    exact (cancel_epi _).mp this

  obtain ⟨W, hxW, hW⟩ := spread_out_unique_of_isGermInjective' k W₀.ι hk

  let jW : (W : Scheme.{u}) ⟶ X := W.ι ≫ W₀.ι
  let U : X.Opens := jW.opensRange
  have hxU : x ∈ U := ⟨⟨⟨x, hxW₀⟩, hxW⟩, rfl⟩
  let V' : (V : Scheme.{u}).Opens := g ⁻¹ᵁ U

  have hkW : W.ι ≫ k = jW := hW
  have hα_range : Set.range (W.ι ≫ fV) ⊆ Set.range V'.ι := by
    rintro _ ⟨w, rfl⟩
    rw [Scheme.Opens.range_ι]
    change g ((W.ι ≫ fV) w) ∈ U
    rw [← Scheme.Hom.comp_apply, Category.assoc]
    change (W.ι ≫ k) w ∈ U
    rw [hkW]
    exact ⟨w, rfl⟩
  let α : (W : Scheme.{u}) ⟶ V' := IsOpenImmersion.lift V'.ι (W.ι ≫ fV) hα_range
  have hα : α ≫ V'.ι = W.ι ≫ fV := IsOpenImmersion.lift_fac _ _ _
  have hβ_range : Set.range (V'.ι ≫ g) ⊆ Set.range jW := by
    rintro _ ⟨v, rfl⟩
    exact v.2
  let β : (V' : Scheme.{u}) ⟶ W := IsOpenImmersion.lift jW (V'.ι ≫ g) hβ_range
  have hβ : β ≫ jW = V'.ι ≫ g := IsOpenImmersion.lift_fac _ _ _

  have hαβ : α ≫ β = 𝟙 _ := by
    rw [← cancel_mono jW, Category.assoc, hβ, ← Category.assoc, hα, Category.assoc, Category.id_comp]
    exact hkW
  have hβα : β ≫ α = 𝟙 _ := by
    rw [← cancel_mono (V'.ι ≫ V.ι), Category.assoc, ← Category.assoc α, hα, Category.assoc, hfV,
      Category.id_comp]
    rw [← Category.assoc W.ι, ← Category.assoc β, hβ, Category.assoc, hg2]
  haveI : IsIso α := ⟨⟨β, hαβ, hβα⟩⟩

  have hUι : U.ι = (IsOpenImmersion.isoOfRangeEq U.ι jW (by rw [Scheme.Opens.range_ι]; rfl)).hom ≫ jW :=
    (IsOpenImmersion.isoOfRangeEq_hom_fac _ _ _).symm
  refine ⟨U, hxU, ?_⟩
  have hjWf : jW ≫ f = α ≫ V'.ι ≫ V.ι := by
    rw [← Category.assoc α, hα]
    simp only [jW, Category.assoc, hfV]
  rw [hUι, Category.assoc, hjWf]
  infer_instance

end S_AlgebraicGeometry_exists_isOpenImmersion_of_isIso_stalkMap_of_locallyOfFiniteType
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_exists_isOpenImmersion_of_isIso_stalkMap_of_locallyOfFiniteType.lean
section
set_option autoImplicit false

open CategoryTheory AlgebraicGeometry

universe u

theorem AlgebraicGeometry.exists_isOpenImmersion_of_isIso_stalkMap_of_locallyOfFiniteType
    {X Y : Scheme.{u}} (f : X ⟶ Y) [LocallyOfFiniteType f] [IsLocallyNoetherian Y]
    (x : X) [IsIso (f.stalkMap x)] :
    ∃ U : X.Opens, x ∈ U ∧ IsOpenImmersion (U.ι ≫ f) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_exists_isOpenImmersion_of_isIso_stalkMap_of_locallyOfFiniteType.solution

end
