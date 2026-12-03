import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Div
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.MeasureTheory.Category.MeasCat
import Mathlib.MeasureTheory.Integral.Gamma
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.Lat
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.IsPoly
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Order.ScottTopology
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.SumsOfSquares
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.PolarCoord
import Mathlib.CategoryTheory.Monad.Types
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
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.PerfectPairing.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.LinearAlgebra.Reflection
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
import Mathlib.RepresentationTheory.FDRep
import Mathlib.RepresentationTheory.Rep.Res
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import P2M.Util

namespace P2MW.S_LanglandsTunnell_integral_exp_neg_pi_sq_mul_ofReal_add_I_mul_pow_eq_hermite_sum

set_option autoImplicit false
set_option maxHeartbeats 4000000

open MeasureTheory Complex

noncomputable section

namespace HermiteC1

open Real Set MeasureTheory

def J (k : ℕ) : ℝ := ∫ u : ℝ, u ^ k * rexp (-(Real.pi * u ^ 2))

theorem integrable_pow_gauss (k : ℕ) : Integrable (fun u : ℝ => u ^ k * rexp (-(Real.pi * u ^ 2))) := by
  have h := integrable_rpow_mul_exp_neg_mul_sq Real.pi_pos
    (show (-1 : ℝ) < (k : ℝ) by have := Nat.cast_nonneg (α := ℝ) k; linarith)
  refine h.congr (Filter.Eventually.of_forall fun u => ?_)
  simp only [Real.rpow_natCast, neg_mul]

theorem J_odd (r : ℕ) : J (2 * r + 1) = 0 := by
  unfold J
  have h := Measure.integral_comp_mul_left (fun u : ℝ => u ^ (2 * r + 1) * rexp (-(Real.pi * u ^ 2))) (-1)
  simp only [inv_neg, inv_one, abs_neg, abs_one, one_smul] at h
  have h2 : (fun x : ℝ => (-1 * x) ^ (2 * r + 1) * rexp (-(Real.pi * (-1 * x) ^ 2))) =
      fun x => -(x ^ (2 * r + 1) * rexp (-(Real.pi * x ^ 2))) := by
    funext x
    rw [neg_one_mul, neg_pow, neg_sq, Odd.neg_one_pow ⟨r, rfl⟩]
    ring
  rw [h2, integral_neg] at h
  linarith

theorem factorial_two_mul (r : ℕ) :
    ((2 * r).factorial : ℝ) = 2 ^ r * (r.factorial : ℝ) * ((2 * r - 1).doubleFactorial : ℝ) := by
  rcases r with _ | k
  · simp
  · have h1 : (2 * (k + 1)).factorial = (2 * (k + 1)).doubleFactorial * (2 * k + 1).doubleFactorial := by
      rw [show 2 * (k + 1) = (2 * k + 1) + 1 by ring]
      exact Nat.factorial_eq_mul_doubleFactorial (2 * k + 1)
    rw [show 2 * (k + 1) - 1 = 2 * k + 1 by omega, h1, Nat.doubleFactorial_two_mul]
    push_cast
    ring

