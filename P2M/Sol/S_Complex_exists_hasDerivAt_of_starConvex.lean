import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.Calculus.ParametricIntervalIntegral
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Quaternion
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
import Mathlib.Order.Category.Lat
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Grade
import Mathlib.RepresentationTheory.Continuous.TopRep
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
import Mathlib.Topology.Algebra.ProperAction.Basic
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Quaternion
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.Calculus.ParametricIntegral
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.Matrix.Normed
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ContinuousFunctionalCalculus.Rpow.Basic
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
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
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Category.PartOrd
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
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Order.LowerUpperTopology
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.UniformSpace.Matrix
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Complex_exists_hasDerivAt_of_starConvex

open scoped Interval Topology
open Set Filter MeasureTheory intervalIntegral Metric

namespace RadialPrimitive

theorem main {U : Set ℂ} (hU : IsOpen U) {q : ℂ}
    (hstar : StarConvex ℝ q U) {f : ℂ → ℂ} (hf : DifferentiableOn ℂ f U) :
    ∃ g : ℂ → ℂ, g q = 0 ∧ ∀ z ∈ U, HasDerivAt g (f z) z := by

  have hseg : ∀ z ∈ U, ∀ t ∈ Icc (0 : ℝ) 1, q + (t : ℂ) * (z - q) ∈ U := by
    intro z hz t ht
    have h := hstar hz (sub_nonneg.2 ht.2) ht.1 (sub_add_cancel 1 t)
    have heq : (1 - t) • q + t • z = q + (t : ℂ) * (z - q) := by
      rw [Complex.real_smul, Complex.real_smul]
      push_cast
      ring
    rw [heq] at h
    exact h

  set F : ℂ → ℝ → ℂ := fun w t => (w - q) * f (q + (t : ℂ) * (w - q)) with hF
  set F' : ℂ → ℝ → ℂ := fun w t =>
    f (q + (t : ℂ) * (w - q)) + (w - q) * ((t : ℂ) * deriv f (q + (t : ℂ) * (w - q))) with hF'

  have hfc : ContinuousOn f U := hf.continuousOn
  have hf'c : ContinuousOn (deriv f) U := ((hf.analyticOnNhd hU).deriv).continuousOn

  have hpath : ∀ w, Continuous fun t : ℝ => q + (t : ℂ) * (w - q) := by
    intro w; fun_prop
  have hFc : ∀ w ∈ U, ContinuousOn (F w) (Icc (0 : ℝ) 1) := by
    intro w hw
    refine continuousOn_const.mul (hfc.comp (hpath w).continuousOn fun t ht => hseg w hw t ht)
  have hF'c : ∀ w ∈ U, ContinuousOn (F' w) (Icc (0 : ℝ) 1) := by
    intro w hw
    refine (hfc.comp (hpath w).continuousOn fun t ht => hseg w hw t ht).add ?_
    refine continuousOn_const.mul (Complex.continuous_ofReal.continuousOn.mul ?_)
    exact hf'c.comp (hpath w).continuousOn fun t ht => hseg w hw t ht
  have hmeas : ∀ G : ℝ → ℂ, ContinuousOn G (Icc (0 : ℝ) 1) →
      AEStronglyMeasurable G (volume.restrict (Ι (0 : ℝ) 1)) := by
    intro G hG
    rw [uIoc_of_le zero_le_one]
    exact (hG.aestronglyMeasurable measurableSet_Icc).mono_measure
      (Measure.restrict_mono Ioc_subset_Icc_self le_rfl)
  refine ⟨fun w => ∫ t in (0 : ℝ)..1, F w t, ?_, fun z₀ hz₀ => ?_⟩
  · simp only [hF, sub_self, zero_mul, intervalIntegral.integral_zero]

  obtain ⟨δ, hδ, hball⟩ : ∃ δ > 0, closedBall z₀ δ ⊆ U :=
    nhds_basis_closedBall.mem_iff.1 (hU.mem_nhds hz₀)
  set K : Set ℂ :=
    (fun p : ℂ × ℝ => q + (p.2 : ℂ) * (p.1 - q)) '' (closedBall z₀ δ ×ˢ Icc (0 : ℝ) 1) with hK
  have hKc : IsCompact K :=
    ((isCompact_closedBall z₀ δ).prod isCompact_Icc).image (by fun_prop)
  have hKU : K ⊆ U := by
    rintro _ ⟨⟨w, t⟩, ⟨hw, ht⟩, rfl⟩
    exact hseg w (hball hw) t ht
  obtain ⟨M₁, hM₁⟩ := hKc.exists_bound_of_continuousOn (hfc.mono hKU)
  obtain ⟨M₂, hM₂⟩ := hKc.exists_bound_of_continuousOn (hf'c.mono hKU)
  have hM₁0 : 0 ≤ M₁ := (norm_nonneg _).trans (hM₁ _ ⟨⟨z₀, 0⟩, ⟨mem_closedBall_self hδ.le,
    left_mem_Icc.2 zero_le_one⟩, rfl⟩)
  have hM₂0 : 0 ≤ M₂ := (norm_nonneg _).trans (hM₂ _ ⟨⟨z₀, 0⟩, ⟨mem_closedBall_self hδ.le,
    left_mem_Icc.2 zero_le_one⟩, rfl⟩)

  have hmemK : ∀ w ∈ closedBall z₀ δ, ∀ t ∈ Ι (0 : ℝ) 1, q + (t : ℂ) * (w - q) ∈ K := by
    intro w hw t ht
    rw [uIoc_of_le zero_le_one] at ht
    exact ⟨⟨w, t⟩, ⟨hw, Ioc_subset_Icc_self ht⟩, rfl⟩
  have hdiffF : ∀ t ∈ Ι (0 : ℝ) 1, ∀ w ∈ closedBall z₀ δ,
      HasDerivAt (fun w => F w t) (F' w t) w := by
    intro t ht w hw
    have hp : q + (t : ℂ) * (w - q) ∈ U := hKU (hmemK w hw t ht)
    have h1 : HasDerivAt (fun w : ℂ => w - q) 1 w := (hasDerivAt_id w).sub_const q
    have h2 : HasDerivAt (fun w : ℂ => q + (t : ℂ) * (w - q)) ((t : ℂ) * 1) w :=
      (h1.const_mul (t : ℂ)).const_add q
    have h3 : HasDerivAt f (deriv f (q + (t : ℂ) * (w - q))) (q + (t : ℂ) * (w - q)) :=
      (hf.differentiableAt (hU.mem_nhds hp)).hasDerivAt
    have h4 := h1.mul (h3.comp w h2)
    refine h4.congr_deriv ?_
    simp only [hF', mul_one, one_mul, Function.comp_apply]
    ring
  have hbound : ∀ t ∈ Ι (0 : ℝ) 1, ∀ w ∈ closedBall z₀ δ,
      ‖F' w t‖ ≤ M₁ + (δ + ‖z₀ - q‖) * M₂ := by
    intro t ht w hw
    have hK' := hmemK w hw t ht
    have ht1 : ‖(t : ℂ)‖ ≤ 1 := by
      rw [uIoc_of_le zero_le_one] at ht
      rw [Complex.norm_real, Real.norm_eq_abs, abs_of_pos ht.1]
      exact ht.2
    have hwq : ‖w - q‖ ≤ δ + ‖z₀ - q‖ := by
      have : w - q = (w - z₀) + (z₀ - q) := by ring
      rw [this]
      refine (norm_add_le _ _).trans (add_le_add ?_ le_rfl)
      rwa [← dist_eq_norm]
    calc ‖F' w t‖ ≤ ‖f (q + (t : ℂ) * (w - q))‖ +
          ‖w - q‖ * (‖(t : ℂ)‖ * ‖deriv f (q + (t : ℂ) * (w - q))‖) := by
            simp only [hF']
            refine (norm_add_le _ _).trans (add_le_add le_rfl ?_)
            rw [norm_mul, norm_mul]
      _ ≤ M₁ + (δ + ‖z₀ - q‖) * (1 * M₂) := by
            gcongr
            · exact hM₁ _ hK'
            · exact hM₂ _ hK'
      _ = M₁ + (δ + ‖z₀ - q‖) * M₂ := by ring
  have hz₀U : ∀ᶠ w in 𝓝 z₀, w ∈ U := hU.mem_nhds hz₀
  have key := intervalIntegral.hasDerivAt_integral_of_dominated_loc_of_deriv_le
    (μ := volume) (a := (0 : ℝ)) (b := 1) (F := F) (F' := F') (x₀ := z₀) (s := closedBall z₀ δ)
    (bound := fun _ => M₁ + (δ + ‖z₀ - q‖) * M₂)
    (closedBall_mem_nhds z₀ hδ)
    (hz₀U.mono fun w hw => hmeas _ (hFc w hw))
    ((hFc z₀ hz₀).intervalIntegrable_of_Icc (zero_le_one' ℝ))
    (hmeas _ (hF'c z₀ hz₀))
    (Eventually.of_forall fun t ht w hw => hbound t ht w hw)
    _root_.intervalIntegrable_const
    (Eventually.of_forall fun t ht w hw => hdiffF t ht w hw)

  have hval : (∫ t in (0 : ℝ)..1, F' z₀ t) = f z₀ := by
    set v : ℂ := z₀ - q with hv
    have hG : ∀ t ∈ uIcc (0 : ℝ) 1,
        HasDerivAt (fun t : ℝ => (t : ℂ) * f (q + (t : ℂ) * v)) (F' z₀ t) t := by
      intro t ht
      rw [uIcc_of_le zero_le_one] at ht
      have hp : q + (t : ℂ) * v ∈ U := hseg z₀ hz₀ t ht
      have h1 : HasDerivAt (fun t : ℝ => (t : ℂ)) 1 t := (hasDerivAt_id t).ofReal_comp
      have h2 : HasDerivAt (fun t : ℝ => q + (t : ℂ) * v) (1 * v) t :=
        (h1.mul_const v).const_add q
      have h3 : HasDerivAt f (deriv f (q + (t : ℂ) * v)) (q + (t : ℂ) * v) :=
        (hf.differentiableAt (hU.mem_nhds hp)).hasDerivAt
      have h4 := h1.mul (h3.comp t h2)
      refine h4.congr_deriv ?_
      simp only [hF', one_mul, Function.comp_apply, hv]
      ring
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hG
      ((hF'c z₀ hz₀).intervalIntegrable_of_Icc (zero_le_one' ℝ))]
    simp only [Complex.ofReal_one, Complex.ofReal_zero, one_mul, zero_mul, sub_zero]
    congr 1
    rw [hv]
    ring
  rw [← hval]
  exact key.2

end RadialPrimitive

theorem solution {U : Set ℂ} (hU : IsOpen U) {q : ℂ} (hq : q ∈ U)
    (hstar : StarConvex ℝ q U) {f : ℂ → ℂ} (hf : DifferentiableOn ℂ f U) :
    ∃ g : ℂ → ℂ, g q = 0 ∧ ∀ z ∈ U, HasDerivAt g (f z) z := by

  have _hq := hq
  exact RadialPrimitive.main hU hstar hf

end S_Complex_exists_hasDerivAt_of_starConvex
end P2MW

-- merged from Theorems/Thm_Complex_exists_hasDerivAt_of_starConvex.lean
section
theorem Complex.exists_hasDerivAt_of_starConvex {U : Set ℂ} (hU : IsOpen U) {q : ℂ} (hq : q ∈ U)
    (hstar : StarConvex ℝ q U) {f : ℂ → ℂ} (hf : DifferentiableOn ℂ f U) :
    ∃ g : ℂ → ℂ, g q = 0 ∧ ∀ z ∈ U, HasDerivAt g (f z) z := by p2m_exact_reverting @_root_.P2MW.S_Complex_exists_hasDerivAt_of_starConvex.solution

end
