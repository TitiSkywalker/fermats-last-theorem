import Mathlib.Analysis.SpecialFunctions.Pow.Complex
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UnitDisc.Basic
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Quaternion
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Bicategory.Product
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.Primrec.Basic
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.MeasureTheory.Order.Group.Lattice
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.Lat
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Grade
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Separation.CompletelyRegular
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Group.NatPowAssoc
import Mathlib.Algebra.Group.PNatPowAssoc
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Quaternion
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Complex.Circle
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Module.Ball.Action
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Bicategory.Functor.StrictPseudofunctor
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Countable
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
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.Nilpotent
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
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Profinite.AsLimit
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.ClopenBox
import Mathlib.Topology.Order.LowerUpperTopology
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AutomorphicForm_LocalIntertwining_integrable_realAtom_and_integrable_moebiusShift

set_option autoImplicit false

open MeasureTheory

noncomputable section

namespace IntArchR

theorem norm_sub_I (x : ℝ) : ‖(x : ℂ) - Complex.I‖ = Real.sqrt (1 + x ^ 2) := by
  rw [← Real.sqrt_sq (norm_nonneg ((x : ℂ) - Complex.I)), Complex.sq_norm, Complex.normSq_apply]
  congr 1
  simp only [Complex.sub_re, Complex.ofReal_re, Complex.I_re, sub_zero, Complex.sub_im, Complex.ofReal_im,
    Complex.I_im, zero_sub]
  ring