theorem J_even (r : ℕ) : J (2 * r) = ((2 * r).factorial : ℝ) / ((r.factorial : ℝ) * (4 * Real.pi) ^ r) := by
  unfold J
  have h1 : (fun u : ℝ => u ^ (2 * r) * rexp (-(Real.pi * u ^ 2))) =
      fun u => (fun x : ℝ => x ^ (2 * r) * rexp (-(Real.pi * x ^ 2))) |u| := by
    funext u; simp only [pow_mul, sq_abs]
  rw [h1, integral_comp_abs (f := fun x : ℝ => x ^ (2 * r) * rexp (-(Real.pi * x ^ 2)))]
  have h2 := integral_rpow_mul_exp_neg_mul_rpow two_pos (q := ((2 * r : ℕ) : ℝ))
    (by have := Nat.cast_nonneg (α := ℝ) (2 * r); linarith) Real.pi_pos
  have h3 : ∫ x in Ioi (0:ℝ), x ^ (2 * r) * rexp (-(Real.pi * x ^ 2)) =
      Real.pi ^ (-(((2 * r : ℕ) : ℝ) + 1) / 2) * (1 / 2) * Real.Gamma ((((2 * r : ℕ) : ℝ) + 1) / 2) := by
    rw [← h2]
    refine setIntegral_congr_fun measurableSet_Ioi (fun x _ => ?_)
    rw [Real.rpow_natCast, Real.rpow_two, neg_mul]
  rw [h3]
  have h4 : (((2 * r : ℕ) : ℝ) + 1) / 2 = (r : ℝ) + 1 / 2 := by push_cast; ring
  have h5 : -(((2 * r : ℕ) : ℝ) + 1) / 2 = -(1 / 2) - (r : ℝ) := by push_cast; ring
  rw [h4, h5, Real.Gamma_nat_add_half, Real.rpow_sub Real.pi_pos, Real.rpow_neg Real.pi_pos.le, Real.rpow_natCast,
    Real.sqrt_eq_rpow, factorial_two_mul]
  have hπ : (Real.pi : ℝ) ^ (1 / 2 : ℝ) ≠ 0 := (Real.rpow_pos_of_pos Real.pi_pos _).ne'
  have hπ0 : (Real.pi : ℝ) ≠ 0 := Real.pi_pos.ne'
  have h4π : (4 * Real.pi) ^ r = 2 ^ r * 2 ^ r * Real.pi ^ r := by
    rw [mul_pow, show (4 : ℝ) = 2 * 2 by norm_num, mul_pow]
  rw [h4π]
  field_simp

theorem integral_gauss_mul_I_pow (k : ℕ) (c : ℂ) :
    ∫ u : ℝ, (Real.exp (-(Real.pi * u ^ 2)) : ℂ) * ((Complex.I * (u : ℂ)) ^ k * c) =
      Complex.I ^ k * c * (J k : ℂ) := by
  unfold J
  rw [← integral_complex_ofReal, ← integral_const_mul]
  congr 1; funext u
  simp only [Complex.ofReal_mul, Complex.ofReal_pow, mul_pow]
  ring

theorem integrable_term (k : ℕ) (c : ℂ) :
    Integrable (fun u : ℝ => (Real.exp (-(Real.pi * u ^ 2)) : ℂ) * ((Complex.I * (u : ℂ)) ^ k * c)) := by
  have h0 : Integrable (fun u : ℝ => (((u ^ k * rexp (-(Real.pi * u ^ 2))) : ℝ) : ℂ)) :=
    (integrable_pow_gauss k).ofReal
  have h := h0.const_mul (Complex.I ^ k * c)
  refine h.congr (Filter.Eventually.of_forall fun u => ?_)
  simp only [Complex.ofReal_mul, Complex.ofReal_pow, mul_pow]
  ring

theorem filter_even_range (m : ℕ) :
    (Finset.range (m + 1)).filter (fun k => Even k) = (Finset.range (m / 2 + 1)).image (fun r => 2 * r) := by
  ext k
  simp only [Finset.mem_filter, Finset.mem_range, Finset.mem_image]
  constructor
  · rintro ⟨hk, ⟨r, hr⟩⟩
    exact ⟨r, by omega, by omega⟩
  · rintro ⟨r, hr, rfl⟩
    exact ⟨by omega, ⟨r, by ring⟩⟩

end HermiteC1

