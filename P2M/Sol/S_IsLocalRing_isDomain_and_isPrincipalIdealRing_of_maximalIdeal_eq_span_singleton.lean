import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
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
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.SumTwoSquares
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.Tactic.ENatToNat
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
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
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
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
import Mathlib.NumberTheory.Zsqrtd.QuadraticReciprocity
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IsLocalRing_isDomain_and_isPrincipalIdealRing_of_maximalIdeal_eq_span_singleton
set_option autoImplicit false
set_option maxHeartbeats 1600000

namespace HartogsAbs

open IsLocalRing

variable {R : Type*} [CommRing R] [IsNoetherianRing R] [IsLocalRing R]

theorem isDomain_of_maximalIdeal_eq_span_of_forall_pow_ne_zero (τ : R)
    (hmax : maximalIdeal R = Ideal.span {τ}) (hτ : ∀ n : ℕ, τ ^ n ≠ 0) : IsDomain R := by
  classical
  have key : ∀ x : R, x ≠ 0 → ∃ (n : ℕ) (u : Rˣ), x = τ ^ n * u := by
    intro x hx
    have hinf : (⨅ n : ℕ, (maximalIdeal R) ^ n) = ⊥ :=
      Ideal.iInf_pow_eq_bot_of_isLocalRing _ (maximalIdeal.isMaximal R).ne_top
    have hex : ∃ n : ℕ, x ∉ (maximalIdeal R) ^ n := by
      by_contra h
      push Not at h
      have : x ∈ (⨅ n : ℕ, (maximalIdeal R) ^ n) := Ideal.mem_iInf.mpr h
      rw [hinf, Ideal.mem_bot] at this
      exact hx this
    let n := Nat.find hex
    have hn : x ∉ (maximalIdeal R) ^ n := Nat.find_spec hex
    have hn0 : n ≠ 0 := by
      intro h0
      apply hn
      rw [show (n : ℕ) = 0 from h0, pow_zero, Ideal.one_eq_top]
      exact Submodule.mem_top
    obtain ⟨m, hm⟩ := Nat.exists_eq_succ_of_ne_zero hn0
    have hxm : x ∈ (maximalIdeal R) ^ m := by
      have := Nat.find_min hex (show m < n by omega)
      simpa using this
    rw [hmax, Ideal.span_singleton_pow, Ideal.mem_span_singleton] at hxm
    obtain ⟨u, rfl⟩ := hxm
    have hu : IsUnit u := by
      by_contra hu
      have hu' : u ∈ maximalIdeal R := (mem_maximalIdeal u).mpr hu
      rw [hmax, Ideal.mem_span_singleton] at hu'
      obtain ⟨v, rfl⟩ := hu'
      apply hn
      rw [hm, hmax, Ideal.span_singleton_pow, Ideal.mem_span_singleton]
      exact ⟨v, by rw [pow_succ]; ring⟩
    exact ⟨m, hu.unit, by simp⟩
  haveI : NoZeroDivisors R := ⟨by
    intro a b hab
    by_contra h
    push Not at h
    obtain ⟨n, u, rfl⟩ := key a h.1
    obtain ⟨m, v, rfl⟩ := key b h.2
    apply hτ (n + m)
    have e : τ ^ n * ↑u * (τ ^ m * ↑v) = τ ^ (n + m) * ↑(u * v) := by rw [pow_add, Units.val_mul]; ring
    rw [e] at hab
    exact (Units.mul_left_eq_zero (u * v)).mp hab⟩
  exact NoZeroDivisors.to_isDomain R

theorem isPrincipalIdealRing_of_maximalIdeal_eq_span_of_forall_pow_ne_zero (τ : R)
    (hmax : maximalIdeal R = Ideal.span {τ}) (hτ : ∀ n : ℕ, τ ^ n ≠ 0) : IsPrincipalIdealRing R := by
  haveI := isDomain_of_maximalIdeal_eq_span_of_forall_pow_ne_zero τ hmax hτ
  have htfae := tfae_of_isNoetherianRing_of_isLocalRing_of_isDomain R
  exact (htfae.out 0 4).mpr (show (IsLocalRing.maximalIdeal R).IsPrincipal from ⟨⟨τ, hmax⟩⟩)

end HartogsAbs

theorem solution
    {R : Type*} [CommRing R] [IsNoetherianRing R] [IsLocalRing R] (τ : R)
    (hmax : IsLocalRing.maximalIdeal R = Ideal.span {τ}) (hτ : ∀ n : ℕ, τ ^ n ≠ 0) :
    IsDomain R ∧ IsPrincipalIdealRing R :=
  ⟨HartogsAbs.isDomain_of_maximalIdeal_eq_span_of_forall_pow_ne_zero τ hmax hτ,
   HartogsAbs.isPrincipalIdealRing_of_maximalIdeal_eq_span_of_forall_pow_ne_zero τ hmax hτ⟩

end S_IsLocalRing_isDomain_and_isPrincipalIdealRing_of_maximalIdeal_eq_span_singleton
end P2MW

-- merged from Theorems/Thm_IsLocalRing_isDomain_and_isPrincipalIdealRing_of_maximalIdeal_eq_span_singleton.lean
section
theorem IsLocalRing.isDomain_and_isPrincipalIdealRing_of_maximalIdeal_eq_span_singleton
    {R : Type*} [CommRing R] [IsNoetherianRing R] [IsLocalRing R] (τ : R)
    (hmax : IsLocalRing.maximalIdeal R = Ideal.span {τ}) (hτ : ∀ n : ℕ, τ ^ n ≠ 0) :
    IsDomain R ∧ IsPrincipalIdealRing R := by p2m_exact_reverting @_root_.P2MW.S_IsLocalRing_isDomain_and_isPrincipalIdealRing_of_maximalIdeal_eq_span_singleton.solution

end
