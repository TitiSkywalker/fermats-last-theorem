import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Quaternion
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Countable
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.AkraBazzi.SumTransform
import Mathlib.Computability.Primrec.List
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Category.MeasCat
import Mathlib.MeasureTheory.Measure.Lebesgue.VolumeOfBalls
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
import Mathlib.Probability.Kernel.IonescuTulcea.Traj
import Mathlib.RingTheory.LittleWedderburn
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Separation.CompletelyRegular
import Lean.Meta.Inductive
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
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.AkraBazzi.GrowsPolynomially
import Mathlib.Computability.Primrec.Basic
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Constructions.HaarToSphere
import Mathlib.MeasureTheory.Constructions.ProjectiveFamilyContent
import Mathlib.MeasureTheory.Function.FactorsThrough
import Mathlib.MeasureTheory.Integral.Gamma
import Mathlib.MeasureTheory.Integral.Pi
import Mathlib.MeasureTheory.OuterMeasure.OfAddContent
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.Probability.Kernel.CondDistrib
import Mathlib.Probability.Kernel.IonescuTulcea.PartialTraj
import Mathlib.Probability.Kernel.SetIntegral
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Order.LowerUpperTopology
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Complex_volume_ball_inter_norm_sum_mul_le

open MeasureTheory Metric

