import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.IdealSheaf.Basic
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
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
import Mathlib.Topology.Category.Compactum
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Morphisms.QuasiCompact
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.ClassEquation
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Category.Profinite.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_disjoint_range_support_ker_of_comp_eq_comp_spec_of_isFractionRing_of_surjective

set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry

theorem solution
    {O : Type u} [CommRing O] [IsDomain O] [IsDiscreteValuationRing O]
    {k : Type u} [Field k] (toκ : O →+* k) (hκ : Function.Surjective toκ)
    (T' : Type u) [Field T'] [Algebra O T'] [IsFractionRing O T']
    {X Z W : Scheme.{u}} (q : X ⟶ Spec (CommRingCat.of O))
    (f : Z ⟶ X) [QuasiCompact f]
    (hf : ∃ f₀ : Z ⟶ Spec (CommRingCat.of k), f ≫ q = f₀ ≫ Spec.map (CommRingCat.ofHom toκ))
    (g : W ⟶ X)
    (hg : ∃ g₀ : W ⟶ Spec (CommRingCat.of T'), g ≫ q = g₀ ≫ Spec.map (CommRingCat.ofHom (algebraMap O T'))) :
    Disjoint (Set.range g.base) (f.ker.support : Set X) := by
  obtain ⟨f₀, hf₀⟩ := hf
  obtain ⟨g₀, hg₀⟩ := hg

  have hSpec : ∀ {F : Type u} [Field F] (φ : O →+* F) (x : Spec (CommRingCat.of F)),
      ((Spec.map (CommRingCat.ofHom φ)).base x).asIdeal = RingHom.ker φ := by
    intro F _ φ x
    have hx : x.asIdeal = ⊥ := Ideal.eq_bot_of_prime x.asIdeal
    change Ideal.comap φ x.asIdeal = RingHom.ker φ
    rw [hx, ← RingHom.ker_eq_comap_bot]

  have hclosed : IsClosed (q.base ⁻¹' {IsLocalRing.closedPoint O}) :=
    IsClosed.preimage q.base.hom.continuous (IsLocalRing.isClosed_singleton_closedPoint (R := O))
  have hrange_f : Set.range f.base ⊆ q.base ⁻¹' {IsLocalRing.closedPoint O} := by
    rintro _ ⟨z, rfl⟩
    have h := congrArg (fun h => h.base z) hf₀
    simp only [Scheme.Hom.comp_base, TopCat.comp_app] at h
    show q.base (f.base z) = IsLocalRing.closedPoint O
    change q.base (f.base z) = _ at h
    rw [h]
    apply PrimeSpectrum.ext
    rw [hSpec toκ]
    exact IsLocalRing.eq_maximalIdeal (RingHom.ker_isMaximal_of_surjective toκ hκ)

  have hrange_g : ∀ w, (q.base (g.base w)).asIdeal = ⊥ := by
    intro w
    have h := congrArg (fun h => h.base w) hg₀
    simp only [Scheme.Hom.comp_base, TopCat.comp_app] at h
    change q.base (g.base w) = _ at h
    rw [h, hSpec (algebraMap O T')]
    exact (RingHom.injective_iff_ker_eq_bot _).mp (IsFractionRing.injective O T')

  rw [Scheme.Hom.support_ker]
  refine Set.disjoint_left.mpr ?_
  rintro _ ⟨w, rfl⟩ hx
  have h1 : q.base (g.base w) = IsLocalRing.closedPoint O := (closure_minimal hrange_f hclosed) hx
  have h2 := congrArg PrimeSpectrum.asIdeal h1
  rw [hrange_g w] at h2
  exact IsDiscreteValuationRing.not_a_field O h2.symm

end S_AlgebraicGeometry_disjoint_range_support_ker_of_comp_eq_comp_spec_of_isFractionRing_of_surjective
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_disjoint_range_support_ker_of_comp_eq_comp_spec_of_isFractionRing_of_surjective.lean
section
set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry

theorem AlgebraicGeometry.disjoint_range_support_ker_of_comp_eq_comp_spec_of_isFractionRing_of_surjective
    {O : Type u} [CommRing O] [IsDomain O] [IsDiscreteValuationRing O]
    {k : Type u} [Field k] (toκ : O →+* k) (hκ : Function.Surjective toκ)
    (T' : Type u) [Field T'] [Algebra O T'] [IsFractionRing O T']
    {X Z W : Scheme.{u}} (q : X ⟶ Spec (CommRingCat.of O))
    (f : Z ⟶ X) [QuasiCompact f]
    (hf : ∃ f₀ : Z ⟶ Spec (CommRingCat.of k), f ≫ q = f₀ ≫ Spec.map (CommRingCat.ofHom toκ))
    (g : W ⟶ X)
    (hg : ∃ g₀ : W ⟶ Spec (CommRingCat.of T'), g ≫ q = g₀ ≫ Spec.map (CommRingCat.ofHom (algebraMap O T'))) :
    Disjoint (Set.range g.base) (f.ker.support : Set X) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_disjoint_range_support_ker_of_comp_eq_comp_spec_of_isFractionRing_of_surjective.solution

end
