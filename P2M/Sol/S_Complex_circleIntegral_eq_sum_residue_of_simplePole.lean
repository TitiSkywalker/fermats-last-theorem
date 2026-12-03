import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Quaternion
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.Lat
import Mathlib.Order.CompletePartialOrder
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.RestrictedProduct.Basic
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Quaternion
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.Matrix.Normed
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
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
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.Nilpotent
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
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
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

namespace P2MW.S_Complex_circleIntegral_eq_sum_residue_of_simplePole

set_option autoImplicit false
set_option maxHeartbeats 6400000

open scoped Topology
open Metric Filter

theorem solution {R : ℝ} {z₀ : ℂ} (hR : 0 < R) (h c : ℂ → ℂ) (Z : Finset ℂ)
    (hZ : ∀ a ∈ Z, a ∈ Metric.ball z₀ R)
    (hh : ∀ z ∈ Metric.closedBall z₀ R, z ∉ Z → AnalyticAt ℂ h z)
    (hloc : ∀ a ∈ Z, ∃ g : ℂ → ℂ, AnalyticAt ℂ g a ∧
      ∀ᶠ z in 𝓝[≠] a, h z = c a / (z - a) + g z) :
    (∮ z in C(z₀, R), h z) = 2 * Real.pi * Complex.I * ∑ a ∈ Z, c a := by
  classical
  choose g hg hgeq using hloc
  have hZclosed : IsClosed ((Z : Set ℂ)) := Z.finite_toSet.isClosed

  have hsum_an : ∀ (S : Finset ℂ) (z : ℂ), (∀ b ∈ S, b ≠ z) →
      AnalyticAt ℂ (fun w => ∑ b ∈ S, c b * (w - b)⁻¹) z := by
    intro S z hne
    have h₁ : AnalyticAt ℂ (∑ b ∈ S, fun w => c b * (w - b)⁻¹) z :=
      Finset.analyticAt_sum S fun b hb =>
        analyticAt_const.mul ((analyticAt_id.sub analyticAt_const).inv
          (sub_ne_zero.mpr (Ne.symm (hne b hb))))
    have heq : (∑ b ∈ S, fun w => c b * (w - b)⁻¹)
        = fun w => ∑ b ∈ S, c b * (w - b)⁻¹ := by
      funext w; simp
    exact heq ▸ h₁

  have hΦan : ∀ z ∈ Metric.closedBall z₀ R, AnalyticAt ℂ
      (fun w => if hw : w ∈ Z then g w hw w - ∑ b ∈ Z.erase w, c b * (w - b)⁻¹
                else h w - ∑ b ∈ Z, c b * (w - b)⁻¹) z := by
    intro z hz
    by_cases hzZ : z ∈ Z
    ·
      have hevNotZ : ∀ᶠ w in 𝓝[≠] z, w ∉ Z := by
        have hcl : IsClosed ((Z.erase z : Finset ℂ) : Set ℂ) :=
          (Z.erase z).finite_toSet.isClosed
        have hmem : z ∈ (((Z.erase z : Finset ℂ) : Set ℂ))ᶜ := by simp
        have h₁ : ∀ᶠ w in 𝓝 z, w ∈ (((Z.erase z : Finset ℂ) : Set ℂ))ᶜ :=
          hcl.isOpen_compl.eventually_mem hmem
        have h₂ : ∀ᶠ w in 𝓝[≠] z, w ∈ ({z}ᶜ : Set ℂ) := eventually_mem_nhdsWithin
        filter_upwards [h₁.filter_mono nhdsWithin_le_nhds, h₂] with w hw₁ hw₂ hwZ
        simp only [Set.mem_compl_iff, Finset.coe_erase, Set.mem_diff,
          Set.mem_singleton_iff, Finset.mem_coe, not_and, not_not] at hw₁
        exact hw₂ (hw₁ hwZ)
      have hev : (fun w => if hw : w ∈ Z then g w hw w - ∑ b ∈ Z.erase w, c b * (w - b)⁻¹
            else h w - ∑ b ∈ Z, c b * (w - b)⁻¹)
          =ᶠ[𝓝[≠] z] fun w => g z hzZ w - ∑ b ∈ Z.erase z, c b * (w - b)⁻¹ := by
        filter_upwards [hgeq z hzZ, hevNotZ] with w hw hwZ
        simp only [dif_neg hwZ]
        rw [hw, ← Finset.add_sum_erase Z _ hzZ]
        simp only [div_eq_mul_inv]
        ring
      have hΨan : AnalyticAt ℂ
          (fun w => g z hzZ w - ∑ b ∈ Z.erase z, c b * (w - b)⁻¹) z :=
        (hg z hzZ).sub (hsum_an _ z fun b hb => (Finset.mem_erase.mp hb).1)
      have hfull : (fun w => if hw : w ∈ Z then g w hw w - ∑ b ∈ Z.erase w, c b * (w - b)⁻¹
            else h w - ∑ b ∈ Z, c b * (w - b)⁻¹)
          =ᶠ[𝓝 z] fun w => g z hzZ w - ∑ b ∈ Z.erase z, c b * (w - b)⁻¹ :=
        eventuallyEq_nhds_of_eventuallyEq_nhdsNE hev (by simp only [dif_pos hzZ])
      exact hΨan.congr hfull.symm
    ·
      have hopen : ∀ᶠ w in 𝓝 z, w ∉ Z := by
        have : ∀ᶠ w in 𝓝 z, w ∈ ((Z : Set ℂ))ᶜ :=
          hZclosed.isOpen_compl.eventually_mem (by simpa using hzZ)
        simpa using this
      have hev : (fun w => if hw : w ∈ Z then g w hw w - ∑ b ∈ Z.erase w, c b * (w - b)⁻¹
            else h w - ∑ b ∈ Z, c b * (w - b)⁻¹)
          =ᶠ[𝓝 z] fun w => h w - ∑ b ∈ Z, c b * (w - b)⁻¹ := by
        filter_upwards [hopen] with w hw
        simp only [dif_neg hw]
      have han : AnalyticAt ℂ (fun w => h w - ∑ b ∈ Z, c b * (w - b)⁻¹) z :=
        (hh z hz hzZ).sub (hsum_an Z z fun b hb hbz => hzZ (hbz ▸ hb))
      exact han.congr hev.symm

  have h0 : (∮ z in C(z₀, R),
      (if hz : z ∈ Z then g z hz z - ∑ b ∈ Z.erase z, c b * (z - b)⁻¹
       else h z - ∑ b ∈ Z, c b * (z - b)⁻¹)) = 0 :=
    Complex.circleIntegral_eq_zero_of_differentiable_on_off_countable hR.le Set.countable_empty
      (fun z hz => ((hΦan z hz).continuousAt).continuousWithinAt)
      (fun z hz => (hΦan z (Metric.ball_subset_closedBall hz.1)).differentiableAt)

  have hZsphere : ∀ z ∈ Metric.sphere z₀ R, z ∉ Z := by
    intro z hzs hzZ
    have h₁ := hZ z hzZ
    rw [Metric.mem_ball] at h₁
    rw [Metric.mem_sphere] at hzs
    exact absurd hzs (ne_of_lt h₁)

  have h1 : (∮ z in C(z₀, R), (h z - ∑ b ∈ Z, c b * (z - b)⁻¹)) = 0 := by
    rw [circleIntegral.integral_congr (R := R) (c := z₀)
      (f := fun z => h z - ∑ b ∈ Z, c b * (z - b)⁻¹)
      (g := fun z => if hz : z ∈ Z then g z hz z - ∑ b ∈ Z.erase z, c b * (z - b)⁻¹
            else h z - ∑ b ∈ Z, c b * (z - b)⁻¹)
      hR.le (fun z hzs => by simp only [dif_neg (hZsphere z hzs)])]
    exact h0

  have hIntTerm : ∀ b ∈ Z, CircleIntegrable (fun z => c b * (z - b)⁻¹) z₀ R := by
    intro b hb
    have hbs : b ∉ Metric.sphere z₀ |R| := by
      intro hmem
      have h₁ := hZ b hb
      rw [Metric.mem_ball] at h₁
      rw [Metric.mem_sphere, abs_of_pos hR] at hmem
      exact absurd hmem (ne_of_lt h₁)
    have h₁ : CircleIntegrable (fun z => (z - b)⁻¹) z₀ R :=
      circleIntegrable_sub_inv_iff.mpr (Or.inr hbs)
    have heq : (c b • fun z : ℂ => (z - b)⁻¹) = fun z => c b * (z - b)⁻¹ := by
      funext w; simp [smul_eq_mul]
    exact heq ▸ h₁.const_smul
  have hInth : CircleIntegrable h z₀ R :=
    ContinuousOn.circleIntegrable hR.le fun z hzs =>
      ((hh z (Metric.sphere_subset_closedBall hzs) (hZsphere z hzs)).continuousAt).continuousWithinAt
  have hIntP : CircleIntegrable (fun z => ∑ b ∈ Z, c b * (z - b)⁻¹) z₀ R := by
    have h₁ := CircleIntegrable.sum Z hIntTerm
    have heq : (∑ b ∈ Z, fun z => c b * (z - b)⁻¹)
        = fun z => ∑ b ∈ Z, c b * (z - b)⁻¹ := by
      funext w; simp
    exact heq ▸ h₁

  have h2 : (∮ z in C(z₀, R), h z) = ∮ z in C(z₀, R), ∑ b ∈ Z, c b * (z - b)⁻¹ := by
    have h₁ : (∮ z in C(z₀, R), h z) - (∮ z in C(z₀, R), ∑ b ∈ Z, c b * (z - b)⁻¹) = 0 := by
      rw [← circleIntegral.integral_sub hInth hIntP]
      exact h1
    exact sub_eq_zero.mp h₁

  have hterm : ∀ b ∈ Z, (∮ z in C(z₀, R), c b * (z - b)⁻¹)
      = c b * (2 * Real.pi * Complex.I) := by
    intro b hb
    have h₁ := circleIntegral.integral_smul (c b) (fun z => (z - b)⁻¹) z₀ R
    simp only [smul_eq_mul] at h₁
    rw [h₁, circleIntegral.integral_sub_inv_of_mem_ball (hZ b hb)]
  have h3 : (∮ z in C(z₀, R), ∑ b ∈ Z, c b * (z - b)⁻¹)
      = ∑ b ∈ Z, c b * (2 * Real.pi * Complex.I) := by
    rw [circleIntegral.integral_fun_sum hIntTerm]
    exact Finset.sum_congr rfl hterm
  rw [h2, h3, ← Finset.sum_mul]
  ring

end S_Complex_circleIntegral_eq_sum_residue_of_simplePole
end P2MW

-- merged from Theorems/Thm_Complex_circleIntegral_eq_sum_residue_of_simplePole.lean
section
open scoped Topology

theorem Complex.circleIntegral_eq_sum_residue_of_simplePole
    {R : ℝ} {z₀ : ℂ} (hR : 0 < R) (h c : ℂ → ℂ) (Z : Finset ℂ)
    (hZ : ∀ a ∈ Z, a ∈ Metric.ball z₀ R)
    (hh : ∀ z ∈ Metric.closedBall z₀ R, z ∉ Z → AnalyticAt ℂ h z)
    (hloc : ∀ a ∈ Z, ∃ g : ℂ → ℂ, AnalyticAt ℂ g a ∧
      ∀ᶠ z in 𝓝[≠] a, h z = c a / (z - a) + g z) :
    (∮ z in C(z₀, R), h z) = 2 * Real.pi * Complex.I * ∑ a ∈ Z, c a := by p2m_exact_reverting @_root_.P2MW.S_Complex_circleIntegral_eq_sum_residue_of_simplePole.solution

end
