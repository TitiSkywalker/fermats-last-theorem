import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.TuringMachine.Computable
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
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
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
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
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
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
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

namespace P2MW.S_Polynomial_eq_of_abv_sub_lt_abv_derivative_eval

set_option autoImplicit false

open Polynomial

namespace P2MRootSep

variable {K : Type*} [Field K] (μ : AbsoluteValue K ℝ)

theorem abv_sum_le (hμ : IsNonarchimedean μ) {ι : Type*} (s : Finset ι) (f : ι → K) {C : ℝ} (hC : 0 ≤ C)
    (h : ∀ i ∈ s, μ (f i) ≤ C) : μ (∑ i ∈ s, f i) ≤ C := by
  classical
  induction s using Finset.induction_on with
  | empty => simpa using hC
  | insert a s ha ih =>
    rw [Finset.sum_insert ha]
    exact (hμ _ _).trans (max_le (h a (Finset.mem_insert_self a s)) (ih fun i hi => h i (Finset.mem_insert_of_mem hi)))

theorem abv_natCast_le_one (hμ : IsNonarchimedean μ) : ∀ n : ℕ, μ (n : K) ≤ 1
  | 0 => by simp
  | n + 1 => by
    rw [Nat.cast_succ]
    exact (hμ _ _).trans (max_le (abv_natCast_le_one hμ n) (by rw [map_one]))

theorem abv_taylor_coeff_le_one (hμ : IsNonarchimedean μ) (g : Polynomial K) (hg : ∀ i, μ (g.coeff i) ≤ 1)
    (a : K) (ha : μ a ≤ 1) (n : ℕ) : μ ((taylor a g).coeff n) ≤ 1 := by
  rw [taylor_coeff, eval_eq_sum_range]
  refine abv_sum_le μ hμ _ _ zero_le_one fun i _ => ?_
  rw [hasseDeriv_coeff, map_mul, map_mul, map_pow]
  exact mul_le_one₀ (mul_le_one₀ (abv_natCast_le_one μ hμ _) (apply_nonneg _ _) (hg _))
    (pow_nonneg (apply_nonneg _ _) _) (pow_le_one₀ (apply_nonneg _ _) ha)

end P2MRootSep

open Polynomial in

theorem solution
    {K : Type*} [Field K] (μ : AbsoluteValue K ℝ) (hμ : IsNonarchimedean μ)
    (g : Polynomial K) (hg : ∀ i, μ (g.coeff i) ≤ 1) {a b : K} (ha : μ a ≤ 1) (hb : μ b ≤ 1)
    (hga : g.eval a = 0) (hgb : g.eval b = 0)
    (hlt : μ (a - b) < μ ((Polynomial.derivative g).eval a)) : a = b := by
  by_contra hab
  set d : K := b - a with hd
  have hd0 : d ≠ 0 := sub_ne_zero.mpr (Ne.symm hab)
  have hdle : μ d ≤ 1 := by
    rw [hd, sub_eq_add_neg]
    exact (hμ _ _).trans (max_le hb (by rw [μ.map_neg]; exact ha))
  have hdd : μ d = μ (a - b) := by rw [hd, ← neg_sub, μ.map_neg]
  have hdlt : μ d < μ ((derivative g).eval a) := by rw [hdd]; exact hlt

  set T := taylor a g with hT
  have hc : ∀ n, μ (T.coeff n) ≤ 1 := P2MRootSep.abv_taylor_coeff_le_one μ hμ g hg a ha
  have hev : T.eval d = 0 := by rw [hT, taylor_eval, hd, sub_add_cancel, hgb]
  have hexp := eval_eq_sum_range' (p := T) (n := T.natDegree + 3) (x := d) (by omega)
  rw [Finset.sum_range_succ', Finset.sum_range_succ'] at hexp
  have h0 : T.coeff 0 = 0 := by rw [hT, taylor_coeff_zero, hga]
  have h1 : T.coeff 1 = (derivative g).eval a := by rw [hT, taylor_coeff_one]
  rw [hev, h0, h1, pow_zero, zero_mul, add_zero, pow_one] at hexp

  set S : K := ∑ i ∈ Finset.range (T.natDegree + 1), T.coeff (i + 1 + 1) * d ^ i with hS
  have hSle : μ S ≤ 1 := by
    refine P2MRootSep.abv_sum_le μ hμ _ _ zero_le_one fun i _ => ?_
    rw [map_mul, map_pow]
    exact mul_le_one₀ (hc _) (pow_nonneg (apply_nonneg _ _) _) (pow_le_one₀ (apply_nonneg _ _) hdle)
  have hsum : ∑ i ∈ Finset.range (T.natDegree + 1), T.coeff (i + 1 + 1) * d ^ (i + 1 + 1) = d ^ 2 * S := by
    rw [hS, Finset.mul_sum]
    exact Finset.sum_congr rfl fun i _ => by ring
  rw [hsum] at hexp

  have hkey : (derivative g).eval a = -(d * S) := by
    have : d * ((derivative g).eval a + d * S) = 0 := by linear_combination -hexp
    rcases mul_eq_zero.mp this with h | h
    · exact absurd h hd0
    · linear_combination h
  have : μ ((derivative g).eval a) ≤ μ d := by
    rw [hkey, μ.map_neg, map_mul]
    exact mul_le_of_le_one_right (apply_nonneg μ d) hSle
  exact absurd hdlt (not_lt.mpr this)

end S_Polynomial_eq_of_abv_sub_lt_abv_derivative_eval
end P2MW

-- merged from Theorems/Thm_Polynomial_eq_of_abv_sub_lt_abv_derivative_eval.lean
section
set_option autoImplicit false

open Polynomial

theorem Polynomial.eq_of_abv_sub_lt_abv_derivative_eval
    {K : Type*} [Field K] (μ : AbsoluteValue K ℝ) (hμ : IsNonarchimedean μ)
    (g : Polynomial K) (hg : ∀ i, μ (g.coeff i) ≤ 1) {a b : K} (ha : μ a ≤ 1) (hb : μ b ≤ 1)
    (hga : g.eval a = 0) (hgb : g.eval b = 0)
    (hlt : μ (a - b) < μ ((Polynomial.derivative g).eval a)) : a = b := by p2m_exact_reverting @_root_.P2MW.S_Polynomial_eq_of_abv_sub_lt_abv_derivative_eval.solution

end
