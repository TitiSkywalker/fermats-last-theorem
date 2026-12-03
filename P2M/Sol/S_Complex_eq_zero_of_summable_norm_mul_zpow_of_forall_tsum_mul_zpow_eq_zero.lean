import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.Star
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Normed.Group.SemiNormedGrp.Completion
import Mathlib.Analysis.Quaternion
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Galois.IsFundamentalgroup
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.Primrec.Basic
import Mathlib.Data.FinEnum
import Mathlib.Data.Int.Star
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Category.MeasCat
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Grade
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ENatToNat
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Quaternion
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.Matrix.Normed
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.Normed.Group.HomCompletion
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Galois.Topology
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Countable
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
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.Data.Nat.Fib.Basic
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
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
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
import Mathlib.Topology.UniformSpace.Matrix
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Complex_eq_zero_of_summable_norm_mul_zpow_of_forall_tsum_mul_zpow_eq_zero

set_option autoImplicit false

open Complex MeasureTheory intervalIntegral Metric
open scoped Real Topology

namespace LaurentUnique

theorem zpow_le_add {r₁ r r₂ : ℝ} (h0 : 0 < r₁) (h1 : r₁ ≤ r) (h2 : r ≤ r₂) (m : ℤ) :
    r ^ m ≤ r₁ ^ m + r₂ ^ m := by
  have hr : 0 < r := h0.trans_le h1
  have hr₂ : 0 < r₂ := hr.trans_le h2
  rcases le_or_gt 0 m with hm | hm
  · calc r ^ m ≤ r₂ ^ m := zpow_le_zpow_left₀ hm hr.le h2
      _ ≤ r₁ ^ m + r₂ ^ m := le_add_of_nonneg_left (zpow_nonneg h0.le m)
  · calc r ^ m ≤ r₁ ^ m := by
          have := zpow_le_zpow_left₀ (neg_nonneg.mpr hm.le) h0.le h1
          rw [zpow_neg, zpow_neg] at this
          exact (inv_le_inv₀ (zpow_pos h0 m) (zpow_pos hr m)).mp this
      _ ≤ r₁ ^ m + r₂ ^ m := le_add_of_nonneg_right (zpow_nonneg hr₂.le m)

end LaurentUnique

open LaurentUnique in

