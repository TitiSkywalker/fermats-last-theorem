import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp.Completion
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.Finsupp.MonomialOrder
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Category.MeasCat
import Mathlib.MeasureTheory.Integral.Pi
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
import Mathlib.Order.SuccPred.Tree
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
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
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Finsupp.WellFounded
import Mathlib.Data.Matrix.DMatrix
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
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Continuous.Basic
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

namespace P2MW.S_AddSubgroup_exists_forall_sum_prod_inv_one_add_abs_sq_le_of_discreteTopology

set_option autoImplicit false

open MeasureTheory Set

namespace LatticeProductPoissonBound

theorem integrable_inv_one_add_abs_sq :
    Integrable (fun t : ℝ => (1 + |t|)⁻¹ ^ 2) := by
  have h := (integrable_one_add_norm (E := ℝ) (μ := volume) (r := 2)
    (by rw [Module.finrank_self]; norm_num))
  refine h.congr (Filter.Eventually.of_forall fun t => ?_)
  have ht : 0 < 1 + |t| := by positivity
  simp only [Real.norm_eq_abs]
  rw [Real.rpow_neg ht.le, Real.rpow_two, inv_pow]

theorem integrable_prod_inv_one_add_abs_sq (r : ℕ) :
    Integrable (fun z : Fin r → ℝ => ∏ k, (1 + |z k|)⁻¹ ^ 2) := by
  have h := Integrable.fintype_prod (ι := Fin r) (𝕜 := ℝ) (μ := fun _ => (volume : Measure ℝ))
    (f := fun _ t => (1 + |t|)⁻¹ ^ 2) (fun _ => integrable_inv_one_add_abs_sq)
  rw [← volume_pi] at h
  exact h

theorem prod_inv_one_add_abs_sq_nonneg {r : ℕ} (z : Fin r → ℝ) :
    0 ≤ ∏ k, (1 + |z k|)⁻¹ ^ 2 :=
  Finset.prod_nonneg fun k _ => by positivity

theorem prod_le_pow_mul_prod_of_dist_lt {r : ℕ} {ρ : ℝ} (hρ : 0 ≤ ρ) (a z : Fin r → ℝ)
    (hz : dist z a < ρ) :
    ∏ k, (1 + |a k|)⁻¹ ^ 2 ≤ (1 + ρ) ^ (2 * r) * ∏ k, (1 + |z k|)⁻¹ ^ 2 := by
  have hk : ∀ k, (1 + |a k|)⁻¹ ^ 2 ≤ (1 + ρ) ^ 2 * (1 + |z k|)⁻¹ ^ 2 := by
    intro k
    have hd : |z k - a k| ≤ ρ := by
      have := dist_le_pi_dist z a k
      rw [Real.dist_eq] at this
      linarith
    have ha : 0 < 1 + |a k| := by positivity
    have hzk : 0 < 1 + |z k| := by positivity
    have h1 : 1 + |z k| ≤ (1 + ρ) * (1 + |a k|) := by
      have : |z k| ≤ |a k| + ρ := by
        calc |z k| = |a k + (z k - a k)| := by ring_nf
          _ ≤ |a k| + |z k - a k| := abs_add_le _ _
          _ ≤ |a k| + ρ := by linarith
      nlinarith [abs_nonneg (a k)]
    have h2 : (1 + |a k|)⁻¹ ≤ (1 + ρ) * (1 + |z k|)⁻¹ := by
      rw [inv_le_iff_one_le_mul₀ ha]
      calc (1 : ℝ) = (1 + |z k|) * (1 + |z k|)⁻¹ := by field_simp
        _ ≤ (1 + ρ) * (1 + |a k|) * (1 + |z k|)⁻¹ :=
            mul_le_mul_of_nonneg_right h1 (inv_nonneg.2 hzk.le)
        _ = (1 + ρ) * (1 + |z k|)⁻¹ * (1 + |a k|) := by ring
    calc (1 + |a k|)⁻¹ ^ 2 ≤ ((1 + ρ) * (1 + |z k|)⁻¹) ^ 2 :=
          pow_le_pow_left₀ (inv_nonneg.2 ha.le) h2 2
      _ = (1 + ρ) ^ 2 * (1 + |z k|)⁻¹ ^ 2 := by ring
  calc ∏ k, (1 + |a k|)⁻¹ ^ 2 ≤ ∏ k, ((1 + ρ) ^ 2 * (1 + |z k|)⁻¹ ^ 2) :=
        Finset.prod_le_prod (fun k _ => by positivity) fun k _ => hk k
    _ = (1 + ρ) ^ (2 * r) * ∏ k, (1 + |z k|)⁻¹ ^ 2 := by
        rw [Finset.prod_mul_distrib, Finset.prod_const, Finset.card_univ, Fintype.card_fin, ← pow_mul]

