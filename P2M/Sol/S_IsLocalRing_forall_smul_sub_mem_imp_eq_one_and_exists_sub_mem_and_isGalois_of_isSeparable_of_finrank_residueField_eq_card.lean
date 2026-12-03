import Mathlib.Algebra.Category.ModuleCat.ChangeOfRings
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace.ResidueField
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Invariant.Galois
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.Monotonicity.Lemmas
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
import Mathlib.Algebra.Category.ModuleCat.Colimits
import Mathlib.Algebra.Category.ModuleCat.Limits
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Linear.LinearFunctor
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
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
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.IntegralClosure.IntegralRestrict
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Algebra.LinearMapCompletion
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IsLocalRing_forall_smul_sub_mem_imp_eq_one_and_exists_sub_mem_and_isGalois_of_isSeparable_of_finrank_residueField_eq_card

set_option autoImplicit false

attribute [local instance] Ideal.Quotient.field

p2m_open "IsLocalRing P2MW.S_IsLocalRing_forall_smul_sub_mem_imp_eq_one_and_exists_sub_mem_and_isGalois_of_isSeparable_of_finrank_residueField_eq_card.IsLocalRing"
open scoped Pointwise

namespace IsLocalRing
p2m_export "IsLocalRing" "eq_maximalIdeal ResidueField maximalIdeal residue"
namespace B5cK11
p2m_open "IsLocalRing"