theorem solution
    (e : ℤ → ℂ) {r₁ r₂ : ℝ} (h0 : 0 < r₁) (h12 : r₁ < r₂)
    (hs₁ : Summable fun m : ℤ => ‖e m‖ * r₁ ^ m) (hs₂ : Summable fun m : ℤ => ‖e m‖ * r₂ ^ m)
    (hz : ∀ z : ℂ, r₁ < ‖z‖ → ‖z‖ < r₂ → ∑' m : ℤ, e m * z ^ m = 0) : e = 0 := by

  set r : ℝ := (r₁ + r₂) / 2 with hr_def
  have hr₁ : r₁ < r := by rw [hr_def]; linarith
  have hr₂ : r < r₂ := by rw [hr_def]; linarith
  have hr : 0 < r := h0.trans hr₁
  have hrne : r ≠ 0 := hr.ne'

  set b : ℤ → ℝ := fun m => ‖e m‖ * (r₁ ^ m + r₂ ^ m) with hb
  have hbs : Summable b := by
    have : b = fun m => ‖e m‖ * r₁ ^ m + ‖e m‖ * r₂ ^ m := by
      funext m; simp only [hb]; ring
    rw [this]
    exact hs₁.add hs₂
  have hb_nonneg : ∀ m, 0 ≤ b m := fun m =>
    mul_nonneg (norm_nonneg _) (add_nonneg (zpow_nonneg h0.le m) (zpow_nonneg (h0.trans h12).le m))

  have hdom : ∀ (z : ℂ), ‖z‖ = r → ∀ m, ‖e m * z ^ m‖ ≤ b m := by
    intro z hzr m
    rw [norm_mul, norm_zpow, hzr]
    exact mul_le_mul_of_nonneg_left (zpow_le_add h0 hr₁.le hr₂.le m) (norm_nonneg _)
  have hsum : ∀ (z : ℂ), ‖z‖ = r → HasSum (fun m => e m * z ^ m) 0 := by
    intro z hzr
    have hs : Summable fun m => e m * z ^ m :=
      Summable.of_norm_bounded hbs (hdom z hzr)
    have := hs.hasSum
    rwa [hz z (hzr ▸ hr₁) (hzr ▸ hr₂)] at this

  funext n
  simp only [Pi.zero_apply]

  set F : ℤ → ℝ → ℂ := fun m θ =>
    deriv (circleMap 0 r) θ • ((circleMap 0 r θ) ^ (-n - 1) * (e m * (circleMap 0 r θ) ^ m)) with hF
  have hzθ : ∀ θ : ℝ, circleMap 0 r θ ≠ 0 := fun θ => circleMap_ne_center hrne
  have hnθ : ∀ θ : ℝ, ‖circleMap 0 r θ‖ = r := fun θ => by rw [norm_circleMap_zero, abs_of_pos hr]

  have hFint : ∀ m, ∫ θ in (0 : ℝ)..2 * π, F m θ = e m * ∮ z in C(0, r), (z - 0) ^ (m + (-n - 1)) := by
    intro m
    rw [circleIntegral, ← intervalIntegral.integral_const_mul]
    refine intervalIntegral.integral_congr fun θ _ => ?_
    simp only [hF, sub_zero, smul_eq_mul]
    rw [zpow_add₀ (hzθ θ)]
    ring
  have hval : ∀ m, (∫ θ in (0 : ℝ)..2 * π, F m θ) = if m = n then e n * (2 * π * I) else 0 := by
    intro m
    rw [hFint]
    split_ifs with hmn
    · rw [hmn, show n + (-n - 1) = (-1 : ℤ) by ring]
      simp_rw [zpow_neg_one]
      rw [circleIntegral.integral_sub_inv_of_mem_ball (mem_ball_self hr)]
    · rw [circleIntegral.integral_sub_zpow_of_ne (by intro h; apply hmn; linarith), mul_zero]
  have hseries : HasSum (fun m => ∫ θ in (0 : ℝ)..2 * π, F m θ) (e n * (2 * π * I)) := by
    have : (fun m => ∫ θ in (0 : ℝ)..2 * π, F m θ) = fun m => if m = n then e n * (2 * π * I) else 0 :=
      funext hval
    rw [this]
    exact hasSum_ite_eq n _

  have hcont : ∀ k : ℤ, Continuous fun θ : ℝ => (circleMap 0 r θ) ^ k := fun k =>
    (continuous_circleMap 0 r).zpow₀ k fun θ => Or.inl (hzθ θ)
  have hderiv : Continuous fun θ : ℝ => deriv (circleMap 0 r) θ := by
    simp only [deriv_circleMap]
    exact (continuous_circleMap 0 r).mul continuous_const
  have hFmeas : ∀ m, AEStronglyMeasurable (F m) (volume.restrict (Set.uIoc 0 (2 * π))) := by
    intro m
    refine Continuous.aestronglyMeasurable ?_
    simp only [hF]
    exact hderiv.smul ((hcont _).mul (continuous_const.mul (hcont _)))
  set bound : ℤ → ℝ → ℝ := fun m _ => r * r ^ (-n - 1) * b m with hbound
  have hFle : ∀ m (θ : ℝ), ‖F m θ‖ ≤ bound m θ := by
    intro m θ
    simp only [hF, hbound, norm_smul, deriv_circleMap, norm_mul, norm_I, mul_one, norm_zpow, hnθ θ]
    have h1 : ‖e m‖ * r ^ m ≤ b m := by
      simpa only [norm_mul, norm_zpow, hnθ θ] using hdom (circleMap 0 r θ) (hnθ θ) m
    have h2 : 0 ≤ r * r ^ (-n - 1) := mul_nonneg hr.le (zpow_nonneg hr.le _)
    calc r * (r ^ (-n - 1) * (‖e m‖ * r ^ m)) = r * r ^ (-n - 1) * (‖e m‖ * r ^ m) := by ring
      _ ≤ r * r ^ (-n - 1) * b m := mul_le_mul_of_nonneg_left h1 h2
  have hlim : ∀ θ : ℝ, HasSum (fun m => F m θ) 0 := by
    intro θ
    have := ((hsum (circleMap 0 r θ) (hnθ θ)).mul_left ((circleMap 0 r θ) ^ (-n - 1))).const_smul
      (deriv (circleMap 0 r) θ)
    simpa only [hF, mul_zero, smul_zero] using this
  have hDC := intervalIntegral.hasSum_integral_of_dominated_convergence (μ := volume) (a := 0) (b := 2 * π)
    (f := fun _ => (0 : ℂ)) bound hFmeas
    (fun m => ae_of_all _ fun θ _ => hFle m θ)
    (ae_of_all _ fun θ _ => by
      simp only [hbound]
      exact hbs.mul_left _)
    (by
      simp only [hbound]
      exact _root_.intervalIntegrable_const)
    (ae_of_all _ fun θ _ => hlim θ)
  simp only [intervalIntegral.integral_zero] at hDC
  have h := hseries.unique hDC
  have h2 : (2 * π * I : ℂ) ≠ 0 := by
    simp [Real.pi_ne_zero, I_ne_zero]
  exact (mul_eq_zero.mp h).resolve_right h2

end S_Complex_eq_zero_of_summable_norm_mul_zpow_of_forall_tsum_mul_zpow_eq_zero
end P2MW

-- merged from Theorems/Thm_Complex_eq_zero_of_summable_norm_mul_zpow_of_forall_tsum_mul_zpow_eq_zero.lean
section
set_option autoImplicit false

theorem Complex.eq_zero_of_summable_norm_mul_zpow_of_forall_tsum_mul_zpow_eq_zero
    (e : ℤ → ℂ) {r₁ r₂ : ℝ} (h0 : 0 < r₁) (h12 : r₁ < r₂)
    (hs₁ : Summable fun m : ℤ => ‖e m‖ * r₁ ^ m) (hs₂ : Summable fun m : ℤ => ‖e m‖ * r₂ ^ m)
    (hz : ∀ z : ℂ, r₁ < ‖z‖ → ‖z‖ < r₂ → ∑' m : ℤ, e m * z ^ m = 0) : e = 0 := by p2m_exact_reverting @_root_.P2MW.S_Complex_eq_zero_of_summable_norm_mul_zpow_of_forall_tsum_mul_zpow_eq_zero.solution

end
