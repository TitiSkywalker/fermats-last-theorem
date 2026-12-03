import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Bundled
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.Matrix.Normed
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Countable
import Mathlib.CategoryTheory.Monad.Types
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
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.ModelTheory.ElementarySubstructures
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
import Mathlib.Topology.Category.Profinite.AsLimit
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.ClopenBox
import Mathlib.Topology.Order.LowerUpperTopology
import Mathlib.Topology.UniformSpace.Matrix
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Complex_exists_mul_norm_sub_le_iSup_norm_minor_of_wedge_deriv_ne_zero

theorem solution {r : ℕ} {φ : ℂ → Fin r → ℂ} {c : ℂ}
    {R : ℝ} (hR : 0 < R) (hφ : ∀ i, DifferentiableOn ℂ (fun z ↦ φ z i) (Metric.ball c R))
    (hw : ∃ p : Fin r × Fin r,
      φ c p.1 * deriv (fun z ↦ φ z p.2) c - φ c p.2 * deriv (fun z ↦ φ z p.1) c ≠ 0) :
    ∃ ρ > 0, ∃ C > 0, ∀ z ∈ Metric.ball c ρ, ∀ w ∈ Metric.ball c ρ,
      C * ‖z - w‖ ≤ ⨆ p : Fin r × Fin r, ‖φ z p.1 * φ w p.2 - φ z p.2 * φ w p.1‖ := by
  obtain ⟨⟨i, j⟩, hW₀⟩ := hw
  simp only at hW₀

  set d : Fin r → ℂ → ℂ := fun k ξ ↦ deriv (fun z ↦ φ z k) ξ with hd
  set D : ℂ × ℂ → ℂ := fun q ↦ φ q.1 i * d j q.2 - φ q.1 j * d i q.2 with hD
  set W₀ : ℂ := D (c, c) with hW₀def
  have hW₀' : W₀ ≠ 0 := hW₀
  set η : ℝ := ‖W₀‖ / 8 with hη
  have hη0 : 0 < η := by positivity

  have hdiff : ∀ k, ∀ ξ ∈ Metric.ball c R, HasDerivAt (fun z ↦ φ z k) (d k ξ) ξ := fun k ξ hξ ↦
    ((hφ k).differentiableAt (Metric.isOpen_ball.mem_nhds hξ)).hasDerivAt
  have hdcont : ∀ k, ContinuousOn (d k) (Metric.ball c R) := fun k ↦
    ((hφ k).deriv Metric.isOpen_ball).continuousOn
  have hφcont : ∀ k, ContinuousOn (fun z ↦ φ z k) (Metric.ball c R) := fun k ↦ (hφ k).continuousOn
  have hcR : c ∈ Metric.ball c R := Metric.mem_ball_self hR

  have hDc : ContinuousAt D (c, c) := by
    have h1 : ∀ k, ContinuousAt (fun q : ℂ × ℂ ↦ φ q.1 k) (c, c) := fun k ↦
      ContinuousAt.comp' (f := Prod.fst) ((hφcont k).continuousAt (Metric.isOpen_ball.mem_nhds hcR)) continuousAt_fst
    have h2 : ∀ k, ContinuousAt (fun q : ℂ × ℂ ↦ d k q.2) (c, c) := fun k ↦
      ContinuousAt.comp' (f := Prod.snd) ((hdcont k).continuousAt (Metric.isOpen_ball.mem_nhds hcR)) continuousAt_snd
    exact ((h1 i).mul (h2 j)).sub ((h1 j).mul (h2 i))

  obtain ⟨ρ₁, hρ₁, hρ₁D⟩ := Metric.continuousAt_iff.mp hDc η hη0
  refine ⟨min ρ₁ R, lt_min hρ₁ hR, 5 * η, by positivity, fun z hz w hw ↦ ?_⟩
  have hzR : z ∈ Metric.ball c R := Metric.ball_subset_ball (min_le_right _ _) hz
  have hz₁ : dist z c < ρ₁ := lt_of_lt_of_le hz (min_le_left _ _)
  have hsub : Metric.ball c (min ρ₁ R) ⊆ Metric.ball c R := Metric.ball_subset_ball (min_le_right _ _)

  have hDη : ∀ ξ ∈ Metric.ball c (min ρ₁ R), dist (D (z, ξ)) W₀ < η := fun ξ hξ ↦ by
    apply hρ₁D
    rw [Prod.dist_eq, max_lt_iff]
    exact ⟨hz₁, lt_of_lt_of_le hξ (min_le_left _ _)⟩

  set f : ℂ → ℂ := fun ξ ↦ φ z i * φ ξ j - φ z j * φ ξ i - (ξ - z) * D (z, z) with hf
  have hfd : ∀ ξ ∈ Metric.ball c (min ρ₁ R),
      HasDerivWithinAt f (D (z, ξ) - D (z, z)) (Metric.ball c (min ρ₁ R)) ξ := by
    intro ξ hξ
    apply HasDerivAt.hasDerivWithinAt
    have e : D (z, ξ) - D (z, z) = φ z i * d j ξ - φ z j * d i ξ - 1 * D (z, z) := by
      simp only [hD]; ring
    rw [e]
    exact (((hdiff j ξ (hsub hξ)).const_mul (φ z i)).sub ((hdiff i ξ (hsub hξ)).const_mul (φ z j))).sub
      (((hasDerivAt_id ξ).sub_const z).mul_const (D (z, z)))
  have hbound : ∀ ξ ∈ Metric.ball c (min ρ₁ R), ‖D (z, ξ) - D (z, z)‖ ≤ 2 * η := by
    intro ξ hξ
    have h1 := hDη ξ hξ
    have h2 := hDη z hz
    rw [dist_eq_norm] at h1 h2
    calc ‖D (z, ξ) - D (z, z)‖ = ‖(D (z, ξ) - W₀) - (D (z, z) - W₀)‖ := by ring_nf
      _ ≤ ‖D (z, ξ) - W₀‖ + ‖D (z, z) - W₀‖ := norm_sub_le _ _
      _ ≤ 2 * η := by linarith
  have hmv := (convex_ball c (min ρ₁ R)).norm_image_sub_le_of_norm_hasDerivWithin_le hfd hbound hz hw
  have hfz : f z = 0 := by simp only [hf]; ring
  have hfw : f w = (φ z i * φ w j - φ z j * φ w i) - (w - z) * D (z, z) := rfl
  rw [hfz, sub_zero, hfw] at hmv

  have hWz : 7 * η ≤ ‖D (z, z)‖ := by
    have h2 := hDη z hz
    rw [dist_eq_norm] at h2
    have : ‖W₀‖ = 8 * η := by rw [hη]; ring
    have := norm_sub_norm_le W₀ (D (z, z))
    rw [norm_sub_rev] at h2
    linarith

  have hmain : 5 * η * ‖z - w‖ ≤ ‖φ z i * φ w j - φ z j * φ w i‖ := by
    have h1 : ‖(w - z) * D (z, z)‖ - ‖φ z i * φ w j - φ z j * φ w i‖ ≤ 2 * η * ‖w - z‖ := by
      calc ‖(w - z) * D (z, z)‖ - ‖φ z i * φ w j - φ z j * φ w i‖
          ≤ ‖φ z i * φ w j - φ z j * φ w i - (w - z) * D (z, z)‖ := by
            rw [← norm_neg (φ z i * φ w j - φ z j * φ w i - (w - z) * D (z, z)), neg_sub]
            exact norm_sub_norm_le _ _
        _ ≤ 2 * η * ‖w - z‖ := hmv
    rw [norm_mul] at h1
    have h3 : 7 * η * ‖w - z‖ ≤ ‖w - z‖ * ‖D (z, z)‖ := by
      rw [mul_comm]; exact mul_le_mul_of_nonneg_left hWz (norm_nonneg _)
    rw [norm_sub_rev z w]
    linarith
  refine hmain.trans ?_
  exact le_ciSup (f := fun p : Fin r × Fin r ↦ ‖φ z p.1 * φ w p.2 - φ z p.2 * φ w p.1‖)
    (Set.finite_range _).bddAbove (i, j)

