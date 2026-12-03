import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.SumsOfSquares
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.Matrix.Normed
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Action.Basic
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
import Mathlib.LinearAlgebra.PerfectPairing.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.LinearAlgebra.Reflection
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
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.UniformSpace.Matrix
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Complex_normSq_conj_add_conj_mul_eq_and_complete_square

set_option autoImplicit false

theorem solution
    (r z : ℂ) :
    (‖(starRingEnd ℂ) z + (starRingEnd ℂ) r * z‖ ^ 2 =
        ‖1 + r‖ ^ 2 * z.re ^ 2 + 4 * r.im * z.re * z.im + ‖1 - r‖ ^ 2 * z.im ^ 2) ∧
    (‖1 + r‖ ^ 2 + ‖1 - r‖ ^ 2 = 2 * (1 + ‖r‖ ^ 2)) ∧
    (‖1 + r‖ ≠ 0 →
      (1 - ‖r‖ ^ 2) ^ 2 + ‖(starRingEnd ℂ) z + (starRingEnd ℂ) r * z‖ ^ 2 =
        ‖1 + r‖ ^ 2 * ((z.re + 2 * r.im * z.im / ‖1 + r‖ ^ 2) ^ 2 +
          ((1 - ‖r‖ ^ 2) * Real.sqrt (z.im ^ 2 + ‖1 + r‖ ^ 2) / ‖1 + r‖ ^ 2) ^ 2)) ∧
    (‖1 - r‖ ≠ 0 →
      (1 - ‖r‖ ^ 2) ^ 2 + ‖(starRingEnd ℂ) z + (starRingEnd ℂ) r * z‖ ^ 2 =
        ‖1 - r‖ ^ 2 * ((z.im + 2 * r.im * z.re / ‖1 - r‖ ^ 2) ^ 2 +
          ((1 - ‖r‖ ^ 2) * Real.sqrt (z.re ^ 2 + ‖1 - r‖ ^ 2) / ‖1 - r‖ ^ 2) ^ 2)) := by
  have hq : ∀ w : ℂ, ‖w‖ ^ 2 = w.re ^ 2 + w.im ^ 2 := fun w => by
    rw [Complex.sq_norm, Complex.normSq_apply]; ring
  have e0 : ‖(starRingEnd ℂ) z + (starRingEnd ℂ) r * z‖ ^ 2 =
      ((1 + r.re) * z.re + r.im * z.im) ^ 2 + ((r.re - 1) * z.im - r.im * z.re) ^ 2 := by
    rw [hq]; congr 1 <;> congr 1 <;> simp [Complex.conj_re, Complex.conj_im] <;> ring
  have eA : ‖1 + r‖ ^ 2 = (1 + r.re) ^ 2 + r.im ^ 2 := by rw [hq]; simp
  have eC : ‖1 - r‖ ^ 2 = (1 - r.re) ^ 2 + r.im ^ 2 := by rw [hq]; simp
  have et : ‖r‖ ^ 2 = r.re ^ 2 + r.im ^ 2 := hq r
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [e0, eA, eC]; ring
  · rw [eA, eC, et]; ring
  · intro hA
    have hA2 : ‖1 + r‖ ^ 2 ≠ 0 := pow_ne_zero 2 hA
    have hs : Real.sqrt (z.im ^ 2 + ‖1 + r‖ ^ 2) ^ 2 = z.im ^ 2 + ‖1 + r‖ ^ 2 :=
      Real.sq_sqrt (by positivity)
    rw [div_pow, mul_pow, hs, e0, et]
    rw [eA] at hA2 ⊢
    field_simp
    ring
  · intro hC
    have hC2 : ‖1 - r‖ ^ 2 ≠ 0 := pow_ne_zero 2 hC
    have hs : Real.sqrt (z.re ^ 2 + ‖1 - r‖ ^ 2) ^ 2 = z.re ^ 2 + ‖1 - r‖ ^ 2 :=
      Real.sq_sqrt (by positivity)
    rw [div_pow, mul_pow, hs, e0, et]
    rw [eC] at hC2 ⊢
    field_simp
    ring

end S_Complex_normSq_conj_add_conj_mul_eq_and_complete_square
end P2MW

-- merged from Theorems/Thm_Complex_normSq_conj_add_conj_mul_eq_and_complete_square.lean
section
set_option autoImplicit false

theorem Complex.normSq_conj_add_conj_mul_eq_and_complete_square
    (r z : ℂ) :
    (‖(starRingEnd ℂ) z + (starRingEnd ℂ) r * z‖ ^ 2 =
        ‖1 + r‖ ^ 2 * z.re ^ 2 + 4 * r.im * z.re * z.im + ‖1 - r‖ ^ 2 * z.im ^ 2) ∧
    (‖1 + r‖ ^ 2 + ‖1 - r‖ ^ 2 = 2 * (1 + ‖r‖ ^ 2)) ∧
    (‖1 + r‖ ≠ 0 →
      (1 - ‖r‖ ^ 2) ^ 2 + ‖(starRingEnd ℂ) z + (starRingEnd ℂ) r * z‖ ^ 2 =
        ‖1 + r‖ ^ 2 * ((z.re + 2 * r.im * z.im / ‖1 + r‖ ^ 2) ^ 2 +
          ((1 - ‖r‖ ^ 2) * Real.sqrt (z.im ^ 2 + ‖1 + r‖ ^ 2) / ‖1 + r‖ ^ 2) ^ 2)) ∧
    (‖1 - r‖ ≠ 0 →
      (1 - ‖r‖ ^ 2) ^ 2 + ‖(starRingEnd ℂ) z + (starRingEnd ℂ) r * z‖ ^ 2 =
        ‖1 - r‖ ^ 2 * ((z.im + 2 * r.im * z.re / ‖1 - r‖ ^ 2) ^ 2 +
          ((1 - ‖r‖ ^ 2) * Real.sqrt (z.re ^ 2 + ‖1 - r‖ ^ 2) / ‖1 - r‖ ^ 2) ^ 2)) := by p2m_exact_reverting @_root_.P2MW.S_Complex_normSq_conj_add_conj_mul_eq_and_complete_square.solution

end