theorem mul_prod_le_pow_mul_setIntegral {r : ℕ} {ρ : ℝ} (hρ : 0 < ρ) (a : Fin r → ℝ) :
    (2 * ρ) ^ r * ∏ k, (1 + |a k|)⁻¹ ^ 2 ≤
      (1 + ρ) ^ (2 * r) * ∫ z in Metric.ball a ρ, ∏ k, (1 + |z k|)⁻¹ ^ 2 := by
  have hvol : (volume (Metric.ball a ρ)).toReal = (2 * ρ) ^ r := by
    rw [Real.volume_pi_ball a hρ, Fintype.card_fin, ENNReal.toReal_ofReal (by positivity)]
  have hfin : volume (Metric.ball a ρ) < ⊤ := by
    rw [Real.volume_pi_ball a hρ]; exact ENNReal.ofReal_lt_top
  have hpos : 0 < (1 + ρ) ^ (2 * r) := by positivity

  have hconst : ∫ _ in Metric.ball a ρ, ((1 + ρ) ^ (2 * r))⁻¹ * ∏ k, (1 + |a k|)⁻¹ ^ 2 =
      (2 * ρ) ^ r * (((1 + ρ) ^ (2 * r))⁻¹ * ∏ k, (1 + |a k|)⁻¹ ^ 2) := by
    rw [setIntegral_const, smul_eq_mul, Measure.real, hvol]
  have hmono : ∫ _ in Metric.ball a ρ, ((1 + ρ) ^ (2 * r))⁻¹ * ∏ k, (1 + |a k|)⁻¹ ^ 2 ≤
      ∫ z in Metric.ball a ρ, ∏ k, (1 + |z k|)⁻¹ ^ 2 := by
    refine setIntegral_mono_on (integrableOn_const hfin.ne)
      (integrable_prod_inv_one_add_abs_sq r).integrableOn measurableSet_ball fun z hz => ?_
    rw [inv_mul_le_iff₀ hpos]
    exact prod_le_pow_mul_prod_of_dist_lt hρ.le a z (Metric.mem_ball.1 hz)
  rw [hconst] at hmono
  calc (2 * ρ) ^ r * ∏ k, (1 + |a k|)⁻¹ ^ 2
        = (1 + ρ) ^ (2 * r) * ((2 * ρ) ^ r * (((1 + ρ) ^ (2 * r))⁻¹ * ∏ k, (1 + |a k|)⁻¹ ^ 2)) := by
          field_simp
    _ ≤ (1 + ρ) ^ (2 * r) * ∫ z in Metric.ball a ρ, ∏ k, (1 + |z k|)⁻¹ ^ 2 :=
          mul_le_mul_of_nonneg_left hmono hpos.le

theorem exists_pos_forall_norm_le {r : ℕ} (Γ : AddSubgroup (Fin r → ℝ)) [DiscreteTopology Γ] :
    ∃ δ : ℝ, 0 < δ ∧ ∀ x ∈ Γ, x ≠ 0 → δ ≤ ‖x‖ := by
  have hopen : IsOpen ({0} : Set Γ) := isOpen_discrete _
  obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.1 hopen 0 rfl
  refine ⟨δ, hδ, fun x hx hx0 => ?_⟩
  by_contra h
  have h : ‖x‖ < δ := lt_of_not_ge h
  have hmem : (⟨x, hx⟩ : Γ) ∈ Metric.ball (0 : Γ) δ := by
    rw [Metric.mem_ball, Subtype.dist_eq]
    simpa using h
  have := hball hmem
  rw [Set.mem_singleton_iff, Subtype.ext_iff] at this
  exact hx0 this

