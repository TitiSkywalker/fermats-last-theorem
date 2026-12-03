import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Countable
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.Primrec.Basic
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.MeasureTheory.Measure.Typeclasses.ZeroOne
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Grade
import Mathlib.Probability.Distributions.Gaussian.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Nonarchimedean.TotallyDisconnected
import Mathlib.Topology.Connected.Separation
import Mathlib.Topology.EMetricSpace.Paracompact
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.MetricSpace.Ultra.TotallySeparated
import Mathlib.Topology.Order.Completion
import Mathlib.Topology.Order.LawsonTopology
import Mathlib.Topology.Order.Priestley
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.Separation.Lemmas
import Mathlib.Topology.Separation.LinearUpperLowerSetTopology
import Mathlib.Topology.Sheaves.Init
import Mathlib.Topology.UniformSpace.Uniformizable
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.MonCat.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Filtered
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Limits.Preserves.FunctorCategory
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.Closed.Types
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.ExternalProduct.Basic
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Limits.Preserves
import Mathlib.CategoryTheory.Products.Associator
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Completion
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Interval.Basic
import Mathlib.Probability.Distributions.Gaussian.Real
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Compactness.Paracompact
import Mathlib.Topology.Order.ScottTopology
import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Topology.Separation.Profinite
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_MeasureTheory_integral_mul_eq_integral_mul_of_integral_subgroup_translate_eq_one

set_option autoImplicit false
set_option linter.unusedSectionVars false

open MeasureTheory TopologicalSpace Filter Set
open scoped ENNReal NNReal Topology

namespace P2mSectionIntegral

section Setup

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  [MeasurableSpace G] [BorelSpace G]
  (T : Subgroup G) [MeasurableSpace T] [BorelSpace T]

theorem measurable_subgroup_mul [SecondCountableTopology G] :
    Measurable fun p : G × T => ((p.2 : G) * p.1) := by
  have hc : Continuous fun p : G × T => ((p.2 : G) * p.1) :=
    (continuous_subtype_val.comp continuous_snd).mul continuous_fst
  exact hc.measurable

theorem measurable_comp_subgroup_mul [SecondCountableTopology G] {w : G → ℝ} (hw : Measurable w) :
    Measurable fun p : G × T => w ((p.2 : G) * p.1) :=
  hw.comp (measurable_subgroup_mul T)

theorem measurable_fibre {w : G → ℝ} (hw : Measurable w) (x : G) :
    Measurable fun t : T => w ((t : G) * x) :=
  hw.comp ((continuous_subtype_val.mul continuous_const).measurable)

end Setup

section Main

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [LocallyCompactSpace G]
  [SecondCountableTopology G] [MeasurableSpace G] [BorelSpace G]
  (T : Subgroup G) [MeasurableSpace T] [BorelSpace T]
  (μ : Measure G) (τ : Measure T)

theorem lintegral_fibre_eq_one {w : G → ℝ} (hw0 : ∀ x, 0 ≤ w x) (hw : Measurable w) {x : G}
    (h : ∫ t : T, w ((t : G) * x) ∂τ = 1) :
    ∫⁻ t : T, ENNReal.ofReal (w ((t : G) * x)) ∂τ = 1 := by
  rw [integral_eq_lintegral_of_nonneg_ae (Eventually.of_forall fun t => hw0 _)
    (measurable_fibre T hw x).aestronglyMeasurable] at h
  exact (ENNReal.toReal_eq_one_iff _).1 h

variable [μ.IsHaarMeasure] [τ.IsHaarMeasure] [τ.IsInvInvariant] (hT : IsClosed (T : Set G))
include hT

theorem sigmaCompactSpace_subgroup : SigmaCompactSpace T :=
  hT.isClosedEmbedding_subtypeVal.sigmaCompactSpace

theorem sFinite_tau : SFinite τ := by
  haveI := sigmaCompactSpace_subgroup T hT
  infer_instance

