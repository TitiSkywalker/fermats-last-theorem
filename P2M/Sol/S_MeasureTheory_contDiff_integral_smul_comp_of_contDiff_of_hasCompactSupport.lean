import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.Calculus.ParametricIntegral
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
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
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Grade
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.ProperAction.Basic
import Mathlib.Topology.Compactness.DeltaGeneratedSpace
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.UniformSpace.Uniformizable
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.Matrix.Order
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.FintypeCat
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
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
import Mathlib.LinearAlgebra.LinearDisjoint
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Convenient.GeneratedBy
import Mathlib.Topology.Order.LowerUpperTopology
import Mathlib.Topology.Separation.CompletelyRegular
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_MeasureTheory_contDiff_integral_smul_comp_of_contDiff_of_hasCompactSupport

set_option autoImplicit false

open MeasureTheory

namespace S30ParamSmooth

section ParamIntegral

variable {X : Type*} [TopologicalSpace X] [MeasurableSpace X] [OpensMeasurableSpace X]
  [SecondCountableTopology X] (μ : Measure X) [IsFiniteMeasureOnCompacts μ]
  {M P : Type} [NormedAddCommGroup M] [NormedSpace ℝ M] [NormedAddCommGroup P] [NormedSpace ℝ P]

theorem exists_bound_of_hasCompactSupport {Y E : Type*} [TopologicalSpace Y] [NormedAddCommGroup E]
    {f : Y → E} (hf : Continuous f) (hfc : HasCompactSupport f) : ∃ B : ℝ, 0 ≤ B ∧ ∀ y, ‖f y‖ ≤ B := by
  obtain ⟨B, hB⟩ := hfc.exists_bound_of_continuous hf
  exact ⟨max B 0, le_max_right _ _, fun y => (hB y).trans (le_max_left _ _)⟩

