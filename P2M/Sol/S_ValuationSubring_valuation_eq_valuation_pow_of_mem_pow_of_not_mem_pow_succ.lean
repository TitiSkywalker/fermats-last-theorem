import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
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
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.Cyclotomic.Ideal
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.Category.Semilat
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.CategoryTheory.Abelian.NonPreadditive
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
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.Cyclotomic.Basic
import Mathlib.NumberTheory.NumberField.Ideal.KummerDedekind
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.Order.UpperLower.Relative
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Polynomial.Cyclotomic.Factorization
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RootsOfUnity.CyclotomicUnits
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_ValuationSubring_valuation_eq_valuation_pow_of_mem_pow_of_not_mem_pow_succ

set_option autoImplicit false

open NumberField

namespace IIB_node13

p2m_open "Ideal NumberField.Ideal UniqueFactorizationMonoid"

theorem main
    (P : ValuationSubring (AlgebraicClosure ℚ))
    (M : Type) [Field M] [NumberField M] [Algebra M (AlgebraicClosure ℚ)]
    (Q : Ideal (𝓞 M)) [Q.IsMaximal]
    (hQle : ∀ x : 𝓞 M, P.valuation (algebraMap M (AlgebraicClosure ℚ) x) ≤ 1)
    (hQlt : ∀ x : 𝓞 M, x ∈ Q ↔ P.valuation (algebraMap M (AlgebraicClosure ℚ) x) < 1)
    (π : 𝓞 M) (hπ : π ∈ Q) (hπ2 : π ∉ Q ^ 2) :
    ∀ (n : ℕ) (x : 𝓞 M), x ∈ Q ^ n → x ∉ Q ^ (n + 1) →
      P.valuation (algebraMap M (AlgebraicClosure ℚ) x) =
        P.valuation (algebraMap M (AlgebraicClosure ℚ) π) ^ n := by

  set v : 𝓞 M → P.ValueGroup := fun a => P.valuation (algebraMap M (AlgebraicClosure ℚ) a) with hv
  have hvmul : ∀ a b : 𝓞 M, v (a * b) = v a * v b := by
    intro a b
    simp only [hv, RingOfIntegers.coe_eq_algebraMap, map_mul]
  have hv1 : ∀ a : 𝓞 M, a ∉ Q → v a = 1 := by
    intro a ha
    exact le_antisymm (hQle a) (not_lt.mp (mt (hQlt a).mpr ha))

  have hQ0 : Q ≠ ⊥ := Ring.ne_bot_of_isMaximal_of_not_isField ‹_› (RingOfIntegers.not_isField M)
  have hQ0' : Q ≠ 0 := hQ0
  have hπ0 : (Ideal.span {π} : Ideal (𝓞 M)) ≠ ⊥ := by
    rw [Ne, Ideal.span_singleton_eq_bot]
    rintro rfl
    exact hπ2 (Submodule.zero_mem _)
  obtain ⟨J, hQJ, hfac⟩ := eq_prime_pow_mul_coprime hπ0 Q
  have hcount : Multiset.count Q (normalizedFactors (Ideal.span {π})) = 1 :=
    Ideal.count_normalizedFactors_eq
      (by rw [pow_one, Ideal.span_singleton_le_iff_mem]; exact hπ)
      (by rw [Ideal.span_singleton_le_iff_mem]; exact hπ2)
  rw [hcount, pow_one] at hfac

  have hJQ : ¬ J ≤ Q := fun h => by
    have hQJ' : Q ⊔ J = Q := sup_eq_left.mpr h
    rw [hQJ'] at hQJ
    exact (IsMaximal.ne_top ‹_›) hQJ
  obtain ⟨s, hsJ, hsQ⟩ := (SetLike.not_le_iff_exists.mp hJQ)
  have hcop : IsCoprime Q J := Ideal.isCoprime_iff_sup_eq.mpr hQJ
  intro n
  induction n with
  | zero =>
    intro x _ hx'
    rw [zero_add, pow_one] at hx'
    rw [pow_zero]
    exact hv1 x hx'
  | succ n ih =>
    intro x hx hx'

    have hxs : x * s ∈ Q * J := Ideal.mul_mem_mul (Ideal.pow_le_self n.succ_ne_zero hx) hsJ
    rw [← hfac] at hxs
    obtain ⟨z, hz⟩ := Ideal.mem_span_singleton'.mp hxs
    have hzπ : z * π ∈ Q ^ (n + 1) := by
      rw [hz]
      exact Ideal.mul_mem_right s _ hx
    have hzn : z ∈ Q ^ n := by
      have h1 : Q ^ (n + 1) ∣ Ideal.span {z} * Ideal.span {π} := by
        rw [Ideal.span_singleton_mul_span_singleton, Ideal.dvd_span_singleton]
        exact hzπ
      rw [hfac, pow_succ', mul_left_comm, mul_dvd_mul_iff_left hQ0'] at h1
      exact (Ideal.dvd_span_singleton).mp ((hcop.pow_left).dvd_of_dvd_mul_right h1)
    have hzn' : z ∉ Q ^ (n + 1) := by
      intro hz'
      have hxs2 : x * s ∈ Q ^ (n + 1 + 1) := by
        rw [← hz, pow_succ]
        exact Ideal.mul_mem_mul hz' hπ
      rcases Ideal.IsPrime.mem_pow_mul Q hxs2 with h | h
      · exact hx' h
      · exact hsQ h
    have hvz : v z = v π ^ n := ih z hzn hzn'
    have key : v x * v s = v z * v π := by
      rw [← hvmul, ← hvmul, hz]
    rw [hv1 s hsQ, mul_one, hvz, ← pow_succ] at key
    exact key

end IIB_node13

theorem solution
    (P : ValuationSubring (AlgebraicClosure ℚ))
    (M : Type) [Field M] [NumberField M] [Algebra M (AlgebraicClosure ℚ)]
    (Q : Ideal (𝓞 M)) [Q.IsMaximal]
    (hQle : ∀ x : 𝓞 M, P.valuation (algebraMap M (AlgebraicClosure ℚ) x) ≤ 1)
    (hQlt : ∀ x : 𝓞 M, x ∈ Q ↔ P.valuation (algebraMap M (AlgebraicClosure ℚ) x) < 1)
    (π : 𝓞 M) (hπ : π ∈ Q) (hπ2 : π ∉ Q ^ 2)
    (n : ℕ) (x : 𝓞 M) (hx : x ∈ Q ^ n) (hx' : x ∉ Q ^ (n + 1)) :
    P.valuation (algebraMap M (AlgebraicClosure ℚ) x) = P.valuation (algebraMap M (AlgebraicClosure ℚ) π) ^ n :=
  IIB_node13.main P M Q hQle hQlt π hπ hπ2 n x hx hx'

end S_ValuationSubring_valuation_eq_valuation_pow_of_mem_pow_of_not_mem_pow_succ
end P2MW

-- merged from Theorems/Thm_ValuationSubring_valuation_eq_valuation_pow_of_mem_pow_of_not_mem_pow_succ.lean
section
set_option autoImplicit false

open NumberField

theorem ValuationSubring.valuation_eq_valuation_pow_of_mem_pow_of_not_mem_pow_succ
    (P : ValuationSubring (AlgebraicClosure ℚ))
    (M : Type) [Field M] [NumberField M] [Algebra M (AlgebraicClosure ℚ)]
    (Q : Ideal (𝓞 M)) [Q.IsMaximal]
    (hQle : ∀ x : 𝓞 M, P.valuation (algebraMap M (AlgebraicClosure ℚ) x) ≤ 1)
    (hQlt : ∀ x : 𝓞 M, x ∈ Q ↔ P.valuation (algebraMap M (AlgebraicClosure ℚ) x) < 1)
    (π : 𝓞 M) (hπ : π ∈ Q) (hπ2 : π ∉ Q ^ 2)
    (n : ℕ) (x : 𝓞 M) (hx : x ∈ Q ^ n) (hx' : x ∉ Q ^ (n + 1)) :
    P.valuation (algebraMap M (AlgebraicClosure ℚ) x) = P.valuation (algebraMap M (AlgebraicClosure ℚ) π) ^ n := by p2m_exact_reverting @_root_.P2MW.S_ValuationSubring_valuation_eq_valuation_pow_of_mem_pow_of_not_mem_pow_succ.solution

end
