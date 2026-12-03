import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UnitDisc.Basic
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
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Grade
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Group.NatPowAssoc
import Mathlib.Algebra.Group.PNatPowAssoc
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.SumsOfSquares
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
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
import Mathlib.CategoryTheory.Category.Bipointed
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
import Mathlib.GroupTheory.ClassEquation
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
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
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AutomorphicForm_LocalIntertwining_tendsto_integral_sq_rpow_sub_one_mul_realAtom_nhdsGT_one_half

set_option autoImplicit false

open MeasureTheory Filter Topology

noncomputable section

namespace ARCHA4R

def atom (k : ℤ) (σ x : ℝ) : ℂ :=
  ((((x : ℝ) : ℂ) - Complex.I) / ((Real.sqrt (1 + x ^ 2) : ℝ) : ℂ)) ^ k * (((1 + x ^ 2 : ℝ) : ℂ)) ^ (-((σ : ℂ) + 1 / 2))

theorem one_add_sq_pos (x : ℝ) : 0 < 1 + x ^ 2 := by positivity

theorem norm_phase (x : ℝ) : ‖(((x : ℝ) : ℂ) - Complex.I) / ((Real.sqrt (1 + x ^ 2) : ℝ) : ℂ)‖ = 1 := by
  have h1 : ‖((x : ℝ) : ℂ) - Complex.I‖ = Real.sqrt (1 + x ^ 2) := by
    rw [Complex.norm_eq_sqrt_sq_add_sq]; congr 1; simp; ring
  have h2 : Real.sqrt (1 + x ^ 2) ≠ 0 := (Real.sqrt_pos.mpr (one_add_sq_pos x)).ne'
  rw [norm_div, h1, Complex.norm_real, Real.norm_of_nonneg (Real.sqrt_nonneg _), div_self h2]

theorem norm_atom (k : ℤ) (σ x : ℝ) : ‖atom k σ x‖ = (1 + x ^ 2) ^ (-(σ + 1 / 2)) := by
  rw [atom, norm_mul, norm_zpow, norm_phase, one_zpow, one_mul,
    Complex.norm_cpow_eq_rpow_re_of_pos (one_add_sq_pos x)]
  congr 1
  simp

theorem continuous_phase : Continuous fun x : ℝ => (((x : ℝ) : ℂ) - Complex.I) / ((Real.sqrt (1 + x ^ 2) : ℝ) : ℂ) := by
  refine Continuous.div (by fun_prop) (by fun_prop) fun x => ?_
  exact_mod_cast (Real.sqrt_pos.mpr (one_add_sq_pos x)).ne'

theorem continuous_atom (k : ℤ) (σ : ℝ) : Continuous (atom k σ) := by
  unfold atom
  refine Continuous.mul (continuous_phase.zpow₀ k fun x => Or.inl ?_) ?_
  · intro h
    have := norm_phase x
    rw [h, norm_zero] at this
    exact zero_ne_one this
  · refine Continuous.cpow (by fun_prop) continuous_const fun x => ?_
    exact_mod_cast Complex.ofReal_mem_slitPlane.mpr (one_add_sq_pos x)

theorem sq_le (c' d' x : ℝ) : (c' * x + d') ^ 2 ≤ (c' ^ 2 + d' ^ 2) * (1 + x ^ 2) := by
  nlinarith [sq_nonneg (c' - d' * x)]

theorem rpow_le_max (K t : ℝ) (hK : 0 ≤ K) (ht0 : 0 ≤ t) (ht1 : t ≤ 1) : K ^ t ≤ max 1 K := by
  rcases le_or_gt K 1 with h | h
  · exact (Real.rpow_le_one hK h ht0).trans (le_max_left _ _)
  · refine (Real.rpow_le_rpow_of_exponent_le h.le ht1).trans ?_
    rw [Real.rpow_one]; exact le_max_right _ _

