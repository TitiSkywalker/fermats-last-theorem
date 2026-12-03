import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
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
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.Finsupp.MonomialOrder
import Mathlib.Data.Int.Star
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.Lat
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Finsupp.WellFounded
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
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
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Matrix_SpecialLinearGroup_trace_sq_le_four_of_isOfFinOrder

set_option autoImplicit false

open scoped MatrixGroups

namespace FinordTrace

def a (t : ℤ) : ℕ → ℤ
  | 0 => 2
  | 1 => t
  | (k + 2) => t * a t (k + 1) - a t k

theorem a_zero (t : ℤ) : a t 0 = 2 := rfl
theorem a_one (t : ℤ) : a t 1 = t := rfl
theorem a_add_two (t : ℤ) (k : ℕ) : a t (k + 2) = t * a t (k + 1) - a t k := rfl

theorem abs_a_lt_abs_a_succ {t : ℤ} (ht : 3 ≤ |t|) : ∀ k : ℕ, |a t k| < |a t (k + 1)| := by
  intro k
  induction k with
  | zero =>
    rw [a_zero, a_one]
    have : |(2 : ℤ)| = 2 := by norm_num
    omega
  | succ k ih =>
    rw [show k + 1 + 1 = k + 2 from rfl, a_add_two]
    have h1 : |t * a t (k + 1)| - |a t k| ≤ |t * a t (k + 1) - a t k| := abs_sub_abs_le_abs_sub _ _
    rw [abs_mul] at h1
    have h2 : 3 * |a t (k + 1)| ≤ |t| * |a t (k + 1)| :=
      mul_le_mul_of_nonneg_right ht (abs_nonneg _)
    have h3 : 0 ≤ |a t k| := abs_nonneg _
    omega

theorem two_lt_abs_a {t : ℤ} (ht : 3 ≤ |t|) : ∀ n : ℕ, 1 ≤ n → 2 < |a t n| := by
  intro n hn
  induction n with
  | zero => omega
  | succ n ih =>
    rcases Nat.eq_zero_or_pos n with rfl | hpos
    · rw [zero_add, a_one]; omega
    · have := abs_a_lt_abs_a_succ ht n
      have := ih hpos
      omega

theorem mul_self_eq (A : Matrix (Fin 2) (Fin 2) ℤ) (hdet : A.det = 1) :
    A * A = A.trace • A - 1 := by
  rw [Matrix.det_fin_two] at hdet
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp only [Matrix.mul_apply, Fin.sum_univ_two, Matrix.sub_apply, Matrix.smul_apply, smul_eq_mul,
      Matrix.trace_fin_two, Matrix.one_apply, Fin.zero_eta, Fin.mk_one, Fin.isValue] <;>
    simp <;> nlinarith [hdet]

theorem trace_pow_eq_a (A : Matrix (Fin 2) (Fin 2) ℤ) (hdet : A.det = 1) :
    ∀ k : ℕ, (A ^ k).trace = a A.trace k := by
  have key : ∀ k : ℕ, (A ^ k).trace = a A.trace k ∧ (A ^ (k + 1)).trace = a A.trace (k + 1) := by
    intro k
    induction k with
    | zero =>
      refine ⟨?_, ?_⟩
      · rw [pow_zero, a_zero, Matrix.trace_one, Fintype.card_fin]; rfl
      · rw [zero_add, pow_one, a_one]
    | succ k ih =>
      refine ⟨ih.2, ?_⟩
      rw [show k + 1 + 1 = k + 2 from rfl, a_add_two, ← ih.1, ← ih.2, pow_succ, pow_succ, mul_assoc,
        mul_self_eq A hdet, mul_sub, mul_one, Matrix.mul_smul, Matrix.trace_sub, Matrix.trace_smul,
        smul_eq_mul, ← pow_succ]
  exact fun k => (key k).1

end FinordTrace

theorem solution (γ : SL(2, ℤ)) (h : IsOfFinOrder γ) :
    (γ : Matrix (Fin 2) (Fin 2) ℤ).trace ^ 2 ≤ 4 := by
  obtain ⟨n, hn, hγn⟩ := h.exists_pow_eq_one
  set A : Matrix (Fin 2) (Fin 2) ℤ := (γ : Matrix (Fin 2) (Fin 2) ℤ) with hA
  have hdet : A.det = 1 := γ.det_coe
  have htr : (A ^ n).trace = 2 := by
    have : A ^ n = 1 := by
      rw [hA, ← Matrix.SpecialLinearGroup.coe_pow, hγn, Matrix.SpecialLinearGroup.coe_one]
    rw [this, Matrix.trace_one, Fintype.card_fin]; rfl
  rw [FinordTrace.trace_pow_eq_a A hdet n] at htr
  by_contra hbig
  have ht : 3 ≤ |A.trace| := by
    by_contra h3
    push Not at h3
    have : A.trace ^ 2 ≤ 4 := by
      have hle : |A.trace| ≤ 2 := by omega
      have := abs_le.mp hle
      nlinarith [this.1, this.2]
    exact hbig this
  have := FinordTrace.two_lt_abs_a ht n hn
  rw [htr] at this
  norm_num at this

end S_Matrix_SpecialLinearGroup_trace_sq_le_four_of_isOfFinOrder
end P2MW

-- merged from Theorems/Thm_Matrix_SpecialLinearGroup_trace_sq_le_four_of_isOfFinOrder.lean
section
set_option autoImplicit false

open scoped MatrixGroups

theorem Matrix.SpecialLinearGroup.trace_sq_le_four_of_isOfFinOrder (γ : SL(2, ℤ)) (h : IsOfFinOrder γ) :
    (γ : Matrix (Fin 2) (Fin 2) ℤ).trace ^ 2 ≤ 4 := by p2m_exact_reverting @_root_.P2MW.S_Matrix_SpecialLinearGroup_trace_sq_le_four_of_isOfFinOrder.solution

end