theorem exists_forall_sum_le {r : ℕ} (Γ : AddSubgroup (Fin r → ℝ)) [DiscreteTopology Γ] :
    ∃ K : ℝ, ∀ (y : Fin r → ℝ) (F : Finset (Fin r → ℝ)), (↑F : Set (Fin r → ℝ)) ⊆ Γ →
      ∑ x ∈ F, ∏ k, (1 + |y k + x k|)⁻¹ ^ 2 ≤ K := by
  obtain ⟨δ, hδ, hsep⟩ := exists_pos_forall_norm_le Γ
  set ρ : ℝ := δ / 2 with hρ_def
  have hρ : 0 < ρ := by positivity
  set I : ℝ := ∫ z : Fin r → ℝ, ∏ k, (1 + |z k|)⁻¹ ^ 2 with hI_def
  refine ⟨((2 * ρ) ^ r)⁻¹ * ((1 + ρ) ^ (2 * r) * I), fun y F hF => ?_⟩
  have h2ρ : 0 < (2 * ρ) ^ r := by positivity

  have hdisj : Set.Pairwise (↑F : Set (Fin r → ℝ))
      (Function.onFun Disjoint fun x => Metric.ball (y + x) ρ) := by
    intro x hx x' hx' hne
    refine Metric.ball_disjoint_ball ?_
    have hmem : x - x' ∈ Γ := Γ.sub_mem (hF hx) (hF hx')
    have hne' : x - x' ≠ 0 := sub_ne_zero.2 hne
    have hle := hsep _ hmem hne'
    have hdist : dist (y + x) (y + x') = ‖x - x'‖ := by
      rw [dist_eq_norm]; congr 1; abel
    rw [hdist, hρ_def]; linarith

  have hsum : (2 * ρ) ^ r * ∑ x ∈ F, ∏ k, (1 + |y k + x k|)⁻¹ ^ 2 ≤
      (1 + ρ) ^ (2 * r) * ∑ x ∈ F, ∫ z in Metric.ball (y + x) ρ, ∏ k, (1 + |z k|)⁻¹ ^ 2 := by
    rw [Finset.mul_sum, Finset.mul_sum]
    refine Finset.sum_le_sum fun x _ => ?_
    have := mul_prod_le_pow_mul_setIntegral hρ (y + x)
    simpa only [Pi.add_apply] using this
  have hunion : ∑ x ∈ F, ∫ z in Metric.ball (y + x) ρ, ∏ k, (1 + |z k|)⁻¹ ^ 2 =
      ∫ z in ⋃ x ∈ F, Metric.ball (y + x) ρ, ∏ k, (1 + |z k|)⁻¹ ^ 2 :=
    (integral_biUnion_finset F (fun _ _ => measurableSet_ball) hdisj
      (fun _ _ => (integrable_prod_inv_one_add_abs_sq r).integrableOn)).symm
  have hle : ∫ z in ⋃ x ∈ F, Metric.ball (y + x) ρ, ∏ k, (1 + |z k|)⁻¹ ^ 2 ≤ I :=
    setIntegral_le_integral (integrable_prod_inv_one_add_abs_sq r)
      (Filter.Eventually.of_forall fun z => prod_inv_one_add_abs_sq_nonneg z)
  rw [hunion] at hsum
  have hpow : 0 ≤ (1 + ρ) ^ (2 * r) := by positivity
  have h3 : (2 * ρ) ^ r * ∑ x ∈ F, ∏ k, (1 + |y k + x k|)⁻¹ ^ 2 ≤ (1 + ρ) ^ (2 * r) * I :=
    hsum.trans (mul_le_mul_of_nonneg_left hle hpow)
  rw [le_inv_mul_iff₀ h2ρ]
  exact h3

end LatticeProductPoissonBound

theorem solution
    {r : ℕ} (Γ : AddSubgroup (Fin r → ℝ)) [DiscreteTopology Γ] :
    ∃ K : ℝ, ∀ (y : Fin r → ℝ) (F : Finset (Fin r → ℝ)), (↑F : Set (Fin r → ℝ)) ⊆ Γ →
      ∑ x ∈ F, ∏ k, (1 + |y k + x k|)⁻¹ ^ 2 ≤ K :=
  LatticeProductPoissonBound.exists_forall_sum_le Γ

end S_AddSubgroup_exists_forall_sum_prod_inv_one_add_abs_sq_le_of_discreteTopology
end P2MW

-- merged from Theorems/Thm_AddSubgroup_exists_forall_sum_prod_inv_one_add_abs_sq_le_of_discreteTopology.lean
section
theorem AddSubgroup.exists_forall_sum_prod_inv_one_add_abs_sq_le_of_discreteTopology
    {r : ℕ} (Γ : AddSubgroup (Fin r → ℝ)) [DiscreteTopology Γ] :
    ∃ K : ℝ, ∀ (y : Fin r → ℝ) (F : Finset (Fin r → ℝ)), (↑F : Set (Fin r → ℝ)) ⊆ Γ →
      ∑ x ∈ F, ∏ k, (1 + |y k + x k|)⁻¹ ^ 2 ≤ K := by p2m_exact_reverting @_root_.P2MW.S_AddSubgroup_exists_forall_sum_prod_inv_one_add_abs_sq_le_of_discreteTopology.solution

end