theorem contDiff_integral_smul_comp (c : X → M) (hc : Continuous c) (w : X → ℝ) (hw : Continuous w)
    (hwc : HasCompactSupport w) (n : ℕ) :
    ∀ {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E] (Ψ : M × P → E),
      ContDiff ℝ (⊤ : ℕ∞) Ψ → HasCompactSupport Ψ →
        ContDiff ℝ n (fun p : P => ∫ x, w x • Ψ (c x, p) ∂μ) := by
  induction n with
  | zero =>
    intro E _ _ _ Ψ hΨ hΨc
    rw [Nat.cast_zero, contDiff_zero]
    obtain ⟨B, hB0, hB⟩ := exists_bound_of_hasCompactSupport hΨ.continuous hΨc
    have hFc : ∀ p : P, Continuous fun x => w x • Ψ (c x, p) := fun p =>
      hw.smul (hΨ.continuous.comp (hc.prodMk continuous_const))
    refine continuous_of_dominated (bound := fun x => ‖w x‖ * B) ?_ ?_ ?_ ?_
    · exact fun p => (hFc p).aestronglyMeasurable
    · refine fun p => Filter.Eventually.of_forall fun x => ?_
      rw [norm_smul]
      exact mul_le_mul_of_nonneg_left (hB _) (norm_nonneg _)
    · exact ((continuous_norm.comp hw).mul continuous_const).integrable_of_hasCompactSupport
        ((hwc.norm).mul_right)
    · exact Filter.Eventually.of_forall fun x =>
        (hΨ.continuous.comp (continuous_const.prodMk continuous_id)).const_smul (w x)
  | succ n ih =>
    intro E _ _ _ Ψ hΨ hΨc
    set Ψ' : M × P → (P →L[ℝ] E) := fun q => (fderiv ℝ Ψ q).comp (ContinuousLinearMap.inr ℝ M P)
      with hΨ'_def
    have hfd : ContDiff ℝ (⊤ : ℕ∞) (fderiv ℝ Ψ) := (contDiff_infty_iff_fderiv.mp hΨ).2
    have hΨ's : ContDiff ℝ (⊤ : ℕ∞) Ψ' := hfd.clm_comp contDiff_const
    have hΨ'c : HasCompactSupport Ψ' := by
      refine (hΨc.fderiv (𝕜 := ℝ)).mono ?_
      intro q hq
      rw [Function.mem_support] at hq ⊢
      contrapose! hq
      simp [hΨ'_def, hq]
    rw [Nat.cast_succ, contDiff_succ_iff_hasFDerivAt]
    refine ⟨fun p => ∫ x, w x • Ψ' (c x, p) ∂μ, ih Ψ' hΨ's hΨ'c, fun p₀ => ?_⟩
    obtain ⟨B, hB0, hB⟩ := exists_bound_of_hasCompactSupport hΨ's.continuous hΨ'c
    have hFc : ∀ p : P, Continuous fun x => w x • Ψ (c x, p) := fun p =>
      hw.smul (hΨ.continuous.comp (hc.prodMk continuous_const))
    have hF'c : ∀ p : P, Continuous fun x => w x • Ψ' (c x, p) := fun p =>
      hw.smul (hΨ's.continuous.comp (hc.prodMk continuous_const))
    refine hasFDerivAt_integral_of_dominated_of_fderiv_le (𝕜 := ℝ) (μ := μ) (s := Set.univ) (x₀ := p₀)
      (F := fun (p : P) (x : X) => w x • Ψ (c x, p)) (F' := fun (p : P) (x : X) => w x • Ψ' (c x, p))
      (bound := fun x => ‖w x‖ * B)
      Filter.univ_mem (Filter.Eventually.of_forall fun p => (hFc p).aestronglyMeasurable) ?_
      (hF'c p₀).aestronglyMeasurable ?_ ?_ ?_
    · exact (hFc p₀).integrable_of_hasCompactSupport (hwc.smul_right)
    · refine Filter.Eventually.of_forall fun x p _ => ?_
      rw [norm_smul]
      exact mul_le_mul_of_nonneg_left (hB _) (norm_nonneg _)
    · exact ((continuous_norm.comp hw).mul continuous_const).integrable_of_hasCompactSupport
        ((hwc.norm).mul_right)
    · refine Filter.Eventually.of_forall fun x p _ => ?_
      have h1 : HasFDerivAt Ψ (fderiv ℝ Ψ (c x, p)) (c x, p) :=
        (hΨ.differentiable (by simp) (c x, p)).hasFDerivAt
      have h2 : HasFDerivAt (fun p : P => (c x, p)) (ContinuousLinearMap.inr ℝ M P) p :=
        hasFDerivAt_prodMk_right (c x) p
      exact (h1.comp p h2).const_smul (w x)

end ParamIntegral

end S30ParamSmooth

theorem solution
    {X : Type*} [TopologicalSpace X] [MeasurableSpace X] [OpensMeasurableSpace X] [SecondCountableTopology X]
    (μ : Measure X) [IsFiniteMeasureOnCompacts μ]
    {M P E : Type} [NormedAddCommGroup M] [NormedSpace ℝ M] [NormedAddCommGroup P] [NormedSpace ℝ P]
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (c : X → M) (hc : Continuous c) (w : X → ℝ) (hw : Continuous w) (hwc : HasCompactSupport w)
    (Ψ : M × P → E) (hΨ : ContDiff ℝ (⊤ : ℕ∞) Ψ) (hΨc : HasCompactSupport Ψ) :
    ContDiff ℝ (⊤ : ℕ∞) (fun p : P => ∫ x, w x • Ψ (c x, p) ∂μ) := by
  rw [contDiff_infty]
  intro n
  exact S30ParamSmooth.contDiff_integral_smul_comp μ c hc w hw hwc n Ψ hΨ hΨc

end S_MeasureTheory_contDiff_integral_smul_comp_of_contDiff_of_hasCompactSupport
end P2MW

-- merged from Theorems/Thm_MeasureTheory_contDiff_integral_smul_comp_of_contDiff_of_hasCompactSupport.lean
section
set_option autoImplicit false

open MeasureTheory

theorem MeasureTheory.contDiff_integral_smul_comp_of_contDiff_of_hasCompactSupport
    {X : Type*} [TopologicalSpace X] [MeasurableSpace X] [OpensMeasurableSpace X] [SecondCountableTopology X]
    (μ : Measure X) [IsFiniteMeasureOnCompacts μ]
    {M P E : Type} [NormedAddCommGroup M] [NormedSpace ℝ M] [NormedAddCommGroup P] [NormedSpace ℝ P]
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (c : X → M) (hc : Continuous c) (w : X → ℝ) (hw : Continuous w) (hwc : HasCompactSupport w)
    (Ψ : M × P → E) (hΨ : ContDiff ℝ (⊤ : ℕ∞) Ψ) (hΨc : HasCompactSupport Ψ) :
    ContDiff ℝ (⊤ : ℕ∞) (fun p : P => ∫ x, w x • Ψ (c x, p) ∂μ) := by p2m_exact_reverting @_root_.P2MW.S_MeasureTheory_contDiff_integral_smul_comp_of_contDiff_of_hasCompactSupport.solution

end
