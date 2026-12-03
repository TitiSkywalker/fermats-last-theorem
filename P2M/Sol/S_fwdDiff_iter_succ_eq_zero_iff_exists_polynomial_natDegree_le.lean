import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Group.ForwardDiff
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.RegularizedHypergeometric
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ENatToNat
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.Gamma.Digamma
import Mathlib.Analysis.SpecialFunctions.OrdinaryHypergeometric
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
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
import Mathlib.RepresentationTheory.Continuous.Basic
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
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_fwdDiff_iter_succ_eq_zero_iff_exists_polynomial_natDegree_le

set_option autoImplicit false

open Polynomial Finset

namespace P2mNewton

variable {R : Type*} [Field R]

noncomputable def binom (k : ℕ) : R[X] := C ((k.factorial : R)⁻¹) * descPochhammer R k

theorem binom_eval_natCast [CharZero R] (k n : ℕ) :
    (binom k : R[X]).eval (n : R) = (n.choose k : R) := by
  unfold binom
  rw [eval_mul, eval_C, descPochhammer_eval_eq_descFactorial R n k,
    Nat.descFactorial_eq_factorial_mul_choose, Nat.cast_mul, ← mul_assoc,
    inv_mul_cancel₀ (by exact_mod_cast Nat.factorial_ne_zero k), one_mul]

theorem natDegree_binom_le (k : ℕ) : (binom k : R[X]).natDegree ≤ k := by
  unfold binom
  refine (natDegree_C_mul_le _ _).trans ?_
  rw [descPochhammer_natDegree]

noncomputable def newton (f : ℤ → R) (d : ℕ) (y : ℤ) : R[X] :=
  ∑ k ∈ range (d + 1), C ((fwdDiff (1 : ℤ))^[k] f y) * (binom k).comp (X - C (y : R))

theorem natDegree_newton_le (f : ℤ → R) (d : ℕ) (y : ℤ) : (newton f d y).natDegree ≤ d := by
  unfold newton
  refine natDegree_sum_le_of_forall_le _ _ fun k hk => ?_
  refine (natDegree_C_mul_le _ _).trans ?_
  refine natDegree_comp_le.trans ?_
  rw [natDegree_X_sub_C, mul_one]
  exact (natDegree_binom_le k).trans (Nat.lt_succ_iff.mp (mem_range.mp hk))

theorem newton_eval [CharZero R] (f : ℤ → R) (d : ℕ) (y : ℤ) (n : ℕ) :
    (newton f d y).eval ((y + n : ℤ) : R) =
      ∑ k ∈ range (d + 1), (n.choose k : R) * (fwdDiff (1 : ℤ))^[k] f y := by
  unfold newton
  rw [eval_finsetSum]
  refine sum_congr rfl fun k _ => ?_
  rw [eval_mul, eval_C, eval_comp, eval_sub, eval_X, eval_C, Int.cast_add, Int.cast_natCast,
    add_sub_cancel_left, binom_eval_natCast, mul_comm]

theorem iter_zero (i : ℕ) : (fwdDiff (1 : ℤ))^[i] (0 : ℤ → R) = 0 := by
  induction i with
  | zero => rfl
  | succ i ih =>
    rw [Function.iterate_succ_apply]
    have : fwdDiff (1 : ℤ) (0 : ℤ → R) = 0 := by
      funext n
      simp [fwdDiff]
    rw [this, ih]

theorem iter_eq_zero_of_le {f : ℤ → R} {d : ℕ} (h : ∀ n, (fwdDiff (1 : ℤ))^[d + 1] f n = 0)
    {j : ℕ} (hj : d + 1 ≤ j) (n : ℤ) : (fwdDiff (1 : ℤ))^[j] f n = 0 := by
  obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le hj
  rw [add_comm, Function.iterate_add_apply]
  have hz : (fwdDiff (1 : ℤ))^[d + 1] f = 0 := funext h
  rw [hz, iter_zero]
  rfl

theorem eq_newton_eval [CharZero R] {f : ℤ → R} {d : ℕ}
    (h : ∀ n, (fwdDiff (1 : ℤ))^[d + 1] f n = 0) (y : ℤ) (n : ℕ) :
    f (y + n) = (newton f d y).eval ((y + n : ℤ) : R) := by

  have hsub1 : range (n + 1) ⊆ range (n + 1 + d) := range_subset_range.mpr (Nat.le_add_right _ _)
  have hsub2 : range (d + 1) ⊆ range (n + 1 + d) := range_subset_range.mpr (by omega)
  have hL : f (y + n) = ∑ k ∈ range (n + 1 + d), (n.choose k : R) * (fwdDiff (1 : ℤ))^[k] f y := by
    have key := shift_eq_sum_fwdDiff_iter (1 : ℤ) f n y
    rw [nsmul_eq_mul, mul_one] at key
    rw [key]
    simp_rw [nsmul_eq_mul]
    refine sum_subset hsub1 fun k _ hk => ?_
    have hnk : n < k := by
      rw [mem_range] at hk
      omega
    rw [Nat.choose_eq_zero_of_lt hnk, Nat.cast_zero, zero_mul]
  have hR : (newton f d y).eval ((y + n : ℤ) : R) =
      ∑ k ∈ range (n + 1 + d), (n.choose k : R) * (fwdDiff (1 : ℤ))^[k] f y := by
    rw [newton_eval]
    refine sum_subset hsub2 fun k _ hk => ?_
    have hdk : d + 1 ≤ k := by
      rw [mem_range] at hk
      omega
    rw [iter_eq_zero_of_le h hdk, mul_zero]
  rw [hL, hR]

