import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Div
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.BigOperators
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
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
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Action
import Mathlib.LinearAlgebra.Projectivization.Cardinality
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
import Mathlib.NumberTheory.RamificationInertia.Galois
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Rep.Basic
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_CuspidalType_IsCuspidalOfType
import P2M.Util

namespace P2MW.S_Finsupp_forall_apply_le_one_and_apply_one_eq_one_of_sum_eq_card_of_sum_mul_eq

set_option autoImplicit false

p2m_open "Polynomial CuspidalType P2MW.S_Finsupp_forall_apply_le_one_and_apply_one_eq_one_of_sum_eq_card_of_sum_mul_eq.CuspidalType"

open Finset

namespace CuspidalType
namespace NV3Arch
namespace C7b
p2m_open "CuspidalType"

theorem sum_coe_apply_mul_coe_apply_inv {C : Type*} [CommGroup C] [Fintype C] {K : Type*} [Field K]
    [DecidableEq (C →* Kˣ)] (μ ν : C →* Kˣ) :
    ∑ c, ((μ c : Kˣ) : K) * ((ν c⁻¹ : Kˣ) : K) = if μ = ν then (Fintype.card C : K) else 0 := by
  classical
  have key : ∀ c, ((μ c : Kˣ) : K) * ((ν c⁻¹ : Kˣ) : K) = ((Units.coeHom K).comp (μ * ν⁻¹)) c := by
    intro c
    simp [map_inv]
  simp_rw [key]
  rw [sum_hom_units]
  have hiff : (Units.coeHom K).comp (μ * ν⁻¹) = 1 ↔ μ = ν := by
    constructor
    · intro h
      rw [← mul_inv_eq_one]
      refine MonoidHom.ext fun c => ?_
      have hc := DFunLike.congr_fun h c
      simp only [MonoidHom.coe_comp, Function.comp_apply, Units.coeHom_apply, MonoidHom.one_apply] at hc
      rw [MonoidHom.one_apply]
      exact Units.val_eq_one.1 hc
    · rintro rfl
      exact MonoidHom.ext fun c => by simp
  by_cases h : μ = ν
  · rw [if_pos (hiff.2 h), if_pos h]
  · rw [if_neg (mt hiff.1 h), if_neg h, Nat.cast_zero]

end CuspidalType.NV3Arch.C7b

open CuspidalType.NV3Arch.C7b in

