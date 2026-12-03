import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.Int.Star
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.Lemmas
import Mathlib.Data.Rat.Star
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.SumsOfSquares
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.MarkovCategory.Basic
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
import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Nat.PSub
import Mathlib.Data.Nat.Size
import Mathlib.Data.Num.Bitwise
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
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

namespace P2MW.S_Polynomial_eq_sq_of_mul_comp_neg_X_sub_C_eq_pow_four_of_irreducible

set_option autoImplicit false

open Polynomial

theorem solution
    (t n : ℤ) (P : Polynomial ℚ)
    (hirr : Irreducible (X ^ 2 + C (t : ℚ) * X + C (n : ℚ) : Polynomial ℚ))
    (hP : P.natDegree ≤ 4)
    (hPQ : P * P.comp (-X - C (t : ℚ)) = (X ^ 2 + C (t : ℚ) * X + C (n : ℚ)) ^ 4)
    (hpos : ∃ m : ℤ, 0 < P.eval (m : ℚ)) :
    P = (X ^ 2 + C (t : ℚ) * X + C (n : ℚ)) ^ 2 := by

  set N : Polynomial ℚ := X ^ 2 + C (t : ℚ) * X + C (n : ℚ) with hN
  have hNdeg : N.natDegree = 2 := by rw [hN]; compute_degree!
  have hN0 : N ≠ 0 := fun h => by rw [h, natDegree_zero] at hNdeg; exact absurd hNdeg (by decide)
  have hNcomp : N.comp (-X - C (t : ℚ)) = N := by
    rw [hN]
    simp only [add_comp, mul_comp, pow_comp, X_comp, C_comp]
    ring

  have hprime : Prime N := UniqueFactorizationMonoid.irreducible_iff_prime.mp hirr
  have hdvd : P ∣ N ^ 4 := ⟨_, hPQ.symm⟩
  obtain ⟨a, ha, w, hw⟩ := (dvd_prime_pow hprime 4).mp hdvd

  obtain ⟨c, hc, hcw⟩ := Polynomial.isUnit_iff.mp w.isUnit
  obtain ⟨c, rfl⟩ := hc
  have hPu : P = C ((c⁻¹ : ℚˣ) : ℚ) * N ^ a := by
    have h1 : P * C (c : ℚ) = N ^ a := by rw [hcw]; exact hw
    calc P = P * C (c : ℚ) * C ((c⁻¹ : ℚˣ) : ℚ) := by
          rw [mul_assoc, ← C_mul, Units.mul_inv, C_1, mul_one]
      _ = C ((c⁻¹ : ℚˣ) : ℚ) * N ^ a := by rw [h1, mul_comm]
  set u : ℚ := ((c⁻¹ : ℚˣ) : ℚ) with hu
  have hu0 : u ≠ 0 := (c⁻¹).ne_zero

  have hprod : C (u * u) * N ^ (a + a) = N ^ 4 := by
    rw [← hPQ, hPu, mul_comp, C_comp, pow_comp, hNcomp, C_mul, pow_add]
    ring

  have ha2 : a = 2 := by
    have h := congrArg Polynomial.natDegree hprod
    rw [natDegree_C_mul (mul_ne_zero hu0 hu0), natDegree_pow, natDegree_pow, hNdeg] at h
    omega

  have huu : u * u = 1 := by
    rw [ha2, show 2 + 2 = 4 from rfl] at hprod
    have h : C (u * u) * N ^ 4 = C 1 * N ^ 4 := by rw [hprod, C_1, one_mul]
    exact C_inj.mp (mul_right_cancel₀ (pow_ne_zero 4 hN0) h)

  rcases mul_self_eq_one_iff.mp huu with h1 | h1
  · rw [hPu, h1, C_1, one_mul, ha2]
  · exfalso
    obtain ⟨m, hm⟩ := hpos
    rw [hPu, h1, ha2, eval_mul, eval_C, eval_pow] at hm
    nlinarith [sq_nonneg (N.eval (m : ℚ))]

end S_Polynomial_eq_sq_of_mul_comp_neg_X_sub_C_eq_pow_four_of_irreducible
end P2MW

-- merged from Theorems/Thm_Polynomial_eq_sq_of_mul_comp_neg_X_sub_C_eq_pow_four_of_irreducible.lean
section
set_option autoImplicit false

open Polynomial

theorem Polynomial.eq_sq_of_mul_comp_neg_X_sub_C_eq_pow_four_of_irreducible
    (t n : ℤ) (P : Polynomial ℚ)
    (hirr : Irreducible (X ^ 2 + C (t : ℚ) * X + C (n : ℚ) : Polynomial ℚ))
    (hP : P.natDegree ≤ 4)
    (hPQ : P * P.comp (-X - C (t : ℚ)) = (X ^ 2 + C (t : ℚ) * X + C (n : ℚ)) ^ 4)
    (hpos : ∃ m : ℤ, 0 < P.eval (m : ℚ)) :
    P = (X ^ 2 + C (t : ℚ) * X + C (n : ℚ)) ^ 2 := by p2m_exact_reverting @_root_.P2MW.S_Polynomial_eq_sq_of_mul_comp_neg_X_sub_C_eq_pow_four_of_irreducible.solution

end