theorem norm_F_le {c' d' : ℝ} (k : ℤ) {σ : ℝ} (hσ : 1 / 2 < σ) (hσ1 : σ ≤ 1) (x : ℝ) :
    ‖((((c' * x + d') ^ 2) ^ (σ - 1 / 2) - 1 : ℝ) : ℂ) * atom k σ x‖
      ≤ (max 1 (c' ^ 2 + d' ^ 2) + 1) * (1 + x ^ 2)⁻¹ := by
  set t : ℝ := σ - 1 / 2 with ht
  have ht0 : 0 ≤ t := by rw [ht]; linarith
  have ht1 : t ≤ 1 := by rw [ht]; linarith
  set K : ℝ := c' ^ 2 + d' ^ 2 with hK
  have hK0 : 0 ≤ K := by rw [hK]; positivity
  have hX : 0 < 1 + x ^ 2 := one_add_sq_pos x
  rw [norm_mul, Complex.norm_real, norm_atom]
  have hWt : ((c' * x + d') ^ 2) ^ t ≤ max 1 K * (1 + x ^ 2) ^ t := by
    calc ((c' * x + d') ^ 2) ^ t ≤ (K * (1 + x ^ 2)) ^ t := Real.rpow_le_rpow (sq_nonneg _) (sq_le c' d' x) ht0
      _ = K ^ t * (1 + x ^ 2) ^ t := Real.mul_rpow hK0 hX.le
      _ ≤ max 1 K * (1 + x ^ 2) ^ t :=
          mul_le_mul_of_nonneg_right (rpow_le_max K t hK0 ht0 ht1) (Real.rpow_nonneg hX.le _)
  have habs : ‖((c' * x + d') ^ 2) ^ t - 1‖ ≤ ((c' * x + d') ^ 2) ^ t + 1 := by
    refine (norm_sub_le _ _).trans ?_
    rw [Real.norm_of_nonneg (Real.rpow_nonneg (sq_nonneg _) _), norm_one]
  have h1 : (1 + x ^ 2) ^ t * (1 + x ^ 2) ^ (-(σ + 1 / 2)) = (1 + x ^ 2)⁻¹ := by
    rw [← Real.rpow_add hX, ← Real.rpow_neg_one]; congr 1; rw [ht]; ring
  have h2 : (1 + x ^ 2) ^ (-(σ + 1 / 2)) ≤ (1 + x ^ 2)⁻¹ := by
    rw [← Real.rpow_neg_one]
    exact Real.rpow_le_rpow_of_exponent_le (by nlinarith [sq_nonneg x]) (by linarith)
  have hpos : 0 ≤ (1 + x ^ 2) ^ (-(σ + 1 / 2)) := Real.rpow_nonneg hX.le _
  have hM0 : 0 ≤ max 1 K := le_trans zero_le_one (le_max_left _ _)
  calc ‖((c' * x + d') ^ 2) ^ t - 1‖ * (1 + x ^ 2) ^ (-(σ + 1 / 2))
      ≤ (max 1 K * (1 + x ^ 2) ^ t + 1) * (1 + x ^ 2) ^ (-(σ + 1 / 2)) :=
        mul_le_mul_of_nonneg_right (habs.trans (by linarith [hWt])) hpos
    _ = max 1 K * ((1 + x ^ 2) ^ t * (1 + x ^ 2) ^ (-(σ + 1 / 2))) + (1 + x ^ 2) ^ (-(σ + 1 / 2)) := by ring
    _ ≤ max 1 K * (1 + x ^ 2)⁻¹ + (1 + x ^ 2)⁻¹ := by rw [h1]; linarith [h2]
    _ = (max 1 K + 1) * (1 + x ^ 2)⁻¹ := by ring

theorem tendsto_F {c' d' : ℝ} (k : ℤ) {x : ℝ} (hx : c' * x + d' ≠ 0) :
    Tendsto (fun σ : ℝ => ((((c' * x + d') ^ 2) ^ (σ - 1 / 2) - 1 : ℝ) : ℂ) * atom k σ x)
      (𝓝[>] (1 / 2 : ℝ)) (𝓝 0) := by
  have hW : (c' * x + d') ^ 2 ≠ 0 := pow_ne_zero 2 hx
  have h1 : Tendsto (fun σ : ℝ => ((c' * x + d') ^ 2) ^ (σ - 1 / 2)) (𝓝[>] (1 / 2 : ℝ)) (𝓝 1) := by
    have hc : ContinuousAt (fun t : ℝ => ((c' * x + d') ^ 2) ^ t) 0 := Real.continuousAt_const_rpow hW
    have h2 : Tendsto (fun σ : ℝ => σ - 1 / 2) (𝓝[>] (1 / 2 : ℝ)) (𝓝 0) := by
      have : Tendsto (fun σ : ℝ => σ - 1 / 2) (𝓝 (1 / 2 : ℝ)) (𝓝 ((1 / 2 : ℝ) - 1 / 2)) := tendsto_id.sub_const _
      rw [sub_self] at this
      exact this.mono_left nhdsWithin_le_nhds
    have h3 := hc.tendsto.comp h2
    rw [Real.rpow_zero] at h3
    exact h3
  have h4 : Tendsto (fun σ : ℝ => ‖(((c' * x + d') ^ 2) ^ (σ - 1 / 2) - 1 : ℝ)‖) (𝓝[>] (1 / 2 : ℝ)) (𝓝 0) := by
    have := (tendsto_sub_nhds_zero_iff.mpr h1).norm
    rwa [norm_zero] at this
  refine squeeze_zero_norm' ?_ h4
  filter_upwards [self_mem_nhdsWithin] with σ hσ
  rw [norm_mul, Complex.norm_real, norm_atom]
  refine mul_le_of_le_one_right (norm_nonneg _) ?_
  have hσ' : (1 / 2 : ℝ) < σ := hσ
  exact Real.rpow_le_one_of_one_le_of_nonpos (by nlinarith [sq_nonneg x]) (by linarith)

