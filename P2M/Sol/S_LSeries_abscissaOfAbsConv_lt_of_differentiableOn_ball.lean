module

public import Mathlib.NumberTheory.DirichletCharacter.Bounds
public import Mathlib.NumberTheory.DirichletCharacter.Basic
public import Mathlib.NumberTheory.MulChar.Basic
public import Mathlib.Analysis.Asymptotics.Defs
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.NumberTheory.LSeries.SumCoeff
public import Mathlib.NumberTheory.LSeries.DirichletContinuation
public import Mathlib.Analysis.MellinTransform
public import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
public import Mathlib.NumberTheory.LSeries.Nonvanishing
public import Mathlib.RingTheory.PowerSeries.Basic
public import Mathlib.NumberTheory.LSeries.Positivity
public import Mathlib.NumberTheory.LSeries.Deriv
public import Mathlib.Analysis.Complex.TaylorSeries
public import Mathlib.Analysis.Complex.Liouville
public import Mathlib.Analysis.Calculus.Deriv.ZPow
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Analysis.Calculus.DSlope
public import Mathlib.Analysis.Analytic.IsolatedZeros
public import Mathlib.NumberTheory.Harmonic.ZetaAsymp
public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Data.Nat.Totient
public import Mathlib.Analysis.SpecialFunctions.Log.Base
public import Mathlib.NumberTheory.LegendreSymbol.ZModChar
public import Mathlib.Analysis.SpecialFunctions.Exponential
public import Mathlib.Analysis.Analytic.Order
public import Mathlib.Analysis.Complex.CauchyIntegral
public import Mathlib.Topology.DiscreteSubset
public import Mathlib.Analysis.Complex.BorelCaratheodory
public import Mathlib.Analysis.Complex.HasPrimitives
public import Mathlib.Analysis.Complex.AbsMax
public import Mathlib.Analysis.Calculus.LogDeriv
public import Mathlib.Analysis.Calculus.MeanValue
public import Mathlib.Analysis.SpecialFunctions.Complex.Log
public import Mathlib.NumberTheory.LSeries.Dirichlet
public import Mathlib.NumberTheory.LSeries.Linearity
public import P2M.Util
public import Mathlib.NumberTheory.LSeries.Convergence

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_LSeries_abscissaOfAbsConv_lt_of_differentiableOn_ball

set_option autoImplicit false

section P2M_CharacterSum

open Finset Filter Asymptotics

namespace LandauSiegel

lemma sum_range_eq_sum_zmod (q : ℕ) [NeZero q] (f : ZMod q → ℂ) :
    ∑ k ∈ range q, f k = ∑ a, f a := by
  obtain ⟨n, rfl⟩ : ∃ n, q = n + 1 := ⟨q - 1, (Nat.succ_pred_eq_of_pos (Nat.pos_of_neZero q)).symm⟩
  rw [Finset.sum_range]
  exact Fintype.sum_congr _ _ (fun i => congrArg f (ZMod.natCast_zmod_val (n := n+1) i))

lemma sum_range_of_periodic {q : ℕ} (f : ℕ → ℂ) (hf : Function.Periodic f q)
    (h0 : ∑ k ∈ range q, f k = 0) (n : ℕ) :
    ∑ k ∈ range n, f k = ∑ k ∈ range (n % q), f k := by
  conv_lhs => rw [← Nat.div_add_mod n q]
  rw [Finset.sum_range_add]
  have h1 : ∀ m, ∑ k ∈ range (q * m), f k = 0 := by
    intro m
    induction m with
    | zero => simp
    | succ m ih =>
      rw [Nat.mul_succ, Finset.sum_range_add, ih, zero_add, ← h0]
      exact Finset.sum_congr rfl fun k _ => by
        rw [add_comm, mul_comm]; exact hf.nat_mul m k
  rw [h1, zero_add]
  exact Finset.sum_congr rfl fun k _ => by
    calc f (q * (n / q) + k) = f (k + (n / q) * q) := by ring_nf
      _ = f k := hf.nat_mul (n / q) k

lemma norm_sum_range_le_of_periodic {q : ℕ} (f : ℕ → ℂ) (hf : Function.Periodic f q)
    (hq : 0 < q) (h0 : ∑ k ∈ range q, f k = 0) (hb : ∀ k, ‖f k‖ ≤ 1) (n : ℕ) :
    ‖∑ k ∈ range n, f k‖ ≤ q := by
  rw [sum_range_of_periodic f hf h0 n]
  calc ‖∑ k ∈ range (n % q), f k‖ ≤ ∑ k ∈ range (n % q), ‖f k‖ := norm_sum_le _ _
    _ ≤ ∑ k ∈ range (n % q), (1 : ℝ) := Finset.sum_le_sum fun _ _ => hb _
    _ = (n % q : ℕ) := by simp
    _ ≤ q := by exact_mod_cast (Nat.mod_lt n hq).le

end LandauSiegel

namespace DirichletCharacter
p2m_export "DirichletCharacter" "LFunction zetaMul LFunction_eq_LSeries isMultiplicative_zetaMul norm_LFunction_product_ge_one LSeries_twist_vonMangoldt_eq mul norm_le_one LSeriesSummable_twist_vonMangoldt LFunction_changeLevel LFunction_ne_zero_of_one_le_re level_one zetaMul_nonneg changeLevel differentiable_LFunction changeLevel_eq_cast_of_dvd LSeriesSummable_mul LSeriesSummable_zetaMul isMultiplicative_toArithmeticFunction unit_norm_eq_one apply_eq_toArithmeticFunction_apply LSeriesSummable_of_one_lt_re LFunctionTrivChar"
p2m_open "DirichletCharacter"

variable {q : ℕ} [NeZero q] (χ : DirichletCharacter ℂ q)

omit [NeZero q] in
lemma periodic_natCast : Function.Periodic (fun k : ℕ ↦ χ k) q := by
  intro k; simp

