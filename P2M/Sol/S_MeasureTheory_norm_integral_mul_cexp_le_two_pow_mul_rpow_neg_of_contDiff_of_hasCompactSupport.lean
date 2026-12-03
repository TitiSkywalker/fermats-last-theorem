import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.SchwartzSpace.Fourier
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp.Completion
import Mathlib.Analysis.Quaternion
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.Finsupp.MonomialOrder
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.ModelTheory.Basic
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.ProperAction.Basic
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Order.ScottTopology
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.SumsOfSquares
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.SchwartzSpace.Deriv
import Mathlib.Analysis.Fourier.FourierTransformDeriv
import Mathlib.Analysis.Fourier.Inversion
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.Normed.Group.HomCompletion
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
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
import Mathlib.Data.Finsupp.WellFounded
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.PerfectPairing.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.LinearAlgebra.Reflection
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_MeasureTheory_norm_integral_mul_cexp_le_two_pow_mul_rpow_neg_of_contDiff_of_hasCompactSupport

set_option autoImplicit false

open MeasureTheory

namespace Ws31
namespace C1cB

noncomputable def osc (l : ℝ) (u : ℝ) : ℂ := Complex.exp (Complex.I * (l : ℂ) * (u : ℂ))

theorem norm_osc (l u : ℝ) : ‖osc l u‖ = 1 := by
  unfold osc
  rw [Complex.norm_exp]
  simp

theorem continuous_osc (l : ℝ) : Continuous (osc l) := by
  unfold osc; fun_prop

theorem hasDerivAt_osc (l u : ℝ) :
    HasDerivAt (osc l) (Complex.I * (l : ℂ) * osc l u) u := by
  have h1 : HasDerivAt (fun y : ℝ => ((id y : ℝ) : ℂ)) ((1 : ℝ) : ℂ) u := (hasDerivAt_id u).ofReal_comp
  have h2 := (h1.const_mul (Complex.I * (l : ℂ))).cexp
  refine (h2.congr_deriv ?_)
  simp only [id, Complex.ofReal_one, mul_one, osc]
  ring

theorem tendsto_atTop_zero_of_hasCompactSupport (f : ℝ → ℂ) (hf : HasCompactSupport f) :
    Filter.Tendsto f Filter.atTop (nhds 0) := by
  obtain ⟨R, hR⟩ := hf.isCompact.bddAbove
  refine tendsto_const_nhds.congr' ?_
  filter_upwards [Filter.eventually_gt_atTop R] with x hx
  exact (image_eq_zero_of_notMem_tsupport (fun h => (not_le.mpr hx) (hR h))).symm

theorem tendsto_atBot_zero_of_hasCompactSupport (f : ℝ → ℂ) (hf : HasCompactSupport f) :
    Filter.Tendsto f Filter.atBot (nhds 0) := by
  obtain ⟨R, hR⟩ := hf.isCompact.bddBelow
  refine tendsto_const_nhds.congr' ?_
  filter_upwards [Filter.eventually_lt_atBot R] with x hx
  exact (image_eq_zero_of_notMem_tsupport (fun h => (not_le.mpr hx) (hR h))).symm

