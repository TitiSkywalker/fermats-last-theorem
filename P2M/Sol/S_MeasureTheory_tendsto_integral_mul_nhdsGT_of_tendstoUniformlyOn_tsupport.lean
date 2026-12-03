import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.CStarAlgebra.Classes
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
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
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Category.UniformSpace
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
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
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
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
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.NonUnitalStarAlgebra
import Mathlib.Topology.Algebra.StarSubalgebra
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.ContinuousMap.Polynomial
import Mathlib.Topology.Order.LowerUpperTopology
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_MeasureTheory_tendsto_integral_mul_nhdsGT_of_tendstoUniformlyOn_tsupport

set_option autoImplicit false

open MeasureTheory Filter

theorem solution
    {X : Type*} [TopologicalSpace X] [MeasurableSpace X] [OpensMeasurableSpace X]
    (μ : Measure X) [IsFiniteMeasureOnCompacts μ]
    (w : X → ℝ) (hwm : Measurable w) (hwc : HasCompactSupport w) (hwb : ∃ B : ℝ, ∀ x, |w x| ≤ B)
    (Φ : ℝ → X → ℂ) (Φ₀ : X → ℂ)
    (hΦm : ∀ θ : ℝ, AEStronglyMeasurable (Φ θ) μ) (hΦ₀m : AEStronglyMeasurable Φ₀ μ)
    (hΦ₀b : ∃ B₀ : ℝ, ∀ x ∈ tsupport w, ‖Φ₀ x‖ ≤ B₀)
    (hunif : TendstoUniformlyOn Φ Φ₀ (nhdsWithin (0 : ℝ) (Set.Ioi 0)) (tsupport w)) :
    Tendsto (fun θ : ℝ => ∫ x, Φ θ x * (w x : ℂ) ∂μ) (nhdsWithin (0 : ℝ) (Set.Ioi 0))
      (nhds (∫ x, Φ₀ x * (w x : ℂ) ∂μ)) := by
  obtain ⟨B, hB⟩ := hwb
  obtain ⟨B₀, hB₀⟩ := hΦ₀b
  have hwz : ∀ x, x ∉ tsupport w → w x = 0 := fun x hx => image_eq_zero_of_notMem_tsupport hx
  refine MeasureTheory.tendsto_integral_filter_of_dominated_convergence (fun x => (B₀ + 1) * |w x|) ?_ ?_ ?_ ?_
  · exact Filter.Eventually.of_forall fun θ =>
      (hΦm θ).mul (Complex.continuous_ofReal.measurable.comp hwm).aestronglyMeasurable
  · have h1 := (Metric.tendstoUniformlyOn_iff.1 hunif) 1 one_pos
    filter_upwards [h1] with θ hθ
    refine Filter.Eventually.of_forall fun x => ?_
    by_cases hx : x ∈ tsupport w
    · rw [norm_mul, Complex.norm_real, Real.norm_eq_abs]
      refine mul_le_mul_of_nonneg_right ?_ (abs_nonneg _)
      have hd := hθ x hx
      rw [Complex.dist_eq] at hd
      calc ‖Φ θ x‖ ≤ ‖Φ₀ x‖ + ‖Φ θ x - Φ₀ x‖ := norm_le_norm_add_norm_sub' _ _
        _ ≤ B₀ + 1 := by
            have : ‖Φ θ x - Φ₀ x‖ = ‖Φ₀ x - Φ θ x‖ := norm_sub_rev _ _
            linarith [hB₀ x hx]
    · rw [hwz x hx]; simp
  ·
    have hK : IsCompact (tsupport w) := hwc
    have hint : IntegrableOn (fun x => (B₀ + 1) * |w x|) (tsupport w) μ := by
      refine Measure.integrableOn_of_bounded (M := (|B₀| + 1) * B) hK.measure_lt_top.ne ?_ ?_
      · exact ((measurable_const.mul (hwm.abs))).aestronglyMeasurable
      · refine Filter.Eventually.of_forall fun x => ?_
        rw [Real.norm_eq_abs, abs_mul, abs_abs]
        exact mul_le_mul ((abs_add_le B₀ 1).trans_eq (by rw [abs_one])) (hB x) (abs_nonneg _) (by positivity)
    refine hint.integrable_of_ae_notMem_eq_zero (Filter.Eventually.of_forall fun x hx => ?_)
    rw [hwz x hx]; simp
  · refine Filter.Eventually.of_forall fun x => ?_
    by_cases hx : x ∈ tsupport w
    · exact (hunif.tendsto_at hx).mul tendsto_const_nhds
    · rw [hwz x hx]; simp

end S_MeasureTheory_tendsto_integral_mul_nhdsGT_of_tendstoUniformlyOn_tsupport
end P2MW

-- merged from Theorems/Thm_MeasureTheory_tendsto_integral_mul_nhdsGT_of_tendstoUniformlyOn_tsupport.lean
section
set_option autoImplicit false

open MeasureTheory Filter

theorem MeasureTheory.tendsto_integral_mul_nhdsGT_of_tendstoUniformlyOn_tsupport
    {X : Type*} [TopologicalSpace X] [MeasurableSpace X] [OpensMeasurableSpace X]
    (μ : Measure X) [IsFiniteMeasureOnCompacts μ]
    (w : X → ℝ) (hwm : Measurable w) (hwc : HasCompactSupport w) (hwb : ∃ B : ℝ, ∀ x, |w x| ≤ B)
    (Φ : ℝ → X → ℂ) (Φ₀ : X → ℂ)
    (hΦm : ∀ θ : ℝ, AEStronglyMeasurable (Φ θ) μ) (hΦ₀m : AEStronglyMeasurable Φ₀ μ)
    (hΦ₀b : ∃ B₀ : ℝ, ∀ x ∈ tsupport w, ‖Φ₀ x‖ ≤ B₀)
    (hunif : TendstoUniformlyOn Φ Φ₀ (nhdsWithin (0 : ℝ) (Set.Ioi 0)) (tsupport w)) :
    Tendsto (fun θ : ℝ => ∫ x, Φ θ x * (w x : ℂ) ∂μ) (nhdsWithin (0 : ℝ) (Set.Ioi 0))
      (nhds (∫ x, Φ₀ x * (w x : ℂ) ∂μ)) := by p2m_exact_reverting @_root_.P2MW.S_MeasureTheory_tendsto_integral_mul_nhdsGT_of_tendstoUniformlyOn_tsupport.solution

end