theorem core {A B : Type*} [CommRing A] [CommRing B] [IsLocalRing A] [IsLocalRing B]
    [Algebra A B] [IsLocalHom (algebraMap A B)]
    (G : Type*) [Group G] [Finite G] [MulSemiringAction G B] [SMulCommClass G A B] [Algebra.IsInvariant A B G]
    (hsep : Algebra.IsSeparable (A ⧸ maximalIdeal A) (B ⧸ maximalIdeal B))
    (hf : Module.finrank (A ⧸ maximalIdeal A) (B ⧸ maximalIdeal B) = Nat.card G) :
    (∀ g : G, (∀ b : B, g • b - b ∈ maximalIdeal B) → g = 1) ∧
    (∀ b : B, (∀ g : G, g • b - b ∈ maximalIdeal B) → ∃ a : A, b - algebraMap A B a ∈ maximalIdeal B) ∧
    IsGalois (A ⧸ maximalIdeal A) (B ⧸ maximalIdeal B) := by
  classical
  haveI : (maximalIdeal B).LiesOver (maximalIdeal A) := inferInstance
  have hnormal : Normal (A ⧸ maximalIdeal A) (B ⧸ maximalIdeal B) := Ideal.Quotient.normal G (maximalIdeal A) (maximalIdeal B)
  haveI := hsep
  haveI hgal : IsGalois (A ⧸ maximalIdeal A) (B ⧸ maximalIdeal B) := isGalois_iff.mpr ⟨hsep, hnormal⟩
  haveI : Module.Finite (A ⧸ maximalIdeal A) (B ⧸ maximalIdeal B) :=
    Ideal.Quotient.finite_of_isInvariant G (maximalIdeal A) (maximalIdeal B)
  have hcard : Nat.card ((B ⧸ maximalIdeal B) ≃ₐ[A ⧸ maximalIdeal A] (B ⧸ maximalIdeal B)) = Nat.card G := by
    rw [IsGalois.card_aut_eq_finrank, hf]

  have hstab : ∀ g : G, g ∈ MulAction.stabilizer G (maximalIdeal B) := fun g => by
    rw [MulAction.mem_stabilizer_iff]
    have hmax : (g • maximalIdeal B).IsMaximal := by
      rw [Ideal.pointwise_smul_def]
      exact Ideal.map_isMaximal_of_equiv (MulSemiringAction.toRingEquiv G B g)
    exact (IsLocalRing.eq_maximalIdeal hmax)
  let ι : G →* MulAction.stabilizer G (maximalIdeal B) :=
    { toFun := fun g => ⟨g, hstab g⟩, map_one' := rfl, map_mul' := fun _ _ => rfl }
  let θ : G →* ((B ⧸ maximalIdeal B) ≃ₐ[A ⧸ maximalIdeal A] (B ⧸ maximalIdeal B)) :=
    (Ideal.Quotient.stabilizerHom (maximalIdeal B) (maximalIdeal A) G).comp ι
  have hθ : ∀ (g : G) (b : B), θ g (Ideal.Quotient.mk _ b) = Ideal.Quotient.mk _ (g • b) := fun g b =>
    Ideal.Quotient.stabilizerHom_apply (maximalIdeal B) (maximalIdeal A) G ⟨g, hstab g⟩ b
  have hθsurj : Function.Surjective θ := by
    intro f
    obtain ⟨g, hg⟩ := Ideal.Quotient.stabilizerHom_surjective G (maximalIdeal A) (maximalIdeal B) f
    refine ⟨g.1, ?_⟩
    rw [← hg]
    rfl
  have hθbij : Function.Bijective θ := hθsurj.bijective_of_nat_card_le (by rw [hcard])
  refine ⟨fun g hg => ?_, fun b hb => ?_, hgal⟩
  · apply hθbij.1
    rw [map_one]
    ext x
    obtain ⟨b, rfl⟩ := Ideal.Quotient.mk_surjective x
    rw [hθ, AlgEquiv.one_apply, Ideal.Quotient.eq]
    exact hg b
  · have hfix : ∀ f : (B ⧸ maximalIdeal B) ≃ₐ[A ⧸ maximalIdeal A] (B ⧸ maximalIdeal B),
        f (Ideal.Quotient.mk _ b) = Ideal.Quotient.mk _ b := by
      intro f
      obtain ⟨g, rfl⟩ := hθsurj f
      rw [hθ, Ideal.Quotient.eq]
      exact hb g
    have hmem : Ideal.Quotient.mk (maximalIdeal B) b ∈ (⊥ : IntermediateField (A ⧸ maximalIdeal A) (B ⧸ maximalIdeal B)) :=
      (IsGalois.mem_bot_iff_fixed _).mpr hfix
    rw [IntermediateField.mem_bot] at hmem
    obtain ⟨r, hr⟩ := hmem
    obtain ⟨a, rfl⟩ := Ideal.Quotient.mk_surjective r
    refine ⟨a, ?_⟩
    rw [Ideal.Quotient.algebraMap_mk_of_liesOver] at hr
    exact Ideal.Quotient.eq.mp hr.symm

end IsLocalRing.B5cK11