theorem ibp_step (l : ℝ) (G : ℝ → ℂ) (hG : ContDiff ℝ 1 G) (hGc : HasCompactSupport G) :
    Complex.I * (l : ℂ) * ∫ u : ℝ, G u * osc l u = - ∫ u : ℝ, deriv G u * osc l u := by
  have hGd : Differentiable ℝ G := hG.differentiable one_ne_zero
  have hG'c : Continuous (deriv G) := hG.continuous_deriv le_rfl
  have hGcont : Continuous G := hG.continuous
  have hu : ∀ x ∈ tsupport (osc l), HasDerivAt G (deriv G x) x := fun x _ => (hGd x).hasDerivAt
  have hv : ∀ x ∈ tsupport G, HasDerivAt (osc l) (Complex.I * (l : ℂ) * osc l x) x :=
    fun x _ => hasDerivAt_osc l x
  have i1 : Integrable (G * fun x => Complex.I * (l : ℂ) * osc l x) :=
    (hGcont.mul (continuous_const.mul (continuous_osc l))).integrable_of_hasCompactSupport hGc.mul_right
  have i2 : Integrable (deriv G * osc l) :=
    (hG'c.mul (continuous_osc l)).integrable_of_hasCompactSupport hGc.deriv.mul_right
  have hGo : HasCompactSupport (G * osc l) := hGc.mul_right
  have key := integral_mul_deriv_eq_deriv_mul hu hv i1 i2
    (tendsto_atBot_zero_of_hasCompactSupport _ hGo) (tendsto_atTop_zero_of_hasCompactSupport _ hGo)

  calc Complex.I * (l : ℂ) * ∫ u : ℝ, G u * osc l u
      = ∫ u : ℝ, Complex.I * (l : ℂ) * (G u * osc l u) := (integral_const_mul _ _).symm
    _ = ∫ u : ℝ, G u * (Complex.I * (l : ℂ) * osc l u) :=
        integral_congr_ae (ae_of_all _ fun x => by ring)
    _ = 0 - 0 - ∫ u : ℝ, deriv G u * osc l u := key
    _ = - ∫ u : ℝ, deriv G u * osc l u := by ring

theorem ibp_iter (l : ℝ) : ∀ (n : ℕ) (G : ℝ → ℂ), ContDiff ℝ n G → HasCompactSupport G →
    (Complex.I * (l : ℂ)) ^ n * ∫ u : ℝ, G u * osc l u = (-1) ^ n * ∫ u : ℝ, iteratedDeriv n G u * osc l u := by
  intro n
  induction n with
  | zero => intro G _ _; simp [iteratedDeriv_zero]
  | succ n ih =>
    intro G hG hGc
    have hG' : ContDiff ℝ ((n : WithTop ℕ∞) + 1) G := by simpa using hG
    have h1 : ContDiff ℝ 1 G := hG'.of_le (by simp)
    have hdG : ContDiff ℝ n (deriv G) := (contDiff_succ_iff_deriv.mp hG').2.2
    have step := ibp_step l G h1 hGc
    have rec_ := ih (deriv G) hdG hGc.deriv
    rw [iteratedDeriv_succ', pow_succ, pow_succ]
    calc (Complex.I * (l : ℂ)) ^ n * (Complex.I * (l : ℂ)) * ∫ u : ℝ, G u * osc l u
        = (Complex.I * (l : ℂ)) ^ n * ((Complex.I * (l : ℂ)) * ∫ u : ℝ, G u * osc l u) := by ring
      _ = (Complex.I * (l : ℂ)) ^ n * (- ∫ u : ℝ, deriv G u * osc l u) := by rw [step]
      _ = - ((Complex.I * (l : ℂ)) ^ n * ∫ u : ℝ, deriv G u * osc l u) := by ring
      _ = - ((-1) ^ n * ∫ u : ℝ, iteratedDeriv n (deriv G) u * osc l u) := by rw [rec_]
      _ = (-1) ^ n * (-1) * ∫ u : ℝ, iteratedDeriv n (deriv G) u * osc l u := by ring

theorem norm_integral_mul_osc_le (l : ℝ) (G : ℝ → ℂ) :
    ‖∫ u : ℝ, G u * osc l u‖ ≤ ∫ u : ℝ, ‖G u‖ := by
  refine (norm_integral_le_integral_norm _).trans (le_of_eq ?_)
  refine integral_congr_ae (ae_of_all _ fun u => ?_)
  show ‖G u * osc l u‖ = ‖G u‖
  rw [norm_mul, norm_osc, mul_one]

theorem main (N : ℕ) (H : ℝ → ℂ) (hH : ContDiff ℝ N H) (hHc : HasCompactSupport H) (l : ℝ) :
    ‖∫ u : ℝ, H u * Complex.exp (Complex.I * (l : ℂ) * (u : ℂ))‖
      ≤ 2 ^ N * ((∫ u : ℝ, ‖H u‖) + ∫ u : ℝ, ‖iteratedDeriv N H u‖) * (1 + |l|) ^ (-(N : ℝ)) := by
  change ‖∫ u : ℝ, H u * osc l u‖ ≤ _
  set A : ℝ := ∫ u : ℝ, ‖H u‖ with hA
  set B : ℝ := ∫ u : ℝ, ‖iteratedDeriv N H u‖ with hB
  have hA0 : 0 ≤ A := integral_nonneg fun u => norm_nonneg _
  have hB0 : 0 ≤ B := integral_nonneg fun u => norm_nonneg _
  have hl0 : 0 < 1 + |l| := by positivity
  have hpow : (1 + |l|) ^ (-(N : ℝ)) = ((1 + |l|) ^ N)⁻¹ := by
    rw [Real.rpow_neg hl0.le, Real.rpow_natCast]
  rw [hpow]
  by_cases hl : |l| ≤ 1
  ·
    have h1 : ‖∫ u : ℝ, H u * osc l u‖ ≤ A := norm_integral_mul_osc_le l H
    have h2 : (1 + |l|) ^ N ≤ 2 ^ N := pow_le_pow_left₀ hl0.le (by linarith) N
    have h3 : 1 ≤ 2 ^ N * ((1 + |l|) ^ N)⁻¹ := by
      rw [← div_eq_mul_inv, one_le_div (pow_pos hl0 N)]; exact h2
    calc ‖∫ u : ℝ, H u * osc l u‖ ≤ A := h1
      _ ≤ (A + B) * 1 := by linarith
      _ ≤ (A + B) * (2 ^ N * ((1 + |l|) ^ N)⁻¹) :=
          mul_le_mul_of_nonneg_left h3 (add_nonneg hA0 hB0)
      _ = 2 ^ N * (A + B) * ((1 + |l|) ^ N)⁻¹ := by ring
  ·
    have hl1 : 1 < |l| := lt_of_not_ge hl
    have hlpos : 0 < |l| := lt_trans one_pos hl1
    have hne : (Complex.I * (l : ℂ)) ^ N ≠ 0 := by
      apply pow_ne_zero
      apply mul_ne_zero Complex.I_ne_zero
      exact_mod_cast (abs_pos.mp hlpos).symm.symm
    have hid := ibp_iter l N H hH hHc
    have hnI : ‖(Complex.I * (l : ℂ)) ^ N‖ = |l| ^ N := by
      rw [norm_pow, norm_mul, Complex.norm_I, one_mul, Complex.norm_real, Real.norm_eq_abs]
    have h1 : |l| ^ N * ‖∫ u : ℝ, H u * osc l u‖ ≤ B := by
      have := congrArg (fun z => ‖z‖) hid
      simp only [norm_mul, hnI, norm_pow, norm_neg, norm_one, one_pow, one_mul] at this
      rw [this]
      exact norm_integral_mul_osc_le l _
    have hlN : 0 < |l| ^ N := pow_pos hlpos N
    have h2 : ‖∫ u : ℝ, H u * osc l u‖ ≤ B * (|l| ^ N)⁻¹ := by
      rw [← div_eq_mul_inv, le_div_iff₀ hlN, mul_comm]; exact h1

    have h3 : (|l| ^ N)⁻¹ ≤ 2 ^ N * ((1 + |l|) ^ N)⁻¹ := by
      have key : (1 + |l|) ^ N ≤ 2 ^ N * |l| ^ N := by
        rw [← mul_pow]; exact pow_le_pow_left₀ hl0.le (by linarith) N
      have h2N : (2 : ℝ) ^ N ≠ 0 := pow_ne_zero N two_ne_zero
      calc (|l| ^ N)⁻¹ = 2 ^ N * (2 ^ N * |l| ^ N)⁻¹ := by
            rw [mul_inv, ← mul_assoc, mul_inv_cancel₀ h2N, one_mul]
        _ ≤ 2 ^ N * ((1 + |l|) ^ N)⁻¹ :=
            mul_le_mul_of_nonneg_left (inv_anti₀ (pow_pos hl0 N) key) (pow_nonneg zero_le_two N)
    calc ‖∫ u : ℝ, H u * osc l u‖ ≤ B * (|l| ^ N)⁻¹ := h2
      _ ≤ (A + B) * (|l| ^ N)⁻¹ := mul_le_mul_of_nonneg_right (by linarith) (inv_nonneg.mpr hlN.le)
      _ ≤ (A + B) * (2 ^ N * ((1 + |l|) ^ N)⁻¹) := mul_le_mul_of_nonneg_left h3 (add_nonneg hA0 hB0)
      _ = 2 ^ N * (A + B) * ((1 + |l|) ^ N)⁻¹ := by ring

end Ws31.C1cB

theorem solution
    (N : ℕ) (H : ℝ → ℂ) (hH : ContDiff ℝ N H) (hHc : HasCompactSupport H) (l : ℝ) :
    ‖∫ u : ℝ, H u * Complex.exp (Complex.I * (l : ℂ) * (u : ℂ))‖
      ≤ 2 ^ N * ((∫ u : ℝ, ‖H u‖) + ∫ u : ℝ, ‖iteratedDeriv N H u‖) * (1 + |l|) ^ (-(N : ℝ)) :=
  Ws31.C1cB.main N H hH hHc l

end S_MeasureTheory_norm_integral_mul_cexp_le_two_pow_mul_rpow_neg_of_contDiff_of_hasCompactSupport
end P2MW

-- merged from Theorems/Thm_MeasureTheory_norm_integral_mul_cexp_le_two_pow_mul_rpow_neg_of_contDiff_of_hasCompactSupport.lean
section
set_option autoImplicit false

open MeasureTheory

theorem MeasureTheory.norm_integral_mul_cexp_le_two_pow_mul_rpow_neg_of_contDiff_of_hasCompactSupport
    (N : ℕ) (H : ℝ → ℂ) (hH : ContDiff ℝ N H) (hHc : HasCompactSupport H) (l : ℝ) :
    ‖∫ u : ℝ, H u * Complex.exp (Complex.I * (l : ℂ) * (u : ℂ))‖
      ≤ 2 ^ N * ((∫ u : ℝ, ‖H u‖) + ∫ u : ℝ, ‖iteratedDeriv N H u‖) * (1 + |l|) ^ (-(N : ℝ)) := by p2m_exact_reverting @_root_.P2MW.S_MeasureTheory_norm_integral_mul_cexp_le_two_pow_mul_rpow_neg_of_contDiff_of_hasCompactSupport.solution

end
