import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.Domain
import Mathlib.RingTheory.WittVector.InitTail
import Mathlib.RingTheory.WittVector.Teichmuller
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
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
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
import Mathlib.RingTheory.WittVector.Identities
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_WittVector_exists_eq_sum_iterate_verschiebung_teichmuller_add

set_option autoImplicit false

namespace WTESol

open WittVector

variable {p : ℕ} [hp : Fact p.Prime] {B : Type} [CommRing B]

theorem coeff_iterate_V_teichmuller (n k : ℕ) (a : B) :
    ((⇑(verschiebung : WittVector p B →+ WittVector p B))^[n] (teichmuller p a)).coeff k = if k = n then a else 0 := by
  split_ifs with h
  · subst h
    have := iterate_verschiebung_coeff (p := p) (teichmuller p a) k 0
    rw [zero_add] at this
    rw [this, teichmuller_coeff_zero]
  · rcases lt_or_gt_of_ne h with hlt | hgt
    · exact iterate_verschiebung_coeff_eq_zero _ hlt
    · obtain ⟨d, rfl⟩ : ∃ d, k = (d + 1) + n := ⟨k - n - 1, by omega⟩
      rw [iterate_verschiebung_coeff]
      exact teichmuller_coeff_pos p a _ (Nat.succ_pos d)

theorem coeff_partial (w : WittVector p B) (N : ℕ) : ∀ k : ℕ,
    (∑ n ∈ Finset.range N, (⇑(verschiebung : WittVector p B →+ WittVector p B))^[n] (teichmuller p (w.coeff n))).coeff k = if k < N then w.coeff k else 0 := by
  induction N with
  | zero => intro k; simp
  | succ N ih =>
    intro k
    rw [Finset.sum_range_succ, coeff_add_of_disjoint, ih, coeff_iterate_V_teichmuller]
    · by_cases h1 : k < N
      · rw [if_pos h1, if_neg (by omega), if_pos (by omega), add_zero]
      · by_cases h2 : k = N
        · subst h2; rw [if_neg h1, if_pos rfl, if_pos (Nat.lt_succ_self _), zero_add]
        · rw [if_neg h1, if_neg h2, if_neg (by omega), add_zero]
    · intro n
      rw [ih, coeff_iterate_V_teichmuller]
      by_cases h : n < N
      · right; rw [if_neg (by omega)]
      · left; rw [if_neg h]

theorem coeff_tail (w : WittVector p B) (N k : ℕ) :
    ((⇑(verschiebung : WittVector p B →+ WittVector p B))^[N] (w.shift N)).coeff k = if N ≤ k then w.coeff k else 0 := by
  split_ifs with h
  · obtain ⟨d, rfl⟩ : ∃ d, k = d + N := ⟨k - N, by omega⟩
    rw [iterate_verschiebung_coeff, shift_coeff, add_comm]
  · exact iterate_verschiebung_coeff_eq_zero _ (by omega)

theorem expansion (w : WittVector p B) (N : ℕ) :
    w = (∑ n ∈ Finset.range N, (⇑(verschiebung : WittVector p B →+ WittVector p B))^[n] (teichmuller p (w.coeff n))) + (⇑(verschiebung : WittVector p B →+ WittVector p B))^[N] (w.shift N) := by
  ext k
  rw [coeff_add_of_disjoint, coeff_partial, coeff_tail]
  · by_cases h : k < N
    · rw [if_pos h, if_neg (by omega), add_zero]
    · rw [if_neg h, if_pos (by omega), zero_add]
  · intro n
    rw [coeff_partial, coeff_tail]
    by_cases h : n < N
    · right; rw [if_neg (by omega)]
    · left; rw [if_neg h]

end WTESol

theorem solution
    (p : ℕ) [Fact p.Prime] {B : Type} [CommRing B] (w : WittVector p B) (N : ℕ) :
    ∃ w' : WittVector p B,
      w = (∑ n ∈ Finset.range N, (⇑(WittVector.verschiebung : WittVector p B →+ WittVector p B))^[n]
            (WittVector.teichmuller p (w.coeff n))) +
          (⇑(WittVector.verschiebung : WittVector p B →+ WittVector p B))^[N] w' :=
  ⟨w.shift N, WTESol.expansion w N⟩

end S_WittVector_exists_eq_sum_iterate_verschiebung_teichmuller_add
end P2MW

-- merged from Theorems/Thm_WittVector_exists_eq_sum_iterate_verschiebung_teichmuller_add.lean
section
set_option autoImplicit false

theorem WittVector.exists_eq_sum_iterate_verschiebung_teichmuller_add
    (p : ℕ) [Fact p.Prime] {B : Type} [CommRing B] (w : WittVector p B) (N : ℕ) :
    ∃ w' : WittVector p B,
      w = (∑ n ∈ Finset.range N, (⇑(WittVector.verschiebung : WittVector p B →+ WittVector p B))^[n]
            (WittVector.teichmuller p (w.coeff n))) +
          (⇑(WittVector.verschiebung : WittVector p B →+ WittVector p B))^[N] w' := by p2m_exact_reverting @_root_.P2MW.S_WittVector_exists_eq_sum_iterate_verschiebung_teichmuller_add.solution

end
