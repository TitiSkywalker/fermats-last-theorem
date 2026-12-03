import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Calculus.ParametricIntegral
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.Finsupp.MonomialOrder
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace.ResidueField
import Mathlib.GroupTheory.Nilpotent
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Order.WithTop
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.Ring.Subring.Order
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
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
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
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Finsupp.WellFounded
import Mathlib.Data.Fintype.WithTopBot
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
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
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.Order.Quotient
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Profinite.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_MeasureTheory_differentiableOn_integral_of_forall_differentiableOn_of_locally_norm_le

set_option autoImplicit false

open MeasureTheory Metric Filter Topology

namespace RS11IC

theorem main {Y : Type*} [MeasurableSpace Y] (ν : Measure Y)
    {U : Set ℂ} (hU : IsOpen U) (F : ℂ → Y → ℂ)
    (hmeas : ∀ z ∈ U, AEStronglyMeasurable (F z) ν)
    (hhol : ∀ a : Y, DifferentiableOn ℂ (fun z => F z a) U)
    (hdom : ∀ z₀ ∈ U, ∃ ε : ℝ, 0 < ε ∧ ∃ M : Y → ℝ, Integrable M ν ∧
      ∀ z ∈ Metric.ball z₀ ε, ∀ a : Y, ‖F z a‖ ≤ M a) :
    DifferentiableOn ℂ (fun z => ∫ a, F z a ∂ν) U := by
  intro z₀ hz₀
  obtain ⟨ε, hε, M, hM, hbd⟩ := hdom z₀ hz₀
  obtain ⟨δ₀, hδ₀, hballU⟩ := Metric.isOpen_iff.mp hU z₀ hz₀
  set δ : ℝ := min ε δ₀ / 2 with hδdef
  have hδ : 0 < δ := by rw [hδdef]; positivity
  have h2δε : 2 * δ ≤ ε := by rw [hδdef]; linarith [min_le_left ε δ₀]
  have h2δ₀ : 2 * δ ≤ δ₀ := by rw [hδdef]; linarith [min_le_right ε δ₀]
  have hBU : ball z₀ (2 * δ) ⊆ U := (ball_subset_ball h2δ₀).trans hballU
  have hBε : ball z₀ (2 * δ) ⊆ ball z₀ ε := ball_subset_ball h2δε

  set F' : ℂ → Y → ℂ := fun z a => deriv (fun w => F w a) z with hF'
  have hderiv : ∀ a : Y, ∀ z ∈ ball z₀ δ, HasDerivAt (fun w => F w a) (F' z a) z := by
    intro a z hz
    have hzU : z ∈ U := hBU (ball_subset_ball (by linarith) hz)
    exact ((hhol a).differentiableAt (hU.mem_nhds hzU)).hasDerivAt

  have hsub : ∀ z ∈ ball z₀ δ, closedBall z δ ⊆ ball z₀ (2 * δ) := by
    intro z hz w hw
    rw [mem_ball] at hz ⊢
    rw [mem_closedBall] at hw
    calc dist w z₀ ≤ dist w z + dist z z₀ := dist_triangle _ _ _
      _ < δ + δ := by linarith
      _ = 2 * δ := by ring
  have hbound : ∀ a : Y, ∀ z ∈ ball z₀ δ, ‖F' z a‖ ≤ M a / δ := by
    intro a z hz
    refine Complex.norm_deriv_le_of_forall_mem_sphere_norm_le hδ ?_ ?_
    · have hcl : closure (ball z δ) ⊆ U :=
        closure_ball_subset_closedBall.trans ((hsub z hz).trans hBU)
      exact ((hhol a).mono hcl).diffContOnCl
    · intro w hw
      exact hbd w (hBε (hsub z hz (sphere_subset_closedBall hw))) a

  have hF'meas : AEStronglyMeasurable (F' z₀) ν := by
    set t : ℕ → ℂ := fun n => ((δ / ((n : ℝ) + 2) : ℝ) : ℂ) with ht
    have htpos : ∀ n : ℕ, 0 < δ / ((n : ℝ) + 2) := fun n => by positivity
    have ht_ne : ∀ n : ℕ, t n ≠ 0 := fun n => by
      show (((δ / ((n : ℝ) + 2) : ℝ)) : ℂ) ≠ 0
      exact_mod_cast (htpos n).ne'
    have ht_lt : ∀ n : ℕ, ‖t n‖ < δ := fun n => by
      show ‖((((δ / ((n : ℝ) + 2) : ℝ)) : ℂ))‖ < δ
      rw [Complex.norm_real, Real.norm_eq_abs, abs_of_pos (htpos n), div_lt_iff₀ (by positivity)]
      nlinarith [hδ]
    have ht_mem : ∀ n : ℕ, z₀ + t n ∈ U := fun n =>
      hBU (by rw [mem_ball, dist_eq_norm, add_sub_cancel_left]; linarith [ht_lt n])
    have ht0 : Tendsto t atTop (𝓝 0) := by
      have h1 : Tendsto (fun n : ℕ => δ / ((n : ℝ) + 2)) atTop (𝓝 0) := by
        apply Tendsto.div_atTop tendsto_const_nhds
        exact tendsto_atTop_add_const_right _ _ tendsto_natCast_atTop_atTop
      have h2 := (Complex.continuous_ofReal.tendsto 0).comp h1
      rw [Complex.ofReal_zero] at h2
      exact h2
    have ht0' : Tendsto t atTop (𝓝[≠] 0) :=
      tendsto_nhdsWithin_iff.mpr ⟨ht0, Eventually.of_forall fun n => ht_ne n⟩
    refine aestronglyMeasurable_of_tendsto_ae atTop
      (f := fun n a => (t n)⁻¹ • (F (z₀ + t n) a - F z₀ a)) (fun n => ?_) ?_
    · show AEStronglyMeasurable (fun a => (t n)⁻¹ • (F (z₀ + t n) a - F z₀ a)) ν
      exact ((hmeas _ (ht_mem n)).sub (hmeas z₀ hz₀)).const_smul ((t n)⁻¹)
    · refine Eventually.of_forall fun a => ?_
      have h := (hderiv a z₀ (mem_ball_self hδ)).tendsto_slope_zero
      exact h.comp ht0'

  have key := hasDerivAt_integral_of_dominated_loc_of_deriv_le (μ := ν) (F := F) (F' := F') (x₀ := z₀)
    (bound := fun a => M a / δ) (ball_mem_nhds z₀ hδ)
    (Filter.eventually_of_mem (hU.mem_nhds hz₀) hmeas)
    (Integrable.mono' hM (hmeas z₀ hz₀) (Eventually.of_forall fun a => hbd z₀ (mem_ball_self hε) a))
    hF'meas
    (Eventually.of_forall fun a z hz => hbound a z hz)
    (hM.div_const δ)
    (Eventually.of_forall fun a z hz => hderiv a z hz)
  exact key.2.differentiableAt.differentiableWithinAt

end RS11IC

theorem solution
    {Y : Type*} [MeasurableSpace Y] (ν : Measure Y)
    {U : Set ℂ} (hU : IsOpen U) (F : ℂ → Y → ℂ)
    (hmeas : ∀ z ∈ U, AEStronglyMeasurable (F z) ν)
    (hhol : ∀ a : Y, DifferentiableOn ℂ (fun z => F z a) U)
    (hdom : ∀ z₀ ∈ U, ∃ ε : ℝ, 0 < ε ∧ ∃ M : Y → ℝ, Integrable M ν ∧
      ∀ z ∈ Metric.ball z₀ ε, ∀ a : Y, ‖F z a‖ ≤ M a) :
    DifferentiableOn ℂ (fun z => ∫ a, F z a ∂ν) U :=
  RS11IC.main ν hU F hmeas hhol hdom

end S_MeasureTheory_differentiableOn_integral_of_forall_differentiableOn_of_locally_norm_le
end P2MW

-- merged from Theorems/Thm_MeasureTheory_differentiableOn_integral_of_forall_differentiableOn_of_locally_norm_le.lean
section
set_option autoImplicit false

open MeasureTheory

theorem MeasureTheory.differentiableOn_integral_of_forall_differentiableOn_of_locally_norm_le
    {Y : Type*} [MeasurableSpace Y] (ν : Measure Y)
    {U : Set ℂ} (hU : IsOpen U) (F : ℂ → Y → ℂ)
    (hmeas : ∀ z ∈ U, AEStronglyMeasurable (F z) ν)
    (hhol : ∀ a : Y, DifferentiableOn ℂ (fun z => F z a) U)
    (hdom : ∀ z₀ ∈ U, ∃ ε : ℝ, 0 < ε ∧ ∃ M : Y → ℝ, Integrable M ν ∧
      ∀ z ∈ Metric.ball z₀ ε, ∀ a : Y, ‖F z a‖ ≤ M a) :
    DifferentiableOn ℂ (fun z => ∫ a, F z a ∂ν) U := by p2m_exact_reverting @_root_.P2MW.S_MeasureTheory_differentiableOn_integral_of_forall_differentiableOn_of_locally_norm_le.solution

end
