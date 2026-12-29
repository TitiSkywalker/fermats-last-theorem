module
public import Definitions.Def_ModularCurve_EtaQuotient
public import Definitions.Def_ModularCurve_LaurentCoeff
public import Mathlib.Analysis.Complex.TaylorSeries
public import Mathlib.Analysis.Complex.UpperHalfPlane.Topology
public import Mathlib.RingTheory.PowerSeries.NoZeroDivisors
public import Theorems.Thm_ModularCurve_hasSum_modularUnitSeries_qParam
public import Theorems.Thm_ModularCurve_sharpUnitSeries_pow_sharpIndex
public import Theorems.Thm_ModularCurve_isMonicOfOrder_sharpUnitSeries
public import Theorems.Thm_ModularCurve_discriminant_div_discriminant_heckeDiagMatrix_smul
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_hasSum_sharpUnitSeries_qParam

set_option autoImplicit false

noncomputable section

open UpperHalfPlane Complex Filter Topology Function HahnSeries
open scoped MatrixGroups ModularForm

local notation "𝕢" => Function.Periodic.qParam

namespace ModularCurve
p2m_export "ModularCurve" "sharpIndex sharpExp sharpIndex_pos sharpExp_mul_sharpIndex two_mul_sharpExp_div_two sharpExp_mul_sub_one sharpUnitFun sharpUnitFun_apply sharpUnitSeries modularUnitSeries eisensteinNumerator coeffMap coeffMap_coeff hasSum_modularUnitSeries_qParam hasSum_qParam_mul_laurent laurent_qParam_coeff_unique sharpUnitSeries_pow_sharpIndex isMonicOfOrder_sharpUnitSeries discriminant_div_discriminant_heckeDiagMatrix_smul"
p2m_open "ModularCurve"

namespace EIT

abbrev θ : LaurentSeries ℚ →+* LaurentSeries ℂ := coeffMap (Rat.castHom ℂ)

theorem θ_coeff (x : LaurentSeries ℚ) (m : ℤ) : (θ x).coeff m = ((x.coeff m : ℚ) : ℂ) := by
  rw [θ, coeffMap_coeff, eq_ratCast]

def P (w : ℂ) : ℂ := ∏' m : ℕ, (1 - w ^ (m + 1))

lemma differentiableOn_P : DifferentiableOn ℂ P (Metric.ball (0 : ℂ) 1) :=
  ModularForm.differentiableOn_tprod_one_sub_pow

lemma P_ne_zero {w : ℂ} (hw : ‖w‖ < 1) : P w ≠ 0 := by
  rw [P]
  refine tprod_one_add_ne_zero_of_summable (f := fun m => -w ^ (m + 1)) ?_ ?_
  · intro i h
    have h1 : ‖w ^ (i + 1)‖ < 1 := by
      rw [norm_pow]; exact pow_lt_one₀ (norm_nonneg _) hw (Nat.succ_ne_zero i)
    rw [add_neg_eq_zero] at h
    rw [← h, norm_one] at h1
    exact lt_irrefl _ h1
  · simpa [summable_nat_add_iff 1] using summable_geometric_of_lt_one (norm_nonneg _) hw

lemma P_zero : P 0 = 1 := by
  simp [P]

lemma eta_eq_qParam_mul_P (z : ℂ) : η z = 𝕢 24 z * P (𝕢 1 z) := rfl

variable (ℓ : ℕ)

def Φ (w : ℂ) : ℂ := (P w / P (w ^ ℓ)) ^ sharpExp ℓ

lemma pow_mem_ball {w : ℂ} (hw : w ∈ Metric.ball (0 : ℂ) 1) (hℓ : ℓ ≠ 0) :
    w ^ ℓ ∈ Metric.ball (0 : ℂ) 1 := by
  rw [Metric.mem_ball, dist_zero_right] at hw ⊢
  rw [norm_pow]
  exact pow_lt_one₀ (norm_nonneg _) hw hℓ

