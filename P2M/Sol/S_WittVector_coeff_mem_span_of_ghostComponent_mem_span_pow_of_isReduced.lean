import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.Classes
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Filtered
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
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
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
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
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.NonUnitalStarAlgebra
import Mathlib.Topology.Algebra.StarSubalgebra
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.ContinuousMap.Polynomial
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_WittVector_coeff_mem_span_of_ghostComponent_mem_span_pow_of_isReduced

set_option autoImplicit false

namespace S17A

universe u

variable {S : Type u} [CommRing S] (p : ℕ) [Fact p.Prime]

omit [Fact p.Prime] in

theorem mem_of_pow_mem (hred : IsReduced (S ⧸ Ideal.span {(p : S)})) {a : S} {k : ℕ} (_hk : k ≠ 0)
    (ha : a ^ k ∈ Ideal.span {(p : S)}) : a ∈ Ideal.span {(p : S)} := by
  rw [← Ideal.Quotient.eq_zero_iff_mem] at ha ⊢
  rw [map_pow] at ha
  exact IsReduced.eq_zero _ ⟨k, ha⟩ |> fun h => by

    exact h

theorem main (hp : (p : S) ∈ nonZeroDivisors S) (hred : IsReduced (S ⧸ Ideal.span {(p : S)})) :
    ∀ (N : ℕ) (z : ℕ → S),
      (∑ j ∈ Finset.range N, (p : S) ^ j * z j ^ p ^ (N - 1 - j)) ∈ Ideal.span {(p : S) ^ N} →
      ∀ j, j < N → z j ∈ Ideal.span {(p : S)}
  | 0, z, _, j, hj => absurd hj (Nat.not_lt_zero _)
  | N + 1, z, hz, j, hj => by

    have h0 : z 0 ∈ Ideal.span {(p : S)} := by
      have hsum : (∑ j ∈ Finset.range (N + 1), (p : S) ^ j * z j ^ p ^ (N + 1 - 1 - j)) ∈ Ideal.span {(p : S)} := by
        refine Ideal.span_singleton_le_span_singleton.2 ⟨(p : S) ^ N, by ring⟩ hz |> fun h => ?_
        exact h
      rw [Finset.sum_range_succ'] at hsum
      have hrest : (∑ j ∈ Finset.range N, (p : S) ^ (j + 1) * z (j + 1) ^ p ^ (N + 1 - 1 - (j + 1))) ∈
          Ideal.span {(p : S)} := by
        refine Ideal.sum_mem _ fun j _ => ?_
        rw [pow_succ', mul_assoc]
        exact Ideal.mul_mem_right _ _ (Ideal.mem_span_singleton_self _)
      have := Ideal.sub_mem _ hsum hrest
      rw [add_sub_cancel_left, pow_zero, one_mul] at this
      by_cases hN : p ^ (N + 1 - 1 - 0) = 0
      · exact absurd hN (pow_ne_zero _ (Nat.Prime.ne_zero Fact.out))
      · exact mem_of_pow_mem p hred hN this
    rcases Nat.eq_zero_or_pos j with rfl | hjpos
    · exact h0

    obtain ⟨t, ht⟩ := Ideal.mem_span_singleton'.1 h0
    have hz0 : (p : S) ^ 0 * z 0 ^ p ^ (N + 1 - 1 - 0) ∈ Ideal.span {(p : S) ^ (N + 1)} := by
      rw [pow_zero, one_mul, ← ht, mul_pow]
      simp only [Nat.add_sub_cancel, Nat.sub_zero]
      refine Ideal.mul_mem_left _ _ (Ideal.span_singleton_le_span_singleton.2 ?_ (Ideal.mem_span_singleton_self _))
      exact pow_dvd_pow _ (Nat.lt_pow_self (Nat.Prime.one_lt Fact.out))
    have hrest : (∑ j ∈ Finset.range N, (p : S) ^ (j + 1) * z (j + 1) ^ p ^ (N + 1 - 1 - (j + 1))) ∈
        Ideal.span {(p : S) ^ (N + 1)} := by
      have := Ideal.sub_mem _ hz hz0
      rwa [Finset.sum_range_succ', add_sub_cancel_right] at this

    have hfac : (∑ j ∈ Finset.range N, (p : S) ^ (j + 1) * z (j + 1) ^ p ^ (N + 1 - 1 - (j + 1))) =
        (p : S) * ∑ j ∈ Finset.range N, (p : S) ^ j * z (j + 1) ^ p ^ (N - 1 - j) := by
      rw [Finset.mul_sum]
      refine Finset.sum_congr rfl fun j hj => ?_
      have : N + 1 - 1 - (j + 1) = N - 1 - j := by omega
      rw [this, pow_succ']
      ring
    rw [hfac] at hrest
    have hrest' : (∑ j ∈ Finset.range N, (p : S) ^ j * z (j + 1) ^ p ^ (N - 1 - j)) ∈ Ideal.span {(p : S) ^ N} := by
      obtain ⟨s, hs⟩ := Ideal.mem_span_singleton'.1 hrest
      refine Ideal.mem_span_singleton'.2 ⟨s, ?_⟩
      have : (p : S) * (s * (p : S) ^ N) = (p : S) * ∑ j ∈ Finset.range N, (p : S) ^ j * z (j + 1) ^ p ^ (N - 1 - j) := by
        rw [← hs]; ring
      exact (mul_cancel_left_mem_nonZeroDivisors hp).1 this
    have ih := main hp hred N (fun j => z (j + 1)) hrest' (j - 1) (by omega)
    have : j - 1 + 1 = j := by omega
    simpa [this] using ih

end S17A

universe u

theorem solution
    {S : Type u} [CommRing S] (p : ℕ) [Fact p.Prime] (hp : (p : S) ∈ nonZeroDivisors S)
    (hred : IsReduced (S ⧸ Ideal.span {(p : S)}))
    (z : WittVector p S) (N : ℕ)
    (hz : WittVector.ghostComponent (N - 1) z ∈ Ideal.span {(p : S) ^ N}) :
    ∀ j : ℕ, j < N → z.coeff j ∈ Ideal.span {(p : S)} := by
  intro j hj
  rcases Nat.eq_zero_or_pos N with rfl | hNpos
  · exact absurd hj (Nat.not_lt_zero _)
  have hN : N - 1 + 1 = N := by omega
  refine S17A.main p hp hred N (fun j => z.coeff j) ?_ j hj
  have h := hz
  rw [WittVector.ghostComponent_apply, wittPolynomial_eq_sum_C_mul_X_pow, map_sum, hN] at h
  simp only [map_mul, map_pow, MvPolynomial.aeval_C, MvPolynomial.aeval_X, map_natCast] at h
  exact h

end S_WittVector_coeff_mem_span_of_ghostComponent_mem_span_pow_of_isReduced
end P2MW

-- merged from Theorems/Thm_WittVector_coeff_mem_span_of_ghostComponent_mem_span_pow_of_isReduced.lean
section
set_option autoImplicit false

universe u

theorem WittVector.coeff_mem_span_of_ghostComponent_mem_span_pow_of_isReduced
    {S : Type u} [CommRing S] (p : ℕ) [Fact p.Prime] (hp : (p : S) ∈ nonZeroDivisors S)
    (hred : IsReduced (S ⧸ Ideal.span {(p : S)}))
    (z : WittVector p S) (N : ℕ)
    (hz : WittVector.ghostComponent (N - 1) z ∈ Ideal.span {(p : S) ^ N}) :
    ∀ j : ℕ, j < N → z.coeff j ∈ Ideal.span {(p : S)} := by p2m_exact_reverting @_root_.P2MW.S_WittVector_coeff_mem_span_of_ghostComponent_mem_span_pow_of_isReduced.solution

end