theorem newton_eq_newton [CharZero R] {f : ℤ → R} {d : ℕ}
    (h : ∀ n, (fwdDiff (1 : ℤ))^[d + 1] f n = 0) (y y' : ℤ) :
    newton f d y = newton f d y' := by
  wlog hle : y ≤ y' generalizing y y'
  · exact (this y' y (le_of_not_ge hle)).symm
  apply Polynomial.eq_of_infinite_eval_eq
  refine Set.infinite_of_injective_forall_mem (f := fun n : ℕ => ((y' + n : ℤ) : R)) ?_ ?_
  · intro a b hab
    have hab' : (y' + a : ℤ) = y' + b := Int.cast_injective hab
    exact_mod_cast add_left_cancel hab'
  · intro n
    have hm : (y' + n : ℤ) = y + (((y' - y).toNat + n : ℕ) : ℤ) := by
      rw [Nat.cast_add, Int.toNat_of_nonneg (sub_nonneg.mpr hle)]
      ring
    show (newton f d y).eval ((y' + n : ℤ) : R) = (newton f d y').eval ((y' + n : ℤ) : R)
    rw [← eq_newton_eval h y' n, hm, ← eq_newton_eval h y]

theorem exists_polynomial [CharZero R] {f : ℤ → R} {d : ℕ}
    (h : ∀ n, (fwdDiff (1 : ℤ))^[d + 1] f n = 0) :
    ∃ p : R[X], p.natDegree ≤ d ∧ ∀ n : ℤ, f n = p.eval (n : R) := by
  refine ⟨newton f d 0, natDegree_newton_le f d 0, fun n => ?_⟩
  have h1 := eq_newton_eval h n 0
  simp only [Nat.cast_zero, add_zero] at h1
  rw [newton_eq_newton h 0 n]
  exact h1

theorem iter_eq_zero_of_polynomial {f : ℤ → R} {d : ℕ} (p : R[X]) (hp : p.natDegree ≤ d)
    (hf : ∀ n : ℤ, f n = p.eval (n : R)) (n : ℤ) :
    (fwdDiff (1 : ℤ))^[d + 1] f n = 0 := by
  have hP : (fwdDiff (1 : R))^[d + 1] (fun x : R => p.eval x) (n : R) = 0 := by
    rw [Polynomial.fwdDiff_iter_eq_zero_of_degree_lt (Nat.lt_succ_of_le hp)]
    rfl
  rw [fwdDiff_iter_eq_sum_shift] at hP ⊢
  rw [← hP]
  refine sum_congr rfl fun k _ => ?_
  rw [hf]
  congr 1
  simp only [nsmul_eq_mul, mul_one, Int.cast_add, Int.cast_natCast]

theorem main [CharZero R] (f : ℤ → R) (d : ℕ) :
    (∀ n : ℤ, (fwdDiff (1 : ℤ))^[d + 1] f n = 0) ↔
      ∃ p : Polynomial R, p.natDegree ≤ d ∧ ∀ n : ℤ, f n = p.eval (n : R) :=
  ⟨exists_polynomial, fun ⟨p, hp, hf⟩ n => iter_eq_zero_of_polynomial p hp hf n⟩

end P2mNewton

theorem solution
    {R : Type*} [Field R] [CharZero R] (f : ℤ → R) (d : ℕ) :
    (∀ n : ℤ, (fwdDiff (1 : ℤ))^[d + 1] f n = 0) ↔
      ∃ p : Polynomial R, p.natDegree ≤ d ∧ ∀ n : ℤ, f n = p.eval (n : R) :=
  P2mNewton.main f d

end S_fwdDiff_iter_succ_eq_zero_iff_exists_polynomial_natDegree_le
end P2MW

-- merged from Theorems/Thm_fwdDiff_iter_succ_eq_zero_iff_exists_polynomial_natDegree_le.lean
section
set_option autoImplicit false

theorem fwdDiff_iter_succ_eq_zero_iff_exists_polynomial_natDegree_le
    {R : Type*} [Field R] [CharZero R] (f : ℤ → R) (d : ℕ) :
    (∀ n : ℤ, (fwdDiff (1 : ℤ))^[d + 1] f n = 0) ↔
      ∃ p : Polynomial R, p.natDegree ≤ d ∧ ∀ n : ℤ, f n = p.eval (n : R) := by p2m_exact_reverting @_root_.P2MW.S_fwdDiff_iter_succ_eq_zero_iff_exists_polynomial_natDegree_le.solution

end
