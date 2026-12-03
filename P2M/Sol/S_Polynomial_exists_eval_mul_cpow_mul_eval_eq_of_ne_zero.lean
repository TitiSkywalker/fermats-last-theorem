import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.CStarAlgebra.Classes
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
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Category.Bipointed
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
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.NonUnitalStarAlgebra
import Mathlib.Topology.Algebra.StarSubalgebra
import Mathlib.Topology.ContinuousMap.Polynomial
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Polynomial_exists_eval_mul_cpow_mul_eval_eq_of_ne_zero

set_option autoImplicit false

open Polynomial

namespace GammaRat

theorem eval_inv_eq_eval_reverse_mul_pow (f : Polynomial ℂ) (Y : ℂ) (hY : Y ≠ 0) :
    f.eval Y⁻¹ = f.reverse.eval Y * Y ^ (-(f.natDegree : ℤ)) := by
  haveI : Invertible Y⁻¹ := invertibleOfNonzero (inv_ne_zero hY)
  have h := Polynomial.eval₂_reverse_mul_pow (RingHom.id ℂ) Y⁻¹ f
  simp only [Polynomial.eval₂_id] at h
  rw [invOf_eq_inv, inv_inv] at h
  rw [← h, zpow_neg, zpow_natCast, inv_pow]

end GammaRat

theorem solution
    (q : ℂ) (hq : q ≠ 0) (P Pd Q Qd : Polynomial ℂ) (m md : ℤ) (hP : P ≠ 0) (hQd : Qd ≠ 0) :
    ∃ (R₁ R₂ : Polynomial ℂ) (r : ℤ), R₂ ≠ 0 ∧
      ∀ s : ℂ,
        R₂.eval (q ^ s) * (q ^ ((md : ℂ) * s) * Pd.eval (q ^ (-s))) * Q.eval (q ^ s) =
          (R₁.eval (q ^ s) * q ^ ((r : ℂ) * s)) * (q ^ ((m : ℂ) * (-s)) * P.eval (q ^ s)) * Qd.eval (q ^ (-s)) := by
  refine ⟨Q * Pd.reverse, P * Qd.reverse, md + m + (Qd.natDegree : ℤ) - (Pd.natDegree : ℤ),
    mul_ne_zero hP (by rwa [Ne, Polynomial.reverse_eq_zero]), fun s => ?_⟩
  set Y : ℂ := q ^ s with hY
  have hY0 : Y ≠ 0 := by
    rw [hY]; exact fun h => hq ((Complex.cpow_eq_zero_iff q s).mp h).1
  have hX : q ^ (-s) = Y⁻¹ := by rw [hY, Complex.cpow_neg]
  have h1 : q ^ ((md : ℂ) * s) = Y ^ md := by rw [hY, Complex.cpow_int_mul]
  have h2 : q ^ ((m : ℂ) * (-s)) = Y ^ (-m) := by
    rw [hY, ← Complex.cpow_int_mul, Int.cast_neg]; ring_nf
  have h3 : q ^ (((md + m + (Qd.natDegree : ℤ) - (Pd.natDegree : ℤ) : ℤ) : ℂ) * s)
      = Y ^ (md + m + (Qd.natDegree : ℤ) - (Pd.natDegree : ℤ)) := by rw [hY, Complex.cpow_int_mul]
  rw [hX, h1, h2, h3, Polynomial.eval_mul, Polynomial.eval_mul,
    GammaRat.eval_inv_eq_eval_reverse_mul_pow Pd Y hY0, GammaRat.eval_inv_eq_eval_reverse_mul_pow Qd Y hY0]

  have hz : Y ^ md * Y ^ (-(Pd.natDegree : ℤ)) =
      Y ^ (md + m + (Qd.natDegree : ℤ) - (Pd.natDegree : ℤ)) * Y ^ (-m) * Y ^ (-(Qd.natDegree : ℤ)) := by
    rw [← zpow_add₀ hY0, ← zpow_add₀ hY0, ← zpow_add₀ hY0]; congr 1; ring
  calc (P.eval Y * Qd.reverse.eval Y) * (Y ^ md * (Pd.reverse.eval Y * Y ^ (-(Pd.natDegree : ℤ)))) * Q.eval Y
      = (P.eval Y * Qd.reverse.eval Y * Pd.reverse.eval Y * Q.eval Y) * (Y ^ md * Y ^ (-(Pd.natDegree : ℤ))) := by
        ring
    _ = (P.eval Y * Qd.reverse.eval Y * Pd.reverse.eval Y * Q.eval Y) *
          (Y ^ (md + m + (Qd.natDegree : ℤ) - (Pd.natDegree : ℤ)) * Y ^ (-m) * Y ^ (-(Qd.natDegree : ℤ))) := by
        rw [hz]
    _ = (Q.eval Y * Pd.reverse.eval Y) * Y ^ (md + m + (Qd.natDegree : ℤ) - (Pd.natDegree : ℤ)) *
          (Y ^ (-m) * P.eval Y) * (Qd.reverse.eval Y * Y ^ (-(Qd.natDegree : ℤ))) := by ring

end S_Polynomial_exists_eval_mul_cpow_mul_eval_eq_of_ne_zero
end P2MW

-- merged from Theorems/Thm_Polynomial_exists_eval_mul_cpow_mul_eval_eq_of_ne_zero.lean
section
set_option autoImplicit false

theorem Polynomial.exists_eval_mul_cpow_mul_eval_eq_of_ne_zero
    (q : ℂ) (hq : q ≠ 0) (P Pd Q Qd : Polynomial ℂ) (m md : ℤ) (hP : P ≠ 0) (hQd : Qd ≠ 0) :
    ∃ (R₁ R₂ : Polynomial ℂ) (r : ℤ), R₂ ≠ 0 ∧
      ∀ s : ℂ,
        R₂.eval (q ^ s) * (q ^ ((md : ℂ) * s) * Pd.eval (q ^ (-s))) * Q.eval (q ^ s) =
          (R₁.eval (q ^ s) * q ^ ((r : ℂ) * s)) * (q ^ ((m : ℂ) * (-s)) * P.eval (q ^ s)) * Qd.eval (q ^ (-s)) := by p2m_exact_reverting @_root_.P2MW.S_Polynomial_exists_eval_mul_cpow_mul_eval_eq_of_ne_zero.solution

end