theorem main (c' d' : ℝ) (h : c' ≠ 0 ∨ d' ≠ 0) (k : ℤ) :
    Tendsto (fun σ : ℝ =>
        ∫ x : ℝ, ((((c' * x + d') ^ 2) ^ (σ - 1 / 2) - 1 : ℝ) : ℂ) * atom k σ x)
      (𝓝[>] (1 / 2 : ℝ)) (𝓝 0) := by
  have hIoc : ∀ᶠ σ : ℝ in 𝓝[>] (1 / 2 : ℝ), σ ∈ Set.Ioc (1 / 2 : ℝ) 1 := Ioc_mem_nhdsGT (by norm_num)
  have hae : ∀ᵐ x : ℝ, c' * x + d' ≠ 0 := by
    rcases eq_or_ne c' 0 with hc | hc
    · refine ae_of_all _ fun x => ?_
      rw [hc, zero_mul, zero_add]
      exact h.resolve_left (not_not.mpr hc)
    · have hsub : {x : ℝ | ¬(c' * x + d' ≠ 0)} ⊆ {-d' / c'} := fun x hx => by
        simp only [Set.mem_setOf_eq, not_not] at hx
        rw [Set.mem_singleton_iff, eq_div_iff hc]
        linarith
      exact ae_iff.2 (measure_mono_null hsub (measure_singleton _))
  rw [show (0 : ℂ) = ∫ _ : ℝ, (0 : ℂ) by simp]
  refine tendsto_integral_filter_of_dominated_convergence (fun x => (max 1 (c' ^ 2 + d' ^ 2) + 1) * (1 + x ^ 2)⁻¹)
    ?_ ?_ ?_ ?_
  · filter_upwards [hIoc] with σ hσ
    have ht0 : 0 ≤ σ - 1 / 2 := by linarith [hσ.1]
    exact (Continuous.mul (Complex.continuous_ofReal.comp
      ((Continuous.rpow_const (by fun_prop) fun x => Or.inr ht0).sub continuous_const)) (continuous_atom k σ)).aestronglyMeasurable
  · filter_upwards [hIoc] with σ hσ
    exact ae_of_all _ fun x => norm_F_le k hσ.1 hσ.2 x
  · exact integrable_inv_one_add_sq.const_mul _
  · filter_upwards [hae] with x hx
    exact tendsto_F k hx

end ARCHA4R

end

theorem solution
    (c' d' : ℝ) (_h : c' ≠ 0 ∨ d' ≠ 0) (k : ℤ) :
    Tendsto (fun σ : ℝ =>
        ∫ x : ℝ, ((((c' * x + d') ^ 2) ^ (σ - 1 / 2) - 1 : ℝ) : ℂ)
          * (((((x : ℝ) : ℂ) - Complex.I) / ((Real.sqrt (1 + x ^ 2) : ℝ) : ℂ)) ^ k
              * (((1 + x ^ 2 : ℝ) : ℂ)) ^ (-((σ : ℂ) + 1 / 2))))
      (𝓝[>] (1 / 2 : ℝ)) (𝓝 0) := by
  exact ARCHA4R.main c' d' _h k

end S_AutomorphicForm_LocalIntertwining_tendsto_integral_sq_rpow_sub_one_mul_realAtom_nhdsGT_one_half
end P2MW

-- merged from Theorems/Thm_AutomorphicForm_LocalIntertwining_tendsto_integral_sq_rpow_sub_one_mul_realAtom_nhdsGT_one_half.lean
section
set_option autoImplicit false

open MeasureTheory Filter Topology

theorem AutomorphicForm.LocalIntertwining.tendsto_integral_sq_rpow_sub_one_mul_realAtom_nhdsGT_one_half
    (c' d' : ℝ) (_h : c' ≠ 0 ∨ d' ≠ 0) (k : ℤ) :
    Tendsto (fun σ : ℝ =>
        ∫ x : ℝ, ((((c' * x + d') ^ 2) ^ (σ - 1 / 2) - 1 : ℝ) : ℂ)
          * (((((x : ℝ) : ℂ) - Complex.I) / ((Real.sqrt (1 + x ^ 2) : ℝ) : ℂ)) ^ k
              * (((1 + x ^ 2 : ℝ) : ℂ)) ^ (-((σ : ℂ) + 1 / 2))))
      (𝓝[>] (1 / 2 : ℝ)) (𝓝 0) := by p2m_exact_reverting @_root_.P2MW.S_AutomorphicForm_LocalIntertwining_tendsto_integral_sq_rpow_sub_one_mul_realAtom_nhdsGT_one_half.solution

end