lemma differentiableOn_Φ [NeZero ℓ] : DifferentiableOn ℂ (Φ ℓ) (Metric.ball (0 : ℂ) 1) := by
  refine DifferentiableOn.pow (DifferentiableOn.div differentiableOn_P
    (differentiableOn_P.comp (differentiable_pow ℓ).differentiableOn
      fun _ hw => pow_mem_ball ℓ hw (NeZero.ne ℓ)) fun w hw => P_ne_zero ?_) _
  have := pow_mem_ball ℓ hw (NeZero.ne ℓ)
  rwa [Metric.mem_ball, dist_zero_right] at this

lemma Φ_zero [NeZero ℓ] : Φ ℓ 0 = 1 := by
  simp [Φ, P_zero, zero_pow (NeZero.ne ℓ)]

variable [NeZero ℓ]

lemma qParam_heckeDiagMatrix_smul (τ : ℍ) :
    𝕢 1 ((ModularForm.heckeDiagMatrix ℓ • τ : ℍ) : ℂ) = 𝕢 1 (τ : ℂ) ^ ℓ := by
  rw [ModularForm.coe_heckeDiagMatrix_smul (NeZero.ne ℓ), Periodic.qParam, Periodic.qParam,
    ← Complex.exp_nat_mul]
  congr 1
  push_cast
  ring

lemma qParam24_div_pow (τ : ℍ) :
    (𝕢 24 (τ : ℂ) / 𝕢 24 ((ModularForm.heckeDiagMatrix ℓ • τ : ℍ) : ℂ)) ^ sharpExp ℓ =
      𝕢 1 (τ : ℂ) ^ (-(eisensteinNumerator ℓ : ℤ)) := by
  have hℓ1 : 1 ≤ ℓ := Nat.one_le_iff_ne_zero.mpr (NeZero.ne ℓ)
  have key : ((sharpExp ℓ : ℕ) : ℤ) * ((ℓ : ℤ) - 1) = 24 * (eisensteinNumerator ℓ : ℤ) := by
    have := congrArg (fun x : ℕ => (x : ℤ)) (sharpExp_mul_sub_one ℓ)
    push_cast [Nat.cast_sub hℓ1] at this
    exact this
  set E : ℂ := Complex.exp (2 * Real.pi * Complex.I * (τ : ℂ) / 24) with hE
  have hE0 : E ≠ 0 := Complex.exp_ne_zero _
  have h24 : 𝕢 24 (τ : ℂ) = E := by
    rw [hE, Periodic.qParam]; push_cast; ring_nf
  have hℓq : 𝕢 24 ((ModularForm.heckeDiagMatrix ℓ • τ : ℍ) : ℂ) = E ^ ℓ := by
    rw [ModularForm.coe_heckeDiagMatrix_smul (NeZero.ne ℓ), Periodic.qParam, hE, ← Complex.exp_nat_mul]
    congr 1; push_cast; ring
  have h1 : 𝕢 1 (τ : ℂ) = E ^ 24 := by
    rw [Periodic.qParam, hE, ← Complex.exp_nat_mul]; congr 1; push_cast; ring
  rw [h24, hℓq, h1, show E / E ^ ℓ = E ^ ((1 : ℤ) - ℓ) by rw [zpow_sub₀ hE0, zpow_one, zpow_natCast],
    ← zpow_natCast, ← zpow_mul, ← zpow_natCast E 24, ← zpow_mul]
  congr 1
  push_cast
  linear_combination -key

lemma sharpUnitFun_eq_qParam_zpow_mul_Φ (τ : ℍ) :
    sharpUnitFun ℓ τ = 𝕢 1 (τ : ℂ) ^ (-(eisensteinNumerator ℓ : ℤ)) * Φ ℓ (𝕢 1 (τ : ℂ)) := by
  rw [sharpUnitFun_apply, eta_eq_qParam_mul_P, eta_eq_qParam_mul_P, mul_div_mul_comm, mul_pow,
    qParam24_div_pow, Φ, qParam_heckeDiagMatrix_smul]

omit [NeZero ℓ] in

lemma sharpUnitFun_pow_sharpIndex (τ : ℍ) :
    sharpUnitFun ℓ τ ^ sharpIndex ℓ =
      ModularForm.discriminant τ / ModularForm.discriminant (ModularForm.heckeDiagMatrix ℓ • τ) := by
  rw [sharpUnitFun_apply, ← pow_mul, sharpExp_mul_sharpIndex, div_pow]
  rfl

