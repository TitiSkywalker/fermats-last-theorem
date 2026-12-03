import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp.Completion
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Countable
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
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Grade
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Nonarchimedean.TotallyDisconnected
import Mathlib.Topology.Compactness.Paracompact
import Mathlib.Topology.Connected.Separation
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.MetricSpace.Ultra.TotallySeparated
import Mathlib.Topology.Order.Completion
import Mathlib.Topology.Order.LawsonTopology
import Mathlib.Topology.Order.Priestley
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.Separation.Lemmas
import Mathlib.Topology.Separation.LinearUpperLowerSetTopology
import Mathlib.Topology.UniformSpace.Uniformizable
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Group.HomCompletion
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Category.Bipointed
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
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Completion
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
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
import Mathlib.Topology.Order.ScottTopology
import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Topology.Separation.Profinite
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_MeasureTheory_exists_section_integral_mul_eq_sum_div_of_forall_eq_of_forall_exists

set_option autoImplicit false

open MeasureTheory
open scoped ENNReal

namespace LevelNCoset

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [MeasurableSpace G] [BorelSpace G]

theorem exists_section (μ : Measure G) [μ.IsMulLeftInvariant] (U : Set G)
    (hUo : IsOpen U) (hUc : IsCompact U) (hμUtop : μ U ≠ ⊤)
    (h1U : (1 : G) ∈ U) (hUmul : ∀ a ∈ U, ∀ b ∈ U, a * b ∈ U) (hUinv : ∀ a ∈ U, a⁻¹ ∈ U)
    (T : Subgroup G) (hT : IsClosed (T : Set G)) [MeasurableSpace T] [BorelSpace T]
    (τ : Measure T) [τ.IsMulRightInvariant] [IsFiniteMeasureOnCompacts τ] [τ.IsOpenPosMeasure]
    (ψ : G → ℂ) (hψ : ∀ t ∈ T, ∀ x : G, ∀ u ∈ U, ψ (t * x * u) = ψ x)
    (S : Finset G)
    (hS : ∀ s ∈ S, ∀ s' ∈ S, ∀ t ∈ T, ∀ u ∈ U, s' = t * s * u → s' = s)
    (hcov : ∀ x, ψ x ≠ 0 → ∃ s ∈ S, ∃ t ∈ T, ∃ u ∈ U, x = t * s * u) :
    ∃ w : G → ℝ, (∀ x, 0 ≤ w x) ∧ Measurable w ∧ HasCompactSupport w ∧
      (∀ x, ψ x ≠ 0 → ∫ t : T, w ((t : G) * x) ∂τ = 1) ∧
      ∫ x, ψ x * (w x : ℂ) ∂μ =
        ∑ s ∈ S, ψ s * ((μ U).toReal : ℂ) / ((τ {t : T | s⁻¹ * (t : G) * s ∈ U}).toReal : ℂ) := by
  classical
  have hTemb : Topology.IsClosedEmbedding ((↑) : T → G) := hT.isClosedEmbedding_subtypeVal

  have hst : ∀ s : G,
      IsOpen {t : T | s⁻¹ * (t : G) * s ∈ U} ∧ IsCompact {t : T | s⁻¹ * (t : G) * s ∈ U} := by
    intro s
    have hφ : IsCompact ((fun y : G => s⁻¹ * y * s) ⁻¹' U) :=
      ((Homeomorph.mulLeft s⁻¹).trans (Homeomorph.mulRight s)).isCompact_preimage.2 hUc
    exact ⟨hUo.preimage ((continuous_const.mul continuous_subtype_val).mul continuous_const),
      hTemb.isCompact_preimage hφ⟩
  have hm : ∀ s : G, 0 < (τ {t : T | s⁻¹ * (t : G) * s ∈ U}).toReal := fun s =>
    ENNReal.toReal_pos ((hst s).1.measure_ne_zero τ ⟨1, by simpa using h1U⟩) (hst s).2.measure_lt_top.ne

  have hA : ∀ s : G, MeasurableSet {y : G | s⁻¹ * y ∈ U} ∧ μ {y : G | s⁻¹ * y ∈ U} = μ U ∧
      IsCompact {y : G | s⁻¹ * y ∈ U} := fun s =>
    ⟨(hUo.preimage (continuous_const.mul continuous_id)).measurableSet, measure_preimage_mul μ s⁻¹ U,
      (Homeomorph.mulLeft s⁻¹).isCompact_preimage.2 hUc⟩
  have hψA : ∀ s y : G, s⁻¹ * y ∈ U → ψ y = ψ s := fun s y hy => by
    have h := hψ 1 T.one_mem s (s⁻¹ * y) hy
    rwa [one_mul, mul_inv_cancel_left] at h
  refine ⟨fun y => ∑ s ∈ S, {y : G | s⁻¹ * y ∈ U}.indicator
      (fun _ => (τ {t : T | s⁻¹ * (t : G) * s ∈ U}).toReal⁻¹) y, ?_, ?_, ?_, ?_, ?_⟩
  · exact fun y => Finset.sum_nonneg fun s _ =>
      Set.indicator_nonneg (fun _ _ => inv_nonneg.2 ENNReal.toReal_nonneg) _
  · exact Finset.measurable_sum _ fun s _ => measurable_const.indicator (hA s).1
  · refine HasCompactSupport.intro (S.isCompact_biUnion fun s _ => (hA s).2.2) fun y hy => ?_
    exact Finset.sum_eq_zero fun s hs =>
      Set.indicator_of_notMem (fun hys => hy (Set.mem_iUnion₂.2 ⟨s, hs, hys⟩)) _
  ·
    intro x hx
    obtain ⟨s₀, hs₀, t₀, ht₀, u₀, hu₀, rfl⟩ := hcov x hx
    have hsum : ∀ t : T,
        (∑ s ∈ S, {y : G | s⁻¹ * y ∈ U}.indicator (fun _ => (τ {t : T | s⁻¹ * (t : G) * s ∈ U}).toReal⁻¹)
          ((t : G) * (t₀ * s₀ * u₀))) =
        ((fun t' : T => t' * ⟨t₀, ht₀⟩) ⁻¹' {t' : T | s₀⁻¹ * (t' : G) * s₀ ∈ U}).indicator
          (fun _ => (τ {t : T | s₀⁻¹ * (t : G) * s₀ ∈ U}).toReal⁻¹) t := by
      intro t
      have h0 : ∀ s ∈ S, s ≠ s₀ → {y : G | s⁻¹ * y ∈ U}.indicator
          (fun _ => (τ {t : T | s⁻¹ * (t : G) * s ∈ U}).toReal⁻¹) ((t : G) * (t₀ * s₀ * u₀)) = 0 := by
        intro s hs hne
        refine Set.indicator_of_notMem (fun h => hne ?_) _
        have h' : s⁻¹ * ((t : G) * (t₀ * s₀ * u₀)) ∈ U := h
        exact hS s₀ hs₀ s hs ((t : G) * t₀) (T.mul_mem t.2 ht₀) (u₀ * (s⁻¹ * ((t : G) * (t₀ * s₀ * u₀)))⁻¹)
          (hUmul _ hu₀ _ (hUinv _ h')) (by group)
      rw [Finset.sum_eq_single_of_mem s₀ hs₀ h0]
      by_cases h : s₀⁻¹ * ((t : G) * t₀) * s₀ ∈ U
      · have h' : (t : G) * (t₀ * s₀ * u₀) ∈ {y : G | s₀⁻¹ * y ∈ U} := by
          have e : s₀⁻¹ * ((t : G) * (t₀ * s₀ * u₀)) = s₀⁻¹ * ((t : G) * t₀) * s₀ * u₀ := by group
          rw [Set.mem_setOf_eq, e]
          exact hUmul _ h _ hu₀
        rw [Set.indicator_of_mem h', Set.indicator_of_mem]
        simpa using h
      · have h' : (t : G) * (t₀ * s₀ * u₀) ∉ {y : G | s₀⁻¹ * y ∈ U} :=
          fun (h' : s₀⁻¹ * ((t : G) * (t₀ * s₀ * u₀)) ∈ U) => h (by
            have e : s₀⁻¹ * ((t : G) * t₀) * s₀ = s₀⁻¹ * ((t : G) * (t₀ * s₀ * u₀)) * u₀⁻¹ := by group
            rw [e]
            exact hUmul _ h' _ (hUinv _ hu₀))
        rw [Set.indicator_of_notMem h', Set.indicator_of_notMem]
        simpa using h
    have hmeas : MeasurableSet
        ((fun t' : T => t' * ⟨t₀, ht₀⟩) ⁻¹' {t' : T | s₀⁻¹ * (t' : G) * s₀ ∈ U}) :=
      (hst s₀).1.measurableSet.preimage (measurable_mul_const _)
    simp only [hsum]
    rw [integral_indicator_const _ hmeas, measureReal_def, measure_preimage_mul_right, smul_eq_mul,
      mul_inv_cancel₀ (hm s₀).ne']
  ·
    have hpt : ∀ y : G,
        ψ y * ((∑ s ∈ S, {y : G | s⁻¹ * y ∈ U}.indicator
          (fun _ => (τ {t : T | s⁻¹ * (t : G) * s ∈ U}).toReal⁻¹) y : ℝ) : ℂ) =
        ∑ s ∈ S, {y : G | s⁻¹ * y ∈ U}.indicator
          (fun _ => ψ s / ((τ {t : T | s⁻¹ * (t : G) * s ∈ U}).toReal : ℂ)) y := by
      intro y
      rw [Complex.ofReal_sum, Finset.mul_sum]
      refine Finset.sum_congr rfl fun s _ => ?_
      by_cases hy : y ∈ {y : G | s⁻¹ * y ∈ U}
      · rw [Set.indicator_of_mem hy, Set.indicator_of_mem hy, hψA s y hy, Complex.ofReal_inv, div_eq_mul_inv]
      · rw [Set.indicator_of_notMem hy, Set.indicator_of_notMem hy, Complex.ofReal_zero, mul_zero]
    have hint : ∀ s ∈ S, Integrable ({y : G | s⁻¹ * y ∈ U}.indicator
        fun _ => ψ s / ((τ {t : T | s⁻¹ * (t : G) * s ∈ U}).toReal : ℂ)) μ := fun s _ =>
      (integrableOn_const (hs := by rw [(hA s).2.1]; exact hμUtop)).integrable_indicator (hA s).1
    simp only [hpt]
    rw [integral_finsetSum S hint]
    refine Finset.sum_congr rfl fun s _ => ?_
    rw [integral_indicator_const _ (hA s).1, measureReal_def, (hA s).2.1, Complex.real_smul]
    ring

end LevelNCoset

open MeasureTheory in
theorem solution
    {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [MeasurableSpace G] [BorelSpace G]
    (μ : Measure G) [μ.IsMulLeftInvariant] (U : Set G)
    (hUo : IsOpen U) (hUc : IsCompact U) (hμUtop : μ U ≠ ⊤)
    (h1U : (1 : G) ∈ U) (hUmul : ∀ a ∈ U, ∀ b ∈ U, a * b ∈ U) (hUinv : ∀ a ∈ U, a⁻¹ ∈ U)
    (T : Subgroup G) (hT : IsClosed (T : Set G)) [MeasurableSpace T] [BorelSpace T]
    (τ : Measure T) [τ.IsMulRightInvariant] [IsFiniteMeasureOnCompacts τ] [τ.IsOpenPosMeasure]
    (ψ : G → ℂ) (hψ : ∀ t ∈ T, ∀ x : G, ∀ u ∈ U, ψ (t * x * u) = ψ x)
    (S : Finset G)
    (hS : ∀ s ∈ S, ∀ s' ∈ S, ∀ t ∈ T, ∀ u ∈ U, s' = t * s * u → s' = s)
    (hcov : ∀ x, ψ x ≠ 0 → ∃ s ∈ S, ∃ t ∈ T, ∃ u ∈ U, x = t * s * u) :
    ∃ w : G → ℝ, (∀ x, 0 ≤ w x) ∧ Measurable w ∧ HasCompactSupport w ∧
      (∀ x, ψ x ≠ 0 → ∫ t : T, w ((t : G) * x) ∂τ = 1) ∧
      ∫ x, ψ x * (w x : ℂ) ∂μ =
        ∑ s ∈ S, ψ s * ((μ U).toReal : ℂ) / ((τ {t : T | s⁻¹ * (t : G) * s ∈ U}).toReal : ℂ) :=
  LevelNCoset.exists_section μ U hUo hUc hμUtop h1U hUmul hUinv T hT τ ψ hψ S hS hcov

end S_MeasureTheory_exists_section_integral_mul_eq_sum_div_of_forall_eq_of_forall_exists
end P2MW

-- merged from Theorems/Thm_MeasureTheory_exists_section_integral_mul_eq_sum_div_of_forall_eq_of_forall_exists.lean
section
set_option autoImplicit false

open MeasureTheory

theorem MeasureTheory.exists_section_integral_mul_eq_sum_div_of_forall_eq_of_forall_exists
    {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [MeasurableSpace G] [BorelSpace G]
    (μ : Measure G) [μ.IsMulLeftInvariant] (U : Set G)
    (hUo : IsOpen U) (hUc : IsCompact U) (hμUtop : μ U ≠ ⊤)
    (h1U : (1 : G) ∈ U) (hUmul : ∀ a ∈ U, ∀ b ∈ U, a * b ∈ U) (hUinv : ∀ a ∈ U, a⁻¹ ∈ U)
    (T : Subgroup G) (hT : IsClosed (T : Set G)) [MeasurableSpace T] [BorelSpace T]
    (τ : Measure T) [τ.IsMulRightInvariant] [IsFiniteMeasureOnCompacts τ] [τ.IsOpenPosMeasure]
    (ψ : G → ℂ) (hψ : ∀ t ∈ T, ∀ x : G, ∀ u ∈ U, ψ (t * x * u) = ψ x)
    (S : Finset G)
    (hS : ∀ s ∈ S, ∀ s' ∈ S, ∀ t ∈ T, ∀ u ∈ U, s' = t * s * u → s' = s)
    (hcov : ∀ x, ψ x ≠ 0 → ∃ s ∈ S, ∃ t ∈ T, ∃ u ∈ U, x = t * s * u) :
    ∃ w : G → ℝ, (∀ x, 0 ≤ w x) ∧ Measurable w ∧ HasCompactSupport w ∧
      (∀ x, ψ x ≠ 0 → ∫ t : T, w ((t : G) * x) ∂τ = 1) ∧
      ∫ x, ψ x * (w x : ℂ) ∂μ =
        ∑ s ∈ S, ψ s * ((μ U).toReal : ℂ) / ((τ {t : T | s⁻¹ * (t : G) * s ∈ U}).toReal : ℂ) := by p2m_exact_reverting @_root_.P2MW.S_MeasureTheory_exists_section_integral_mul_eq_sum_div_of_forall_eq_of_forall_exists.solution

end
