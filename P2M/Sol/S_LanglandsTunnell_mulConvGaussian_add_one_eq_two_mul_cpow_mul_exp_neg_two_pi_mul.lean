import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Countable
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.Primrec.Basic
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Category.MeasCat
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.Lat
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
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
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Separation.CompletelyRegular
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.PolarCoord
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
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
import P2M.Util
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral

namespace P2MW.S_LanglandsTunnell_mulConvGaussian_add_one_eq_two_mul_cpow_mul_exp_neg_two_pi_mul

set_option autoImplicit false
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false

noncomputable section

open Real MeasureTheory Set

namespace KcSubordination

noncomputable def E (y t : ℝ) : ℝ := rexp (-(π * (t - y / t) ^ 2))

theorem E_pos (y t : ℝ) : 0 < E y t := exp_pos _

theorem measurable_E (y : ℝ) : Measurable (E y) := by
  unfold E; fun_prop

theorem image_sub_div {y : ℝ} (hy : 0 < y) : (fun t : ℝ => t - y / t) '' Ioi 0 = univ := by
  refine eq_univ_of_forall fun u => ?_
  set S : ℝ := √(u ^ 2 + 4 * y) with hS
  have hS0 : 0 ≤ u ^ 2 + 4 * y := by positivity
  have hSsq : S ^ 2 = u ^ 2 + 4 * y := by rw [hS, sq_sqrt hS0]
  have hSpos : 0 < S := by rw [hS]; exact sqrt_pos.2 (by positivity)
  have hSu : |u| < S := by
    rw [hS, ← sqrt_sq_eq_abs]
    exact sqrt_lt_sqrt (sq_nonneg u) (by linarith)
  have ht : 0 < (u + S) / 2 := by
    have := neg_abs_le u
    linarith
  refine ⟨(u + S) / 2, ht, ?_⟩
  have ht0 : (u + S) / 2 ≠ 0 := ht.ne'
  have h2 : y / ((u + S) / 2) = (u + S) / 2 - u := by
    rw [div_eq_iff ht0]
    linear_combination (-1 / 4 : ℝ) * hSsq
  simp only
  linarith [h2]

theorem strictMonoOn_sub_div {y : ℝ} (hy : 0 < y) : StrictMonoOn (fun t : ℝ => t - y / t) (Ioi 0) := by
  intro a ha b hb hab
  have : y / b < y / a := div_lt_div_of_pos_left hy ha hab
  simp only
  linarith

theorem hasDerivAt_sub_div (y : ℝ) {t : ℝ} (ht : t ≠ 0) :
    HasDerivAt (fun t : ℝ => t - y / t) (1 + y / t ^ 2) t := by
  have h1 : HasDerivAt (fun t : ℝ => y * t⁻¹) (y * (-(t ^ 2)⁻¹)) t := (hasDerivAt_inv ht).const_mul y
  have h2 := (hasDerivAt_id t).sub h1
  convert h2 using 1
  · rfl
  · rfl
  · rfl
  ring

theorem hasDerivAt_div (y : ℝ) {t : ℝ} (ht : t ≠ 0) :
    HasDerivAt (fun t : ℝ => y / t) (-(y / t ^ 2)) t := by
  have h1 : HasDerivAt (fun t : ℝ => y * t⁻¹) (y * (-(t ^ 2)⁻¹)) t := (hasDerivAt_inv ht).const_mul y
  convert h1 using 1 <;> first | rfl | ring1 | (field_simp; done)

theorem image_div {y : ℝ} (hy : 0 < y) : (fun t : ℝ => y / t) '' Ioi 0 = Ioi 0 := by
  ext t
  constructor
  · rintro ⟨r, hr, rfl⟩; exact div_pos hy hr
  · intro ht
    exact ⟨y / t, div_pos hy ht, by field_simp⟩

theorem injOn_div {y : ℝ} (hy : 0 < y) : InjOn (fun t : ℝ => y / t) (Ioi 0) := by
  intro a ha b hb hab
  simp only at hab
  have ha0 : (a : ℝ) ≠ 0 := ne_of_gt ha
  have hb0 : (b : ℝ) ≠ 0 := ne_of_gt hb
  field_simp at hab
  nlinarith [hab]