lemma level_ne_one_of_ne_one (hχ : χ ≠ 1) : q ≠ 1 := by
  rintro rfl
  exact hχ (level_one χ)

lemma apply_natCast_zero_of_ne_one (hχ : χ ≠ 1) : χ ((0 : ℕ) : ZMod q) = 0 := by
  have : Fact (1 < q) := ⟨lt_of_le_of_ne (Nat.one_le_iff_ne_zero.mpr (NeZero.ne q))
    (level_ne_one_of_ne_one χ hχ).symm⟩
  rw [Nat.cast_zero, MulChar.map_zero]

lemma sum_range_level_eq_zero (hχ : χ ≠ 1) : ∑ k ∈ range q, χ k = 0 := by
  rw [LandauSiegel.sum_range_eq_sum_zmod q (fun a ↦ χ a)]
  exact MulChar.sum_eq_zero_of_ne_one hχ

theorem norm_sum_range_le (hχ : χ ≠ 1) (n : ℕ) : ‖∑ k ∈ range n, χ k‖ ≤ q :=
  LandauSiegel.norm_sum_range_le_of_periodic _ (periodic_natCast χ) (Nat.pos_of_neZero q)
    (sum_range_level_eq_zero χ hχ) (fun _ ↦ χ.norm_le_one _) n

theorem norm_sum_Icc_le (hχ : χ ≠ 1) (n : ℕ) : ‖∑ k ∈ Icc 1 n, χ k‖ ≤ q := by
  have : ∑ k ∈ Icc 1 n, χ k = ∑ k ∈ range (n + 1), χ k := by
    rw [Nat.range_succ_eq_Icc_zero, ← Finset.insert_Icc_succ_left_eq_Icc (Nat.zero_le n),
      Finset.sum_insert (by simp), Order.succ_eq_add_one, zero_add,
      apply_natCast_zero_of_ne_one χ hχ, zero_add]
  rw [this]
  exact norm_sum_range_le χ hχ (n + 1)

end DirichletCharacter

end P2M_CharacterSum

section P2M_LFunctionIntegral

open Complex Filter Topology Set MeasureTheory Asymptotics

namespace LandauSiegel

noncomputable def summatory (f : ℕ → ℂ) (t : ℝ) : ℂ := ∑ k ∈ Finset.Icc 1 ⌊t⌋₊, f k

lemma summatory_apply (f : ℕ → ℂ) (t : ℝ) : summatory f t = ∑ k ∈ Finset.Icc 1 ⌊t⌋₊, f k := rfl

lemma measurable_summatory (f : ℕ → ℂ) : Measurable (summatory f) :=
  (measurable_from_nat (f := fun n : ℕ ↦ ∑ k ∈ Finset.Icc 1 n, f k)).comp Nat.measurable_floor

lemma norm_summatory_le {f : ℕ → ℂ} {C : ℝ} (h : ∀ n, ‖∑ k ∈ Finset.Icc 1 n, f k‖ ≤ C) (t : ℝ) :
    ‖summatory f t‖ ≤ C := h _

noncomputable def mellinSummatory (f : ℕ → ℂ) (s : ℂ) : ℂ :=
  mellin ((Ioi 1).indicator (summatory f)) (-s)

