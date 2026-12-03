import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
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
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.Order.Floor.Semifield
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
import Mathlib.Topology.Algebra.LinearMapCompletion
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Matrix_existsUnique_eq_one_kroneckerMap_of_forall_commute_kroneckerMap_one

set_option autoImplicit false

namespace KroneckerCommutant

open Matrix

variable {K : Type} [CommRing K] {m n : Type} [Fintype m] [DecidableEq m] [Fintype n] [DecidableEq n]

theorem entry_identity (X : Matrix (m × n) (m × n) K)
    (hX : ∀ A : Matrix m m K,
      X * Matrix.kroneckerMap (· * ·) A (1 : Matrix n n K) = Matrix.kroneckerMap (· * ·) A (1 : Matrix n n K) * X)
    (a b i j : m) (s t : n) :
    (if b = j then X (i, s) (a, t) else 0) = (if a = i then X (b, s) (j, t) else 0) := by
  have h := congr_fun (congr_fun (hX (single a b 1)) (i, s)) (j, t)
  simp only [Matrix.mul_apply, Fintype.sum_prod_type, kroneckerMap_apply, single_apply, Matrix.one_apply,
    mul_ite, ite_mul, mul_one, mul_zero, one_mul, zero_mul, Finset.sum_ite_eq, Finset.sum_ite_eq',
    Finset.mem_univ, if_true, ite_and, Finset.sum_const_zero, Finset.sum_ite_irrel] at h
  convert h using 2 <;> simp [eq_comm]

theorem diag_eq (X : Matrix (m × n) (m × n) K)
    (hX : ∀ A : Matrix m m K,
      X * Matrix.kroneckerMap (· * ·) A (1 : Matrix n n K) = Matrix.kroneckerMap (· * ·) A (1 : Matrix n n K) * X)
    (i j : m) (s t : n) : X (i, s) (i, t) = X (j, s) (j, t) := by
  simpa using entry_identity X hX i j i j s t

theorem offdiag_eq_zero (X : Matrix (m × n) (m × n) K)
    (hX : ∀ A : Matrix m m K,
      X * Matrix.kroneckerMap (· * ·) A (1 : Matrix n n K) = Matrix.kroneckerMap (· * ·) A (1 : Matrix n n K) * X)
    (i j : m) (s t : n) (hij : i ≠ j) : X (i, s) (j, t) = 0 := by
  simpa [hij, Ne.symm hij] using entry_identity X hX j j i j s t

theorem main [Nonempty m] (X : Matrix (m × n) (m × n) K)
    (hX : ∀ A : Matrix m m K,
      X * Matrix.kroneckerMap (· * ·) A (1 : Matrix n n K) = Matrix.kroneckerMap (· * ·) A (1 : Matrix n n K) * X) :
    ∃! B : Matrix n n K, X = Matrix.kroneckerMap (· * ·) (1 : Matrix m m K) B := by
  obtain ⟨a₀⟩ := ‹Nonempty m›
  refine ⟨fun s t => X (a₀, s) (a₀, t), ?_, ?_⟩
  · ext ⟨i, s⟩ ⟨j, t⟩
    rw [kroneckerMap_apply, Matrix.one_apply]
    by_cases hij : i = j
    · subst hij
      rw [if_pos rfl, one_mul]
      exact diag_eq X hX i a₀ s t
    · rw [if_neg hij, zero_mul]
      exact offdiag_eq_zero X hX i j s t hij
  · intro B hB
    ext s t
    rw [hB, kroneckerMap_apply, Matrix.one_apply, if_pos rfl, one_mul]

end KroneckerCommutant

theorem solution
    {K : Type} [CommRing K] {m n : Type} [Fintype m] [DecidableEq m] [Nonempty m] [Fintype n] [DecidableEq n]
    (X : Matrix (m × n) (m × n) K)
    (hX : ∀ A : Matrix m m K,
      X * Matrix.kroneckerMap (· * ·) A (1 : Matrix n n K) = Matrix.kroneckerMap (· * ·) A (1 : Matrix n n K) * X) :
    ∃! B : Matrix n n K, X = Matrix.kroneckerMap (· * ·) (1 : Matrix m m K) B := by
  exact KroneckerCommutant.main X hX

end S_Matrix_existsUnique_eq_one_kroneckerMap_of_forall_commute_kroneckerMap_one
end P2MW

-- merged from Theorems/Thm_Matrix_existsUnique_eq_one_kroneckerMap_of_forall_commute_kroneckerMap_one.lean
section
set_option autoImplicit false

theorem Matrix.existsUnique_eq_one_kroneckerMap_of_forall_commute_kroneckerMap_one
    {K : Type} [CommRing K] {m n : Type} [Fintype m] [DecidableEq m] [Nonempty m] [Fintype n] [DecidableEq n]
    (X : Matrix (m × n) (m × n) K)
    (hX : ∀ A : Matrix m m K,
      X * Matrix.kroneckerMap (· * ·) A (1 : Matrix n n K) = Matrix.kroneckerMap (· * ·) A (1 : Matrix n n K) * X) :
    ∃! B : Matrix n n K, X = Matrix.kroneckerMap (· * ·) (1 : Matrix m m K) B := by p2m_exact_reverting @_root_.P2MW.S_Matrix_existsUnique_eq_one_kroneckerMap_of_forall_commute_kroneckerMap_one.solution

end