end S_Complex_exists_mul_norm_sub_le_iSup_norm_minor_of_wedge_deriv_ne_zero
end P2MW

-- merged from Theorems/Thm_Complex_exists_mul_norm_sub_le_iSup_norm_minor_of_wedge_deriv_ne_zero.lean
section
theorem Complex.exists_mul_norm_sub_le_iSup_norm_minor_of_wedge_deriv_ne_zero {r : ℕ} {φ : ℂ → Fin r → ℂ} {c : ℂ}
    {R : ℝ} (hR : 0 < R) (hφ : ∀ i, DifferentiableOn ℂ (fun z ↦ φ z i) (Metric.ball c R))
    (hw : ∃ p : Fin r × Fin r,
      φ c p.1 * deriv (fun z ↦ φ z p.2) c - φ c p.2 * deriv (fun z ↦ φ z p.1) c ≠ 0) :
    ∃ ρ > 0, ∃ C > 0, ∀ z ∈ Metric.ball c ρ, ∀ w ∈ Metric.ball c ρ,
      C * ‖z - w‖ ≤ ⨆ p : Fin r × Fin r, ‖φ z p.1 * φ w p.2 - φ z p.2 * φ w p.1‖ := by p2m_exact_reverting @_root_.P2MW.S_Complex_exists_mul_norm_sub_le_iSup_norm_minor_of_wedge_deriv_ne_zero.solution

end