open HermiteC1 in
theorem solution (t : ℝ) (m : ℕ) :
    ∫ u : ℝ, (Real.exp (-(Real.pi * u ^ 2)) : ℂ) * (((t : ℝ) : ℂ) + Complex.I * (u : ℂ)) ^ m =
      ∑ r ∈ Finset.range (m / 2 + 1),
          (-1 : ℂ) ^ r * (m.factorial : ℂ) / ((r.factorial : ℂ) * ((m - 2 * r).factorial : ℂ) * (4 * (Real.pi : ℂ)) ^ r) *
            ((t : ℝ) : ℂ) ^ (m - 2 * r) := by
  classical

  have hexp : ∀ u : ℝ, (((t : ℝ) : ℂ) + Complex.I * (u : ℂ)) ^ m =
      ∑ k ∈ Finset.range (m + 1), (Complex.I * (u : ℂ)) ^ k * (((t : ℝ) : ℂ) ^ (m - k) * ((m.choose k : ℕ) : ℂ)) := by
    intro u
    rw [add_comm, add_pow]
    refine Finset.sum_congr rfl fun k _ => ?_
    ring
  simp_rw [hexp, Finset.mul_sum]
  rw [integral_finsetSum _ (fun k _ => integrable_term k _)]
  simp_rw [integral_gauss_mul_I_pow]

  have hodd : ∀ k ∈ Finset.range (m + 1),
      Complex.I ^ k * (((t : ℝ) : ℂ) ^ (m - k) * ((m.choose k : ℕ) : ℂ)) * (J k : ℂ) ≠ 0 → Even k := by
    intro k _ hk
    by_contra hko
    obtain ⟨r, rfl⟩ := Nat.not_even_iff_odd.mp hko
    apply hk
    rw [J_odd r]
    simp
  rw [← Finset.sum_filter_of_ne hodd, filter_even_range,
    Finset.sum_image (fun a _ b _ (h : 2 * a = 2 * b) => by omega)]
  refine Finset.sum_congr rfl fun r hr => ?_
  have hrm : 2 * r ≤ m := by
    have := Finset.mem_range.mp hr; omega
  rw [J_even r, pow_mul, Complex.I_sq]

  have hchoose : ((m.choose (2 * r) : ℕ) : ℂ) * ((2 * r).factorial : ℂ) * ((m - 2 * r).factorial : ℂ) =
      (m.factorial : ℂ) := by
    exact_mod_cast Nat.choose_mul_factorial_mul_factorial hrm
  have hf1 : ((2 * r).factorial : ℂ) ≠ 0 := by exact_mod_cast (Nat.factorial_pos _).ne'
  have hf2 : ((m - 2 * r).factorial : ℂ) ≠ 0 := by exact_mod_cast (Nat.factorial_pos _).ne'
  have hf3 : (r.factorial : ℂ) ≠ 0 := by exact_mod_cast (Nat.factorial_pos _).ne'
  have hπ : (Real.pi : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr Real.pi_pos.ne'
  push_cast
  field_simp
  linear_combination (((t : ℝ) : ℂ) ^ (m - 2 * r)) * hchoose

end
end S_LanglandsTunnell_integral_exp_neg_pi_sq_mul_ofReal_add_I_mul_pow_eq_hermite_sum
end P2MW

-- merged from Theorems/Thm_LanglandsTunnell_integral_exp_neg_pi_sq_mul_ofReal_add_I_mul_pow_eq_hermite_sum.lean
section
set_option autoImplicit false

open MeasureTheory Complex

theorem LanglandsTunnell.integral_exp_neg_pi_sq_mul_ofReal_add_I_mul_pow_eq_hermite_sum (t : ℝ) (m : ℕ) :
    ∫ u : ℝ, (Real.exp (-(Real.pi * u ^ 2)) : ℂ) * (((t : ℝ) : ℂ) + Complex.I * (u : ℂ)) ^ m =
      ∑ r ∈ Finset.range (m / 2 + 1),
          (-1 : ℂ) ^ r * (m.factorial : ℂ) / ((r.factorial : ℂ) * ((m - 2 * r).factorial : ℂ) * (4 * (Real.pi : ℂ)) ^ r) *
            ((t : ℝ) : ℂ) ^ (m - 2 * r) := by p2m_exact_reverting @_root_.P2MW.S_LanglandsTunnell_integral_exp_neg_pi_sq_mul_ofReal_add_I_mul_pow_eq_hermite_sum.solution

end