lemma mellinSummatory_eq_integral (f : ℕ → ℂ) (s : ℂ) :
    mellinSummatory f s = ∫ t in Ioi (1:ℝ), summatory f t * (t : ℂ) ^ (-(s + 1)) := by
  have hI : Ioi (0:ℝ) ∩ Ioi 1 = Ioi 1 := by
    rw [Set.Ioi_inter_Ioi, max_eq_right zero_le_one]
  rw [mellinSummatory, mellin]
  conv_rhs => rw [← hI, ← setIntegral_indicator measurableSet_Ioi]
  refine setIntegral_congr_fun measurableSet_Ioi fun t _ ↦ ?_
  by_cases ht : t ∈ Ioi (1:ℝ)
  · simp only [ht, Set.indicator_of_mem, neg_add']
    ring
  · simp only [ht, Set.indicator_of_notMem, not_false_eq_true, smul_zero]

variable {f : ℕ → ℂ} {C : ℝ}

lemma locallyIntegrableOn_indicator_summatory (h : ∀ n, ‖∑ k ∈ Finset.Icc 1 n, f k‖ ≤ C) :
    LocallyIntegrableOn ((Ioi 1).indicator (summatory f)) (Ioi 0) := by
  rw [locallyIntegrableOn_iff isOpen_Ioi.isLocallyClosed]
  intro k _ hk
  refine Measure.integrableOn_of_bounded (M := C) hk.measure_lt_top.ne ?_ ?_
  · exact ((measurable_summatory f).indicator measurableSet_Ioi).aestronglyMeasurable
  · have hC : 0 ≤ C := (norm_nonneg _).trans (h 0)
    filter_upwards with t
    rw [norm_indicator_eq_indicator_norm]
    exact Set.indicator_apply_le' (fun _ ↦ norm_summatory_le h t) (fun _ ↦ hC)

lemma indicator_summatory_isBigO_top (h : ∀ n, ‖∑ k ∈ Finset.Icc 1 n, f k‖ ≤ C) :
    (Ioi 1).indicator (summatory f) =O[atTop] fun t : ℝ ↦ t ^ (-(0:ℝ)) := by
  refine IsBigO.of_bound |C| ?_
  filter_upwards [eventually_ge_atTop 1] with t ht
  rw [neg_zero, Real.rpow_zero, Real.norm_eq_abs, abs_one, mul_one,
    norm_indicator_eq_indicator_norm]
  exact Set.indicator_apply_le' (fun _ ↦ (norm_summatory_le h t).trans (le_abs_self C))
    (fun _ ↦ abs_nonneg C)

lemma indicator_summatory_isBigO_zero (b : ℝ) :
    (Ioi 1).indicator (summatory f) =O[𝓝[>] 0] fun t : ℝ ↦ t ^ (-b) := by
  refine IsBigO.of_bound 0 ?_
  filter_upwards [Ioo_mem_nhdsGT zero_lt_one] with t ht
  rw [Set.indicator_of_notMem (notMem_Ioi.mpr ht.2.le), norm_zero, zero_mul]

theorem differentiableAt_mellinSummatory (h : ∀ n, ‖∑ k ∈ Finset.Icc 1 n, f k‖ ≤ C) {s : ℂ}
    (hs : 0 < s.re) : DifferentiableAt ℂ (mellinSummatory f) s := by
  have : DifferentiableAt ℂ (mellin ((Ioi 1).indicator (summatory f))) (-s) :=
    mellin_differentiableAt_of_isBigO_rpow (a := 0) (b := -s.re - 1)
      (locallyIntegrableOn_indicator_summatory h) (indicator_summatory_isBigO_top h)
      (by simpa using hs) (indicator_summatory_isBigO_zero _) (by simp)
  exact this.comp s (differentiable_id.neg).differentiableAt

theorem differentiableOn_mellinSummatory (h : ∀ n, ‖∑ k ∈ Finset.Icc 1 n, f k‖ ≤ C) :
    DifferentiableOn ℂ (mellinSummatory f) {s | 0 < s.re} :=
  fun _ hs ↦ (differentiableAt_mellinSummatory h hs).differentiableWithinAt

theorem LSeries_eq_mul_mellinSummatory (h : ∀ n, ‖∑ k ∈ Finset.Icc 1 n, f k‖ ≤ C)
    (hf : ∀ n, ‖f n‖ ≤ 1) {s : ℂ} (hs : 1 < s.re) :
    LSeries f s = s * mellinSummatory f s := by
  rw [mellinSummatory_eq_integral]
  refine LSeries_eq_mul_integral f le_rfl (zero_lt_one.trans hs) ?_ ?_
  · refine LSeriesSummable_of_sum_norm_bigO (r := 1) ?_ zero_le_one hs
    refine IsBigO.of_bound 1 ?_
    filter_upwards with n
    rw [one_mul, Real.norm_of_nonneg (Finset.sum_nonneg fun _ _ ↦ norm_nonneg _),
      Real.rpow_one, Real.norm_natCast]
    calc ∑ k ∈ Finset.Icc 1 n, ‖f k‖ ≤ ∑ k ∈ Finset.Icc 1 n, (1:ℝ) :=
          Finset.sum_le_sum fun k _ ↦ hf k
      _ = n := by simp
  · exact IsBigO.of_bound |C| (by
      filter_upwards [eventually_ge_atTop 1] with n hn
      simpa using (h n).trans (le_abs_self C))

theorem conj_mellinSummatory (hf : ∀ n, starRingEnd ℂ (f n) = f n) (s : ℂ) :
    starRingEnd ℂ (mellinSummatory f s) = mellinSummatory f (starRingEnd ℂ s) := by
  rw [mellinSummatory_eq_integral, mellinSummatory_eq_integral]
  refine (integral_conj (f := fun t : ℝ ↦ summatory f t * (t : ℂ) ^ (-(s + 1)))).symm.trans ?_
  refine setIntegral_congr_fun measurableSet_Ioi fun t ht ↦ ?_
  have ht0 : 0 < t := zero_lt_one.trans ht
  rw [map_mul, summatory_apply, map_sum]
  congr 1
  · exact Finset.sum_congr rfl fun n _ ↦ hf n
  · have harg : (t : ℂ).arg ≠ Real.pi := by
      rw [Complex.arg_ofReal_of_nonneg ht0.le]; exact Real.pi_ne_zero.symm
    calc starRingEnd ℂ ((t : ℂ) ^ (-(s + 1)))
        = starRingEnd ℂ ((t : ℂ) ^ (starRingEnd ℂ (starRingEnd ℂ (-(s + 1))))) := by
          rw [Complex.conj_conj]
      _ = (starRingEnd ℂ (t : ℂ)) ^ (starRingEnd ℂ (-(s + 1))) :=
          (Complex.conj_cpow _ _ harg).symm
      _ = (t : ℂ) ^ (-(starRingEnd ℂ s + 1)) := by
          rw [Complex.conj_ofReal, map_neg, map_add, map_one]

end LandauSiegel

namespace DirichletCharacter
p2m_export "DirichletCharacter" "LFunction zetaMul LFunction_eq_LSeries isMultiplicative_zetaMul norm_LFunction_product_ge_one LSeries_twist_vonMangoldt_eq mul norm_le_one LSeriesSummable_twist_vonMangoldt LFunction_changeLevel LFunction_ne_zero_of_one_le_re level_one zetaMul_nonneg changeLevel differentiable_LFunction changeLevel_eq_cast_of_dvd LSeriesSummable_mul LSeriesSummable_zetaMul isMultiplicative_toArithmeticFunction unit_norm_eq_one apply_eq_toArithmeticFunction_apply LSeriesSummable_of_one_lt_re LFunctionTrivChar"
p2m_open "DirichletCharacter"

open LandauSiegel

variable {q : ℕ} [NeZero q] (χ : DirichletCharacter ℂ q)

theorem LFunction_eq_mul_mellinSummatory (hχ : χ ≠ 1) {s : ℂ} (hs : 0 < s.re) :
    LFunction χ s = s * mellinSummatory (χ ·) s := by
  set U : Set ℂ := {s : ℂ | 0 < s.re} with hUdef
  have hU : IsPreconnected U := (convex_halfSpace_re_gt 0).isPreconnected
  have hO : IsOpen U := isOpen_lt continuous_const Complex.continuous_re
  have h := norm_sum_Icc_le χ hχ
  have hg : AnalyticOnNhd ℂ (fun s ↦ s * mellinSummatory (χ ·) s) U :=
    (differentiableOn_id.mul (differentiableOn_mellinSummatory h)).analyticOnNhd hO
  have hf : AnalyticOnNhd ℂ (LFunction χ) U :=
    (differentiable_LFunction hχ).differentiableOn.analyticOnNhd hO
  refine hf.eqOn_of_preconnected_of_eventuallyEq hg hU (z₀ := 2) (by simp [hUdef]) ?_ hs
  filter_upwards [(isOpen_lt continuous_const Complex.continuous_re).mem_nhds
    (by simp : (1:ℝ) < (2:ℂ).re)] with s hs'
  rw [LFunction_eq_LSeries χ hs']
  exact LSeries_eq_mul_mellinSummatory h (fun n ↦ χ.norm_le_one _) hs'

theorem conj_LFunction (hχ : χ ≠ 1) (hreal : ∀ a, starRingEnd ℂ (χ a) = χ a) {s : ℂ}
    (hs : 0 < s.re) : starRingEnd ℂ (LFunction χ s) = LFunction χ (starRingEnd ℂ s) := by
  rw [LFunction_eq_mul_mellinSummatory χ hχ hs, LFunction_eq_mul_mellinSummatory χ hχ
    (by simpa using hs), map_mul, conj_mellinSummatory (fun n ↦ hreal _)]

private theorem _root_.DirichletCharacter.im_LFunction_ofReal (hχ : χ ≠ 1) (hreal : ∀ a, starRingEnd ℂ (χ a) = χ a) {σ : ℝ}
    (hσ : 0 < σ) : (LFunction χ σ).im = 0 := by
  have := conj_LFunction χ hχ hreal (s := σ) (hσ)
  rw [Complex.conj_ofReal] at this
  exact Complex.conj_eq_iff_im.mp this

p2m_export "DirichletCharacter" "im_LFunction_ofReal"
end DirichletCharacter

end P2M_LFunctionIntegral

section P2M_Coefficients

open scoped ComplexOrder
open ArithmeticFunction PowerSeries Finset

namespace LandauSiegel

noncomputable def localSeries (f : ArithmeticFunction ℂ) (p : ℕ) : PowerSeries ℂ :=
  PowerSeries.mk fun k ↦ f (p ^ k)

@[scoped simp] lemma coeff_localSeries (f : ArithmeticFunction ℂ) (p k : ℕ) :
    coeff k (localSeries f p) = f (p ^ k) := coeff_mk _ _

noncomputable def geom (x : ℂ) : PowerSeries ℂ := PowerSeries.mk fun k ↦ x ^ k

@[scoped simp] lemma coeff_geom (x : ℂ) (k : ℕ) : coeff k (geom x) = x ^ k := coeff_mk _ _

def CoeffNonneg (A : PowerSeries ℂ) : Prop := ∀ k, 0 ≤ coeff k A

lemma CoeffNonneg.mul {A B : PowerSeries ℂ} (hA : CoeffNonneg A) (hB : CoeffNonneg B) :
    CoeffNonneg (A * B) := fun k ↦ by
  rw [coeff_mul]; exact Finset.sum_nonneg fun x _ ↦ mul_nonneg (hA _) (hB _)

variable {N₁ N₂ : ℕ} (χ₁ : DirichletCharacter ℂ N₁) (χ₂ : DirichletCharacter ℂ N₂)

end LandauSiegel
p2m_reactivate "P2MW.S_LSeries_abscissaOfAbsConv_lt_of_differentiableOn_ball.LandauSiegel"

end P2M_Coefficients
p2m_reactivate "P2MW.S_LSeries_abscissaOfAbsConv_lt_of_differentiableOn_ball.LandauSiegel"

section P2M_ProductCharacter

p2m_open "ArithmeticFunction DirichletCharacter P2MW.S_LSeries_abscissaOfAbsConv_lt_of_differentiableOn_ball.DirichletCharacter"

namespace LandauSiegel

variable {N₁ N₂ : ℕ} [NeZero N₁] [NeZero N₂]
  (χ₁ : DirichletCharacter ℂ N₁) (χ₂ : DirichletCharacter ℂ N₂)

noncomputable def productChar : DirichletCharacter ℂ (N₁ * N₂) :=
  changeLevel (dvd_mul_right N₁ N₂) χ₁ * changeLevel (dvd_mul_left N₂ N₁) χ₂

section LSeriesIdentity

variable {s : ℂ}

end LSeriesIdentity
p2m_reactivate "P2MW.S_LSeries_abscissaOfAbsConv_lt_of_differentiableOn_ball.LandauSiegel"

end LandauSiegel
p2m_reactivate "P2MW.S_LSeries_abscissaOfAbsConv_lt_of_differentiableOn_ball.LandauSiegel"

end P2M_ProductCharacter
p2m_reactivate "P2MW.S_LSeries_abscissaOfAbsConv_lt_of_differentiableOn_ball.LandauSiegel"

section P2M_Estermann

open scoped ComplexOrder
p2m_open "Complex Filter Topology Set Metric Finset Set.Finset"

namespace LandauSiegel

namespace Estermann

variable {a : ℕ → ℂ} {G : ℂ → ℂ} {lam M β : ℝ}

noncomputable def c (G : ℂ → ℂ) (m : ℕ) : ℂ := (m.factorial : ℂ)⁻¹ * iteratedDeriv m G 2

end Estermann
p2m_reactivate "P2MW.S_LSeries_abscissaOfAbsConv_lt_of_differentiableOn_ball.LandauSiegel"

end LandauSiegel
p2m_reactivate "P2MW.S_LSeries_abscissaOfAbsConv_lt_of_differentiableOn_ball.LandauSiegel"

end P2M_Estermann
p2m_reactivate "P2MW.S_LSeries_abscissaOfAbsConv_lt_of_differentiableOn_ball.LandauSiegel"

section P2M_SiegelFunction

p2m_open "Complex Filter Topology Set Metric DirichletCharacter P2MW.S_LSeries_abscissaOfAbsConv_lt_of_differentiableOn_ball.DirichletCharacter"

namespace LandauSiegel

variable {N₁ N₂ : ℕ} [NeZero N₁] [NeZero N₂]
  (χ₁ : DirichletCharacter ℂ N₁) (χ₂ : DirichletCharacter ℂ N₂)

noncomputable def P (s : ℂ) : ℂ :=
  LFunction χ₁ s * (LFunction χ₂ s * LFunction (productChar χ₁ χ₂) s)

variable {χ₁ χ₂}

end LandauSiegel
p2m_reactivate "P2MW.S_LSeries_abscissaOfAbsConv_lt_of_differentiableOn_ball.LandauSiegel"

end P2M_SiegelFunction
p2m_reactivate "P2MW.S_LSeries_abscissaOfAbsConv_lt_of_differentiableOn_ball.LandauSiegel"

section P2M_RealValues

open scoped ComplexOrder
p2m_open "Complex Filter Topology Set DirichletCharacter P2MW.S_LSeries_abscissaOfAbsConv_lt_of_differentiableOn_ball.DirichletCharacter ArithmeticFunction"

namespace LandauSiegel

namespace Quadratic

variable {q : ℕ} [NeZero q] {χ : DirichletCharacter ℂ q}

omit [NeZero q] in
lemma conj_apply (hχ : χ ^ 2 = 1) (a : ZMod q) : starRingEnd ℂ (χ a) = χ a := by
  rcases MulChar.isQuadratic_iff_sq_eq_one.mpr hχ a with h | h | h <;> simp [h]

private lemma _root_.LandauSiegel.Quadratic.im_LFunction_ofReal (hχ : χ ^ 2 = 1) (h1 : χ ≠ 1) {σ : ℝ} (hσ : 0 < σ) :
    (LFunction χ σ).im = 0 :=
  DirichletCharacter.im_LFunction_ofReal χ h1 (conj_apply hχ) hσ

p2m_export "LandauSiegel.Quadratic" "im_LFunction_ofReal"
end Quadratic
p2m_reactivate "P2MW.S_LSeries_abscissaOfAbsConv_lt_of_differentiableOn_ball.LandauSiegel"

end LandauSiegel
p2m_reactivate "P2MW.S_LSeries_abscissaOfAbsConv_lt_of_differentiableOn_ball.LandauSiegel"

end P2M_RealValues
p2m_reactivate "P2MW.S_LSeries_abscissaOfAbsConv_lt_of_differentiableOn_ball.LandauSiegel"

section P2M_SiegelBound

open scoped ComplexOrder
p2m_open "Complex Filter Topology Set Metric DirichletCharacter P2MW.S_LSeries_abscissaOfAbsConv_lt_of_differentiableOn_ball.DirichletCharacter"

namespace LandauSiegel

variable {N₁ N₂ : ℕ} [NeZero N₁] [NeZero N₂]
  {χ₁ : DirichletCharacter ℂ N₁} {χ₂ : DirichletCharacter ℂ N₂}

end LandauSiegel
p2m_reactivate "P2MW.S_LSeries_abscissaOfAbsConv_lt_of_differentiableOn_ball.LandauSiegel"

end P2M_SiegelBound
p2m_reactivate "P2MW.S_LSeries_abscissaOfAbsConv_lt_of_differentiableOn_ball.LandauSiegel"

section P2M_Exceptional

open scoped ComplexOrder
p2m_open "Complex Finset DirichletCharacter P2MW.S_LSeries_abscissaOfAbsConv_lt_of_differentiableOn_ball.DirichletCharacter"

namespace LandauSiegel

section EulerFactor

variable {N : ℕ} {χ : DirichletCharacter ℂ N}

end EulerFactor
p2m_reactivate "P2MW.S_LSeries_abscissaOfAbsConv_lt_of_differentiableOn_ball.LandauSiegel"

variable {N₁ N : ℕ} [NeZero N₁] [NeZero N]
  {χ₁ : DirichletCharacter ℂ N₁} {χ : DirichletCharacter ℂ N}

end LandauSiegel
p2m_reactivate "P2MW.S_LSeries_abscissaOfAbsConv_lt_of_differentiableOn_ball.LandauSiegel"

end P2M_Exceptional
p2m_reactivate "P2MW.S_LSeries_abscissaOfAbsConv_lt_of_differentiableOn_ball.LandauSiegel"

section P2M_Siegel

open scoped ComplexOrder
p2m_open "Complex Set DirichletCharacter P2MW.S_LSeries_abscissaOfAbsConv_lt_of_differentiableOn_ball.DirichletCharacter"

namespace LandauSiegel

section Config

variable {ε : ℝ} {N₁ : ℕ} [NeZero N₁] {χ₁ : DirichletCharacter ℂ N₁} {β : ℝ}

end Config
p2m_reactivate "P2MW.S_LSeries_abscissaOfAbsConv_lt_of_differentiableOn_ball.LandauSiegel"

end LandauSiegel
p2m_reactivate "P2MW.S_LSeries_abscissaOfAbsConv_lt_of_differentiableOn_ball.LandauSiegel"

end P2M_Siegel
p2m_reactivate "P2MW.S_LSeries_abscissaOfAbsConv_lt_of_differentiableOn_ball.LandauSiegel"

section P2M_Landau

open scoped ComplexOrder
p2m_open "Complex Filter Topology Set Metric Finset Set.Finset LSeries P2MW.S_LSeries_abscissaOfAbsConv_lt_of_differentiableOn_ball.LSeries"

namespace LSeries
p2m_export "LSeries" "positive abscissaOfAbsConv_one convolution abscissaOfAbsConv_le_of_forall_lt_LSeriesSummable logMul iteratedDeriv_alternating term_of_ne_zero abscissaOfAbsConv norm_term_eq positive_of_differentiable_of_eqOn absicssaOfAbsConv_logPowMul term_def term_nonneg term"
p2m_open "LSeries"

variable {a : ℕ → ℂ}

lemma re_term_logMul_pow (m : ℕ) (x : ℝ) (n : ℕ) :
    (term (logMul^[m] a) x n).re
      = if n = 0 then 0 else (Real.log n) ^ m * ((a n).re * (n:ℝ) ^ (-x)) := by
  rcases eq_or_ne n 0 with rfl | hn
  · simp
  simp only [hn, ↓reduceIte, term_of_ne_zero hn]
  have hlog : (logMul^[m] a) n = (Real.log n : ℂ) ^ m * a n := by
    induction m with
    | zero => simp
    | succ m ih => rw [Function.iterate_succ_apply', logMul, ih, pow_succ, ← natCast_log]; ring
  rw [hlog, show (n:ℂ) ^ (x:ℂ) = (((n:ℝ) ^ x : ℝ) : ℂ) by
      rw [ofReal_cpow (Nat.cast_nonneg n)]; norm_cast,
    ← ofReal_pow, div_eq_mul_inv, ← ofReal_inv, mul_assoc, mul_comm (a n), ← mul_assoc,
    ← ofReal_mul, re_ofReal_mul, mul_assoc]
  congr 1
  rw [Real.rpow_neg (Nat.cast_nonneg n), mul_comm]

theorem abscissaOfAbsConv_lt_of_differentiableOn_ball' (ha : 0 ≤ a) {x : ℝ}
    (hx : abscissaOfAbsConv a ≤ x) {f : ℂ → ℂ} {r : ℝ} (hr : 0 < r)
    (hf : DifferentiableOn ℂ f (ball (x:ℂ) r))
    (hfa : ∀ s ∈ ball (x:ℂ) r, x < s.re → f s = LSeries a s) :
    abscissaOfAbsConv a < x := by

  set x₁ : ℝ := x + r/4 with hx₁
  set δ : ℝ := 3 * r / 8 with hδ
  set x₂ : ℝ := x₁ - δ with hx₂
  have hδ0 : 0 < δ := by positivity
  have hx₂x : x₂ < x := by rw [hx₂, hx₁, hδ]; linarith
  have habs₁ : abscissaOfAbsConv a < (x₁:ℂ).re := by
    rw [ofReal_re]; exact hx.trans_lt (by exact_mod_cast (by rw [hx₁]; linarith : x < x₁))

  have hsub : ball (x₁:ℂ) (r/2) ⊆ ball (x:ℂ) r := by
    intro s hs
    rw [mem_ball, dist_eq_norm] at hs ⊢
    have hx₁x : ‖(x₁:ℂ) - x‖ = r/4 := by
      rw [← ofReal_sub, norm_real, Real.norm_eq_abs, hx₁, add_sub_cancel_left, abs_of_pos]
      positivity
    calc ‖s - x‖ = ‖(s - x₁) + ((x₁:ℂ) - x)‖ := by ring_nf
      _ ≤ ‖s - x₁‖ + ‖(x₁:ℂ) - x‖ := norm_add_le _ _
      _ < r/2 + r/4 := by rw [hx₁x]; linarith
      _ ≤ r := by linarith
  have hf₁ : DifferentiableOn ℂ f (ball (x₁:ℂ) (r/2)) := hf.mono hsub
  have hx₂mem : (x₂:ℂ) ∈ ball (x₁:ℂ) (r/2) := by
    rw [mem_ball, dist_eq_norm, ← ofReal_sub, norm_real, Real.norm_eq_abs, hx₂, sub_sub_cancel_left,
      abs_neg, abs_of_pos hδ0, hδ]
    linarith

  have hT := Complex.hasSum_taylorSeries_on_ball hf₁ hx₂mem

  have hev : f =ᶠ[𝓝 (x₁:ℂ)] LSeries a := by
    have ho : IsOpen (ball (x:ℂ) r ∩ {s : ℂ | x < s.re}) :=
      isOpen_ball.inter (isOpen_lt continuous_const continuous_re)
    have hmem : (x₁:ℂ) ∈ ball (x:ℂ) r ∩ {s : ℂ | x < s.re} := by
      refine ⟨?_, by simp [hx₁, hr]⟩
      rw [mem_ball, dist_eq_norm, ← ofReal_sub, norm_real, Real.norm_eq_abs, hx₁, add_sub_cancel_left,
        abs_of_pos (by positivity)]
      linarith
    filter_upwards [ho.mem_nhds hmem] with s hs using hfa s hs.1 hs.2
  have hderiv : ∀ m, iteratedDeriv m f x₁ = (-1) ^ m * LSeries (logMul^[m] a) x₁ := fun m ↦ by
    rw [hev.iteratedDeriv_eq, LSeries_iteratedDeriv m habs₁]

  let T : ℕ → ℕ → ℝ := fun n m ↦
    if n = 0 then 0 else (Real.log n) ^ m * δ ^ m / m.factorial * ((a n).re * (n:ℝ) ^ (-x₁))
  have ha_re : ∀ n, 0 ≤ (a n).re := fun n ↦ (Complex.le_def.mp (ha n)).1
  have hT0 : ∀ n m, 0 ≤ T n m := by
    intro n m
    simp only [T]
    split_ifs with hn
    · exact le_rfl
    · have : 0 ≤ Real.log n := Real.log_natCast_nonneg n
      exact mul_nonneg (div_nonneg (mul_nonneg (pow_nonneg this m) (pow_nonneg hδ0.le m))
        (Nat.cast_nonneg _)) (mul_nonneg (ha_re n) (Real.rpow_nonneg (Nat.cast_nonneg n) _))

  have hrow : ∀ m, HasSum (fun n ↦ T n m)
      (((m.factorial : ℂ)⁻¹ • ((x₂:ℂ) - x₁) ^ m • iteratedDeriv m f x₁).re) := by
    intro m
    have hs : LSeriesSummable (logMul^[m] a) x₁ :=
      LSeriesSummable_of_abscissaOfAbsConv_lt_re (by rwa [absicssaOfAbsConv_logPowMul])
    have hval : ((m.factorial : ℂ)⁻¹ • ((x₂:ℂ) - x₁) ^ m • iteratedDeriv m f x₁).re
        = δ ^ m / m.factorial * (LSeries (logMul^[m] a) x₁).re := by
      have hxd : (x₂:ℂ) - x₁ = -(δ:ℂ) := by rw [hx₂]; push_cast; ring
      rw [hderiv, smul_eq_mul, smul_eq_mul, ← mul_assoc, ← mul_assoc, hxd,
        mul_assoc ((m.factorial:ℂ)⁻¹), ← mul_pow, show -(δ:ℂ) * -1 = δ by ring,
        show (m.factorial : ℂ)⁻¹ * (δ:ℂ) ^ m = ((δ ^ m / m.factorial : ℝ) : ℂ) by push_cast; ring,
        re_ofReal_mul]
    rw [hval]
    have h2 := (Complex.hasSum_re hs.hasSum).mul_left (δ ^ m / m.factorial)
    convert h2 using 1
    all_goals first | rfl | skip
    ext n
    rw [re_term_logMul_pow]
    simp only [T]
    split_ifs with hn
    · simp
    · ring

  have hcol : HasSum (fun m ↦ ((m.factorial : ℂ)⁻¹ • ((x₂:ℂ) - x₁) ^ m • iteratedDeriv m f x₁).re)
      (f x₂).re := Complex.hasSum_re hT

  have hexp : ∀ n, n ≠ 0 → HasSum (fun m ↦ T n m) ((a n).re * (n:ℝ) ^ (-x₂)) := by
    intro n hn
    have hnpos : (0:ℝ) < n := by exact_mod_cast Nat.pos_of_ne_zero hn
    have he := (NormedSpace.expSeries_div_hasSum_exp (δ * Real.log n)).mul_right
      ((a n).re * (n:ℝ) ^ (-x₁))
    convert he using 1
    all_goals first | rfl | skip
    · ext m
      simp only [T, hn, ↓reduceIte]
      ring
    · rw [show NormedSpace.exp (δ * Real.log n) = Real.exp (δ * Real.log n) from
          (congrFun Real.exp_eq_exp_ℝ _).symm, mul_comm δ, ← Real.rpow_def_of_pos hnpos, hx₂,
        show -(x₁ - δ) = δ + (-x₁) by ring, Real.rpow_add hnpos]
      ring

  let g : ℕ → ℝ := fun n ↦ if n = 0 then 0 else (a n).re * (n:ℝ) ^ (-x₂)
  have hg0 : ∀ n, 0 ≤ g n := fun n ↦ by
    simp only [g]; split_ifs
    · exact le_rfl
    · exact mul_nonneg (ha_re n) (Real.rpow_nonneg (Nat.cast_nonneg n) _)
  have hgT : ∀ n, HasSum (fun m ↦ T n m) (g n) := fun n ↦ by
    rcases eq_or_ne n 0 with rfl | hn
    · simp only [g, ↓reduceIte]; exact hasSum_zero
    · simp only [g, hn]; exact hexp n hn

  have hbound : ∀ N, ∑ n ∈ range N, g n ≤ (f x₂).re := by
    intro N
    calc ∑ n ∈ range N, g n = ∑ n ∈ range N, ∑' m, T n m :=
          sum_congr rfl fun n _ ↦ (hgT n).tsum_eq.symm
      _ = ∑' m, ∑ n ∈ range N, T n m :=
          (Summable.tsum_finsetSum fun n _ ↦ (hgT n).summable).symm
      _ ≤ ∑' m, ((m.factorial : ℂ)⁻¹ • ((x₂:ℂ) - x₁) ^ m • iteratedDeriv m f x₁).re :=
          Summable.tsum_le_tsum (fun m ↦ ((hrow m).summable.sum_le_tsum (range N)
            (fun n _ ↦ hT0 n m)).trans_eq (hrow m).tsum_eq)
            (summable_sum fun n _ ↦ (hgT n).summable) hcol.summable
      _ = (f x₂).re := hcol.tsum_eq
  have hsum : Summable g := summable_of_sum_range_le hg0 hbound

  have hL : LSeriesSummable a x₂ := by
    refine Summable.of_norm ?_
    convert hsum using 1
    ext n
    rw [norm_term_eq]
    simp only [g, ofReal_re]
    split_ifs with hn
    · rfl
    · obtain ⟨hre, him⟩ := Complex.le_def.mp (ha n)
      have : a n = ((a n).re : ℂ) := Complex.ext (by simp) (him.symm)
      rw [this, norm_real, Real.norm_eq_abs, abs_of_nonneg (ha_re n), ofReal_re,
        Real.rpow_neg (Nat.cast_nonneg n), div_eq_mul_inv]
  exact hL.abscissaOfAbsConv_le.trans_lt (by simpa using hx₂x)

end LSeries
p2m_reactivate "P2MW.S_LSeries_abscissaOfAbsConv_lt_of_differentiableOn_ball.LandauSiegel"

end P2M_Landau
p2m_reactivate "P2MW.S_LSeries_abscissaOfAbsConv_lt_of_differentiableOn_ball.LandauSiegel"

section P2M_ZeroFactorization

open Complex Filter Topology Set Metric

namespace LandauSiegel

end LandauSiegel
p2m_reactivate "P2MW.S_LSeries_abscissaOfAbsConv_lt_of_differentiableOn_ball.LandauSiegel"

end P2M_ZeroFactorization
p2m_reactivate "P2MW.S_LSeries_abscissaOfAbsConv_lt_of_differentiableOn_ball.LandauSiegel"

section P2M_LogDerivBound

open Complex Filter Topology Set Metric

namespace LandauSiegel

end LandauSiegel
p2m_reactivate "P2MW.S_LSeries_abscissaOfAbsConv_lt_of_differentiableOn_ball.LandauSiegel"

end P2M_LogDerivBound
p2m_reactivate "P2MW.S_LSeries_abscissaOfAbsConv_lt_of_differentiableOn_ball.LandauSiegel"

section P2M_LFunctionLogDeriv

open scoped ComplexOrder
p2m_open "Complex Filter Topology Set Metric DirichletCharacter P2MW.S_LSeries_abscissaOfAbsConv_lt_of_differentiableOn_ball.DirichletCharacter"

namespace LandauSiegel

section Main

variable {q : ℕ} [NeZero q] (χ : DirichletCharacter ℂ q)

end Main
p2m_reactivate "P2MW.S_LSeries_abscissaOfAbsConv_lt_of_differentiableOn_ball.LandauSiegel"

end LandauSiegel
p2m_reactivate "P2MW.S_LSeries_abscissaOfAbsConv_lt_of_differentiableOn_ball.LandauSiegel"

end P2M_LFunctionLogDeriv
p2m_reactivate "P2MW.S_LSeries_abscissaOfAbsConv_lt_of_differentiableOn_ball.LandauSiegel"

section P2M_MangoldtPositivity

open scoped LSeries.notation
p2m_open "Complex Filter Topology Set LSeries P2MW.S_LSeries_abscissaOfAbsConv_lt_of_differentiableOn_ball.LSeries DirichletCharacter P2MW.S_LSeries_abscissaOfAbsConv_lt_of_differentiableOn_ball.DirichletCharacter"
open ArithmeticFunction (vonMangoldt)

local notation "Λ" => vonMangoldt

namespace LandauSiegel

variable {q : ℕ}

section ThreeFourOne

variable (χ : DirichletCharacter ℂ q)

end ThreeFourOne
p2m_reactivate "P2MW.S_LSeries_abscissaOfAbsConv_lt_of_differentiableOn_ball.LandauSiegel"

section TwoReal

variable (χ₁ χ₂ : DirichletCharacter ℂ q)

end TwoReal
p2m_reactivate "P2MW.S_LSeries_abscissaOfAbsConv_lt_of_differentiableOn_ball.LandauSiegel"

end LandauSiegel
p2m_reactivate "P2MW.S_LSeries_abscissaOfAbsConv_lt_of_differentiableOn_ball.LandauSiegel"

end P2M_MangoldtPositivity
p2m_reactivate "P2MW.S_LSeries_abscissaOfAbsConv_lt_of_differentiableOn_ball.LandauSiegel"

section P2M_PageAux

open scoped ComplexOrder
p2m_open "Complex Filter Topology Set Metric DirichletCharacter P2MW.S_LSeries_abscissaOfAbsConv_lt_of_differentiableOn_ball.DirichletCharacter"

namespace LandauSiegel

end LandauSiegel
p2m_reactivate "P2MW.S_LSeries_abscissaOfAbsConv_lt_of_differentiableOn_ball.LandauSiegel"

end P2M_PageAux
p2m_reactivate "P2MW.S_LSeries_abscissaOfAbsConv_lt_of_differentiableOn_ball.LandauSiegel"

section P2M_Page

open scoped ComplexOrder LSeries.notation
p2m_open "Complex Filter Topology Set Metric DirichletCharacter P2MW.S_LSeries_abscissaOfAbsConv_lt_of_differentiableOn_ball.DirichletCharacter"
open ArithmeticFunction (vonMangoldt)

local notation "Λ" => vonMangoldt

namespace LandauSiegel

end LandauSiegel
p2m_reactivate "P2MW.S_LSeries_abscissaOfAbsConv_lt_of_differentiableOn_ball.LandauSiegel"

end P2M_Page
p2m_reactivate "P2MW.S_LSeries_abscissaOfAbsConv_lt_of_differentiableOn_ball.LandauSiegel"

open scoped ComplexOrder in
open Complex Set Metric _root_.LSeries _root_.P2MW.S_LSeries_abscissaOfAbsConv_lt_of_differentiableOn_ball.LSeries in
theorem solution {a : ℕ → ℂ} (ha : 0 ≤ a) {x : ℝ}
    (hx : abscissaOfAbsConv a ≤ x) {f : ℂ → ℂ} {r : ℝ} (hr : 0 < r)
    (hf : DifferentiableOn ℂ f (ball (x:ℂ) r))
    (hfa : ∀ s ∈ ball (x:ℂ) r, x < s.re → f s = LSeries a s) :
    abscissaOfAbsConv a < x := LSeries.abscissaOfAbsConv_lt_of_differentiableOn_ball' ha hx hr hf hfa

end S_LSeries_abscissaOfAbsConv_lt_of_differentiableOn_ball
end P2MW
end

-- merged from Theorems/Thm_LSeries_abscissaOfAbsConv_lt_of_differentiableOn_ball.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
open scoped ComplexOrder
open Complex Set Metric LSeries
namespace LSeries
theorem abscissaOfAbsConv_lt_of_differentiableOn_ball {a : ℕ → ℂ} (ha : 0 ≤ a) {x : ℝ}
    (hx : abscissaOfAbsConv a ≤ x) {f : ℂ → ℂ} {r : ℝ} (hr : 0 < r)
    (hf : DifferentiableOn ℂ f (ball (x:ℂ) r))
    (hfa : ∀ s ∈ ball (x:ℂ) r, x < s.re → f s = LSeries a s) :
    abscissaOfAbsConv a < x := by p2m_exact_reverting @_root_.P2MW.S_LSeries_abscissaOfAbsConv_lt_of_differentiableOn_ball.solution
end LSeries

end
