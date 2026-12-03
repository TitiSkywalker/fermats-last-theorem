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
import Mathlib.Analysis.Quaternion
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Countable
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.Primrec.Basic
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.ChartedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Grade
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.Bialgebra.Equiv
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Quaternion
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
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
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.StructureGroupoid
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
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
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
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.IsLocalHomeomorph
import Mathlib.Topology.OpenPartialHomeomorph.Constructions
import Mathlib.Topology.Order.LowerUpperTopology
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_MeasureTheory_hasSum_setIntegral_preimage_mul_zpow_of_integrable_mul_zpow

set_option autoImplicit false

open MeasureTheory

namespace ShellDecomp

variable {Ω : Type*} [MeasurableSpace Ω]

theorem measurable_const_zpow (c : ℂ) {E : Ω → ℤ} (hE : Measurable E) :
    Measurable fun ω => c ^ E ω :=
  (measurable_of_countable fun n : ℤ => c ^ n).comp hE

theorem measurableSet_fiber {E : Ω → ℤ} (hE : Measurable E) (n : ℤ) :
    MeasurableSet (E ⁻¹' {n}) :=
  hE (measurableSet_singleton n)

omit [MeasurableSpace Ω] in
theorem iUnion_fiber (E : Ω → ℤ) : (⋃ n : ℤ, E ⁻¹' {n}) = Set.univ := by
  ext ω; simp

omit [MeasurableSpace Ω] in

theorem norm_mul_zpow (G : Ω → ℂ) (E : Ω → ℤ) {Y : ℂ} {r : ℝ} (hY : ‖Y‖ = r) (ω : Ω) :
    ‖G ω * Y ^ E ω‖ = ‖G ω‖ * r ^ E ω := by
  rw [norm_mul, norm_zpow, hY]

theorem aestronglyMeasurable_of_mul_zpow (ρ : Measure Ω) {E : Ω → ℤ} (hE : Measurable E)
    (G : Ω → ℂ) {r : ℝ} (hr : 0 < r)
    (hG : AEStronglyMeasurable (fun ω => G ω * (r : ℂ) ^ E ω) ρ) :
    AEStronglyMeasurable G ρ := by
  have hne : ∀ ω, ((r : ℂ) ^ E ω) ≠ 0 := fun ω =>
    zpow_ne_zero _ (by exact_mod_cast hr.ne')
  have h2 : AEStronglyMeasurable (fun ω => ((r : ℂ) ^ E ω)⁻¹) ρ :=
    (measurable_const_zpow (r : ℂ) hE).inv.aestronglyMeasurable
  have := hG.mul h2
  refine this.congr (Filter.Eventually.of_forall fun ω => ?_)
  show G ω * (r : ℂ) ^ E ω * ((r : ℂ) ^ E ω)⁻¹ = G ω
  rw [mul_assoc, mul_inv_cancel₀ (hne ω), mul_one]

theorem integrable_mul_zpow_of_norm_eq (ρ : Measure Ω) {E : Ω → ℤ} (hE : Measurable E)
    (G : Ω → ℂ) {r : ℝ} (hr : 0 < r)
    (hG : Integrable (fun ω => G ω * (r : ℂ) ^ E ω) ρ) {Y : ℂ} (hY : ‖Y‖ = r) :
    Integrable (fun ω => G ω * Y ^ E ω) ρ := by
  have hGm : AEStronglyMeasurable G ρ := aestronglyMeasurable_of_mul_zpow ρ hE G hr hG.1
  have hm : AEStronglyMeasurable (fun ω => G ω * Y ^ E ω) ρ :=
    hGm.mul (measurable_const_zpow Y hE).aestronglyMeasurable
  refine hG.congr' hm (Filter.Eventually.of_forall fun ω => ?_)
  have hr' : ‖(r : ℂ)‖ = r := by
    rw [Complex.norm_real, Real.norm_eq_abs, abs_of_pos hr]
  rw [norm_mul_zpow G E hr', norm_mul_zpow G E hY]

theorem integrable_norm_mul_zpow (ρ : Measure Ω) {E : Ω → ℤ}
    (G : Ω → ℂ) {r : ℝ} (hr : 0 < r)
    (hG : Integrable (fun ω => G ω * (r : ℂ) ^ E ω) ρ) :
    Integrable (fun ω => ‖G ω‖ * r ^ E ω) ρ := by
  have hr' : ‖(r : ℂ)‖ = r := by
    rw [Complex.norm_real, Real.norm_eq_abs, abs_of_pos hr]
  have := hG.norm
  refine this.congr (Filter.Eventually.of_forall fun ω => ?_)
  exact norm_mul_zpow G E hr' ω

end ShellDecomp

open ShellDecomp in

theorem solution
    {Ω : Type*} [MeasurableSpace Ω] (ρ : Measure Ω) (E : Ω → ℤ) (hE : Measurable E)
    (G : Ω → ℂ) {r : ℝ} (hr : 0 < r)
    (hG : Integrable (fun ω => G ω * (r : ℂ) ^ E ω) ρ) :
    HasSum (fun n : ℤ => (∫ ω in E ⁻¹' {n}, ‖G ω‖ ∂ρ) * r ^ n) (∫ ω, ‖G ω‖ * r ^ E ω ∂ρ) ∧
    (Summable fun n : ℤ => ‖∫ ω in E ⁻¹' {n}, G ω ∂ρ‖ * r ^ n) ∧
    ∀ Y : ℂ, ‖Y‖ = r →
      Integrable (fun ω => G ω * Y ^ E ω) ρ ∧
      HasSum (fun n : ℤ => (∫ ω in E ⁻¹' {n}, G ω ∂ρ) * Y ^ n) (∫ ω, G ω * Y ^ E ω ∂ρ) := by
  have hms : ∀ n : ℤ, MeasurableSet (E ⁻¹' {n}) := measurableSet_fiber hE
  have hdisj : Pairwise (Function.onFun Disjoint fun n : ℤ => E ⁻¹' {n}) := pairwise_disjoint_fiber E

  have hreal : HasSum (fun n : ℤ => (∫ ω in E ⁻¹' {n}, ‖G ω‖ ∂ρ) * r ^ n)
      (∫ ω, ‖G ω‖ * r ^ E ω ∂ρ) := by
    have hint : Integrable (fun ω => ‖G ω‖ * r ^ E ω) ρ := integrable_norm_mul_zpow ρ G hr hG
    have h := hasSum_integral_iUnion (μ := ρ) (f := fun ω => ‖G ω‖ * r ^ E ω) hms hdisj
      (by rw [iUnion_fiber]; exact hint.integrableOn)
    rw [iUnion_fiber, Measure.restrict_univ] at h
    refine h.congr_fun fun n => ?_

    have : ∫ ω in E ⁻¹' {n}, ‖G ω‖ * r ^ E ω ∂ρ = ∫ ω in E ⁻¹' {n}, ‖G ω‖ * r ^ n ∂ρ := by
      refine setIntegral_congr_fun (hms n) fun ω hω => ?_
      have hn : E ω = n := by simpa using hω
      simp only [hn]
    rw [this, integral_mul_const]
  refine ⟨hreal, ?_, ?_⟩
  ·
    refine Summable.of_nonneg_of_le (fun n => mul_nonneg (norm_nonneg _) (zpow_nonneg hr.le n))
      (fun n => ?_) hreal.summable
    exact mul_le_mul_of_nonneg_right (norm_integral_le_integral_norm _) (zpow_nonneg hr.le n)
  ·
    intro Y hY
    have hint : Integrable (fun ω => G ω * Y ^ E ω) ρ := integrable_mul_zpow_of_norm_eq ρ hE G hr hG hY
    refine ⟨hint, ?_⟩
    have h := hasSum_integral_iUnion (μ := ρ) (f := fun ω => G ω * Y ^ E ω) hms hdisj
      (by rw [iUnion_fiber]; exact hint.integrableOn)
    rw [iUnion_fiber, Measure.restrict_univ] at h
    refine h.congr_fun fun n => ?_
    have : ∫ ω in E ⁻¹' {n}, G ω * Y ^ E ω ∂ρ = ∫ ω in E ⁻¹' {n}, G ω * Y ^ n ∂ρ := by
      refine setIntegral_congr_fun (hms n) fun ω hω => ?_
      have hn : E ω = n := by simpa using hω
      simp only [hn]
    rw [this, integral_mul_const]

end S_MeasureTheory_hasSum_setIntegral_preimage_mul_zpow_of_integrable_mul_zpow
end P2MW

-- merged from Theorems/Thm_MeasureTheory_hasSum_setIntegral_preimage_mul_zpow_of_integrable_mul_zpow.lean
section
set_option autoImplicit false

open MeasureTheory

theorem MeasureTheory.hasSum_setIntegral_preimage_mul_zpow_of_integrable_mul_zpow
    {Ω : Type*} [MeasurableSpace Ω] (ρ : Measure Ω) (E : Ω → ℤ) (hE : Measurable E)
    (G : Ω → ℂ) {r : ℝ} (hr : 0 < r)
    (hG : Integrable (fun ω => G ω * (r : ℂ) ^ E ω) ρ) :
    HasSum (fun n : ℤ => (∫ ω in E ⁻¹' {n}, ‖G ω‖ ∂ρ) * r ^ n) (∫ ω, ‖G ω‖ * r ^ E ω ∂ρ) ∧
    (Summable fun n : ℤ => ‖∫ ω in E ⁻¹' {n}, G ω ∂ρ‖ * r ^ n) ∧
    ∀ Y : ℂ, ‖Y‖ = r →
      Integrable (fun ω => G ω * Y ^ E ω) ρ ∧
      HasSum (fun n : ℤ => (∫ ω in E ⁻¹' {n}, G ω ∂ρ) * Y ^ n) (∫ ω, G ω * Y ^ E ω ∂ρ) := by p2m_exact_reverting @_root_.P2MW.S_MeasureTheory_hasSum_setIntegral_preimage_mul_zpow_of_integrable_mul_zpow.solution

end