theorem solution {C : Type*} [CommGroup C] [Fintype C] {K : Type*} [Field K] [CharZero K]
    (m : (C →* Kˣ) →₀ ℕ) (f : C → K) (hf : ∀ c, f c = m.sum fun μ n => (n : K) * ((μ c : Kˣ) : K))
    (h1 : ∑ c, f c = Fintype.card C)
    (h2 : ∑ c, f c * f c⁻¹ = (m.sum fun _ n => (n : K)) * Fintype.card C) :
    (∀ μ, m μ ≤ 1) ∧ m 1 = 1 := by
  classical
  have hC : (Fintype.card C : K) ≠ 0 := Nat.cast_ne_zero.2 Fintype.card_ne_zero
  set s := m.support with hs
  have hf' : ∀ c, f c = ∑ μ ∈ s, (m μ : K) * ((μ c : Kˣ) : K) := hf

  have e1 : ∑ c, f c = (m 1 : K) * Fintype.card C := by
    simp_rw [hf']
    rw [sum_comm]
    simp_rw [← mul_sum]
    have h1' : ∀ μ : C →* Kˣ, ∑ c, ((μ c : Kˣ) : K) = if μ = 1 then (Fintype.card C : K) else 0 := by
      intro μ
      simpa using sum_coe_apply_mul_coe_apply_inv μ 1
    simp_rw [h1', mul_ite, mul_zero]
    rw [sum_ite_eq']
    split_ifs with h
    · rfl
    · rw [Finsupp.notMem_support_iff.1 h, Nat.cast_zero, zero_mul]
  have hm1 : m 1 = 1 := by
    have : (m 1 : K) * Fintype.card C = 1 * Fintype.card C := by rw [← e1, h1, one_mul]
    exact_mod_cast mul_right_cancel₀ hC this

  have e2 : ∑ c, f c * f c⁻¹ = (∑ μ ∈ s, ((m μ : K)) ^ 2) * Fintype.card C := by
    calc ∑ c, f c * f c⁻¹
        = ∑ c, ∑ μ ∈ s, ∑ ν ∈ s, ((m μ : K) * (m ν : K)) * (((μ c : Kˣ) : K) * ((ν c⁻¹ : Kˣ) : K)) := by
          refine sum_congr rfl fun c _ => ?_
          rw [hf' c, hf' c⁻¹, sum_mul_sum]
          refine sum_congr rfl fun μ _ => sum_congr rfl fun ν _ => ?_
          ring
      _ = ∑ μ ∈ s, ∑ ν ∈ s, ((m μ : K) * (m ν : K)) * ∑ c, (((μ c : Kˣ) : K) * ((ν c⁻¹ : Kˣ) : K)) := by
          rw [sum_comm]
          refine sum_congr rfl fun μ _ => ?_
          rw [sum_comm]
          refine sum_congr rfl fun ν _ => ?_
          rw [mul_sum]
      _ = ∑ μ ∈ s, ((m μ : K) * (m μ : K)) * Fintype.card C := by
          refine sum_congr rfl fun μ hμ => ?_
          simp_rw [sum_coe_apply_mul_coe_apply_inv, mul_ite, mul_zero]
          rw [sum_ite_eq]
          rw [if_pos hμ]
      _ = (∑ μ ∈ s, ((m μ : K)) ^ 2) * Fintype.card C := by
          rw [sum_mul]
          refine sum_congr rfl fun μ _ => ?_
          ring
  have hsq : ∑ μ ∈ s, (m μ) ^ 2 = ∑ μ ∈ s, m μ := by
    have : (∑ μ ∈ s, ((m μ : K)) ^ 2) * Fintype.card C = (∑ μ ∈ s, (m μ : K)) * Fintype.card C := by
      rw [← e2, h2]; rfl
    have := mul_right_cancel₀ hC this
    exact_mod_cast this
  have hle : ∀ μ ∈ s, m μ ≤ (m μ) ^ 2 := fun μ _ => Nat.le_self_pow two_ne_zero _
  have heq := (sum_eq_sum_iff_of_le hle).1 hsq.symm
  refine ⟨fun μ => ?_, hm1⟩
  by_cases hμ : μ ∈ s
  · have h := heq μ hμ
    rcases Nat.eq_zero_or_pos (m μ) with h0 | hpos
    · omega
    · have : m μ * 1 = m μ * m μ := by rw [mul_one, ← sq]; exact h
      have := Nat.eq_of_mul_eq_mul_left hpos this
      omega
  · rw [Finsupp.notMem_support_iff.1 hμ]; exact zero_le_one

end S_Finsupp_forall_apply_le_one_and_apply_one_eq_one_of_sum_eq_card_of_sum_mul_eq
end P2MW

-- merged from Theorems/Thm_Finsupp_forall_apply_le_one_and_apply_one_eq_one_of_sum_eq_card_of_sum_mul_eq.lean
section
set_option autoImplicit false

open Polynomial CuspidalType

theorem Finsupp.forall_apply_le_one_and_apply_one_eq_one_of_sum_eq_card_of_sum_mul_eq {C : Type*} [CommGroup C] [Fintype C] {K : Type*} [Field K] [CharZero K]
    (m : (C →* Kˣ) →₀ ℕ) (f : C → K) (hf : ∀ c, f c = m.sum fun μ n => (n : K) * ((μ c : Kˣ) : K))
    (h1 : ∑ c, f c = Fintype.card C)
    (h2 : ∑ c, f c * f c⁻¹ = (m.sum fun _ n => (n : K)) * Fintype.card C) :
    (∀ μ, m μ ≤ 1) ∧ m 1 = 1 := by p2m_exact_reverting @_root_.P2MW.S_Finsupp_forall_apply_le_one_and_apply_one_eq_one_of_sum_eq_card_of_sum_mul_eq.solution

end