open IsLocalRing.B5cK11 in
theorem solution
    {A B : Type*} [CommRing A] [CommRing B] [IsLocalRing A] [IsLocalRing B]
    [Algebra A B] [IsLocalHom (algebraMap A B)]
    (G : Type*) [Group G] [Finite G] [MulSemiringAction G B] [SMulCommClass G A B] [Algebra.IsInvariant A B G]
    [Algebra (IsLocalRing.ResidueField A) (IsLocalRing.ResidueField B)]
    (hres : ∀ a : A, algebraMap (IsLocalRing.ResidueField A) (IsLocalRing.ResidueField B) (IsLocalRing.residue A a) =
      IsLocalRing.residue B (algebraMap A B a))
    (hsep : Algebra.IsSeparable (IsLocalRing.ResidueField A) (IsLocalRing.ResidueField B))
    (hf : Module.finrank (IsLocalRing.ResidueField A) (IsLocalRing.ResidueField B) = Nat.card G) :
    (∀ g : G, (∀ b : B, g • b - b ∈ IsLocalRing.maximalIdeal B) → g = 1) ∧
    (∀ b : B, (∀ g : G, g • b - b ∈ IsLocalRing.maximalIdeal B) → ∃ a : A, b - algebraMap A B a ∈ IsLocalRing.maximalIdeal B) ∧
    IsGalois (IsLocalRing.ResidueField A) (IsLocalRing.ResidueField B) := by
  classical
  haveI : (IsLocalRing.maximalIdeal B).LiesOver (IsLocalRing.maximalIdeal A) := inferInstance

  have heq : (‹Algebra (IsLocalRing.ResidueField A) (IsLocalRing.ResidueField B)› :
      Algebra (A ⧸ IsLocalRing.maximalIdeal A) (B ⧸ IsLocalRing.maximalIdeal B)) =
      Ideal.Quotient.algebraOfLiesOver (IsLocalRing.maximalIdeal B) (IsLocalRing.maximalIdeal A) := by
    refine Algebra.algebra_ext _ _ (fun r => ?_)
    obtain ⟨a, rfl⟩ := Ideal.Quotient.mk_surjective r
    exact hres a
  have hsep' : @Algebra.IsSeparable (A ⧸ IsLocalRing.maximalIdeal A) (B ⧸ IsLocalRing.maximalIdeal B) _ _
      (Ideal.Quotient.algebraOfLiesOver (IsLocalRing.maximalIdeal B) (IsLocalRing.maximalIdeal A)) := heq ▸ hsep
  have hf' : @Module.finrank (A ⧸ IsLocalRing.maximalIdeal A) (B ⧸ IsLocalRing.maximalIdeal B) _ _
      (Ideal.Quotient.algebraOfLiesOver (IsLocalRing.maximalIdeal B) (IsLocalRing.maximalIdeal A)).toModule = Nat.card G :=
    hf
  obtain ⟨h1, h2, h3⟩ := core G hsep' hf'
  refine ⟨h1, h2, ?_⟩
  rw [heq]
  exact h3

end S_IsLocalRing_forall_smul_sub_mem_imp_eq_one_and_exists_sub_mem_and_isGalois_of_isSeparable_of_finrank_residueField_eq_card
end P2MW

-- merged from Theorems/Thm_IsLocalRing_forall_smul_sub_mem_imp_eq_one_and_exists_sub_mem_and_isGalois_of_isSeparable_of_finrank_residueField_eq_card.lean
section
set_option autoImplicit false

theorem IsLocalRing.forall_smul_sub_mem_imp_eq_one_and_exists_sub_mem_and_isGalois_of_isSeparable_of_finrank_residueField_eq_card
    {A B : Type*} [CommRing A] [CommRing B] [IsLocalRing A] [IsLocalRing B]
    [Algebra A B] [IsLocalHom (algebraMap A B)]
    (G : Type*) [Group G] [Finite G] [MulSemiringAction G B] [SMulCommClass G A B] [Algebra.IsInvariant A B G]
    [Algebra (IsLocalRing.ResidueField A) (IsLocalRing.ResidueField B)]
    (hres : ∀ a : A, algebraMap (IsLocalRing.ResidueField A) (IsLocalRing.ResidueField B) (IsLocalRing.residue A a) =
      IsLocalRing.residue B (algebraMap A B a))
    (hsep : Algebra.IsSeparable (IsLocalRing.ResidueField A) (IsLocalRing.ResidueField B))
    (hf : Module.finrank (IsLocalRing.ResidueField A) (IsLocalRing.ResidueField B) = Nat.card G) :
    (∀ g : G, (∀ b : B, g • b - b ∈ IsLocalRing.maximalIdeal B) → g = 1) ∧
    (∀ b : B, (∀ g : G, g • b - b ∈ IsLocalRing.maximalIdeal B) → ∃ a : A, b - algebraMap A B a ∈ IsLocalRing.maximalIdeal B) ∧
    IsGalois (IsLocalRing.ResidueField A) (IsLocalRing.ResidueField B) := by p2m_exact_reverting @_root_.P2MW.S_IsLocalRing_forall_smul_sub_mem_imp_eq_one_and_exists_sub_mem_and_isGalois_of_isSeparable_of_finrank_residueField_eq_card.solution

end