omit [NeZero ℓ] in
theorem hasSum_single_mul_coe_iff (k : ℤ) (Q : PowerSeries ℂ) {q : ℂ} (hq : q ≠ 0) (t : ℂ) :
    HasSum (fun m : ℤ => (HahnSeries.single k (1 : ℂ) * (Q : LaurentSeries ℂ)).coeff m * q ^ m)
      (t * q ^ k) ↔ HasSum (fun n : ℕ => PowerSeries.coeff n Q * q ^ n) t := by
  have hinj : Function.Injective (fun n : ℕ => (n : ℤ) + k) := fun a b hab => by simpa using hab
  rw [← hinj.hasSum_iff]
  · have hfg : (fun m : ℤ => (HahnSeries.single k (1 : ℂ) * (Q : LaurentSeries ℂ)).coeff m * q ^ m) ∘
        (fun n : ℕ => (n : ℤ) + k) = fun n : ℕ => (PowerSeries.coeff n Q * q ^ n) * q ^ k := by
      funext n
      simp only [Function.comp_apply]
      rw [HahnSeries.coeff_single_mul_add, one_mul, LaurentSeries.coeff_coe_powerSeries, zpow_add₀ hq,
        zpow_natCast]
      ring
    rw [hfg]
    exact hasSum_mul_right_iff (zpow_ne_zero k hq)
  · intro m hm
    have hmk : m - k < 0 := by
      by_contra hge
      push Not at hge
      exact hm ⟨(m - k).toNat, by simp only; omega⟩
    rw [← sub_add_cancel m k, HahnSeries.coeff_single_mul_add, one_mul, PowerSeries.coeff_coe,
      if_pos hmk, zero_mul]

omit [NeZero ℓ] in
def taylorCoeff (f : ℂ → ℂ) (n : ℕ) : ℂ := ((n.factorial : ℂ))⁻¹ * iteratedDeriv n f 0

omit [NeZero ℓ] in
lemma hasSum_taylorCoeff {f : ℂ → ℂ} (hf : DifferentiableOn ℂ f (Metric.ball (0 : ℂ) 1))
    {q : ℂ} (hq : ‖q‖ < 1) : HasSum (fun n : ℕ => taylorCoeff f n * q ^ n) (f q) := by
  have h := Complex.hasSum_taylorSeries_on_ball hf
    (show q ∈ Metric.ball (0 : ℂ) 1 by rwa [Metric.mem_ball, dist_zero_right])
  refine h.congr_fun fun n => ?_
  rw [taylorCoeff, sub_zero, smul_eq_mul, smul_eq_mul]
  ring

omit [NeZero ℓ] in
lemma taylorCoeff_zero (f : ℂ → ℂ) : taylorCoeff f 0 = f 0 := by
  simp [taylorCoeff]

def bPS : PowerSeries ℂ := PowerSeries.mk (taylorCoeff (Φ ℓ))

def B : LaurentSeries ℂ :=
  HahnSeries.single (-(eisensteinNumerator ℓ : ℤ)) (1 : ℂ) * (bPS ℓ : LaurentSeries ℂ)

lemma constantCoeff_bPS : PowerSeries.constantCoeff (bPS ℓ) = 1 := by
  rw [← PowerSeries.coeff_zero_eq_constantCoeff_apply, bPS, PowerSeries.coeff_mk, taylorCoeff_zero, Φ_zero]

lemma hq0 (τ : ℍ) : 𝕢 1 (τ : ℂ) ≠ 0 := Periodic.qParam_ne_zero _
lemma hqlt (τ : ℍ) : ‖𝕢 1 (τ : ℂ)‖ < 1 := by exact_mod_cast UpperHalfPlane.norm_qParam_lt_one 1 τ