theorem integral_W {y : ℝ} (hy : 0 < y) : ∫ t in Ioi (0:ℝ), (1 + y / t ^ 2) * E y t = 1 := by
  have h := MeasureTheory.integral_image_eq_integral_abs_deriv_smul (s := Ioi (0:ℝ))
    (f := fun t : ℝ => t - y / t) (f' := fun t => 1 + y / t ^ 2) measurableSet_Ioi
    (fun t ht => (hasDerivAt_sub_div y (ne_of_gt ht)).hasDerivWithinAt) (strictMonoOn_sub_div hy).injOn
    (fun u => rexp (-(π * u ^ 2)))
  have hg : ∫ u : ℝ, rexp (-(π * u ^ 2)) = 1 := by
    have := integral_gaussian π
    simp only [neg_mul] at this
    rw [this, div_self pi_ne_zero, sqrt_one]
  have h' : ∫ x in Ioi (0:ℝ), |1 + y / x ^ 2| • rexp (-(π * (x - y / x) ^ 2)) = 1 := by
    rw [← h, image_sub_div hy, Measure.restrict_univ, hg]
  refine Eq.trans ?_ h'
  refine setIntegral_congr_fun measurableSet_Ioi fun t ht => ?_
  have hpos : 0 < 1 + y / t ^ 2 := by positivity
  simp only [E, smul_eq_mul, abs_of_pos hpos]

theorem integral_E_eq {y : ℝ} (hy : 0 < y) :
    ∫ t in Ioi (0:ℝ), E y t = ∫ t in Ioi (0:ℝ), y / t ^ 2 * E y t := by
  have h := MeasureTheory.integral_image_eq_integral_abs_deriv_smul (s := Ioi (0:ℝ))
    (f := fun t : ℝ => y / t) (f' := fun t => -(y / t ^ 2)) measurableSet_Ioi
    (fun t ht => (hasDerivAt_div y (ne_of_gt ht)).hasDerivWithinAt) (injOn_div hy) (E y)
  rw [image_div hy] at h
  rw [h]
  refine setIntegral_congr_fun measurableSet_Ioi fun t ht => ?_
  have ht0 : (t : ℝ) ≠ 0 := ne_of_gt ht
  have hpos : 0 ≤ y / t ^ 2 := by positivity
  simp only [smul_eq_mul, abs_neg, abs_of_nonneg hpos, E]
  congr 2
  rw [div_div_cancel₀ hy.ne']
  ring

theorem integral_P {y : ℝ} (hy : 0 < y) : ∫ t in Ioi (0:ℝ), y / t ^ 2 * E y t = 1 / 2 := by
  have hW := integral_W hy
  have hWint : IntegrableOn (fun t => (1 + y / t ^ 2) * E y t) (Ioi 0) :=
    integrable_of_integral_eq_one hW
  have hmeasP : AEStronglyMeasurable (fun t => y / t ^ 2 * E y t) (volume.restrict (Ioi (0:ℝ))) := by
    have : Measurable (fun t => y / t ^ 2 * E y t) := by
      have := measurable_E y; fun_prop
    exact this.aestronglyMeasurable
  have hmeasE : AEStronglyMeasurable (E y) (volume.restrict (Ioi (0:ℝ))) := (measurable_E y).aestronglyMeasurable
  have hPint : IntegrableOn (fun t => y / t ^ 2 * E y t) (Ioi 0) := by
    refine Integrable.mono' hWint hmeasP (Filter.Eventually.of_forall fun t => ?_)
    have h1 : 0 ≤ y / t ^ 2 := by positivity
    have h2 : 0 < E y t := E_pos y t
    rw [Real.norm_eq_abs, abs_of_nonneg (mul_nonneg h1 h2.le)]
    nlinarith
  have hEint : IntegrableOn (E y) (Ioi 0) := by
    refine Integrable.mono' hWint hmeasE (Filter.Eventually.of_forall fun t => ?_)
    have h1 : 0 ≤ y / t ^ 2 := by positivity
    have h2 : 0 < E y t := E_pos y t
    rw [Real.norm_eq_abs, abs_of_nonneg h2.le]
    nlinarith
  have hsplit : ∫ t in Ioi (0:ℝ), (1 + y / t ^ 2) * E y t =
      (∫ t in Ioi (0:ℝ), E y t) + ∫ t in Ioi (0:ℝ), y / t ^ 2 * E y t := by
    rw [← integral_add hEint hPint]
    refine setIntegral_congr_fun measurableSet_Ioi fun t ht => ?_
    ring
  rw [hW, integral_E_eq hy] at hsplit
  linarith

theorem glasser {y : ℝ} (hy : 0 < y) :
    ∫ t in Ioi (0:ℝ), y / t * rexp (-(π * t ^ 2)) * rexp (-(π * (y / t) ^ 2)) / t = rexp (-(2 * π * y)) / 2 := by
  have h1 : ∫ t in Ioi (0:ℝ), y / t * rexp (-(π * t ^ 2)) * rexp (-(π * (y / t) ^ 2)) / t =
      ∫ t in Ioi (0:ℝ), (y / t ^ 2 * E y t) * rexp (-(2 * π * y)) := by
    refine setIntegral_congr_fun measurableSet_Ioi fun t ht => ?_
    have ht0 : (t : ℝ) ≠ 0 := ne_of_gt ht
    simp only [E]
    rw [show y / t * rexp (-(π * t ^ 2)) * rexp (-(π * (y / t) ^ 2)) / t =
      y / t ^ 2 * (rexp (-(π * t ^ 2)) * rexp (-(π * (y / t) ^ 2))) by field_simp]
    rw [mul_assoc, ← Real.exp_add, ← Real.exp_add]
    congr 2
    field_simp
    ring
  rw [h1, integral_mul_const, integral_P hy]
  ring

theorem discrete_eq (γ₀ : ℂ) {y : ℝ} (hy : 0 < y) :
    (4 : ℂ) * ∫ t in Ioi (0:ℝ),
        ((t : ℂ) ^ γ₀ * (Real.exp (-(Real.pi * t ^ 2)) : ℂ)) *
          (((y / t : ℝ) : ℂ) ^ (γ₀ + 1) * (Real.exp (-(Real.pi * (y / t) ^ 2)) : ℂ)) / (t : ℂ)
      = (2 : ℂ) • ((y : ℂ) ^ γ₀ • ((Real.exp (-(2 * Real.pi * y)) : ℝ) : ℂ)) := by
  have hcongr : ∀ t ∈ Ioi (0:ℝ),
      ((t : ℂ) ^ γ₀ * (Real.exp (-(Real.pi * t ^ 2)) : ℂ)) *
          (((y / t : ℝ) : ℂ) ^ (γ₀ + 1) * (Real.exp (-(Real.pi * (y / t) ^ 2)) : ℂ)) / (t : ℂ)
        = (y : ℂ) ^ γ₀ * ((y / t * rexp (-(π * t ^ 2)) * rexp (-(π * (y / t) ^ 2)) / t : ℝ) : ℂ) := by
    intro t ht
    have ht' : (0:ℝ) < t := ht
    have hyt : (0:ℝ) < y / t := div_pos hy ht'
    have hne : ((y / t : ℝ) : ℂ) ≠ 0 := by exact_mod_cast hyt.ne'
    have hcp : (t : ℂ) ^ γ₀ * ((y / t : ℝ) : ℂ) ^ (γ₀ + 1) = (y : ℂ) ^ γ₀ * ((y / t : ℝ) : ℂ) := by
      rw [Complex.cpow_add _ _ hne, Complex.cpow_one, ← mul_assoc,
        ← Complex.mul_cpow_ofReal_nonneg ht'.le hyt.le, ← Complex.ofReal_mul, mul_div_cancel₀ _ ht'.ne']
    calc ((t : ℂ) ^ γ₀ * (Real.exp (-(Real.pi * t ^ 2)) : ℂ)) *
          (((y / t : ℝ) : ℂ) ^ (γ₀ + 1) * (Real.exp (-(Real.pi * (y / t) ^ 2)) : ℂ)) / (t : ℂ)
        = ((t : ℂ) ^ γ₀ * ((y / t : ℝ) : ℂ) ^ (γ₀ + 1)) *
            ((Real.exp (-(Real.pi * t ^ 2)) : ℂ) * (Real.exp (-(Real.pi * (y / t) ^ 2)) : ℂ) / (t : ℂ)) := by ring
      _ = (y : ℂ) ^ γ₀ * ((y / t * rexp (-(π * t ^ 2)) * rexp (-(π * (y / t) ^ 2)) / t : ℝ) : ℂ) := by
        rw [hcp]; push_cast; ring
  rw [setIntegral_congr_fun measurableSet_Ioi hcongr, integral_const_mul, integral_complex_ofReal, glasser hy]
  push_cast
  simp only [smul_eq_mul]
  ring

end KcSubordination

end

theorem solution
    (γ : ℂ) (y : ℝ) (hy : 0 < y) :
    (4 : ℂ) * ∫ t in Set.Ioi (0 : ℝ),
        ((t : ℂ) ^ γ * (Real.exp (-(Real.pi * t ^ 2)) : ℂ)) *
          (((y / t : ℝ) : ℂ) ^ (γ + 1) * (Real.exp (-(Real.pi * (y / t) ^ 2)) : ℂ)) / (t : ℂ)
      = 2 * ((y : ℂ) ^ γ * (Real.exp (-(2 * Real.pi * y)) : ℂ)) := by
  rw [KcSubordination.discrete_eq γ hy]
  simp only [smul_eq_mul]

end S_LanglandsTunnell_mulConvGaussian_add_one_eq_two_mul_cpow_mul_exp_neg_two_pi_mul
end P2MW

-- merged from Theorems/Thm_LanglandsTunnell_mulConvGaussian_add_one_eq_two_mul_cpow_mul_exp_neg_two_pi_mul.lean
section
set_option autoImplicit false

theorem LanglandsTunnell.mulConvGaussian_add_one_eq_two_mul_cpow_mul_exp_neg_two_pi_mul
    (γ : ℂ) (y : ℝ) (hy : 0 < y) :
    (4 : ℂ) * ∫ t in Set.Ioi (0 : ℝ),
        ((t : ℂ) ^ γ * (Real.exp (-(Real.pi * t ^ 2)) : ℂ)) *
          (((y / t : ℝ) : ℂ) ^ (γ + 1) * (Real.exp (-(Real.pi * (y / t) ^ 2)) : ℂ)) / (t : ℂ)
      = 2 * ((y : ℂ) ^ γ * (Real.exp (-(2 * Real.pi * y)) : ℂ)) := by p2m_exact_reverting @_root_.P2MW.S_LanglandsTunnell_mulConvGaussian_add_one_eq_two_mul_cpow_mul_exp_neg_two_pi_mul.solution

end
