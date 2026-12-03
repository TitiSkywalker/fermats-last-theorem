import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.NthRootLemmas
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
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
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
import Mathlib.NumberTheory.SumTwoSquares
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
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
import Mathlib.NumberTheory.Zsqrtd.QuadraticReciprocity
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.ContinuousMap.Polynomial
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IsDiscreteValuationRing_of_isAdicComplete_span_singleton_of_isMaximal

set_option autoImplicit false

theorem solution
    (R : Type) [CommRing R] [IsDomain R] (ϖ : R) (hϖ : ϖ ≠ 0)
    (hc : IsAdicComplete (Ideal.span {ϖ}) R) (hm : (Ideal.span {ϖ}).IsMaximal) :
    IsDiscreteValuationRing R := by
  classical
  haveI := hc
  set I : Ideal R := Ideal.span {ϖ} with hI

  have hunit : ∀ u : R, u ∉ I → IsUnit u := by
    intro u hu
    obtain ⟨y, i, hi, hyi⟩ := hm.exists_inv hu
    have hjac : i ∈ (⊥ : Ideal R).jacobson := IsAdicComplete.le_jacobson_bot I hi
    have h1 : IsUnit (i * (-1) + 1) := (Ideal.mem_jacobson_bot.1 hjac) (-1)
    have h2 : y * u = i * (-1) + 1 := by linear_combination hyi
    exact isUnit_of_mul_isUnit_right (h2 ▸ h1 : IsUnit (y * u))

  have hϖI : ϖ ∈ I := Ideal.mem_span_singleton_self ϖ
  have hirr : Irreducible ϖ := by
    refine ⟨fun h => hm.ne_top (Ideal.eq_top_of_isUnit_mem _ hϖI h), fun a b hab => ?_⟩
    have hprime := hm.isPrime
    have : a * b ∈ I := hab ▸ hϖI
    rcases hprime.mem_or_mem this with ha | hb
    ·
      obtain ⟨c, hc'⟩ := Ideal.mem_span_singleton'.1 ha
      right
      have : ϖ * (c * b) = ϖ * 1 := by rw [mul_one, ← mul_assoc, mul_comm ϖ c, hc']; exact hab.symm
      have hcb : c * b = 1 := mul_left_cancel₀ hϖ this
      exact ⟨⟨b, c, by rw [mul_comm] at hcb; exact hcb, hcb⟩, rfl⟩
    · obtain ⟨c, hc'⟩ := Ideal.mem_span_singleton'.1 hb
      left
      have : ϖ * (a * c) = ϖ * 1 := by
        rw [mul_one, mul_comm a c, ← mul_assoc, mul_comm ϖ c, hc', mul_comm]; exact hab.symm
      have hac : a * c = 1 := mul_left_cancel₀ hϖ this
      exact ⟨⟨a, c, hac, by rw [mul_comm] at hac; exact hac⟩, rfl⟩

  refine IsDiscreteValuationRing.ofHasUnitMulPowIrreducibleFactorization ⟨ϖ, hirr, ?_⟩
  intro x hx

  have hnot : ∃ n : ℕ, x ∉ Ideal.span {ϖ ^ n} := by
    by_contra hall
    push_neg at hall
    apply hx
    apply IsHausdorff.haus hc.toIsHausdorff x
    intro n
    rw [SModEq.zero, smul_eq_mul, Ideal.mul_top, hI, Ideal.span_singleton_pow]
    exact hall n
  let m := Nat.find hnot
  have hm_spec : x ∉ Ideal.span {ϖ ^ m} := Nat.find_spec hnot
  have hm0 : m ≠ 0 := by
    intro h0
    apply hm_spec
    rw [h0, pow_zero, Ideal.span_singleton_one]; trivial
  obtain ⟨n, hn⟩ : ∃ n, m = n + 1 := ⟨m - 1, by omega⟩
  have hxn : x ∈ Ideal.span {ϖ ^ n} := by
    have := Nat.find_min hnot (show n < m by omega)
    simpa using this
  obtain ⟨u, hu⟩ := Ideal.mem_span_singleton'.1 hxn
  have huI : u ∉ I := by
    intro huI
    obtain ⟨c, hc'⟩ := Ideal.mem_span_singleton'.1 huI
    apply hm_spec
    rw [hn, Ideal.mem_span_singleton']
    exact ⟨c, by rw [pow_succ, ← mul_assoc, ← hu, ← hc']; ring⟩
  obtain ⟨v, hv⟩ := hunit u huI
  exact ⟨n, ⟨v, by rw [hv, mul_comm, hu]⟩⟩

end S_IsDiscreteValuationRing_of_isAdicComplete_span_singleton_of_isMaximal
end P2MW

-- merged from Theorems/Thm_IsDiscreteValuationRing_of_isAdicComplete_span_singleton_of_isMaximal.lean
section
set_option autoImplicit false

theorem IsDiscreteValuationRing.of_isAdicComplete_span_singleton_of_isMaximal
    (R : Type) [CommRing R] [IsDomain R] (ϖ : R) (hϖ : ϖ ≠ 0)
    (hc : IsAdicComplete (Ideal.span {ϖ}) R) (hm : (Ideal.span {ϖ}).IsMaximal) :
    IsDiscreteValuationRing R := by p2m_exact_reverting @_root_.P2MW.S_IsDiscreteValuationRing_of_isAdicComplete_span_singleton_of_isMaximal.solution

end