theorem hasSum_B (τ : ℍ) :
    HasSum (fun m : ℤ => (B ℓ).coeff m * 𝕢 1 (τ : ℂ) ^ m) (sharpUnitFun ℓ τ) := by
  rw [sharpUnitFun_eq_qParam_zpow_mul_Φ, mul_comm, B]
  refine (hasSum_single_mul_coe_iff _ _ (hq0 τ) _).mpr ?_
  refine (hasSum_taylorCoeff (differentiableOn_Φ ℓ) (hqlt τ)).congr_fun fun n => ?_
  rw [bPS, PowerSeries.coeff_mk]

theorem hasSum_B_pow (j : ℕ) (τ : ℍ) :
    HasSum (fun m : ℤ => (B ℓ ^ j).coeff m * 𝕢 1 (τ : ℂ) ^ m) (sharpUnitFun ℓ τ ^ j) := by
  induction j generalizing τ with
  | zero =>
    simp only [pow_zero]
    have : (fun m : ℤ => (1 : LaurentSeries ℂ).coeff m * 𝕢 1 (τ : ℂ) ^ m) =
        fun m : ℤ => if m = 0 then 1 else 0 := by
      funext m
      rw [← HahnSeries.single_zero_one, HahnSeries.coeff_single]
      split_ifs with h
      · subst h; simp
      · simp
    rw [this]
    exact hasSum_ite_eq 0 1
  | succ j ih =>
    simp only [pow_succ]
    exact ModularCurve.hasSum_qParam_mul_laurent 1 one_pos (B ℓ ^ j) (B ℓ) (fun τ => sharpUnitFun ℓ τ ^ j)
      (sharpUnitFun ℓ) ih (hasSum_B ℓ) τ

private abbrev _root_.ModularCurve.EIT.S : LaurentSeries ℂ := θ (sharpUnitSeries ℓ)

p2m_export "ModularCurve.EIT" "S"
lemma S_coeff_neg : (S ℓ).coeff (-(eisensteinNumerator ℓ : ℤ)) = 1 := by
  have h := ModularCurve.isMonicOfOrder_sharpUnitSeries ℓ
  rw [θ_coeff, ← h.1, ← HahnSeries.leadingCoeff_eq, h.2, Rat.cast_one]

lemma S_coeff_of_lt {j : ℤ} (hj : j < -(eisensteinNumerator ℓ : ℤ)) : (S ℓ).coeff j = 0 := by
  have h := ModularCurve.isMonicOfOrder_sharpUnitSeries ℓ
  rw [θ_coeff, HahnSeries.coeff_eq_zero_of_lt_order (by rw [h.1]; exact hj), Rat.cast_zero]

lemma S_ne_zero : S ℓ ≠ 0 := fun h => by simpa [h] using S_coeff_neg ℓ

lemma S_order : (S ℓ).order = -(eisensteinNumerator ℓ : ℤ) := by
  refine le_antisymm (HahnSeries.order_le_of_coeff_ne_zero (by rw [S_coeff_neg]; exact one_ne_zero)) ?_
  by_contra h
  push Not at h
  exact S_ne_zero ℓ (HahnSeries.coeff_order_eq_zero.mp (S_coeff_of_lt ℓ h))

def sPS : PowerSeries ℂ := (S ℓ).powerSeriesPart

lemma S_eq : S ℓ = HahnSeries.single (-(eisensteinNumerator ℓ : ℤ)) (1 : ℂ) * (sPS ℓ : LaurentSeries ℂ) := by
  rw [sPS, LaurentSeries.ofPowerSeries_powerSeriesPart, S_order, neg_neg, ← mul_assoc,
    HahnSeries.single_mul_single, neg_add_cancel, one_mul, ← HahnSeries.C_apply, HahnSeries.C_one, one_mul]

lemma constantCoeff_sPS : PowerSeries.constantCoeff (sPS ℓ) = 1 := by
  rw [← PowerSeries.coeff_zero_eq_constantCoeff_apply, sPS, LaurentSeries.powerSeriesPart_coeff, S_order,
    Nat.cast_zero, add_zero, S_coeff_neg]

