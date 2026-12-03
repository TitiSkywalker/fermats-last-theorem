import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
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
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.Lemmas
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
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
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
import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Nat.PSub
import Mathlib.Data.Nat.Size
import Mathlib.Data.Num.Bitwise
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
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

namespace P2MW.S_exists_sub_one_mem_span_and_mul_sub_one_eq_zero_of_pow_eq_one_of_sub_one_mem_span_pow
set_option autoImplicit false

theorem solution
    (p : ℕ) (hp : p.Prime) (q : ℕ) (hq : q ≠ 0)
    (T : Type*) [CommRing T] (htf : ∀ x : T, (p : T) * x = 0 → x = 0)
    (u : T) (hu : u ^ q = 1)
    (hN : u - 1 ∈ Ideal.span {((p : T) ^ (padicValNat p q + 1))}) :
    ∃ a : T, a - 1 ∈ Ideal.span {(p : T)} ∧ a * (u - 1) = 0 := by
  haveI : Fact p.Prime := ⟨hp⟩
  set k := padicValNat p q with hk
  set P : T := (p : T) ^ (k + 1) with hP

  obtain ⟨m, hqm⟩ : p ^ k ∣ q := pow_padicValNat_dvd
  have hpm : ¬ p ∣ m := by
    intro hdiv
    have : p ^ (k + 1) ∣ q := by
      rw [hqm, pow_succ]; exact Nat.mul_dvd_mul_left _ hdiv
    exact pow_succ_padicValNat_not_dvd hq this
  have hqT : (q : T) = (p : T) ^ k * (m : T) := by
    have : (q : T) = ((p ^ k * m : ℕ) : T) := by rw [hqm]
    rw [this]; push_cast; ring

  obtain ⟨t, ht⟩ := Ideal.mem_span_singleton'.mp hN
  have hu1 : u = 1 + t * P := by rw [hP, ht]; ring

  have hz : ∀ i : ℕ, ∃ z : T, u ^ i = 1 + P * z := by
    intro i
    induction i with
    | zero => exact ⟨0, by simp⟩
    | succ n ih =>
      obtain ⟨z, hz⟩ := ih
      exact ⟨z + t + P * z * t, by rw [pow_succ, hz, hu1]; ring⟩
  choose z hz using hz

  have hy : (∑ i ∈ Finset.range q, u ^ i) = (q : T) + P * ∑ i ∈ Finset.range q, z i := by
    calc (∑ i ∈ Finset.range q, u ^ i) = ∑ i ∈ Finset.range q, (1 + P * z i) :=
          Finset.sum_congr rfl (fun i _ => hz i)
      _ = (q : T) + P * ∑ i ∈ Finset.range q, z i := by
          rw [Finset.sum_add_distrib, Finset.sum_const, Finset.card_range, Finset.mul_sum]
          simp
  set y := ∑ i ∈ Finset.range q, z i with hydef

  have hgeom : (∑ i ∈ Finset.range q, u ^ i) * (u - 1) = 0 := by
    rw [geom_sum_mul, hu, sub_self]

  have hmain : t * ((m : T) + (p : T) * y) = 0 := by
    have e1 : (∑ i ∈ Finset.range q, u ^ i) * (u - 1)
        = (p : T) ^ (2 * k + 1) * (t * ((m : T) + (p : T) * y)) := by
      rw [hy, ← ht, hqT, hP]; ring
    have h1 : (p : T) ^ (2 * k + 1) * (t * ((m : T) + (p : T) * y)) = 0 := by rw [← e1, hgeom]
    have hcancel : ∀ n : ℕ, ∀ x : T, (p : T) ^ n * x = 0 → x = 0 := by
      intro n
      induction n with
      | zero => intro x hx; simpa using hx
      | succ n ih =>
        intro x hx
        apply ih
        apply htf
        rw [← mul_assoc, ← pow_succ']
        exact hx
    exact hcancel _ _ h1

  have hcop : Nat.Coprime m p := Nat.coprime_comm.mp ((Nat.Prime.coprime_iff_not_dvd hp).mpr hpm)
  obtain ⟨m', hm'⟩ : ∃ m' : ℤ, (m : ℤ) * m' ≡ 1 [ZMOD p] := Int.mod_coprime hcop
  obtain ⟨r, hr⟩ := Int.modEq_iff_dvd.mp hm'.symm
  have hrT : (m : T) * (m' : T) - 1 = (p : T) * (r : T) := by
    have h := congrArg (fun z : ℤ => (z : T)) hr
    push_cast at h
    linear_combination h
  refine ⟨(m' : T) * ((m : T) + (p : T) * y), ?_, ?_⟩
  · rw [Ideal.mem_span_singleton']
    exact ⟨(r : T) + (m' : T) * y, by linear_combination (-1 : T) * hrT⟩
  · rw [← ht]
    linear_combination ((m' : T) * P) * hmain

end S_exists_sub_one_mem_span_and_mul_sub_one_eq_zero_of_pow_eq_one_of_sub_one_mem_span_pow
end P2MW

-- merged from Theorems/Thm_exists_sub_one_mem_span_and_mul_sub_one_eq_zero_of_pow_eq_one_of_sub_one_mem_span_pow.lean
section
theorem exists_sub_one_mem_span_and_mul_sub_one_eq_zero_of_pow_eq_one_of_sub_one_mem_span_pow
    (p : ℕ) (hp : p.Prime) (q : ℕ) (hq : q ≠ 0)
    (T : Type*) [CommRing T] (htf : ∀ x : T, (p : T) * x = 0 → x = 0)
    (u : T) (hu : u ^ q = 1)
    (hN : u - 1 ∈ Ideal.span {((p : T) ^ (padicValNat p q + 1))}) :
    ∃ a : T, a - 1 ∈ Ideal.span {(p : T)} ∧ a * (u - 1) = 0 := by p2m_exact_reverting @_root_.P2MW.S_exists_sub_one_mem_span_and_mul_sub_one_eq_zero_of_pow_eq_one_of_sub_one_mem_span_pow.solution

end
