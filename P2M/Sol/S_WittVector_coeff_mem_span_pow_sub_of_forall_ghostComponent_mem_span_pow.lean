import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.Basic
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Counit
import Mathlib.Algebra.MvPolynomial.Invertible
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.Matrix.Normed
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Types.Basic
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Defs
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.UniformSpace.Matrix
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_WittVector_coeff_mem_span_pow_sub_of_forall_ghostComponent_mem_span_pow

set_option autoImplicit false

namespace S17PD

theorem ghostComponent_eq_sum {p : ℕ} [Fact p.Prime] {S : Type*} [CommRing S] (n : ℕ) (X : WittVector p S) :
    WittVector.ghostComponent n X = ∑ i ∈ Finset.range (n + 1), (p : S) ^ i * X.coeff i ^ p ^ (n - i) := by
  rw [WittVector.ghostComponent_apply, aeval_wittPolynomial]

theorem mem_span_pow_of_pow_mul_mem {S : Type*} [CommRing S] {p : ℕ} (hpR : (p : S) ∈ nonZeroDivisors S)
    {a : S} {K e : ℕ} (hKe : K ≤ e) (h : (p : S) ^ K * a ∈ Ideal.span {(p : S) ^ e}) :
    a ∈ Ideal.span {(p : S) ^ (e - K)} := by
  obtain ⟨b, hb⟩ := Ideal.mem_span_singleton'.1 h
  refine Ideal.mem_span_singleton'.2 ⟨b, ?_⟩
  have h0 : (p : S) ^ K * (b * (p : S) ^ (e - K) - a) = 0 := by
    rw [mul_sub, sub_eq_zero, ← hb, mul_comm ((p : S) ^ K), mul_assoc, ← pow_add, Nat.sub_add_cancel hKe]
  exact sub_eq_zero.1 ((mem_nonZeroDivisors_iff.1 (pow_mem hpR K)).1 _ h0)

end S17PD

universe u

theorem solution
    {S : Type u} [CommRing S] (p : ℕ) [Fact p.Prime] (hp : (p : S) ∈ nonZeroDivisors S)
    (z : WittVector p S) (s M : ℕ)
    (hz : ∀ n : ℕ, n < M → WittVector.ghostComponent n z ∈ Ideal.span {(p : S) ^ s}) :
    ∀ j : ℕ, j < M → z.coeff j ∈ Ideal.span {(p : S) ^ (s - j)} := by
  intro j
  induction j using Nat.strong_induction_on with
  | _ j IH =>
    intro hjM

    have hsum : ∑ i ∈ Finset.range j, (p : S) ^ i * z.coeff i ^ p ^ (j - i) ∈ Ideal.span {(p : S) ^ s} := by
      refine Ideal.sum_mem _ fun i hi => ?_
      have hij : i < j := Finset.mem_range.1 hi
      obtain ⟨b, hb⟩ := Ideal.mem_span_singleton'.1 (IH i hij (lt_trans hij hjM))
      rw [Ideal.mem_span_singleton, ← hb, mul_pow, ← pow_mul, mul_left_comm]
      refine Dvd.dvd.mul_left ?_ _
      rw [← pow_add]
      refine pow_dvd_pow _ ?_

      have he : 1 ≤ p ^ (j - i) := Nat.one_le_pow _ _ (Fact.out : p.Prime).pos
      rcases le_or_gt s i with hsi | hsi
      · omega
      · have : (s - i) * 1 ≤ (s - i) * p ^ (j - i) := Nat.mul_le_mul_left _ he
        omega

    have hrec : (p : S) ^ j * z.coeff j =
        WittVector.ghostComponent j z - ∑ i ∈ Finset.range j, (p : S) ^ i * z.coeff i ^ p ^ (j - i) := by
      rw [S17PD.ghostComponent_eq_sum, Finset.sum_range_succ, Nat.sub_self, pow_zero, pow_one]
      ring
    have hmem : (p : S) ^ j * z.coeff j ∈ Ideal.span {(p : S) ^ s} := by
      rw [hrec]
      exact sub_mem (hz j hjM) hsum
    rcases le_or_gt j s with hjs | hjs
    · exact S17PD.mem_span_pow_of_pow_mul_mem hp hjs hmem
    · rw [Nat.sub_eq_zero_of_le hjs.le, pow_zero, Ideal.span_singleton_one]
      exact Submodule.mem_top

end S_WittVector_coeff_mem_span_pow_sub_of_forall_ghostComponent_mem_span_pow
end P2MW

-- merged from Theorems/Thm_WittVector_coeff_mem_span_pow_sub_of_forall_ghostComponent_mem_span_pow.lean
section
set_option autoImplicit false

universe u

theorem WittVector.coeff_mem_span_pow_sub_of_forall_ghostComponent_mem_span_pow
    {S : Type u} [CommRing S] (p : ℕ) [Fact p.Prime] (hp : (p : S) ∈ nonZeroDivisors S)
    (z : WittVector p S) (s M : ℕ)
    (hz : ∀ n : ℕ, n < M → WittVector.ghostComponent n z ∈ Ideal.span {(p : S) ^ s}) :
    ∀ j : ℕ, j < M → z.coeff j ∈ Ideal.span {(p : S) ^ (s - j)} := by p2m_exact_reverting @_root_.P2MW.S_WittVector_coeff_mem_span_pow_sub_of_forall_ghostComponent_mem_span_pow.solution

end
