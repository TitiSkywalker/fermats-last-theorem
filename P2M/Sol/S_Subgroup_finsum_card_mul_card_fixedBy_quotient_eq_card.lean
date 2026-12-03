import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.SpecificGroups.KleinFour
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.MonCat.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Limits.Preserves.FunctorCategory
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.Closed.Types
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.ExternalProduct.Basic
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Limits.Preserves
import Mathlib.CategoryTheory.Products.Associator
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Subgroup_finsum_card_mul_card_fixedBy_quotient_eq_card

set_option autoImplicit false
set_option maxHeartbeats 800000
set_option synthInstance.maxHeartbeats 80000
set_option Elab.async false

p2m_open "CategoryTheory CategoryTheory.MonoidalCategory Module"
open scoped Classical

namespace ArtIndCount

variable {G : Type} [Group G]

lemma mem_preimage_fixedBy_iff (D : Subgroup G) (g x : G) :
    x ∈ QuotientGroup.mk ⁻¹' MulAction.fixedBy (G ⧸ D) g ↔ x⁻¹ * g * x ∈ D := by
  rw [Set.mem_preimage, MulAction.mem_fixedBy, MulAction.Quotient.smul_mk, smul_eq_mul,
    QuotientGroup.eq, ← inv_mem_iff]
  simp only [mul_inv_rev, inv_inv, mul_assoc]

lemma card_mul_card_fixedBy_eq_sum [Fintype G] (D : Subgroup G) (g : G) :
    (Nat.card D : ℤ) * Nat.card (MulAction.fixedBy (G ⧸ D) g)
      = ∑ x : G, if x⁻¹ * g * x ∈ D then (1 : ℤ) else 0 := by
  have h1 : Nat.card D * Nat.card (MulAction.fixedBy (G ⧸ D) g)
      = Nat.card {x : G // x⁻¹ * g * x ∈ D} := by
    rw [← QuotientGroup.card_preimage_mk]
    exact Nat.card_congr (Equiv.subtypeEquivRight fun x => mem_preimage_fixedBy_iff D g x)
  have h2 : (Nat.card {x : G // x⁻¹ * g * x ∈ D} : ℤ)
      = ∑ x : G, if x⁻¹ * g * x ∈ D then (1 : ℤ) else 0 := by
    rw [Nat.card_eq_fintype_card, Fintype.card_subtype, Finset.card_filter]
    push_cast
    rfl
  rw [← h2, ← h1, Nat.cast_mul]

lemma orderOf_inv_mul_mul (x g : G) : orderOf (x⁻¹ * g * x) = orderOf g := by
  have h := orderOf_injective (MulAut.conj x⁻¹).toMonoidHom (MulAut.conj x⁻¹).injective g
  simpa [MulAut.conj_apply] using h

omit [Group G] in

lemma ite_mul_sum_ite [Fintype G] (P : Prop) [Decidable P] (c : ℤ) (q : G → Prop)
    [DecidablePred q] :
    (if P then c * ∑ x : G, (if q x then (1 : ℤ) else 0) else 0)
      = ∑ x : G, if P ∧ q x then c else 0 := by
  by_cases hP : P
  · simp only [hP, if_true, true_and, Finset.mul_sum, mul_ite, mul_one, mul_zero]
  · simp [hP]

end ArtIndCount

theorem solution (p : ℕ) {G : Type} [Group G] [Finite G]
    (b : Subgroup G → ℤ)
    (hb : ∀ H : Subgroup G, IsCyclic H → (Nat.card H).Coprime p →
      ∑ᶠ D : Subgroup G, (if IsCyclic D ∧ (Nat.card D).Coprime p ∧ H ≤ D then b D else 0) = 1)
    (g : G) (hg : (orderOf g).Coprime p) :
    ∑ᶠ D : Subgroup G, (if IsCyclic D ∧ (Nat.card D).Coprime p
      then (Nat.card D : ℤ) * b D * Nat.card (MulAction.fixedBy (G ⧸ D) g) else 0) = Nat.card G := by
  haveI : Fintype (Subgroup G) := Fintype.ofFinite _
  haveI : Fintype G := Fintype.ofFinite _

  have hinner : ∀ x : G, ∑ D : Subgroup G,
      (if (IsCyclic D ∧ (Nat.card D).Coprime p) ∧ x⁻¹ * g * x ∈ D then b D else 0) = 1 := by
    intro x
    have hcyc : IsCyclic (Subgroup.zpowers (x⁻¹ * g * x)) := inferInstance
    have hcop : (Nat.card (Subgroup.zpowers (x⁻¹ * g * x))).Coprime p := by
      rw [Nat.card_zpowers, ArtIndCount.orderOf_inv_mul_mul]; exact hg
    have h := hb _ hcyc hcop
    rw [finsum_eq_sum_of_fintype] at h
    rw [← h]
    refine Finset.sum_congr rfl fun D _ => if_congr ?_ rfl rfl
    rw [Subgroup.zpowers_le, and_assoc]
  rw [finsum_eq_sum_of_fintype]
  calc ∑ D : Subgroup G, (if IsCyclic D ∧ (Nat.card D).Coprime p
          then (Nat.card D : ℤ) * b D * Nat.card (MulAction.fixedBy (G ⧸ D) g) else 0)
      = ∑ D : Subgroup G, (if IsCyclic D ∧ (Nat.card D).Coprime p
          then b D * ∑ x : G, (if x⁻¹ * g * x ∈ D then (1 : ℤ) else 0) else 0) := by
        refine Finset.sum_congr rfl fun D _ => ?_
        rw [← ArtIndCount.card_mul_card_fixedBy_eq_sum]
        split_ifs <;> ring
    _ = ∑ D : Subgroup G, ∑ x : G,
          (if (IsCyclic D ∧ (Nat.card D).Coprime p) ∧ x⁻¹ * g * x ∈ D then b D else 0) :=
        Finset.sum_congr rfl fun D _ => ArtIndCount.ite_mul_sum_ite _ _ _
    _ = ∑ x : G, ∑ D : Subgroup G,
          (if (IsCyclic D ∧ (Nat.card D).Coprime p) ∧ x⁻¹ * g * x ∈ D then b D else 0) :=
        Finset.sum_comm
    _ = ∑ x : G, (1 : ℤ) := Finset.sum_congr rfl fun x _ => hinner x
    _ = Nat.card G := by simp [Nat.card_eq_fintype_card]

end S_Subgroup_finsum_card_mul_card_fixedBy_quotient_eq_card
end P2MW

-- merged from Theorems/Thm_Subgroup_finsum_card_mul_card_fixedBy_quotient_eq_card.lean
section
set_option autoImplicit false

open CategoryTheory MonoidalCategory Module
open scoped Classical

theorem Subgroup.finsum_card_mul_card_fixedBy_quotient_eq_card (p : ℕ) {G : Type} [Group G] [Finite G]
    (b : Subgroup G → ℤ)
    (hb : ∀ H : Subgroup G, IsCyclic H → (Nat.card H).Coprime p →
      ∑ᶠ D : Subgroup G, (if IsCyclic D ∧ (Nat.card D).Coprime p ∧ H ≤ D then b D else 0) = 1)
    (g : G) (hg : (orderOf g).Coprime p) :
    ∑ᶠ D : Subgroup G, (if IsCyclic D ∧ (Nat.card D).Coprime p
      then (Nat.card D : ℤ) * b D * Nat.card (MulAction.fixedBy (G ⧸ D) g) else 0) = Nat.card G := by p2m_exact_reverting @_root_.P2MW.S_Subgroup_finsum_card_mul_card_fixedBy_quotient_eq_card.solution

end