theorem norm_unit (x : ℝ) :
    ‖((x : ℂ) - Complex.I) / ((Real.sqrt (1 + x ^ 2) : ℝ) : ℂ)‖ = 1 := by
  have hpos : 0 < Real.sqrt (1 + x ^ 2) := Real.sqrt_pos.2 (by positivity)
  rw [norm_div, norm_sub_I, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hpos, div_self hpos.ne']

theorem unit_ne_zero (x : ℝ) : ((x : ℂ) - Complex.I) / ((Real.sqrt (1 + x ^ 2) : ℝ) : ℂ) ≠ 0 := by
  intro h
  have h1 := norm_unit x
  rw [h, norm_zero] at h1
  exact zero_ne_one h1

theorem integrable_realFactor (k : ℤ) (s : ℂ) (hs : 0 < s.re) :
    Integrable (fun x : ℝ => (((x : ℂ) - Complex.I) / ((Real.sqrt (1 + x ^ 2) : ℝ) : ℂ)) ^ k
      * (((1 + x ^ 2 : ℝ) : ℂ)) ^ (-(s + 1 / 2))) := by
  have hmaj : Integrable (fun x : ℝ => ((1 : ℝ) + ‖x‖ ^ 2) ^ (-(2 * s.re + 1) / 2)) :=
    integrable_rpow_neg_one_add_norm_sq (E := ℝ) (μ := volume) (by rw [Module.finrank_self]; push_cast; linarith)
  refine hmaj.mono' ?_ (Filter.Eventually.of_forall fun x => ?_)
  · refine (Continuous.mul ?_ ?_).aestronglyMeasurable
    · exact Continuous.zpow₀ (Continuous.div (by fun_prop) (by fun_prop)
        (fun x => Complex.ofReal_ne_zero.2 (Real.sqrt_pos.2 (by positivity)).ne')) k
        (fun x => Or.inl (unit_ne_zero x))
    · exact Continuous.cpow (by fun_prop) continuous_const
        (fun x => Complex.ofReal_mem_slitPlane.2 (by positivity))
  · have hre : (-(s + 1 / 2)).re = -(2 * s.re + 1) / 2 := by
      simp; ring
    have heq : ‖(((x : ℂ) - Complex.I) / ((Real.sqrt (1 + x ^ 2) : ℝ) : ℂ)) ^ k
        * (((1 + x ^ 2 : ℝ) : ℂ)) ^ (-(s + 1 / 2))‖
          = ((1 : ℝ) + ‖x‖ ^ 2) ^ (-(2 * s.re + 1) / 2) := by
      rw [norm_mul, norm_zpow, norm_unit x, one_zpow, one_mul,
        Complex.norm_cpow_eq_rpow_re_of_pos (by positivity), hre, Real.norm_eq_abs, sq_abs]
    exact heq.le

theorem norm_realFactor_eq (k : ℤ) (σ y : ℝ) :
    ‖(((y : ℂ) - Complex.I) / ((Real.sqrt (1 + y ^ 2) : ℝ) : ℂ)) ^ k
        * (((1 + y ^ 2 : ℝ) : ℂ)) ^ (-((σ : ℂ) + 1 / 2))‖ = (1 + y ^ 2) ^ (-(σ + 1 / 2)) := by
  have hre : (-((σ : ℂ) + 1 / 2)).re = -(σ + 1 / 2) := by simp
  rw [norm_mul, norm_zpow, norm_unit y, one_zpow, one_mul,
    Complex.norm_cpow_eq_rpow_re_of_pos (by positivity), hre]

theorem floor (a b c d x : ℝ) :
    (a * d - b * c) ^ 2 * (1 + x ^ 2)
      ≤ (a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2) * ((a + x * c) ^ 2 + (b + x * d) ^ 2) := by
  set P := a + x * c with hP
  set Q := b + x * d with hQ
  have h1 : a * d - b * c = d * P - c * Q := by rw [hP, hQ]; ring
  have h2 : x * (a * d - b * c) = a * Q - b * P := by rw [hP, hQ]; ring
  have s1 : (a * d - b * c) ^ 2 ≤ (d ^ 2 + c ^ 2) * (P ^ 2 + Q ^ 2) := by
    rw [h1]; nlinarith [sq_nonneg (d * Q + c * P)]
  have s2 : x ^ 2 * (a * d - b * c) ^ 2 ≤ (a ^ 2 + b ^ 2) * (P ^ 2 + Q ^ 2) := by
    have : x ^ 2 * (a * d - b * c) ^ 2 = (a * Q - b * P) ^ 2 := by rw [← h2]; ring
    rw [this]; nlinarith [sq_nonneg (a * P + b * Q)]
  nlinarith [s1, s2]

theorem entries_pos {a b c d : ℝ} (hdet : a * d - b * c ≠ 0) :
    0 < a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2 := by
  have h := floor a b c d 0
  simp only [add_zero, zero_pow two_ne_zero, mul_one] at h
  have hD : 0 < (a * d - b * c) ^ 2 := by positivity
  have hS : 0 ≤ a ^ 2 + b ^ 2 := by positivity
  nlinarith [h, hD, hS, sq_nonneg c, sq_nonneg d]

theorem main (a b c d : ℝ) (hdet : a * d - b * c ≠ 0) (k : ℤ) (σ : ℝ) (hσ : 0 < σ) :
    Integrable (fun x : ℝ =>
      (((|a * d - b * c| : ℝ) : ℂ) ^ ((σ : ℂ) + 1 / 2) * ((|a + x * c| : ℝ) : ℂ) ^ (-(2 * (σ : ℂ) + 1)))
        * ((fun σ x => ((((x : ℝ) : ℂ) - Complex.I) / ((Real.sqrt (1 + x ^ 2) : ℝ) : ℂ)) ^ k
            * (((1 + x ^ 2 : ℝ) : ℂ)) ^ (-((σ : ℂ) + 1 / 2))) σ ((b + x * d) / (a + x * c)))) := by
  set D : ℝ := |a * d - b * c| with hDdef
  set S : ℝ := a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2 with hSdef
  have hD : 0 < D := abs_pos.2 hdet
  have hS : 0 < S := entries_pos hdet
  set K : ℝ := D ^ (σ + 1 / 2) * (D ^ 2 / S) ^ (-(σ + 1 / 2)) with hKdef
  have hK : 0 ≤ K := mul_nonneg (Real.rpow_nonneg hD.le _) (Real.rpow_nonneg (by positivity) _)

  have hmaj0 : Integrable (fun x : ℝ => ((1 : ℝ) + ‖x‖ ^ 2) ^ (-(2 * σ + 1) / 2)) :=
    integrable_rpow_neg_one_add_norm_sq (E := ℝ) (μ := volume)
      (by rw [Module.finrank_self]; push_cast; linarith)
  have hmaj : Integrable (fun x : ℝ => K * (1 + x ^ 2) ^ (-(σ + 1 / 2))) := by
    refine (hmaj0.const_mul K).congr (Filter.Eventually.of_forall fun x => ?_)
    show K * ((1 : ℝ) + ‖x‖ ^ 2) ^ (-(2 * σ + 1) / 2) = K * (1 + x ^ 2) ^ (-(σ + 1 / 2))
    rw [Real.norm_eq_abs, sq_abs]
    congr 1; congr 1; ring
  refine hmaj.mono' ?_ (Filter.Eventually.of_forall fun x => ?_)
  ·
    apply Measurable.aestronglyMeasurable
    fun_prop
  ·
    simp only
    set P : ℝ := a + x * c with hPdef
    set Q : ℝ := b + x * d with hQdef
    have hBpos : (0 : ℝ) < 1 + x ^ 2 := by positivity
    have hrhs0 : 0 ≤ K * (1 + x ^ 2) ^ (-(σ + 1 / 2)) :=
      mul_nonneg hK (Real.rpow_nonneg hBpos.le _)
    rcases eq_or_ne P 0 with hP0 | hP0
    ·
      have hne : (-(2 * (σ : ℂ) + 1)) ≠ 0 := by
        intro h
        have := congrArg Complex.re h
        simp at this; linarith
      have hzero : ((abs P : ℝ) : ℂ) ^ (-(2 * (σ : ℂ) + 1)) = 0 := by
        rw [hP0, abs_zero, Complex.ofReal_zero]
        exact Complex.zero_cpow hne
      rw [hzero, mul_zero, zero_mul, norm_zero]
      exact hrhs0
    · have hPpos : 0 < |P| := abs_pos.2 hP0
      have hP2pos : 0 < P ^ 2 := by positivity
      set y : ℝ := Q / P with hydef
      have hypos : (0 : ℝ) < 1 + y ^ 2 := by positivity

      have nJ1 : ‖((D : ℝ) : ℂ) ^ ((σ : ℂ) + 1 / 2)‖ = D ^ (σ + 1 / 2) := by
        rw [Complex.norm_cpow_eq_rpow_re_of_pos hD]; congr 1; simp
      have nJ2 : ‖((abs P : ℝ) : ℂ) ^ (-(2 * (σ : ℂ) + 1))‖ = (P ^ 2) ^ (-(σ + 1 / 2)) := by
        rw [Complex.norm_cpow_eq_rpow_re_of_pos hPpos]
        have hre : (-(2 * (σ : ℂ) + 1)).re = 2 * (-(σ + 1 / 2)) := by simp; ring
        rw [hre, Real.rpow_mul (abs_nonneg P), ← sq_abs P]
        congr 1
        rw [show (2 : ℝ) = ((2 : ℕ) : ℝ) by norm_num, Real.rpow_natCast]
      have hatom := norm_realFactor_eq k σ y

      have hPy : P ^ 2 * (1 + y ^ 2) = P ^ 2 + Q ^ 2 := by
        rw [hydef]
        field_simp
      have hfl : D ^ 2 * (1 + x ^ 2) / S ≤ P ^ 2 + Q ^ 2 := by
        rw [div_le_iff₀ hS, hDdef, sq_abs]
        have := floor a b c d x
        rw [← hPdef, ← hQdef] at this
        linarith
      have hflpos : 0 < D ^ 2 * (1 + x ^ 2) / S := by positivity
      calc ‖((D : ℝ) : ℂ) ^ ((σ : ℂ) + 1 / 2) * ((abs P : ℝ) : ℂ) ^ (-(2 * (σ : ℂ) + 1))
              * (((((y : ℝ) : ℂ) - Complex.I) / ((Real.sqrt (1 + y ^ 2) : ℝ) : ℂ)) ^ k
                * (((1 + y ^ 2 : ℝ) : ℂ)) ^ (-((σ : ℂ) + 1 / 2)))‖
          = D ^ (σ + 1 / 2) * (P ^ 2) ^ (-(σ + 1 / 2)) * (1 + y ^ 2) ^ (-(σ + 1 / 2)) := by
            rw [norm_mul, norm_mul, nJ1, nJ2, hatom]
        _ = D ^ (σ + 1 / 2) * (P ^ 2 + Q ^ 2) ^ (-(σ + 1 / 2)) := by
            rw [mul_assoc, ← Real.mul_rpow hP2pos.le hypos.le, hPy]
        _ ≤ D ^ (σ + 1 / 2) * (D ^ 2 * (1 + x ^ 2) / S) ^ (-(σ + 1 / 2)) :=
            mul_le_mul_of_nonneg_left (Real.rpow_le_rpow_of_nonpos hflpos hfl (by linarith))
              (Real.rpow_nonneg hD.le _)
        _ = K * (1 + x ^ 2) ^ (-(σ + 1 / 2)) := by
            rw [hKdef, show D ^ 2 * (1 + x ^ 2) / S = (D ^ 2 / S) * (1 + x ^ 2) from by ring,
              Real.mul_rpow (by positivity) hBpos.le]
            ring

end IntArchR

end

theorem solution
    (a b c d : ℝ) (_hdet : a * d - b * c ≠ 0) (k : ℤ) (σ : ℝ) (_hσ : 0 < σ) :
    let atom : ℝ → ℝ → ℂ := fun σ x =>
      ((((x : ℝ) : ℂ) - Complex.I) / ((Real.sqrt (1 + x ^ 2) : ℝ) : ℂ)) ^ k * (((1 + x ^ 2 : ℝ) : ℂ)) ^ (-((σ : ℂ) + 1 / 2))
    Integrable (atom σ) ∧
    Integrable (fun x : ℝ =>
      (((|a * d - b * c| : ℝ) : ℂ) ^ ((σ : ℂ) + 1 / 2) * ((|a + x * c| : ℝ) : ℂ) ^ (-(2 * (σ : ℂ) + 1)))
        * atom σ ((b + x * d) / (a + x * c))) := by
  intro atom
  exact ⟨IntArchR.integrable_realFactor k (σ : ℂ) (by simpa using _hσ),
    IntArchR.main a b c d _hdet k σ _hσ⟩

end S_AutomorphicForm_LocalIntertwining_integrable_realAtom_and_integrable_moebiusShift
end P2MW

-- merged from Theorems/Thm_AutomorphicForm_LocalIntertwining_integrable_realAtom_and_integrable_moebiusShift.lean
section
set_option autoImplicit false

open MeasureTheory

theorem AutomorphicForm.LocalIntertwining.integrable_realAtom_and_integrable_moebiusShift
    (a b c d : ℝ) (_hdet : a * d - b * c ≠ 0) (k : ℤ) (σ : ℝ) (_hσ : 0 < σ) :
    let atom : ℝ → ℝ → ℂ := fun σ x =>
      ((((x : ℝ) : ℂ) - Complex.I) / ((Real.sqrt (1 + x ^ 2) : ℝ) : ℂ)) ^ k * (((1 + x ^ 2 : ℝ) : ℂ)) ^ (-((σ : ℂ) + 1 / 2))
    Integrable (atom σ) ∧
    Integrable (fun x : ℝ =>
      (((|a * d - b * c| : ℝ) : ℂ) ^ ((σ : ℂ) + 1 / 2) * ((|a + x * c| : ℝ) : ℂ) ^ (-(2 * (σ : ℂ) + 1)))
        * atom σ ((b + x * d) / (a + x * c))) := by p2m_exact_reverting @_root_.P2MW.S_AutomorphicForm_LocalIntertwining_integrable_realAtom_and_integrable_moebiusShift.solution

end