theorem solution {n : ℕ} (w : Fin n → ℂ) (hw : w ≠ 0) (ε : ℝ) :
    volume {b : Fin n → ℂ | b ∈ Metric.ball 0 1 ∧ ‖∑ j, b j * w j‖ ≤ ε}
      ≤ ENNReal.ofReal ((ε / ‖w‖) ^ 2) * volume (Metric.ball (0 : Fin n → ℂ) 1) := by

  rcases lt_or_ge ε 0 with hε | hε
  · have h0 : {b : Fin n → ℂ | b ∈ Metric.ball 0 1 ∧ ‖∑ j, b j * w j‖ ≤ ε} = ∅ := by
      ext b
      simp only [Set.mem_setOf_eq, Set.mem_empty_iff_false, iff_false, not_and, not_le]
      intro _
      exact hε.trans_le (norm_nonneg _)
    rw [h0, measure_empty]
    exact bot_le

  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := by
    cases n with
    | zero => exact absurd (Subsingleton.elim w 0) hw
    | succ m => exact ⟨m, rfl⟩

  obtain ⟨j₀, hj₀⟩ := Finite.exists_max fun j => ‖w j‖
  have hnorm : ‖w‖ = ‖w j₀‖ :=
    le_antisymm ((pi_norm_le_iff_of_nonneg (norm_nonneg _)).2 hj₀) (norm_le_pi_norm w j₀)
  have hw₀ : w j₀ ≠ 0 := by
    intro h
    apply hw
    have : ‖w‖ = 0 := by rw [hnorm, h, norm_zero]
    exact norm_eq_zero.1 this
  have hw₀' : 0 < ‖w j₀‖ := norm_pos_iff.2 hw₀

  have hemp : MeasurePreserving (MeasurableEquiv.piFinSuccAbove (fun _ : Fin (m + 1) => ℂ) j₀) volume volume :=
    volume_preserving_piFinSuccAbove _ j₀
  have he : ∀ b : Fin (m + 1) → ℂ,
      MeasurableEquiv.piFinSuccAbove (fun _ : Fin (m + 1) => ℂ) j₀ b = (b j₀, fun j => b (j₀.succAbove j)) :=
    fun _ => rfl

  set g : (Fin m → ℂ) → ℂ := fun b' => ∑ j, b' j * w (j₀.succAbove j) with hg
  have hgc : Continuous g := by
    rw [hg]
    fun_prop

  set T : Set (ℂ × (Fin m → ℂ)) := {p | p.2 ∈ Metric.ball 0 1 ∧ ‖p.1 * w j₀ + g p.2‖ ≤ ε} with hT
  have hTmeas : MeasurableSet T := by
    change MeasurableSet ((Prod.snd ⁻¹' Metric.ball (0 : Fin m → ℂ) 1) ∩ {p : ℂ × (Fin m → ℂ) | ‖p.1 * w j₀ + g p.2‖ ≤ ε})
    exact (measurableSet_ball.preimage measurable_snd).inter
      (isClosed_le ((continuous_fst.mul continuous_const).add (hgc.comp continuous_snd)).norm
        continuous_const).measurableSet
  have hsub : {b : Fin (m + 1) → ℂ | b ∈ Metric.ball 0 1 ∧ ‖∑ j, b j * w j‖ ≤ ε}
      ⊆ MeasurableEquiv.piFinSuccAbove (fun _ : Fin (m + 1) => ℂ) j₀ ⁻¹' T := by
    rintro b ⟨hb1, hb2⟩
    rw [Set.mem_preimage, he]
    refine ⟨?_, ?_⟩
    · rw [mem_ball_zero_iff] at hb1 ⊢
      refine lt_of_le_of_lt ?_ hb1
      exact (pi_norm_le_iff_of_nonneg (norm_nonneg _)).2 fun j => norm_le_pi_norm b (j₀.succAbove j)
    · rw [Fin.sum_univ_succAbove _ j₀] at hb2
      exact hb2

  have hfib : ∀ b' : Fin m → ℂ, volume ((fun x : ℂ => (x, b')) ⁻¹' T)
      ≤ (Metric.ball (0 : Fin m → ℂ) 1).indicator
          (fun _ => ENNReal.ofReal (ε / ‖w j₀‖) ^ 2 * (NNReal.pi : ENNReal)) b' := by
    intro b'
    by_cases hb' : b' ∈ Metric.ball (0 : Fin m → ℂ) 1
    · rw [Set.indicator_of_mem hb', ← Complex.volume_closedBall (-(g b' / w j₀)) (ε / ‖w j₀‖)]
      refine measure_mono fun x hx => ?_
      simp only [Set.mem_preimage, hT, Set.mem_setOf_eq] at hx
      obtain ⟨-, hx⟩ := hx
      rw [Metric.mem_closedBall, dist_eq_norm]
      have hxe : x - -(g b' / w j₀) = (x * w j₀ + g b') / w j₀ := by
        rw [sub_neg_eq_add, add_div' _ _ _ hw₀]
      rw [hxe, norm_div, div_le_div_iff_of_pos_right hw₀']
      exact hx
    · rw [Set.indicator_of_notMem hb']
      have h0 : (fun x : ℂ => (x, b')) ⁻¹' T = ∅ := by
        ext x
        simp only [Set.mem_preimage, hT, Set.mem_setOf_eq, Set.mem_empty_iff_false, iff_false]
        exact fun h => hb' h.1
      rw [h0, measure_empty]
  calc volume {b : Fin (m + 1) → ℂ | b ∈ Metric.ball 0 1 ∧ ‖∑ j, b j * w j‖ ≤ ε}
      ≤ volume (MeasurableEquiv.piFinSuccAbove (fun _ : Fin (m + 1) => ℂ) j₀ ⁻¹' T) := measure_mono hsub
    _ = volume T := hemp.measure_preimage_equiv T
    _ = ∫⁻ b', volume ((fun x : ℂ => (x, b')) ⁻¹' T) := by
        rw [Measure.volume_eq_prod ℂ (Fin m → ℂ)]
        exact Measure.prod_apply_symm hTmeas
    _ ≤ ∫⁻ b', (Metric.ball (0 : Fin m → ℂ) 1).indicator
          (fun _ => ENNReal.ofReal (ε / ‖w j₀‖) ^ 2 * (NNReal.pi : ENNReal)) b' := lintegral_mono hfib
    _ = ENNReal.ofReal (ε / ‖w j₀‖) ^ 2 * (NNReal.pi : ENNReal) * volume (Metric.ball (0 : Fin m → ℂ) 1) :=
        lintegral_indicator_const measurableSet_ball _
    _ = ENNReal.ofReal ((ε / ‖w‖) ^ 2) * volume (Metric.ball (0 : Fin (m + 1) → ℂ) 1) := by
        rw [volume_pi_ball _ one_pos, volume_pi_ball _ one_pos]
        simp only [Finset.prod_const, Finset.card_univ, Fintype.card_fin, Pi.zero_apply, Complex.volume_ball,
          ENNReal.ofReal_one, one_pow, one_mul]
        rw [hnorm, ENNReal.ofReal_pow (div_nonneg hε (norm_nonneg _)), pow_succ]
        ring

end S_Complex_volume_ball_inter_norm_sum_mul_le
end P2MW

-- merged from Theorems/Thm_Complex_volume_ball_inter_norm_sum_mul_le.lean
section
open MeasureTheory Metric
theorem Complex.volume_ball_inter_norm_sum_mul_le {n : ℕ} (w : Fin n → ℂ) (hw : w ≠ 0) (ε : ℝ) :
    volume {b : Fin n → ℂ | b ∈ Metric.ball 0 1 ∧ ‖∑ j, b j * w j‖ ≤ ε}
      ≤ ENNReal.ofReal ((ε / ‖w‖) ^ 2) * volume (Metric.ball (0 : Fin n → ℂ) 1) := by p2m_exact_reverting @_root_.P2MW.S_Complex_volume_ball_inter_norm_sum_mul_le.solution

end
