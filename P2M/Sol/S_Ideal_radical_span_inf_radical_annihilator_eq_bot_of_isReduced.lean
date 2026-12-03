import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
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
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.SuccPred.Tree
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Filtered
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
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.ContinuousMap.Polynomial
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Ideal_radical_span_inf_radical_annihilator_eq_bot_of_isReduced

set_option autoImplicit false

namespace Ws23MilnorSplit

variable {S : Type*} [CommRing S]

theorem eq_zero_of_pow_eq_mul_of_pow_mul_eq_zero [IsReduced S] {a x t : S} {n m : ℕ}
    (hn : x ^ n = a * t) (hm : x ^ m * a = 0) : x = 0 := by
  apply IsNilpotent.eq_zero
  refine ⟨m + n, ?_⟩
  rw [pow_add, hn, ← mul_assoc, hm, zero_mul]

theorem mul_eq_zero_of_pow_mul_mul_eq_zero [IsReduced S] {a s : S} {m : ℕ}
    (hm : (a * s) ^ m * a = 0) : a * s = 0 := by
  apply IsNilpotent.eq_zero
  refine ⟨m + 1, ?_⟩
  rw [pow_succ, ← mul_assoc, hm, zero_mul]

theorem mem_annihilator_span_singleton_iff (a r : S) :
    r ∈ (Ideal.span {a} : Submodule S S).annihilator ↔ r * a = 0 := by
  rw [Submodule.mem_annihilator_span_singleton, smul_eq_mul]

theorem radical_span_inf_radical_annihilator_eq_bot [IsReduced S] (a : S) :
    (Ideal.span {a}).radical ⊓ ((Ideal.span {a} : Submodule S S).annihilator).radical = ⊥ ∧
    ∀ s : S, a * s ∈ ((Ideal.span {a} : Submodule S S).annihilator).radical →
      s ∈ ((Ideal.span {a} : Submodule S S).annihilator).radical := by
  constructor
  · rw [eq_bot_iff]
    rintro x ⟨hx1, hx2⟩
    rw [Ideal.mem_bot]
    obtain ⟨n, hn⟩ := (Ideal.mem_radical_iff).mp hx1
    obtain ⟨m, hm⟩ := (Ideal.mem_radical_iff).mp hx2
    obtain ⟨t, ht⟩ := Ideal.mem_span_singleton'.mp hn
    rw [mem_annihilator_span_singleton_iff] at hm
    exact eq_zero_of_pow_eq_mul_of_pow_mul_eq_zero (n := n) (m := m) (by rw [← ht, mul_comm]) hm
  · intro s hs
    obtain ⟨m, hm⟩ := (Ideal.mem_radical_iff).mp hs
    rw [mem_annihilator_span_singleton_iff] at hm
    have h0 : a * s = 0 := mul_eq_zero_of_pow_mul_mul_eq_zero hm
    exact Ideal.le_radical (by rw [mem_annihilator_span_singleton_iff, mul_comm]; exact h0)

end Ws23MilnorSplit

theorem solution
    {S : Type} [CommRing S] [IsReduced S] (a : S) :
    (Ideal.span {a}).radical ⊓ ((Ideal.span {a}).annihilator).radical = ⊥ ∧
      ∀ s : S, a * s ∈ ((Ideal.span {a}).annihilator).radical →
        s ∈ ((Ideal.span {a}).annihilator).radical :=
  Ws23MilnorSplit.radical_span_inf_radical_annihilator_eq_bot a

end S_Ideal_radical_span_inf_radical_annihilator_eq_bot_of_isReduced
end P2MW

-- merged from Theorems/Thm_Ideal_radical_span_inf_radical_annihilator_eq_bot_of_isReduced.lean
section
set_option autoImplicit false

theorem Ideal.radical_span_inf_radical_annihilator_eq_bot_of_isReduced
    {S : Type} [CommRing S] [IsReduced S] (a : S) :
    (Ideal.span {a}).radical ⊓ ((Ideal.span {a}).annihilator).radical = ⊥ ∧
      ∀ s : S, a * s ∈ ((Ideal.span {a}).annihilator).radical →
        s ∈ ((Ideal.span {a}).annihilator).radical := by p2m_exact_reverting @_root_.P2MW.S_Ideal_radical_span_inf_radical_annihilator_eq_bot_of_isReduced.solution

end