theorem lintegral_enorm_mul_lt_top (F : G → ℂ) (hFm : Measurable F) {C : ℝ} (hFb : ∀ x, ‖F x‖ ≤ C)
    (hFT : ∀ (t : T) (x : G), F ((t : G) * x) = F x)
    (w : G → ℝ) (hw0 : ∀ x, 0 ≤ w x) (hwm : Measurable w) (hwc : HasCompactSupport w)
    (hw1 : ∀ x, F x ≠ 0 → ∫ t : T, w ((t : G) * x) ∂τ = 1) :
    ∫⁻ x, ‖F x‖ₑ * ENNReal.ofReal (w x) ∂μ < ∞ := by
  haveI := sFinite_tau T τ hT

  obtain ⟨U, hUo, hCU, hUc⟩ := exists_isOpen_superset_and_isCompact_closure hwc.isCompact
  obtain ⟨V₀, hV₀, hV₀U⟩ := compact_open_separated_mul_left hwc.isCompact hUo hCU
  obtain ⟨V, hVV₀, hVo, h1V⟩ := mem_nhds_iff.1 hV₀

  set m : ℝ≥0∞ := min (τ ((Subtype.val : T → G) ⁻¹' V)) 1 with hm
  have hm_pos : m ≠ 0 := by
    have h1 : (τ ((Subtype.val : T → G) ⁻¹' V)) ≠ 0 :=
      ((hVo.preimage continuous_subtype_val).measure_pos τ ⟨⟨1, T.one_mem⟩, h1V⟩).ne'
    simp [hm, h1]
  have hm_top : m ≠ ∞ := by simp [hm]
  have hm_le_one : m ≤ 1 := min_le_right _ _

  let Φ₀ : G → ℝ≥0∞ := fun x => ∫⁻ t : T, U.indicator 1 ((t : G) * x) ∂τ
  have hΦ₀ : ∀ x ∈ tsupport w, m ≤ Φ₀ x := by
    intro x hx
    have hsub : (Subtype.val : T → G) ⁻¹' V ⊆ (fun t : T => (t : G) * x) ⁻¹' U := by
      intro t ht
      exact hV₀U (Set.mul_mem_mul (hVV₀ ht) hx)
    calc m ≤ τ ((Subtype.val : T → G) ⁻¹' V) := min_le_left _ _
      _ ≤ τ ((fun t : T => (t : G) * x) ⁻¹' U) := measure_mono hsub
      _ = Φ₀ x := by
        have hUx : MeasurableSet ((fun t : T => (t : G) * x) ⁻¹' U) :=
          measurableSet_preimage ((continuous_subtype_val.mul continuous_const).measurable)
            hUo.measurableSet
        simp only [Φ₀]
        rw [← lintegral_indicator_one hUx]
        rfl

  have hUind : Measurable (U.indicator (1 : G → ℝ≥0∞)) :=
    (measurable_one.indicator hUo.measurableSet)
  have hint2 : Measurable fun p : G × T =>
      ‖F p.1‖ₑ * ENNReal.ofReal (w p.1) * U.indicator 1 ((p.2 : G) * p.1) :=
    ((hFm.comp measurable_fst).enorm.mul
      (ENNReal.measurable_ofReal.comp (hwm.comp measurable_fst))).mul
      (hUind.comp (measurable_subgroup_mul T))

  have step1 : ∫⁻ x, ‖F x‖ₑ * ENNReal.ofReal (w x) ∂μ ≤
      m⁻¹ * ∫⁻ x, ‖F x‖ₑ * ENNReal.ofReal (w x) * Φ₀ x ∂μ := by
    rw [← lintegral_const_mul' _ _ (ENNReal.inv_ne_top.2 hm_pos)]
    refine lintegral_mono fun x => ?_
    by_cases hx : x ∈ tsupport w
    · have h1 : (1 : ℝ≥0∞) ≤ m⁻¹ * Φ₀ x := by
        calc (1 : ℝ≥0∞) = m⁻¹ * m := (ENNReal.inv_mul_cancel hm_pos hm_top).symm
          _ ≤ m⁻¹ * Φ₀ x := mul_le_mul_right (hΦ₀ x hx) _
      calc ‖F x‖ₑ * ENNReal.ofReal (w x) = ‖F x‖ₑ * ENNReal.ofReal (w x) * 1 := (mul_one _).symm
        _ ≤ ‖F x‖ₑ * ENNReal.ofReal (w x) * (m⁻¹ * Φ₀ x) := mul_le_mul_right h1 _
        _ = m⁻¹ * (‖F x‖ₑ * ENNReal.ofReal (w x) * Φ₀ x) := by ring
    · rw [image_eq_zero_of_notMem_tsupport hx]
      simp

  have step2 : ∫⁻ x, ‖F x‖ₑ * ENNReal.ofReal (w x) * Φ₀ x ∂μ =
      ∫⁻ x, ‖F x‖ₑ * U.indicator 1 x * ∫⁻ t : T, ENNReal.ofReal (w ((t : G) * x)) ∂τ ∂μ := by
    calc ∫⁻ x, ‖F x‖ₑ * ENNReal.ofReal (w x) * Φ₀ x ∂μ
        = ∫⁻ x, ∫⁻ t : T, ‖F x‖ₑ * ENNReal.ofReal (w x) * U.indicator 1 ((t : G) * x) ∂τ ∂μ := by
          refine lintegral_congr fun x => ?_
          rw [lintegral_const_mul' _ _ (ENNReal.mul_ne_top enorm_ne_top ENNReal.ofReal_ne_top)]
      _ = ∫⁻ t : T, ∫⁻ x, ‖F x‖ₑ * ENNReal.ofReal (w x) * U.indicator 1 ((t : G) * x) ∂μ ∂τ :=
          lintegral_lintegral_swap hint2.aemeasurable
      _ = ∫⁻ t : T, ∫⁻ x, ‖F x‖ₑ * ENNReal.ofReal (w ((t : G)⁻¹ * x)) * U.indicator 1 x ∂μ ∂τ := by
          refine lintegral_congr fun t => ?_
          have := lintegral_mul_left_eq_self (μ := μ)
            (fun x => ‖F ((t : G)⁻¹ * x)‖ₑ * ENNReal.ofReal (w ((t : G)⁻¹ * x)) * U.indicator 1 x) (t : G)
          simp only [inv_mul_cancel_left] at this
          rw [this]
          refine lintegral_congr fun x => ?_
          have hF : F ((t : G)⁻¹ * x) = F x := by
            have := hFT t⁻¹ x
            simpa using this
          rw [hF]
      _ = ∫⁻ t : T, ∫⁻ x, ‖F x‖ₑ * ENNReal.ofReal (w ((t : G) * x)) * U.indicator 1 x ∂μ ∂τ := by
          rw [← lintegral_inv_eq_self]
          simp
      _ = ∫⁻ x, ∫⁻ t : T, ‖F x‖ₑ * ENNReal.ofReal (w ((t : G) * x)) * U.indicator 1 x ∂τ ∂μ := by
          refine (lintegral_lintegral_swap ?_).symm
          exact (((hFm.comp measurable_fst).enorm.mul
            (ENNReal.measurable_ofReal.comp (hwm.comp (measurable_subgroup_mul T)))).mul
            (hUind.comp measurable_fst)).aemeasurable
      _ = ∫⁻ x, ‖F x‖ₑ * U.indicator 1 x * ∫⁻ t : T, ENNReal.ofReal (w ((t : G) * x)) ∂τ ∂μ := by
          refine lintegral_congr fun x => ?_
          rw [← lintegral_const_mul' _ _
            (ENNReal.mul_ne_top enorm_ne_top (by by_cases hxU : x ∈ U <;> simp [hxU]))]
          refine lintegral_congr fun t => ?_
          ring

  have step3 : ∫⁻ x, ‖F x‖ₑ * U.indicator 1 x * ∫⁻ t : T, ENNReal.ofReal (w ((t : G) * x)) ∂τ ∂μ ≤
      ∫⁻ x, U.indicator (fun _ => (‖C‖₊ : ℝ≥0∞)) x ∂μ := by
    refine lintegral_mono fun x => ?_
    by_cases hF : F x = 0
    · simp [hF]
    · rw [lintegral_fibre_eq_one T τ hw0 hwm (hw1 x hF), mul_one]
      by_cases hxU : x ∈ U
      · rw [Set.indicator_of_mem hxU, Set.indicator_of_mem hxU, Pi.one_apply, mul_one]
        have h : ‖F x‖₊ ≤ ‖C‖₊ := by
          rw [← NNReal.coe_le_coe, coe_nnnorm, coe_nnnorm]
          exact (hFb x).trans (Real.le_norm_self C)
        exact enorm_le_coe.2 h
      · simp [hxU]
  have step4 : ∫⁻ x, U.indicator (fun _ => (‖C‖₊ : ℝ≥0∞)) x ∂μ < ∞ := by
    rw [lintegral_indicator_const hUo.measurableSet]
    exact ENNReal.mul_lt_top ENNReal.coe_lt_top
      ((measure_mono subset_closure).trans_lt hUc.measure_lt_top)
  calc ∫⁻ x, ‖F x‖ₑ * ENNReal.ofReal (w x) ∂μ
      ≤ m⁻¹ * ∫⁻ x, ‖F x‖ₑ * ENNReal.ofReal (w x) * Φ₀ x ∂μ := step1
    _ ≤ m⁻¹ * ∫⁻ x, U.indicator (fun _ => (‖C‖₊ : ℝ≥0∞)) x ∂μ := by
        rw [step2]; exact mul_le_mul_right step3 _
    _ < ∞ := ENNReal.mul_lt_top (ENNReal.inv_lt_top.2 (pos_iff_ne_zero.2 hm_pos)) step4

omit [μ.IsHaarMeasure] [τ.IsHaarMeasure] [τ.IsInvInvariant] hT in

theorem enorm_integrand (F : G → ℂ) (w₁ w₂ : G → ℝ) (hw₁ : ∀ x, 0 ≤ w₁ x) (hw₂ : ∀ x, 0 ≤ w₂ x)
    (x y : G) :
    ‖F x * (w₁ x : ℂ) * (w₂ y : ℂ)‖ₑ = ‖F x‖ₑ * ENNReal.ofReal (w₁ x) * ENNReal.ofReal (w₂ y) := by
  have h1 : ‖(w₁ x : ℂ)‖ₑ = ENNReal.ofReal (w₁ x) := by
    rw [← ofReal_norm, Complex.norm_real, Real.norm_of_nonneg (hw₁ x)]
  have h2 : ‖(w₂ y : ℂ)‖ₑ = ENNReal.ofReal (w₂ y) := by
    rw [← ofReal_norm, Complex.norm_real, Real.norm_of_nonneg (hw₂ y)]
  rw [enorm_mul, enorm_mul, h1, h2]

omit [μ.IsHaarMeasure] [τ.IsHaarMeasure] [τ.IsInvInvariant] hT in
theorem measurable_integrand (F : G → ℂ) (hFm : Measurable F) (w₁ w₂ : G → ℝ)
    (hw₁ : Measurable w₁) (hw₂ : Measurable w₂) :
    Measurable (Function.uncurry fun (x : G) (t : T) =>
      F x * (w₁ x : ℂ) * (w₂ ((t : G) * x) : ℂ)) :=
  ((hFm.comp measurable_fst).mul
    (Complex.measurable_ofReal.comp (hw₁.comp measurable_fst))).mul
    (Complex.measurable_ofReal.comp (measurable_comp_subgroup_mul T hw₂))

theorem integrable_integrand (F : G → ℂ) (hFm : Measurable F) {C : ℝ} (hFb : ∀ x, ‖F x‖ ≤ C)
    (hFT : ∀ (t : T) (x : G), F ((t : G) * x) = F x)
    (w₁ w₂ : G → ℝ) (hw₁0 : ∀ x, 0 ≤ w₁ x) (hw₁m : Measurable w₁) (hw₁c : HasCompactSupport w₁)
    (hw₁1 : ∀ x, F x ≠ 0 → ∫ t : T, w₁ ((t : G) * x) ∂τ = 1)
    (hw₂0 : ∀ x, 0 ≤ w₂ x) (hw₂m : Measurable w₂)
    (hw₂1 : ∀ x, F x ≠ 0 → ∫ t : T, w₂ ((t : G) * x) ∂τ = 1) :
    Integrable (Function.uncurry fun (x : G) (t : T) =>
      F x * (w₁ x : ℂ) * (w₂ ((t : G) * x) : ℂ)) (μ.prod τ) := by
  haveI := sFinite_tau T τ hT
  have hmeas := measurable_integrand T F hFm w₁ w₂ hw₁m hw₂m
  refine ⟨hmeas.aestronglyMeasurable, ?_⟩
  rw [hasFiniteIntegral_iff_enorm, lintegral_prod _ hmeas.enorm.aemeasurable]
  calc ∫⁻ x, ∫⁻ t : T, ‖Function.uncurry (fun (x : G) (t : T) =>
          F x * (w₁ x : ℂ) * (w₂ ((t : G) * x) : ℂ)) (x, t)‖ₑ ∂τ ∂μ
      = ∫⁻ x, ‖F x‖ₑ * ENNReal.ofReal (w₁ x) *
          ∫⁻ t : T, ENNReal.ofReal (w₂ ((t : G) * x)) ∂τ ∂μ := by
        refine lintegral_congr fun x => ?_
        rw [← lintegral_const_mul' _ _ (ENNReal.mul_ne_top enorm_ne_top ENNReal.ofReal_ne_top)]
        refine lintegral_congr fun t => ?_
        exact enorm_integrand F w₁ w₂ hw₁0 hw₂0 x _
    _ = ∫⁻ x, ‖F x‖ₑ * ENNReal.ofReal (w₁ x) ∂μ := by
        refine lintegral_congr fun x => ?_
        by_cases hF : F x = 0
        · simp [hF]
        · rw [lintegral_fibre_eq_one T τ hw₂0 hw₂m (hw₂1 x hF), mul_one]
    _ < ∞ := lintegral_enorm_mul_lt_top T μ τ hT F hFm hFb hFT w₁ hw₁0 hw₁m hw₁c hw₁1

theorem integral_eq_integral_integral (F : G → ℂ) (hFm : Measurable F) {C : ℝ} (hFb : ∀ x, ‖F x‖ ≤ C)
    (hFT : ∀ (t : T) (x : G), F ((t : G) * x) = F x)
    (w₁ w₂ : G → ℝ) (hw₁0 : ∀ x, 0 ≤ w₁ x) (hw₁m : Measurable w₁) (hw₁c : HasCompactSupport w₁)
    (hw₁1 : ∀ x, F x ≠ 0 → ∫ t : T, w₁ ((t : G) * x) ∂τ = 1)
    (hw₂0 : ∀ x, 0 ≤ w₂ x) (hw₂m : Measurable w₂)
    (hw₂1 : ∀ x, F x ≠ 0 → ∫ t : T, w₂ ((t : G) * x) ∂τ = 1) :
    ∫ x, F x * (w₁ x : ℂ) ∂μ =
      ∫ t : T, ∫ x, F x * (w₁ x : ℂ) * (w₂ ((t : G) * x) : ℂ) ∂μ ∂τ := by
  haveI := sFinite_tau T τ hT
  calc ∫ x, F x * (w₁ x : ℂ) ∂μ
      = ∫ x, F x * (w₁ x : ℂ) * ((∫ t : T, w₂ ((t : G) * x) ∂τ : ℝ) : ℂ) ∂μ := by
        refine integral_congr_ae (Eventually.of_forall fun x => ?_)
        by_cases hF : F x = 0
        · simp [hF]
        · simp [hw₂1 x hF]
    _ = ∫ x, ∫ t : T, F x * (w₁ x : ℂ) * (w₂ ((t : G) * x) : ℂ) ∂τ ∂μ := by
        refine integral_congr_ae (Eventually.of_forall fun x => ?_)
        simp only
        rw [integral_const_mul, integral_complex_ofReal]
    _ = ∫ t : T, ∫ x, F x * (w₁ x : ℂ) * (w₂ ((t : G) * x) : ℂ) ∂μ ∂τ :=
        integral_integral_swap
          (integrable_integrand T μ τ hT F hFm hFb hFT w₁ w₂ hw₁0 hw₁m hw₁c hw₁1 hw₂0 hw₂m hw₂1)

theorem integral_mul_eq_integral_mul (F : G → ℂ) (hFm : Measurable F) {C : ℝ} (hFb : ∀ x, ‖F x‖ ≤ C)
    (hFT : ∀ (t : T) (x : G), F ((t : G) * x) = F x)
    (w₁ w₂ : G → ℝ) (hw₁0 : ∀ x, 0 ≤ w₁ x) (hw₁m : Measurable w₁) (hw₁c : HasCompactSupport w₁)
    (hw₁1 : ∀ x, F x ≠ 0 → ∫ t : T, w₁ ((t : G) * x) ∂τ = 1)
    (hw₂0 : ∀ x, 0 ≤ w₂ x) (hw₂m : Measurable w₂) (hw₂c : HasCompactSupport w₂)
    (hw₂1 : ∀ x, F x ≠ 0 → ∫ t : T, w₂ ((t : G) * x) ∂τ = 1) :
    ∫ x, F x * (w₁ x : ℂ) ∂μ = ∫ x, F x * (w₂ x : ℂ) ∂μ := by
  rw [integral_eq_integral_integral T μ τ hT F hFm hFb hFT w₁ w₂ hw₁0 hw₁m hw₁c hw₁1 hw₂0 hw₂m hw₂1,
    integral_eq_integral_integral T μ τ hT F hFm hFb hFT w₂ w₁ hw₂0 hw₂m hw₂c hw₂1 hw₁0 hw₁m hw₁1]

  calc ∫ t : T, ∫ x, F x * (w₁ x : ℂ) * (w₂ ((t : G) * x) : ℂ) ∂μ ∂τ
      = ∫ t : T, ∫ x, F x * (w₁ ((t : G)⁻¹ * x) : ℂ) * (w₂ x : ℂ) ∂μ ∂τ := by
        refine integral_congr_ae (Eventually.of_forall fun t => ?_)
        have h := integral_mul_left_eq_self (μ := μ)
          (fun x => F ((t : G)⁻¹ * x) * (w₁ ((t : G)⁻¹ * x) : ℂ) * (w₂ x : ℂ)) (t : G)
        simp only [inv_mul_cancel_left] at h
        simp only
        rw [h]
        refine integral_congr_ae (Eventually.of_forall fun x => ?_)
        have hF : F ((t : G)⁻¹ * x) = F x := by simpa using hFT t⁻¹ x
        simp only [hF]
    _ = ∫ t : T, ∫ x, F x * (w₁ ((t : G) * x) : ℂ) * (w₂ x : ℂ) ∂μ ∂τ := by
        have h := integral_inv_eq_self
          (fun t : T => ∫ x, F x * (w₁ ((t : G) * x) : ℂ) * (w₂ x : ℂ) ∂μ) τ
        simp only [Subgroup.coe_inv] at h
        exact h
    _ = ∫ t : T, ∫ x, F x * (w₂ x : ℂ) * (w₁ ((t : G) * x) : ℂ) ∂μ ∂τ := by
        refine integral_congr_ae (Eventually.of_forall fun t => ?_)
        refine integral_congr_ae (Eventually.of_forall fun x => ?_)
        ring

end Main

end P2mSectionIntegral

theorem solution
    {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [LocallyCompactSpace G]
    [SecondCountableTopology G] [MeasurableSpace G] [BorelSpace G]
    (T : Subgroup G) (hT : IsClosed (T : Set G)) [MeasurableSpace T] [BorelSpace T]
    (μ : Measure G) [μ.IsHaarMeasure] (τ : Measure T) [τ.IsHaarMeasure] [τ.IsInvInvariant]
    (F : G → ℂ) (hFm : Measurable F) (hFb : ∃ C : ℝ, ∀ x, ‖F x‖ ≤ C)
    (hFT : ∀ (t : T) (x : G), F ((t : G) * x) = F x)
    (w₁ w₂ : G → ℝ)
    (hw₁ : (∀ x, 0 ≤ w₁ x) ∧ Measurable w₁ ∧ HasCompactSupport w₁ ∧
      ∀ x, F x ≠ 0 → ∫ t : T, w₁ ((t : G) * x) ∂τ = 1)
    (hw₂ : (∀ x, 0 ≤ w₂ x) ∧ Measurable w₂ ∧ HasCompactSupport w₂ ∧
      ∀ x, F x ≠ 0 → ∫ t : T, w₂ ((t : G) * x) ∂τ = 1) :
    ∫ x, F x * (w₁ x : ℂ) ∂μ = ∫ x, F x * (w₂ x : ℂ) ∂μ := by
  obtain ⟨C, hC⟩ := hFb
  exact P2mSectionIntegral.integral_mul_eq_integral_mul T μ τ hT F hFm hC hFT w₁ w₂ hw₁.1 hw₁.2.1
    hw₁.2.2.1 hw₁.2.2.2 hw₂.1 hw₂.2.1 hw₂.2.2.1 hw₂.2.2.2

end S_MeasureTheory_integral_mul_eq_integral_mul_of_integral_subgroup_translate_eq_one
end P2MW

-- merged from Theorems/Thm_MeasureTheory_integral_mul_eq_integral_mul_of_integral_subgroup_translate_eq_one.lean
section
set_option autoImplicit false

open MeasureTheory

theorem MeasureTheory.integral_mul_eq_integral_mul_of_integral_subgroup_translate_eq_one
    {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [LocallyCompactSpace G]
    [SecondCountableTopology G] [MeasurableSpace G] [BorelSpace G]
    (T : Subgroup G) (hT : IsClosed (T : Set G)) [MeasurableSpace T] [BorelSpace T]
    (μ : Measure G) [μ.IsHaarMeasure] (τ : Measure T) [τ.IsHaarMeasure] [τ.IsInvInvariant]
    (F : G → ℂ) (hFm : Measurable F) (hFb : ∃ C : ℝ, ∀ x, ‖F x‖ ≤ C)
    (hFT : ∀ (t : T) (x : G), F ((t : G) * x) = F x)
    (w₁ w₂ : G → ℝ)
    (hw₁ : (∀ x, 0 ≤ w₁ x) ∧ Measurable w₁ ∧ HasCompactSupport w₁ ∧
      ∀ x, F x ≠ 0 → ∫ t : T, w₁ ((t : G) * x) ∂τ = 1)
    (hw₂ : (∀ x, 0 ≤ w₂ x) ∧ Measurable w₂ ∧ HasCompactSupport w₂ ∧
      ∀ x, F x ≠ 0 → ∫ t : T, w₂ ((t : G) * x) ∂τ = 1) :
    ∫ x, F x * (w₁ x : ℂ) ∂μ = ∫ x, F x * (w₂ x : ℂ) ∂μ := by p2m_exact_reverting @_root_.P2MW.S_MeasureTheory_integral_mul_eq_integral_mul_of_integral_subgroup_translate_eq_one.solution

end