lemma eq_of_pow_eq_pow {b s : PowerSeries ℂ} {k : ℕ} (hk : 0 < k)
    (hb : PowerSeries.constantCoeff b = 1) (hs : PowerSeries.constantCoeff s = 1) (h : b ^ k = s ^ k) :
    b = s := by
  have hfac := geom_sum₂_mul b s k
  rw [h, sub_self] at hfac
  have hne : (∑ i ∈ Finset.range k, b ^ i * s ^ (k - 1 - i)) ≠ 0 := by
    intro h0
    have := congrArg PowerSeries.constantCoeff h0
    rw [map_sum, map_zero] at this
    simp only [map_mul, map_pow, hb, hs, one_pow, Finset.sum_const, Finset.card_range,
      nsmul_eq_mul, mul_one] at this
    exact (Nat.cast_ne_zero.mpr hk.ne') this
  exact sub_eq_zero.mp ((mul_eq_zero.mp hfac).resolve_left hne)

theorem B_eq_S : B ℓ = S ℓ := by

  have hk : 0 < sharpIndex ℓ := sharpIndex_pos ℓ
  have h1 : ∀ τ : ℍ, HasSum (fun m : ℤ => (B ℓ ^ sharpIndex ℓ).coeff m * 𝕢 1 (τ : ℂ) ^ m)
      (ModularForm.discriminant τ / ModularForm.discriminant (ModularForm.heckeDiagMatrix ℓ • τ)) :=
    fun τ => sharpUnitFun_pow_sharpIndex ℓ τ ▸ hasSum_B_pow ℓ (sharpIndex ℓ) τ
  have h2 : ∀ τ : ℍ, HasSum (fun m : ℤ => (S ℓ ^ sharpIndex ℓ).coeff m * 𝕢 1 (τ : ℂ) ^ m)
      (ModularForm.discriminant τ / ModularForm.discriminant (ModularForm.heckeDiagMatrix ℓ • τ)) := by
    intro τ
    have h := ModularCurve.hasSum_modularUnitSeries_qParam ℓ τ
    rw [← ModularCurve.sharpUnitSeries_pow_sharpIndex] at h
    refine h.congr_fun fun m => ?_
    rw [S, ← map_pow, θ_coeff]
  have hpow : B ℓ ^ sharpIndex ℓ = S ℓ ^ sharpIndex ℓ :=
    ModularCurve.laurent_qParam_coeff_unique 1 one_pos _ _ _ h1 h2

  rw [B, S_eq, mul_pow, mul_pow] at hpow
  have hunit : (HahnSeries.single (-(eisensteinNumerator ℓ : ℤ)) (1 : ℂ)) ^ sharpIndex ℓ ≠ 0 :=
    pow_ne_zero _ (by simp)
  have hps : ((bPS ℓ ^ sharpIndex ℓ : PowerSeries ℂ) : LaurentSeries ℂ) =
      ((sPS ℓ ^ sharpIndex ℓ : PowerSeries ℂ) : LaurentSeries ℂ) := by
    simpa using mul_left_cancel₀ hunit hpow
  have hbs : bPS ℓ = sPS ℓ :=
    eq_of_pow_eq_pow hk (constantCoeff_bPS ℓ) (constantCoeff_sPS ℓ)
      (HahnSeries.ofPowerSeries_injective hps)
  rw [B, S_eq, hbs]

theorem hasSum_sharpUnitSeries (τ : ℍ) :
    HasSum (fun m : ℤ => (((sharpUnitSeries ℓ).coeff m : ℚ) : ℂ) * 𝕢 1 (τ : ℂ) ^ m) (sharpUnitFun ℓ τ) := by
  have h := hasSum_B ℓ τ
  rw [B_eq_S] at h
  refine h.congr_fun fun m => ?_
  rw [θ_coeff]

end EIT

end ModularCurve

end

theorem solution (ℓ : ℕ) [NeZero ℓ] (τ : UpperHalfPlane) : HasSum (fun m : ℤ => (((ModularCurve.sharpUnitSeries ℓ).coeff m : ℚ) : ℂ) * Function.Periodic.qParam 1 (τ : ℂ) ^ m) (ModularCurve.sharpUnitFun ℓ τ) :=
  ModularCurve.EIT.hasSum_sharpUnitSeries ℓ τ
