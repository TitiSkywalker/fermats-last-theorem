import Mathlib
import Definitions.Def_ModularCurve_TateSlots
import Definitions.Def_ModularCurve_KatzLevelPCusps
import Definitions.Def_ModularCurve_XH
import Theorems.Thm_EisensteinSeries_exists_modularForm_gamma_apply_eq_tsum_eisSummand
import Theorems.Thm_EisensteinSeries_qExpansion_coeff_of_apply_eq_tsum_eisSummand
import Theorems.Thm_EisensteinSeries_qExpansion_coeff_zero_of_apply_eq_tsum_eisSummand
import Theorems.Thm_Complex_tsum_one_div_add_int_pow_four
import Theorems.Thm_ModularCurve_coeff_cuspPoint_fst_add_inv_twelve_sq
import Theorems.Thm_ModularCurve_FullLevel_AuxLevel_exists_modularForm_weight_four_qExpansion_eq_c4
import Theorems.Thm_ModularCurve_FullLevel_AuxLevel_exists_modularForm_gammaH_coe_eq_slash_heckeDiagMatrix
import Theorems.Thm_ModularCurve_coeff_zero_cuspPoint_fst_add_inv_twelve_sq
import Definitions.Def_ModularCurve_X1
import Definitions.Def_ModularCurve_FullLevelJacobian
import Definitions.Def_ModularCurve_FullLevelLevelAutAt
import Theorems.Thm_ModularCurve_FullLevel_exists_ratCast_slash_conjElemN_eq_sum_exp_pow_smul_of_mem_Gamma0
import Theorems.Thm_ModularCurve_exists_isIntegralQExp_smul_of_ratCast_qExpansion
import Definitions.Def_ModularForm_HeckeOperator
import Definitions.Def_FLTPrelim_Modularity
import Theorems.Thm_ModularCurve_FullLevel_AuxLevel_exists_isLevelAutAt_of_mem_gamma0
import Theorems.Thm_ModularCurve_FullLevel_qExpand_mem_and_apply_eq_of_isLevelAutAt_of_mem_Gamma
import Theorems.Thm_ModularForm_exists_mul_eq_mul_norm_of_forall_slash_mul_eq
import Theorems.Thm_ModularCurve_exists_mem_laurentBaseChange_coeffMap_mul_qExpansion_eq_of_forall_coeff_mem_range
import Theorems.Thm_UpperHalfPlane_qCoeff_comp_heckeDiagMatrix_smul
import P2M.Util
namespace P2MW.S_ModularCurve_FullLevel_AuxLevel_exists_modularForm_weight_four_qExpansion_eq_cuspPoint_sq_and_cFour
attribute [-simp] TateCurve.curve_a₂ TateCurve.b_one TateCurve.curve_a₁ TateCurve.term_zero TateCurve.curve_a₆ TateCurve.curve_a₄ TateCurve.curve_a₃ TateCurve.yfun_zero TateCurve.xfun_zero TateCurve.yTerm_zero TateCurve.xTerm_zero TateCurve.xCoeffFull_succ TateCurve.a₆Coeff_zero TateCurve.a₄Coeff_succ TateCurve.a₄Coeff_zero TateCurve.cauchyMul_zero TateCurve.a₆Coeff_succ TateCurve.yCoeffFull_succ TateCurve.xCoeffFull_zero TateCurve.yCoeffFull_zero TateCurve.cauchyMulInt_zero TateCurve.cauchyMulInt3_zero TateCurve.tent_one TateCurve.Gz_zero TateCurve.cauchyMulInt_one TateCurve.tent_zero TateCurve.Fz_zero FLT.DivisorConvolution.sigma_zero_right FLT.DivisorConvolution.sigma_one_right FLT.DivisorConvolution.sigmaConv_one FLT.DivisorConvolution.sigmaConv_zero

open scoped MatrixGroups
open Matrix ModularCurve ModularCurve.FullLevel CongruenceSubgroup
open scoped Pointwise

set_option autoImplicit false
set_option linter.unusedSectionVars false

noncomputable section

namespace W1xLA
variable (m : ℕ) [NeZero m]

theorem mne : (m : ℝ) ≠ 0 := by exact_mod_cast NeZero.ne m
theorem mneZ : (m : ℤ) ≠ 0 := by exact_mod_cast NeZero.ne m

def Dr : GL (Fin 2) ℝ :=
  Matrix.GeneralLinearGroup.mkOfDetNeZero !![(m : ℝ), 0; 0, 1]
    (by rw [Matrix.det_fin_two_of]; simp [mne m])

@[scoped simp] theorem Dr_coe : ((Dr m : GL (Fin 2) ℝ) : Matrix (Fin 2) (Fin 2) ℝ) = !![(m : ℝ), 0; 0, 1] := rfl

@[scoped simp] theorem conjElemN_coe (γ : SL(2, ℤ)) : ((conjElemN m γ : GL (Fin 2) ℝ) : Matrix (Fin 2) (Fin 2) ℝ) =
    !![((γ 0 0 : ℤ) : ℝ), ((γ 0 1 : ℤ) : ℝ) / m; (m : ℝ) * ((γ 1 0 : ℤ) : ℝ), ((γ 1 1 : ℤ) : ℝ)] := rfl

private theorem _root_.W1xLA.Dr_mul_conjElem (γ : SL(2, ℤ)) : Dr m * conjElemN m γ = (γ : GL (Fin 2) ℝ) * Dr m := by
  refine Matrix.GeneralLinearGroup.ext fun i j => ?_
  simp only [Matrix.GeneralLinearGroup.coe_mul, Dr_coe, conjElemN_coe]
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_two, mul_div_assoc', mul_div_cancel_left₀ _ (mne m), mul_comm]

p2m_export "W1xLA" "Dr_mul_conjElem"
theorem conjElemN_eq (γ : SL(2, ℤ)) : conjElemN m γ = (Dr m)⁻¹ * (γ : GL (Fin 2) ℝ) * Dr m := by
  rw [mul_assoc, ← Dr_mul_conjElem, inv_mul_cancel_left]

theorem det_coeSL (γ : SL(2, ℤ)) : ((γ : GL (Fin 2) ℝ)).det = 1 := by
  ext
  simp

theorem det_conjElemN (γ : SL(2, ℤ)) : (conjElemN m γ).det = 1 := by
  rw [conjElemN_eq, map_mul, map_mul, map_inv, det_coeSL, mul_one, inv_mul_cancel]

theorem det_conjElemN_val (γ : SL(2, ℤ)) : ((conjElemN m γ).det : ℝ) = 1 := by
  rw [det_conjElemN]; rfl

variable {m}

def upMat (δ : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ := !![δ 0 0, (m : ℤ) * δ 0 1; δ 1 0 / m, δ 1 1]

theorem det_upMat (δ : SL(2, ℤ)) (h : (m : ℤ) ∣ δ 1 0) : (upMat (m := m) δ).det = 1 := by
  obtain ⟨c, hc⟩ := h
  have hdet := Matrix.SpecialLinearGroup.det_coe δ
  rw [Matrix.det_fin_two] at hdet ⊢
  have h1 : (m : ℤ) * c / m = c := by rw [mul_comm]; exact Int.mul_ediv_cancel c (mneZ m)
  simp only [upMat, Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val_fin_one, hc, h1] at hdet ⊢
  linear_combination hdet

def upSL (δ : SL(2, ℤ)) (h : (m : ℤ) ∣ δ 1 0) : SL(2, ℤ) := ⟨upMat (m := m) δ, det_upMat δ h⟩

def downMat (ε : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ := !![ε 0 0, ε 0 1 / m; (m : ℤ) * ε 1 0, ε 1 1]

theorem det_downMat (ε : SL(2, ℤ)) (h : (m : ℤ) ∣ ε 0 1) : (downMat (m := m) ε).det = 1 := by
  obtain ⟨b, hb⟩ := h
  have hdet := Matrix.SpecialLinearGroup.det_coe ε
  rw [Matrix.det_fin_two] at hdet ⊢
  have h1 : (m : ℤ) * b / m = b := by rw [mul_comm]; exact Int.mul_ediv_cancel b (mneZ m)
  simp only [downMat, Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val_fin_one, hb, h1] at hdet ⊢
  linear_combination hdet

def downSL (ε : SL(2, ℤ)) (h : (m : ℤ) ∣ ε 0 1) : SL(2, ℤ) := ⟨downMat (m := m) ε, det_downMat ε h⟩

theorem upSL_coe (δ : SL(2, ℤ)) (h : (m : ℤ) ∣ δ 1 0) :
    ((upSL δ h : SL(2, ℤ)) : GL (Fin 2) ℝ) * Dr m = Dr m * (δ : GL (Fin 2) ℝ) := by
  obtain ⟨c, hc⟩ := h
  have h1 : (m : ℤ) * c / m = c := by rw [mul_comm]; exact Int.mul_ediv_cancel c (mneZ m)
  refine Matrix.GeneralLinearGroup.ext fun i j => ?_
  simp only [Matrix.GeneralLinearGroup.coe_mul, Dr_coe]
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_two, upSL, upMat, hc, h1] <;> ring

theorem downSL_coe (ε : SL(2, ℤ)) (h : (m : ℤ) ∣ ε 0 1) :
    Dr m * ((downSL ε h : SL(2, ℤ)) : GL (Fin 2) ℝ) = (ε : GL (Fin 2) ℝ) * Dr m := by
  obtain ⟨b, hb⟩ := h
  have h1 : (m : ℤ) * b / m = b := by rw [mul_comm]; exact Int.mul_ediv_cancel b (mneZ m)
  refine Matrix.GeneralLinearGroup.ext fun i j => ?_
  simp only [Matrix.GeneralLinearGroup.coe_mul, Dr_coe]
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_two, downSL, downMat, hb, h1] <;> ring

end W1xLA
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_exists_modularForm_weight_four_qExpansion_eq_cuspPoint_sq_and_cFour.W1xLA"

namespace W1xLA
variable (m : ℕ) [NeZero m] (M' : ℕ)

abbrev GH : Subgroup SL(2, ℤ) := CohCarrier.GammaH (m ^ 2 * M') (levelH m M')

private abbrev _root_.W1xLA.Γ : Subgroup (GL (Fin 2) ℝ) := ((GH m M' : Subgroup SL(2, ℤ)) : Subgroup (GL (Fin 2) ℝ))

p2m_export "W1xLA" "Γ"
variable {m M'}

theorem mem_GH_iff (A : SL(2, ℤ)) :
    A ∈ GH m M' ↔ ((A 1 0 : ℤ) : ZMod (m ^ 2 * M')) = 0 ∧ ((A 1 1 : ℤ) : ZMod m) = 1 := by
  rw [GH, CohCarrier.mem_GammaH_iff]
  constructor
  · rintro ⟨hA, hH⟩
    refine ⟨Gamma0_mem.mp hA, ?_⟩
    rw [mem_levelH_iff] at hH
    have := congrArg (fun u : (ZMod m)ˣ => (u : ZMod m)) hH
    simpa [ZMod.unitsMap_def, CohCarrier.gamma0Units, Gamma0Map] using this
  · rintro ⟨h10, h11⟩
    refine ⟨Gamma0_mem.mpr h10, ?_⟩
    rw [mem_levelH_iff]
    ext
    simp [ZMod.unitsMap_def, CohCarrier.gamma0Units, Gamma0Map, h11]

abbrev SLq (m : ℕ) : SL(2, ℤ) →* SL(2, ZMod m) := Matrix.SpecialLinearGroup.map (Int.castRingHom (ZMod m))

theorem SLq_apply (A : SL(2, ℤ)) (i j : Fin 2) : (SLq m A) i j = ((A i j : ℤ) : ZMod m) := by
  simp

omit [NeZero m] in
theorem q_dvd_level : (m : ℤ) ∣ ((m ^ 2 * M' : ℕ) : ℤ) := ⟨m * M', by push_cast; ring⟩

theorem SLq_eq_one_iff (A : SL(2, ℤ)) : SLq m A = 1 ↔
    ((A 0 0 : ℤ) : ZMod m) = 1 ∧ ((A 0 1 : ℤ) : ZMod m) = 0 ∧ ((A 1 0 : ℤ) : ZMod m) = 0 ∧
      ((A 1 1 : ℤ) : ZMod m) = 1 := by
  constructor
  · intro h
    have e : ∀ i j, ((A i j : ℤ) : ZMod m) = (1 : SL(2, ZMod m)) i j := fun i j => by
      rw [← SLq_apply, h]
    refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [e]
  · rintro ⟨h1, h2, h3, h4⟩
    ext i j
    rw [SLq_apply]
    fin_cases i <;> fin_cases j <;> simp [h1, h2, h3, h4]

theorem upperLeft_of_mem_GH {δ : SL(2, ℤ)} (hδ : δ ∈ GH m M') : ((δ 0 0 : ℤ) : ZMod m) = 1 := by
  obtain ⟨h10, h11⟩ := (mem_GH_iff δ).mp hδ
  have hq10 : ((δ 1 0 : ℤ) : ZMod m) = 0 := by
    rw [ZMod.intCast_zmod_eq_zero_iff_dvd] at h10 ⊢
    exact dvd_trans q_dvd_level h10
  have hdet := Matrix.SpecialLinearGroup.det_coe δ
  rw [Matrix.det_fin_two] at hdet
  have := congrArg (fun z : ℤ => (z : ZMod m)) hdet
  simp only [Int.cast_sub, Int.cast_mul, Int.cast_one, hq10, h11, mul_one, mul_zero, sub_zero] at this
  exact this

theorem q_dvd_lowerLeft_of_mem_GH {δ : SL(2, ℤ)} (hδ : δ ∈ GH m M') : (m : ℤ) ∣ δ 1 0 := by
  obtain ⟨h10, _⟩ := (mem_GH_iff δ).mp hδ
  rw [ZMod.intCast_zmod_eq_zero_iff_dvd] at h10
  exact dvd_trans q_dvd_level h10

theorem SLq_upSL_of_mem_GH {δ : SL(2, ℤ)} (hδ : δ ∈ GH m M') :
    SLq m (upSL δ (q_dvd_lowerLeft_of_mem_GH hδ)) = 1 := by
  obtain ⟨h10, h11⟩ := (mem_GH_iff δ).mp hδ
  rw [ZMod.intCast_zmod_eq_zero_iff_dvd] at h10
  obtain ⟨c, hc⟩ := h10
  rw [SLq_eq_one_iff]
  refine ⟨?_, ?_, ?_, ?_⟩
  · show ((δ 0 0 : ℤ) : ZMod m) = 1
    exact upperLeft_of_mem_GH hδ
  · show (((m : ℤ) * δ 0 1 : ℤ) : ZMod m) = 0
    rw [ZMod.intCast_zmod_eq_zero_iff_dvd]; exact Dvd.intro _ rfl
  · show ((δ 1 0 / m : ℤ) : ZMod m) = 0
    rw [ZMod.intCast_zmod_eq_zero_iff_dvd, hc]
    refine ⟨M' * c, ?_⟩
    push_cast
    rw [show (m : ℤ) ^ 2 * M' * c = m * (m * (M' * c)) by ring, Int.mul_ediv_cancel_left _ (mneZ m)]
  · show ((δ 1 1 : ℤ) : ZMod m) = 1
    exact h11

theorem upSL_mem_Gamma0 {δ : SL(2, ℤ)} (hδ : δ ∈ GH m M') :
    upSL δ (q_dvd_lowerLeft_of_mem_GH hδ) ∈ Gamma0 M' := by
  obtain ⟨h10, _⟩ := (mem_GH_iff δ).mp hδ
  rw [ZMod.intCast_zmod_eq_zero_iff_dvd] at h10
  obtain ⟨c, hc⟩ := h10
  rw [Gamma0_mem]
  show ((δ 1 0 / m : ℤ) : ZMod M') = 0
  rw [ZMod.intCast_zmod_eq_zero_iff_dvd, hc]
  refine ⟨m * c, ?_⟩
  push_cast
  rw [show (m : ℤ) ^ 2 * M' * c = m * (M' * (m * c)) by ring, Int.mul_ediv_cancel_left _ (mneZ m)]

variable (hmM' : Nat.Coprime m M')
include hmM'

theorem exists_conj_mem {γ : SL(2, ℤ)} (hγ : γ ∈ Gamma0 M') {δ : SL(2, ℤ)} (hδ : δ ∈ GH m M') :
    ∃ δ' ∈ GH m M', ((δ' : SL(2, ℤ)) : GL (Fin 2) ℝ) = conjElemN m γ * (δ : GL (Fin 2) ℝ) * (conjElemN m γ)⁻¹ := by
  set u : SL(2, ℤ) := upSL δ (q_dvd_lowerLeft_of_mem_GH hδ) with hu
  set ε : SL(2, ℤ) := γ * u * γ⁻¹ with hε
  have hεq : SLq m ε = 1 := by
    rw [hε, map_mul, map_mul, SLq_upSL_of_mem_GH hδ, mul_one, map_inv, mul_inv_cancel]
  obtain ⟨e00, e01, e10, e11⟩ := (SLq_eq_one_iff ε).mp hεq
  have hε0 : ε ∈ Gamma0 M' := mul_mem (mul_mem hγ (upSL_mem_Gamma0 hδ)) (inv_mem hγ)
  have h01 : (m : ℤ) ∣ ε 0 1 := (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp e01
  refine ⟨downSL ε h01, ?_, ?_⟩
  · rw [mem_GH_iff]
    refine ⟨?_, e11⟩
    show (((m : ℤ) * ε 1 0 : ℤ) : ZMod (m ^ 2 * M')) = 0
    rw [ZMod.intCast_zmod_eq_zero_iff_dvd]
    have hq : (m : ℤ) ∣ ε 1 0 := (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp e10
    have hM : (M' : ℤ) ∣ ε 1 0 := (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp (Gamma0_mem.mp hε0)
    have hcop : IsCoprime (m : ℤ) (M' : ℤ) := by
      rw [Int.isCoprime_iff_gcd_eq_one, Int.gcd_natCast_natCast]
      exact hmM'
    obtain ⟨c, hc⟩ := hcop.mul_dvd hq hM
    refine ⟨c, ?_⟩
    rw [hc]; push_cast; ring
  · obtain ⟨c, hc⟩ := h01

    have hd := downSL_coe ε ⟨c, hc⟩
    have hup := upSL_coe δ (q_dvd_lowerLeft_of_mem_GH hδ)
    rw [← hu] at hup
    have e1 : ((downSL ε ⟨c, hc⟩ : SL(2, ℤ)) : GL (Fin 2) ℝ) = (Dr m)⁻¹ * (ε : GL (Fin 2) ℝ) * Dr m := by
      rw [mul_assoc, ← hd, inv_mul_cancel_left]
    have e2 : (u : GL (Fin 2) ℝ) = Dr m * (δ : GL (Fin 2) ℝ) * (Dr m)⁻¹ := by
      rw [← hup, mul_inv_cancel_right]
    rw [e1, hε]
    simp only [map_mul, map_inv]
    rw [e2, conjElemN_eq]
    group

theorem le_conj {γ : SL(2, ℤ)} (hγ : γ ∈ Gamma0 M') :
    Γ m M' ≤ ConjAct.toConjAct (conjElemN m γ)⁻¹ • Γ m M' := by
  rintro x ⟨δ, hδ, rfl⟩
  rw [Subgroup.mem_pointwise_smul_iff_inv_smul_mem, ← ConjAct.toConjAct_inv, inv_inv,
    ConjAct.toConjAct_smul]
  obtain ⟨δ', hδ', e⟩ := exists_conj_mem hmM' hγ hδ
  exact ⟨δ', hδ', e⟩

end W1xLA
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_exists_modularForm_weight_four_qExpansion_eq_cuspPoint_sq_and_cFour.W1xLA"

namespace W1xLA

open UpperHalfPlane IntermediateField HahnSeries
open scoped ModularForm

variable {m : ℕ} [NeZero m] {M' : ℕ}

omit [NeZero m] in
theorem one_mem_strictPeriods : (1 : ℝ) ∈ (Γ m M').strictPeriods := by
  rw [Subgroup.strictPeriods_eq_zmultiples_one_of_T_mem (translation_mem_GammaH _ _)]
  exact AddSubgroup.mem_zmultiples _

section Slash

variable (hmM' : Nat.Coprime m M')
include hmM'

def sl {k : ℤ} (γ : SL(2, ℤ)) (hγ : γ ∈ Gamma0 M') (f : ModularForm (Γ m M') k) :
    ModularForm (Γ m M') k :=
  restrictForm (le_conj hmM' hγ) (ModularForm.translate f (conjElemN m γ))

omit hmM' in
theorem σ_conjElemN_apply (γ : SL(2, ℤ)) (z : ℂ) : UpperHalfPlane.σ (conjElemN m γ) z = z := by
  rw [UpperHalfPlane.σ, if_pos (by rw [det_conjElemN_val]; exact one_pos)]
  rfl

@[scoped simp]
theorem coe_sl {k : ℤ} (γ : SL(2, ℤ)) (hγ : γ ∈ Gamma0 M') (f : ModularForm (Γ m M') k) :
    ⇑(sl hmM' γ hγ f) = ⇑f ∣[k] conjElemN m γ := rfl

theorem sl_mul_apply {k₁ k₂ : ℤ} (γ : SL(2, ℤ)) (hγ : γ ∈ Gamma0 M')
    (f : ModularForm (Γ m M') k₁) (g : ModularForm (Γ m M') k₂) :
    ⇑(sl hmM' γ hγ (f.mul g)) = ⇑(sl hmM' γ hγ f) * ⇑(sl hmM' γ hγ g) := by
  simp only [coe_sl, ModularForm.coe_mul, ModularForm.mul_slash, det_conjElemN_val, abs_one, one_smul]

end Slash
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_exists_modularForm_weight_four_qExpansion_eq_cuspPoint_sq_and_cFour.W1xLA"

section QExp

def qC (F : ℍ → ℂ) : LaurentSeries ℂ := ofPowerSeries ℤ ℂ (qExpansion 1 F)

theorem qC_mul {k₁ k₂ : ℤ} (f : ModularForm (Γ m M') k₁) (g : ModularForm (Γ m M') k₂) :
    qC (⇑f * ⇑g) = qC f * qC g := by
  rw [qC, qC, qC, ← map_mul, ← ModularForm.coe_mul,
    ModularForm.qExpansion_mul one_pos one_mem_strictPeriods]

theorem qC_eq_zero_iff {k : ℤ} (f : ModularForm (Γ m M') k) : qC f = 0 ↔ f = 0 := by
  rw [qC, ← ModularForm.qExpansion_eq_zero_iff one_pos one_mem_strictPeriods f]
  exact map_eq_zero_iff _ HahnSeries.ofPowerSeries_injective

theorem qC_zero : qC (0 : ℍ → ℂ) = 0 := by rw [qC, qExpansion_zero, map_zero]

variable (hmM' : Nat.Coprime m M')
include hmM'

end QExp
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_exists_modularForm_weight_four_qExpansion_eq_cuspPoint_sq_and_cFour.W1xLA"

section Img

variable (hmM' : Nat.Coprime m M') (γ : SL(2, ℤ)) (hγ : γ ∈ Gamma0 M')

def IsImgC (w w' : LaurentSeries ℂ) : Prop :=
  ∃ (k : ℤ) (f g : ModularForm (Γ m M') k), g ≠ 0 ∧ w = qC f / qC g ∧
    w' * qC (sl hmM' γ hγ g) = qC (sl hmM' γ hγ f)

variable {hmM' γ hγ}

theorem mul_ne_zero_form {k₁ k₂ : ℤ} {g₁ : ModularForm (Γ m M') k₁} {g₂ : ModularForm (Γ m M') k₂}
    (h₁ : g₁ ≠ 0) (h₂ : g₂ ≠ 0) : g₁.mul g₂ ≠ 0 := by
  intro h
  have : qC (⇑(g₁.mul g₂)) = 0 := by rw [h, ModularForm.coe_zero, qC_zero]
  rw [ModularForm.coe_mul, qC_mul] at this
  rcases mul_eq_zero.mp this with e | e
  · exact h₁ ((qC_eq_zero_iff _).mp e)
  · exact h₂ ((qC_eq_zero_iff _).mp e)

theorem IsImgC.mul {x₁ y₁ x₂ y₂ : LaurentSeries ℂ} (h₁ : IsImgC hmM' γ hγ x₁ y₁) (h₂ : IsImgC hmM' γ hγ x₂ y₂) :
    IsImgC hmM' γ hγ (x₁ * x₂) (y₁ * y₂) := by
  obtain ⟨k₁, f₁, g₁, hg₁, rfl, hy₁⟩ := h₁
  obtain ⟨k₂, f₂, g₂, hg₂, rfl, hy₂⟩ := h₂
  refine ⟨k₁ + k₂, f₁.mul f₂, g₁.mul g₂, mul_ne_zero_form hg₁ hg₂, ?_, ?_⟩
  · rw [ModularForm.coe_mul, ModularForm.coe_mul, qC_mul, qC_mul, div_mul_div_comm]
  · rw [sl_mul_apply, sl_mul_apply, qC_mul, qC_mul, ← hy₁, ← hy₂]
    ring

end Img
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_exists_modularForm_weight_four_qExpansion_eq_cuspPoint_sq_and_cFour.W1xLA"

end W1xLA
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_exists_modularForm_weight_four_qExpansion_eq_cuspPoint_sq_and_cFour.W1xLA"

namespace W1xLA

open UpperHalfPlane IntermediateField HahnSeries
open scoped ModularForm

variable {m : ℕ} [NeZero m] {M' : ℕ} [NeZero M'] {L : Type} [Field L] [CharZero L]

section Emb

abbrev KL (L : Type) [Field L] [CharZero L] (m M' : ℕ) : IntermediateField L (LaurentSeries L) :=
  laurentBaseChange L (xHFunctionField (m ^ 2 * M') (levelH m M'))

abbrev ιC : LaurentSeries ℚ →+* LaurentSeries ℂ := coeffMap (algebraMap ℚ ℂ)

variable (ι₀ : L →+* ℂ)

abbrev ιB : LaurentSeries L →+* LaurentSeries ℂ := coeffMap ι₀

end Emb
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_exists_modularForm_weight_four_qExpansion_eq_cuspPoint_sq_and_cFour.W1xLA"

section Gen

variable (hmM' : Nat.Coprime m M') (γ : SL(2, ℤ)) (hγ : γ ∈ Gamma0 M') (ξ : L)

abbrev eq (m : ℕ) : ℂ := Complex.exp (2 * Real.pi * Complex.I / m)

def res1 {k : ℤ} (g : ModularForm (Γ m M') k) :
    ModularForm ((Gamma1 (m ^ 2 * M') : Subgroup SL(2, ℤ)) : Subgroup (GL (Fin 2) ℝ)) k :=
  restrictForm (Subgroup.map_mono (Gamma1_le_GammaH _ _)) g

omit [NeZero m] in
@[scoped simp] theorem coe_res1 {k : ℤ} (g : ModularForm (Γ m M') k) : (⇑(res1 g) : ℍ → ℂ) = g := rfl

variable (m) in

def twist (p : ℕ → PowerSeries ℤ) : LaurentSeries L :=
  ∑ j ∈ Finset.range m, HahnSeries.C (ξ ^ j) * coeffEmb L (intSeriesC ℚ (p j))

end Gen
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_exists_modularForm_weight_four_qExpansion_eq_cuspPoint_sq_and_cFour.W1xLA"

end W1xLA
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_exists_modularForm_weight_four_qExpansion_eq_cuspPoint_sq_and_cFour.W1xLA"

namespace W1xLA

open UpperHalfPlane IntermediateField HahnSeries
open scoped ModularForm

variable {m : ℕ} [NeZero m] {M' : ℕ} [NeZero M'] {L : Type} [Field L] [CharZero L]

section Good

variable (hmM' : Nat.Coprime m M') (γ : SL(2, ℤ)) (hγ : γ ∈ Gamma0 M') (ξ : L)
  (ι₀ : L →+* ℂ) (hι₀ : ι₀ ξ = eq m)

def Good (X : LaurentSeries L) : Prop :=
  X ∈ KL L m M' ∧ ∃ Y ∈ KL L m M', IsImgC hmM' γ hγ (ιB ι₀ X) (ιB ι₀ Y)

variable {hmM' γ hγ ι₀}

theorem Good.mul {X₁ X₂ : LaurentSeries L} (h₁ : Good hmM' γ hγ ι₀ X₁) (h₂ : Good hmM' γ hγ ι₀ X₂) :
    Good hmM' γ hγ ι₀ (X₁ * X₂) := by
  obtain ⟨hX₁, Y₁, hY₁, i₁⟩ := h₁
  obtain ⟨hX₂, Y₂, hY₂, i₂⟩ := h₂
  exact ⟨mul_mem hX₁ hX₂, Y₁ * Y₂, mul_mem hY₁ hY₂, by rw [map_mul, map_mul]; exact i₁.mul i₂⟩

end Good
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_exists_modularForm_weight_four_qExpansion_eq_cuspPoint_sq_and_cFour.W1xLA"

section Auto

variable (hmM' : Nat.Coprime m M') (ξ : L) (ι₀ : L →+* ℂ) (hι₀ : ι₀ ξ = eq m)
  (γ : SL(2, ℤ)) (hγ : γ ∈ Gamma0 M')

end Auto
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_exists_modularForm_weight_four_qExpansion_eq_cuspPoint_sq_and_cFour.W1xLA"

section Emb0

variable (L : Type) [Field L] [CharZero L]

end Emb0
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_exists_modularForm_weight_four_qExpansion_eq_cuspPoint_sq_and_cFour.W1xLA"

end W1xLA
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_exists_modularForm_weight_four_qExpansion_eq_cuspPoint_sq_and_cFour.W1xLA"

end
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_exists_modularForm_weight_four_qExpansion_eq_cuspPoint_sq_and_cFour.W1xLA"

open scoped MatrixGroups ModularForm Manifold
open Matrix ModularCurve ModularCurve.FullLevel CongruenceSubgroup UpperHalfPlane HahnSeries
open scoped Pointwise

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

noncomputable section

namespace R4GC

section Group

variable (m : ℕ) [NeZero m]

theorem mne : (m : ℝ) ≠ 0 := by exact_mod_cast NeZero.ne m
theorem mneZ : (m : ℤ) ≠ 0 := by exact_mod_cast NeZero.ne m

abbrev Dr : GL (Fin 2) ℝ := ModularForm.heckeDiagMatrix m

@[scoped simp] theorem Dr_coe : ((Dr m : GL (Fin 2) ℝ) : Matrix (Fin 2) (Fin 2) ℝ) = !![(m : ℝ), 0; 0, 1] :=
  ModularForm.val_heckeDiagMatrix (NeZero.ne m)

@[scoped simp] theorem conjElemN_coe (γ : SL(2, ℤ)) : ((conjElemN m γ : GL (Fin 2) ℝ) : Matrix (Fin 2) (Fin 2) ℝ) =
    !![((γ 0 0 : ℤ) : ℝ), ((γ 0 1 : ℤ) : ℝ) / m; (m : ℝ) * ((γ 1 0 : ℤ) : ℝ), ((γ 1 1 : ℤ) : ℝ)] := rfl

theorem Dr_mul_conjElem (γ : SL(2, ℤ)) : Dr m * conjElemN m γ = (γ : GL (Fin 2) ℝ) * Dr m := by
  refine Matrix.GeneralLinearGroup.ext fun i j => ?_
  simp only [Matrix.GeneralLinearGroup.coe_mul, Dr_coe, conjElemN_coe]
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_two, mul_div_assoc', mul_div_cancel_left₀ _ (mne m), mul_comm]

theorem conjElemN_eq (γ : SL(2, ℤ)) : conjElemN m γ = (Dr m)⁻¹ * (γ : GL (Fin 2) ℝ) * Dr m := by
  rw [mul_assoc, ← Dr_mul_conjElem, inv_mul_cancel_left]

def shp : SL(2, ℤ) →* GL (Fin 2) ℝ where
  toFun γ := conjElemN m γ
  map_one' := by simp only [conjElemN_eq, map_one]; group
  map_mul' γ δ := by simp only [conjElemN_eq, map_mul]; group

@[scoped simp] theorem shp_apply (γ : SL(2, ℤ)) : shp m γ = conjElemN m γ := rfl

theorem conjElemN_mul (γ δ : SL(2, ℤ)) : conjElemN m (γ * δ) = conjElemN m γ * conjElemN m δ :=
  map_mul (shp m) γ δ

theorem conjElemN_inv (γ : SL(2, ℤ)) : conjElemN m γ⁻¹ = (conjElemN m γ)⁻¹ := map_inv (shp m) γ

theorem det_coeSL (γ : SL(2, ℤ)) : ((γ : GL (Fin 2) ℝ)).det = 1 := by
  ext; simp

theorem det_conjElemN (γ : SL(2, ℤ)) : (conjElemN m γ).det = 1 := by
  rw [conjElemN_eq, map_mul, map_mul, map_inv, det_coeSL, mul_one, inv_mul_cancel]

theorem det_conjElemN_val (γ : SL(2, ℤ)) : ((conjElemN m γ).det : ℝ) = 1 := by
  rw [det_conjElemN]; rfl

private theorem _root_.R4GC.σ_conjElemN_apply (γ : SL(2, ℤ)) (z : ℂ) : UpperHalfPlane.σ (conjElemN m γ) z = z := by
  rw [UpperHalfPlane.σ, if_pos (by rw [det_conjElemN_val]; exact one_pos)]
  rfl

p2m_export "R4GC" "σ_conjElemN_apply"
variable {m}

def upMat (δ : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ := !![δ 0 0, (m : ℤ) * δ 0 1; δ 1 0 / m, δ 1 1]

theorem det_upMat (δ : SL(2, ℤ)) (h : (m : ℤ) ∣ δ 1 0) : (upMat (m := m) δ).det = 1 := by
  obtain ⟨c, hc⟩ := h
  have hdet := Matrix.SpecialLinearGroup.det_coe δ
  rw [Matrix.det_fin_two] at hdet ⊢
  have h1 : (m : ℤ) * c / m = c := by rw [mul_comm]; exact Int.mul_ediv_cancel c (mneZ m)
  simp only [upMat, Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val_fin_one, hc, h1] at hdet ⊢
  linear_combination hdet

def upSL (δ : SL(2, ℤ)) (h : (m : ℤ) ∣ δ 1 0) : SL(2, ℤ) := ⟨upMat (m := m) δ, det_upMat δ h⟩

def downMat (ε : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ := !![ε 0 0, ε 0 1 / m; (m : ℤ) * ε 1 0, ε 1 1]

theorem det_downMat (ε : SL(2, ℤ)) (h : (m : ℤ) ∣ ε 0 1) : (downMat (m := m) ε).det = 1 := by
  obtain ⟨b, hb⟩ := h
  have hdet := Matrix.SpecialLinearGroup.det_coe ε
  rw [Matrix.det_fin_two] at hdet ⊢
  have h1 : (m : ℤ) * b / m = b := by rw [mul_comm]; exact Int.mul_ediv_cancel b (mneZ m)
  simp only [downMat, Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val_fin_one, hb, h1] at hdet ⊢
  linear_combination hdet

def downSL (ε : SL(2, ℤ)) (h : (m : ℤ) ∣ ε 0 1) : SL(2, ℤ) := ⟨downMat (m := m) ε, det_downMat ε h⟩

theorem upSL_coe (δ : SL(2, ℤ)) (h : (m : ℤ) ∣ δ 1 0) :
    ((upSL δ h : SL(2, ℤ)) : GL (Fin 2) ℝ) * Dr m = Dr m * (δ : GL (Fin 2) ℝ) := by
  obtain ⟨c, hc⟩ := h
  have h1 : (m : ℤ) * c / m = c := by rw [mul_comm]; exact Int.mul_ediv_cancel c (mneZ m)
  refine Matrix.GeneralLinearGroup.ext fun i j => ?_
  simp only [Matrix.GeneralLinearGroup.coe_mul, Dr_coe]
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_two, upSL, upMat, hc, h1] <;> ring

theorem downSL_coe (ε : SL(2, ℤ)) (h : (m : ℤ) ∣ ε 0 1) :
    Dr m * ((downSL ε h : SL(2, ℤ)) : GL (Fin 2) ℝ) = (ε : GL (Fin 2) ℝ) * Dr m := by
  obtain ⟨b, hb⟩ := h
  have h1 : (m : ℤ) * b / m = b := by rw [mul_comm]; exact Int.mul_ediv_cancel b (mneZ m)
  refine Matrix.GeneralLinearGroup.ext fun i j => ?_
  simp only [Matrix.GeneralLinearGroup.coe_mul, Dr_coe]
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_two, downSL, downMat, hb, h1] <;> ring

theorem conjElemN_upSL (δ : SL(2, ℤ)) (h : (m : ℤ) ∣ δ 1 0) : conjElemN m (upSL δ h) = (δ : GL (Fin 2) ℝ) := by
  rw [conjElemN_eq, mul_assoc, upSL_coe, ← mul_assoc, inv_mul_cancel, one_mul]

theorem conjElemN_eq_downSL' (ε : SL(2, ℤ)) (h : (m : ℤ) ∣ ε 0 1) :
    conjElemN m ε = ((downSL ε h : SL(2, ℤ)) : GL (Fin 2) ℝ) := by
  rw [conjElemN_eq, mul_assoc, ← downSL_coe ε h, inv_mul_cancel_left]

variable (m) (M' : ℕ)

abbrev GH : Subgroup SL(2, ℤ) := CohCarrier.GammaH (m ^ 2 * M') (levelH m M')

abbrev Γ : Subgroup (GL (Fin 2) ℝ) := ((GH m M' : Subgroup SL(2, ℤ)) : Subgroup (GL (Fin 2) ℝ))

abbrev Δ : Subgroup SL(2, ℤ) := Gamma m ⊓ Gamma0 M'

variable {m M'}

theorem mem_Δ_iff {δ : SL(2, ℤ)} : δ ∈ Δ m M' ↔ δ ∈ Gamma m ∧ δ ∈ Gamma0 M' := Subgroup.mem_inf

theorem mem_GH_iff (A : SL(2, ℤ)) :
    A ∈ GH m M' ↔ ((A 1 0 : ℤ) : ZMod (m ^ 2 * M')) = 0 ∧ ((A 1 1 : ℤ) : ZMod m) = 1 := by
  rw [GH, CohCarrier.mem_GammaH_iff]
  constructor
  · rintro ⟨hA, hH⟩
    refine ⟨Gamma0_mem.mp hA, ?_⟩
    rw [mem_levelH_iff] at hH
    have := congrArg (fun u : (ZMod m)ˣ => (u : ZMod m)) hH
    simpa [ZMod.unitsMap_def, CohCarrier.gamma0Units, Gamma0Map] using this
  · rintro ⟨h10, h11⟩
    refine ⟨Gamma0_mem.mpr h10, ?_⟩
    rw [mem_levelH_iff]
    ext
    simp [ZMod.unitsMap_def, CohCarrier.gamma0Units, Gamma0Map, h11]

scoped instance GH_finiteIndex (m M' : ℕ) [NeZero m] [NeZero M'] : (GH m M').FiniteIndex :=
  Subgroup.finiteIndex_of_le (Gamma1_le_GammaH _ _)

private theorem _root_.R4GC.one_mem_strictPeriods : (1 : ℝ) ∈ (Γ m M').strictPeriods := by
  rw [Subgroup.strictPeriods_eq_zmultiples_one_of_T_mem (translation_mem_GammaH _ _)]
  exact AddSubgroup.mem_zmultiples _

p2m_export "R4GC" "one_mem_strictPeriods"
omit [NeZero m] in
theorem m_dvd_level : (m : ℤ) ∣ ((m ^ 2 * M' : ℕ) : ℤ) := ⟨m * M', by push_cast; ring⟩

theorem m_dvd_lowerLeft_of_mem_GH {δ : SL(2, ℤ)} (hδ : δ ∈ GH m M') : (m : ℤ) ∣ δ 1 0 := by
  obtain ⟨h10, _⟩ := (mem_GH_iff δ).mp hδ
  rw [ZMod.intCast_zmod_eq_zero_iff_dvd] at h10
  exact dvd_trans m_dvd_level h10

theorem upperLeft_of_mem_GH {δ : SL(2, ℤ)} (hδ : δ ∈ GH m M') : ((δ 0 0 : ℤ) : ZMod m) = 1 := by
  obtain ⟨h10, h11⟩ := (mem_GH_iff δ).mp hδ
  have hq10 : ((δ 1 0 : ℤ) : ZMod m) = 0 := by
    rw [ZMod.intCast_zmod_eq_zero_iff_dvd]; exact m_dvd_lowerLeft_of_mem_GH hδ
  have hdet := Matrix.SpecialLinearGroup.det_coe δ
  rw [Matrix.det_fin_two] at hdet
  have := congrArg (fun z : ℤ => (z : ZMod m)) hdet
  simp only [Int.cast_sub, Int.cast_mul, Int.cast_one, hq10, h11, mul_one, mul_zero, sub_zero] at this
  exact this

theorem upSL_mem_Δ {δ : SL(2, ℤ)} (hδ : δ ∈ GH m M') : upSL δ (m_dvd_lowerLeft_of_mem_GH hδ) ∈ Δ m M' := by
  obtain ⟨h10, h11⟩ := (mem_GH_iff δ).mp hδ
  rw [ZMod.intCast_zmod_eq_zero_iff_dvd] at h10
  obtain ⟨c, hc⟩ := h10
  have hquot : δ 1 0 / (m : ℤ) = m * (M' * c) := by
    rw [hc]; push_cast
    rw [show (m : ℤ) ^ 2 * M' * c = m * (m * (M' * c)) by ring, Int.mul_ediv_cancel_left _ (mneZ m)]
  refine mem_Δ_iff.mpr ⟨?_, ?_⟩
  · rw [Gamma_mem]
    refine ⟨?_, ?_, ?_, ?_⟩
    · show ((δ 0 0 : ℤ) : ZMod m) = 1
      exact upperLeft_of_mem_GH hδ
    · show (((m : ℤ) * δ 0 1 : ℤ) : ZMod m) = 0
      rw [ZMod.intCast_zmod_eq_zero_iff_dvd]; exact Dvd.intro _ rfl
    · show ((δ 1 0 / m : ℤ) : ZMod m) = 0
      rw [ZMod.intCast_zmod_eq_zero_iff_dvd, hquot]; exact Dvd.intro _ rfl
    · show ((δ 1 1 : ℤ) : ZMod m) = 1
      exact h11
  · rw [Gamma0_mem]
    show ((δ 1 0 / m : ℤ) : ZMod M') = 0
    rw [ZMod.intCast_zmod_eq_zero_iff_dvd, hquot]
    exact ⟨m * c, by ring⟩

theorem m_dvd_01_of_mem_Gamma {δ : SL(2, ℤ)} (hδ : δ ∈ Gamma m) : (m : ℤ) ∣ δ 0 1 :=
  (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp (Gamma_mem.mp hδ).2.1

variable (hmM' : Nat.Coprime m M')
include hmM'

theorem downSL_mem {δ : SL(2, ℤ)} (hδ : δ ∈ Δ m M') :
    downSL (m := m) δ (m_dvd_01_of_mem_Gamma (mem_Δ_iff.mp hδ).1) ∈ GH m M' := by
  obtain ⟨-, -, h10, h11⟩ := Gamma_mem.mp (mem_Δ_iff.mp hδ).1
  rw [mem_GH_iff]
  refine ⟨?_, h11⟩
  show ((((m : ℤ) * δ 1 0 : ℤ)) : ZMod (m ^ 2 * M')) = 0
  rw [ZMod.intCast_zmod_eq_zero_iff_dvd]
  have hq : (m : ℤ) ∣ δ 1 0 := (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp h10
  have hM : (M' : ℤ) ∣ δ 1 0 := (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp (Gamma0_mem.mp (mem_Δ_iff.mp hδ).2)
  have hcop : IsCoprime (m : ℤ) (M' : ℤ) := by
    rw [Int.isCoprime_iff_gcd_eq_one, Int.gcd_natCast_natCast]; exact hmM'
  obtain ⟨c, hc⟩ := hcop.mul_dvd hq hM
  exact ⟨c, by rw [hc]; push_cast; ring⟩

theorem mem_Γ_iff_exists (A : GL (Fin 2) ℝ) : A ∈ Γ m M' ↔ ∃ δ ∈ Δ m M', conjElemN m δ = A := by
  constructor
  · rintro ⟨A', hA', rfl⟩
    exact ⟨upSL A' (m_dvd_lowerLeft_of_mem_GH hA'), upSL_mem_Δ hA', conjElemN_upSL _ _⟩
  · rintro ⟨δ, hδ, rfl⟩
    rw [conjElemN_eq_downSL' δ (m_dvd_01_of_mem_Gamma (mem_Δ_iff.mp hδ).1)]
    exact ⟨_, downSL_mem hmM' hδ, rfl⟩

theorem conj_mem_Γ {γ : SL(2, ℤ)} (hγ : γ ∈ Gamma0 M') {A : GL (Fin 2) ℝ} (hA : A ∈ Γ m M') :
    conjElemN m γ * A * (conjElemN m γ)⁻¹ ∈ Γ m M' := by
  obtain ⟨δ, hδ, rfl⟩ := (mem_Γ_iff_exists hmM' A).mp hA
  rw [← conjElemN_inv, ← conjElemN_mul, ← conjElemN_mul, mem_Γ_iff_exists hmM']
  refine ⟨γ * δ * γ⁻¹, mem_Δ_iff.mpr ⟨?_, ?_⟩, rfl⟩
  · exact (Gamma_normal m).conj_mem δ (mem_Δ_iff.mp hδ).1 γ
  · exact Subgroup.mul_mem _ (Subgroup.mul_mem _ hγ (mem_Δ_iff.mp hδ).2) (Subgroup.inv_mem _ hγ)

theorem le_conj {γ : SL(2, ℤ)} (hγ : γ ∈ Gamma0 M') :
    Γ m M' ≤ ConjAct.toConjAct (conjElemN m γ)⁻¹ • Γ m M' := by
  intro A hA
  rw [Subgroup.mem_pointwise_smul_iff_inv_smul_mem, ← ConjAct.toConjAct_inv, inv_inv, ConjAct.toConjAct_smul]
  exact conj_mem_Γ hmM' hγ hA

end Group
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_exists_modularForm_weight_four_qExpansion_eq_cuspPoint_sq_and_cFour.W1xLA"

section Frame

variable {n m : ℕ} [NeZero n] [NeZero m] {M' : ℕ}

variable (n m M') in

abbrev Hgp : Subgroup (GL (Fin 2) ℝ) := (Δ n M').map (shp m)

scoped instance : (Hgp n m M').HasDetOne :=
  ⟨by rintro _ ⟨δ, _, rfl⟩; exact det_conjElemN m δ⟩

variable (hmM' : Nat.Coprime m M') (hnm : n ∣ m)
include hmM' hnm

end Frame
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_exists_modularForm_weight_four_qExpansion_eq_cuspPoint_sq_and_cFour.W1xLA"

section Analytic

variable {m : ℕ} [NeZero m] {M' : ℕ}

section Slash

variable (hmM' : Nat.Coprime m M')
include hmM'

def sl {k : ℤ} (γ : SL(2, ℤ)) (hγ : γ ∈ Gamma0 M') (f : ModularForm (Γ m M') k) : ModularForm (Γ m M') k :=
  restrictForm (le_conj hmM' hγ) (ModularForm.translate f (conjElemN m γ))

@[scoped simp]
theorem coe_sl {k : ℤ} (γ : SL(2, ℤ)) (hγ : γ ∈ Gamma0 M') (f : ModularForm (Γ m M') k) :
    ⇑(sl hmM' γ hγ f) = ⇑f ∣[k] conjElemN m γ := rfl

theorem sl_mul_coe {k₁ k₂ : ℤ} (γ : SL(2, ℤ)) (hγ : γ ∈ Gamma0 M')
    (f : ModularForm (Γ m M') k₁) (g : ModularForm (Γ m M') k₂) :
    ⇑(sl hmM' γ hγ (f.mul g)) = ⇑(sl hmM' γ hγ f) * ⇑(sl hmM' γ hγ g) := by
  simp only [coe_sl, ModularForm.coe_mul, ModularForm.mul_slash, det_conjElemN_val, abs_one, one_smul]

end Slash
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_exists_modularForm_weight_four_qExpansion_eq_cuspPoint_sq_and_cFour.W1xLA"

def qC (F : ℍ → ℂ) : LaurentSeries ℂ := ofPowerSeries ℤ ℂ (qExpansion 1 F)

theorem qC_mul {k₁ k₂ : ℤ} (f : ModularForm (Γ m M') k₁) (g : ModularForm (Γ m M') k₂) :
    qC (⇑f * ⇑g) = qC f * qC g := by
  rw [qC, qC, qC, ← map_mul, ModularForm.qExpansion_mul_coe one_pos one_mem_strictPeriods f g]

theorem qC_eq_zero_iff {k : ℤ} (f : ModularForm (Γ m M') k) : qC f = 0 ↔ f = 0 := by
  rw [qC, ← ModularForm.qExpansion_eq_zero_iff one_pos one_mem_strictPeriods f]
  exact map_eq_zero_iff _ HahnSeries.ofPowerSeries_injective

theorem qC_zero : qC (0 : ℍ → ℂ) = 0 := by rw [qC, qExpansion_zero, map_zero]

theorem mul_ne_zero_form {k₁ k₂ : ℤ} {g₁ : ModularForm (Γ m M') k₁} {g₂ : ModularForm (Γ m M') k₂}
    (h₁ : g₁ ≠ 0) (h₂ : g₂ ≠ 0) : g₁.mul g₂ ≠ 0 := by
  intro h
  have : qC (⇑(g₁.mul g₂)) = 0 := by rw [h, ModularForm.coe_zero, qC_zero]
  rw [ModularForm.coe_mul, qC_mul] at this
  rcases mul_eq_zero.mp this with e | e
  · exact h₁ ((qC_eq_zero_iff _).mp e)
  · exact h₂ ((qC_eq_zero_iff _).mp e)

variable {L : Type} [Field L] [CharZero L]

abbrev ιC : LaurentSeries ℚ →+* LaurentSeries ℂ := coeffMap (algebraMap ℚ ℂ)

variable (ι₀ : L →+* ℂ)

abbrev ιB : LaurentSeries L →+* LaurentSeries ℂ := coeffMap ι₀

abbrev em (m : ℕ) : ℂ := Complex.exp (2 * Real.pi * Complex.I / m)

def Efield : Subfield (LaurentSeries ℂ) := (ιB ι₀).fieldRange

def InE (F : ℍ → ℂ) : Prop := qC F ∈ Efield ι₀

end Analytic
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_exists_modularForm_weight_four_qExpansion_eq_cuspPoint_sq_and_cFour.W1xLA"

section Good

variable {m : ℕ} [NeZero m] {M' : ℕ} [NeZero M'] (hmM' : Nat.Coprime m M')
variable {L : Type} [Field L] [CharZero L] (ξ : L) (ι₀ : L →+* ℂ) (hι₀ : ι₀ ξ = em m)

abbrev KL (L : Type) [Field L] [CharZero L] (m : ℕ) (M' : ℕ) : IntermediateField L (LaurentSeries L) :=
  laurentBaseChange L (xHFunctionField (m ^ 2 * M') (levelH m M'))

def Good (x : LaurentSeries L) : Prop :=
  x ∈ KL L m M' ∧
  ∃ (k : ℤ) (F G : ModularForm (Γ m M') k), G ≠ 0 ∧ ιB ι₀ x * qC G = qC F ∧
    (∀ (ρ : SL(2, ℤ)) (hρ : ρ ∈ Gamma0 M'), InE ι₀ (sl hmM' ρ hρ F) ∧ InE ι₀ (sl hmM' ρ hρ G)) ∧
    (∀ (hx : x ∈ KL L m M') (ρ : SL(2, ℤ)) (hρ : ρ ∈ Gamma0 M') (τ : KL L m M' ≃ₐ[L] KL L m M'),
      IsLevelAutAt L m ξ m (m ^ 2 * M') (levelH m M') ρ (KL L m M') τ →
        ιB ι₀ ((τ ⟨x, hx⟩ : KL L m M') : LaurentSeries L) * qC (sl hmM' ρ hρ G) = qC (sl hmM' ρ hρ F))

variable {hmM' ξ ι₀}

theorem Good.mul {x y : LaurentSeries L} (hx : Good hmM' ξ ι₀ x) (hy : Good hmM' ξ ι₀ y) :
    Good hmM' ξ ι₀ (x * y) := by
  obtain ⟨hxm, k₁, F₁, G₁, hG₁, hxe, hxE, hxτ⟩ := hx
  obtain ⟨hym, k₂, F₂, G₂, hG₂, hye, hyE, hyτ⟩ := hy
  refine ⟨mul_mem hxm hym, k₁ + k₂, F₁.mul F₂, G₁.mul G₂, mul_ne_zero_form hG₁ hG₂, ?_, ?_, ?_⟩
  · rw [ModularForm.coe_mul, ModularForm.coe_mul, qC_mul, qC_mul, map_mul]
    linear_combination ιB ι₀ y * qC G₂ * hxe + qC F₁ * hye
  · intro ρ hρ
    obtain ⟨hF₁, hG₁'⟩ := hxE ρ hρ
    obtain ⟨hF₂, hG₂'⟩ := hyE ρ hρ
    refine ⟨?_, ?_⟩
    · rw [InE, sl_mul_coe, qC_mul]; exact mul_mem hF₁ hF₂
    · rw [InE, sl_mul_coe, qC_mul]; exact mul_mem hG₁' hG₂'
  · intro hxy ρ hρ τ hτ
    have e : (⟨x * y, hxy⟩ : KL L m M') = ⟨x, hxm⟩ * ⟨y, hym⟩ := Subtype.ext rfl
    rw [e, map_mul, IntermediateField.coe_mul, map_mul, sl_mul_coe, sl_mul_coe, qC_mul, qC_mul]
    have h1 := hxτ hxm ρ hρ τ hτ
    have h2 := hyτ hym ρ hρ τ hτ
    linear_combination ιB ι₀ ((τ ⟨y, hym⟩ : KL L m M') : LaurentSeries L) * qC (sl hmM' ρ hρ G₂) * h1 +
      qC (sl hmM' ρ hρ F₁) * h2

end Good
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_exists_modularForm_weight_four_qExpansion_eq_cuspPoint_sq_and_cFour.W1xLA"

section Norm

variable {n m : ℕ} [NeZero n] [NeZero m] {M' : ℕ} [NeZero M'] (hmM' : Nat.Coprime m M') (hnm : n ∣ m)
variable {L : Type} [Field L] [CharZero L] {ξ : L} (ι₀ : L →+* ℂ)

include hmM' hnm

end Norm
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_exists_modularForm_weight_four_qExpansion_eq_cuspPoint_sq_and_cFour.W1xLA"

section Unstretch

variable {q ℓ : ℕ} [NeZero q] [NeZero ℓ] {M' : ℕ} [NeZero M']
variable {L : Type} [Field L] [CharZero L] (ι₀ : L →+* ℂ)

scoped instance : NeZero (q * ℓ) := ⟨mul_ne_zero (NeZero.ne q) (NeZero.ne ℓ)⟩

end Unstretch
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_exists_modularForm_weight_four_qExpansion_eq_cuspPoint_sq_and_cFour.W1xLA"

end R4GC
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_exists_modularForm_weight_four_qExpansion_eq_cuspPoint_sq_and_cFour.W1xLA P2MW.S_ModularCurve_FullLevel_AuxLevel_exists_modularForm_weight_four_qExpansion_eq_cuspPoint_sq_and_cFour.R4GC"

end
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_exists_modularForm_weight_four_qExpansion_eq_cuspPoint_sq_and_cFour.W1xLA P2MW.S_ModularCurve_FullLevel_AuxLevel_exists_modularForm_weight_four_qExpansion_eq_cuspPoint_sq_and_cFour.R4GC"

namespace W1xLA

open UpperHalfPlane IntermediateField HahnSeries ModularCurve ModularCurve.FullLevel CongruenceSubgroup
open scoped MatrixGroups ModularForm

section FAG

variable {m : ℕ} [NeZero m] {M' : ℕ} [NeZero M'] (hmM' : Nat.Coprime m M')
variable {L : Type} [Field L] [CharZero L] (ξ : L) (ι₀ : L →+* ℂ) (hι₀ : ι₀ ξ = eq m)

end FAG
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_exists_modularForm_weight_four_qExpansion_eq_cuspPoint_sq_and_cFour.W1xLA P2MW.S_ModularCurve_FullLevel_AuxLevel_exists_modularForm_weight_four_qExpansion_eq_cuspPoint_sq_and_cFour.R4GC"

end W1xLA
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_exists_modularForm_weight_four_qExpansion_eq_cuspPoint_sq_and_cFour.W1xLA P2MW.S_ModularCurve_FullLevel_AuxLevel_exists_modularForm_weight_four_qExpansion_eq_cuspPoint_sq_and_cFour.R4GC"

namespace W1xLA

open UpperHalfPlane IntermediateField HahnSeries ModularCurve ModularCurve.FullLevel CongruenceSubgroup
open scoped MatrixGroups ModularForm

section FAGK

variable {m : ℕ} [NeZero m] {M' : ℕ} [NeZero M'] (hmM' : Nat.Coprime m M')
variable {L : Type} [Field L] [CharZero L] (ξ : L) (ι₀ : L →+* ℂ) (hι₀ : ι₀ ξ = eq m)

end FAGK
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_exists_modularForm_weight_four_qExpansion_eq_cuspPoint_sq_and_cFour.W1xLA P2MW.S_ModularCurve_FullLevel_AuxLevel_exists_modularForm_weight_four_qExpansion_eq_cuspPoint_sq_and_cFour.R4GC"

end W1xLA
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_exists_modularForm_weight_four_qExpansion_eq_cuspPoint_sq_and_cFour.W1xLA P2MW.S_ModularCurve_FullLevel_AuxLevel_exists_modularForm_weight_four_qExpansion_eq_cuspPoint_sq_and_cFour.R4GC"

noncomputable section

namespace R4GC

open UpperHalfPlane HahnSeries ModularCurve ModularCurve.FullLevel CongruenceSubgroup
open scoped MatrixGroups ModularForm

section StretchGamma

variable {N : ℕ} [NeZero N] {M' : ℕ} [NeZero M'] (hNM' : Nat.Coprime N M')
include hNM'

theorem Γ_le_conj_Gamma : Γ N M' ≤ ConjAct.toConjAct (Dr N)⁻¹ • (CongruenceSubgroup.Gamma N : Subgroup (GL (Fin 2) ℝ)) := by
  intro A hA
  rw [Subgroup.mem_pointwise_smul_iff_inv_smul_mem, ← ConjAct.toConjAct_inv, inv_inv, ConjAct.toConjAct_smul]
  obtain ⟨δ, hδ, rfl⟩ := (mem_Γ_iff_exists hNM' _).mp hA
  rw [conjElemN_eq]
  refine Subgroup.mem_map.mpr ⟨δ, (mem_Δ_iff.mp hδ).1, ?_⟩
  show (δ : GL (Fin 2) ℝ) = Dr N * ((Dr N)⁻¹ * (δ : GL (Fin 2) ℝ) * Dr N) * (Dr N)⁻¹
  group

omit hNM' in

theorem natCast_mem_strictPeriods_Gamma : (N : ℝ) ∈ (CongruenceSubgroup.Gamma N : Subgroup (GL (Fin 2) ℝ)).strictPeriods := by
  rw [Subgroup.mem_strictPeriods_iff, Subgroup.mem_map]
  refine ⟨ModularGroup.T ^ (N : ℤ), ?_, ?_⟩
  · have := CongruenceSubgroup.ModularGroup_T_pow_mem_Gamma (N : ℤ) (N : ℤ) dvd_rfl
    rwa [Int.natAbs_natCast] at this
  · have hT : ((ModularGroup.T ^ (N : ℤ) : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ) = !![1, (N : ℤ); 0, 1] :=
      ModularGroup.coe_T_zpow _
    refine Units.ext ?_
    rw [Matrix.SpecialLinearGroup.mapGL_coe_matrix, Matrix.SpecialLinearGroup.map_apply_coe, hT]
    ext i j
    fin_cases i <;> fin_cases j <;> simp [Matrix.GeneralLinearGroup.upperRightHom]

def stretchGamma {k : ℤ} (F : ModularForm (CongruenceSubgroup.Gamma N : Subgroup (GL (Fin 2) ℝ)) k) :
    ModularForm (Γ N M') k :=
  restrictForm (Γ_le_conj_Gamma hNM') (ModularForm.translate F (Dr N))

theorem coe_stretchGamma {k : ℤ} (F : ModularForm (CongruenceSubgroup.Gamma N : Subgroup (GL (Fin 2) ℝ)) k) :
    (⇑(stretchGamma hNM' F) : ℍ → ℂ) = (⇑F : ℍ → ℂ) ∣[k] Dr N := rfl

theorem qExpansion_coeff_stretchGamma {k : ℤ} (F : ModularForm (CongruenceSubgroup.Gamma N : Subgroup (GL (Fin 2) ℝ)) k)
    (n : ℕ) : (qExpansion 1 (⇑(stretchGamma hNM' F))).coeff n = (N : ℂ) ^ (k - 1) * (qExpansion (N : ℝ) (⇑F)).coeff n := by
  have hN : N ≠ 0 := NeZero.ne N
  have hNpos : (0 : ℝ) < N := by exact_mod_cast Nat.pos_of_ne_zero hN
  set F' := stretchGamma hNM' F with hF'

  have hsum : ∀ τ : ℍ, HasSum (fun m : ℕ => ((N : ℂ) ^ (k - 1) * (qExpansion (N : ℝ) (⇑F)).coeff m) •
      Function.Periodic.qParam 1 τ ^ m) (F' τ) := by
    intro τ
    have h := hasSum_qExpansion hNpos (SlashInvariantFormClass.periodic_comp_ofComplex F natCast_mem_strictPeriods_Gamma)
      F.holo' (ModularFormClass.bdd_at_infty F) ((ModularForm.heckeDiagMatrix N • τ : ℍ))
    have hq : Function.Periodic.qParam (N : ℝ) (((ModularForm.heckeDiagMatrix N • τ : ℍ)) : ℂ) =
        Function.Periodic.qParam 1 ((τ : ℍ) : ℂ) := by
      simp only [Function.Periodic.qParam]
      rw [ModularForm.coe_heckeDiagMatrix_smul hN]
      congr 1
      have hNC : (N : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr hN
      push_cast
      field_simp
    have hval : F' τ = (N : ℂ) ^ (k - 1) * F (ModularForm.heckeDiagMatrix N • τ) := by
      rw [show F' τ = ((⇑F : ℍ → ℂ) ∣[k] Dr N) τ from rfl]
      exact ModularForm.slash_heckeDiagMatrix_apply k hN _ τ
    rw [hval]
    simp_rw [hq] at h
    simpa only [smul_eq_mul, mul_assoc] using h.mul_left ((N : ℂ) ^ (k - 1))
  exact (ModularFormClass.qExpansion_coeff_unique one_pos W1xLA.one_mem_strictPeriods hsum n).symm

end StretchGamma
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_exists_modularForm_weight_four_qExpansion_eq_cuspPoint_sq_and_cFour.W1xLA P2MW.S_ModularCurve_FullLevel_AuxLevel_exists_modularForm_weight_four_qExpansion_eq_cuspPoint_sq_and_cFour.R4GC"

end R4GC
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_exists_modularForm_weight_four_qExpansion_eq_cuspPoint_sq_and_cFour.W1xLA P2MW.S_ModularCurve_FullLevel_AuxLevel_exists_modularForm_weight_four_qExpansion_eq_cuspPoint_sq_and_cFour.R4GC"

end
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_exists_modularForm_weight_four_qExpansion_eq_cuspPoint_sq_and_cFour.W1xLA P2MW.S_ModularCurve_FullLevel_AuxLevel_exists_modularForm_weight_four_qExpansion_eq_cuspPoint_sq_and_cFour.R4GC"

noncomputable section

namespace R4GC

open UpperHalfPlane HahnSeries ModularCurve ModularCurve.FullLevel CongruenceSubgroup
open scoped MatrixGroups ModularForm

section C4

variable {N : ℕ} [NeZero N] {M' : ℕ} [NeZero M'] (hNM' : Nat.Coprime N M')
include hNM'

end C4
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_exists_modularForm_weight_four_qExpansion_eq_cuspPoint_sq_and_cFour.W1xLA P2MW.S_ModularCurve_FullLevel_AuxLevel_exists_modularForm_weight_four_qExpansion_eq_cuspPoint_sq_and_cFour.R4GC"

end R4GC
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_exists_modularForm_weight_four_qExpansion_eq_cuspPoint_sq_and_cFour.W1xLA P2MW.S_ModularCurve_FullLevel_AuxLevel_exists_modularForm_weight_four_qExpansion_eq_cuspPoint_sq_and_cFour.R4GC"

end
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_exists_modularForm_weight_four_qExpansion_eq_cuspPoint_sq_and_cFour.W1xLA P2MW.S_ModularCurve_FullLevel_AuxLevel_exists_modularForm_weight_four_qExpansion_eq_cuspPoint_sq_and_cFour.R4GC"

noncomputable section
namespace R4GC
open ModularCurve

end R4GC
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_exists_modularForm_weight_four_qExpansion_eq_cuspPoint_sq_and_cFour.W1xLA P2MW.S_ModularCurve_FullLevel_AuxLevel_exists_modularForm_weight_four_qExpansion_eq_cuspPoint_sq_and_cFour.R4GC"
end
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_exists_modularForm_weight_four_qExpansion_eq_cuspPoint_sq_and_cFour.W1xLA P2MW.S_ModularCurve_FullLevel_AuxLevel_exists_modularForm_weight_four_qExpansion_eq_cuspPoint_sq_and_cFour.R4GC"

noncomputable section

namespace X4Asm

open UpperHalfPlane HahnSeries ModularCurve ModularCurve.FullLevel CongruenceSubgroup
open scoped MatrixGroups ModularForm

variable {N : ℕ} [NeZero N] {M' : ℕ} [NeZero M'] (hNM' : Nat.Coprime N M')

def swap (v : Fin 2 → ZMod N) : Fin 2 → ZMod N := ![v 1, v 0]

def G : (Fin 2 → ZMod N) → ModularForm (CongruenceSubgroup.Gamma N : Subgroup (GL (Fin 2) ℝ)) 4 :=
  Classical.choose (EisensteinSeries.exists_modularForm_gamma_apply_eq_tsum_eisSummand N 4 (by norm_num))

theorem G_spec : (∀ (v : Fin 2 → ZMod N) (τ : ℍ),
      G v τ = ∑' x : {x : Fin 2 → ℤ // ((↑) : ℤ → ZMod N) ∘ x = v}, EisensteinSeries.eisSummand 4 x.1 τ) ∧
    (∀ (v : Fin 2 → ZMod N) (γ : SL(2, ℤ)),
      ((⇑(G v) : ℍ → ℂ) ∣[(4 : ℤ)] (γ : GL (Fin 2) ℝ)) =
        ⇑(G (Matrix.vecMul v ((γ : Matrix (Fin 2) (Fin 2) ℤ).map (Int.cast : ℤ → ZMod N))))) :=
  Classical.choose_spec (EisensteinSeries.exists_modularForm_gamma_apply_eq_tsum_eisSummand N 4 (by norm_num))

include hNM' in

def S (v : Fin 2 → ZMod N) : ModularForm (R4GC.Γ N M') 4 := R4GC.stretchGamma hNM' (G v)

end X4Asm
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_exists_modularForm_weight_four_qExpansion_eq_cuspPoint_sq_and_cFour.W1xLA P2MW.S_ModularCurve_FullLevel_AuxLevel_exists_modularForm_weight_four_qExpansion_eq_cuspPoint_sq_and_cFour.R4GC"

end
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_exists_modularForm_weight_four_qExpansion_eq_cuspPoint_sq_and_cFour.W1xLA P2MW.S_ModularCurve_FullLevel_AuxLevel_exists_modularForm_weight_four_qExpansion_eq_cuspPoint_sq_and_cFour.R4GC"

open X4Asm in

theorem solution
    (q : ℕ) [Fact q.Prime] (hq : 5 ≤ q) (M' : ℕ) [NeZero M'] (hqM' : ¬ q ∣ M')
    (ℓ : ℕ) [Fact ℓ.Prime] (hℓ3 : 3 ≤ ℓ) (hℓq : ℓ ≠ q) (hℓM' : ¬ ℓ ∣ M')
    (L : Type) [Field L] [CharZero L]
    (ξ : L) (hξ : IsPrimitiveRoot ξ (q * ℓ))
    (ι : L →+* ℂ) (hι : ι ξ = Complex.exp (2 * Real.pi * Complex.I / (q * ℓ))) :
    haveI : NeZero (q * ℓ) := ⟨Nat.mul_ne_zero (Fact.out : q.Prime).ne_zero (Fact.out : ℓ.Prime).ne_zero⟩
    letI ξu : Lˣ := (hξ.isUnit (Nat.mul_ne_zero (Fact.out : q.Prime).ne_zero (Fact.out : ℓ.Prime).ne_zero)).unit
    ∃ (Sw : (Fin 2 → ZMod (q * ℓ)) → ModularForm (CohCarrier.GammaH ((q * ℓ) ^ 2 * M') (ModularCurve.FullLevel.levelH (q * ℓ) M') :
            Subgroup (GL (Fin 2) ℝ)) 4)
      (C4 : ModularForm (CohCarrier.GammaH ((q * ℓ) ^ 2 * M') (ModularCurve.FullLevel.levelH (q * ℓ) M') :
            Subgroup (GL (Fin 2) ℝ)) 4),
      (∀ v : Fin 2 → ZMod (q * ℓ), v ≠ 0 →
        HahnSeries.ofPowerSeries ℤ ℂ (UpperHalfPlane.qExpansion 1 (⇑(Sw v))) =
          ModularCurve.coeffMap ι (((ModularCurve.cuspPoint L (q * ℓ) ξu v).1 + HahnSeries.C ((12 : L)⁻¹)) ^ 2)) ∧
      HahnSeries.ofPowerSeries ℤ ℂ (UpperHalfPlane.qExpansion 1 (⇑C4)) =
        ModularCurve.coeffMap ι (ModularCurve.tateBase L (q * ℓ)).c₄ ∧
      (∀ ρ : SL(2, ℤ), ρ ∈ CongruenceSubgroup.Gamma0 M' →
        (⇑C4 ∣[(4 : ℤ)] ModularCurve.FullLevel.conjElemN (q * ℓ) ρ) = ⇑C4 ∧
        ∀ v : Fin 2 → ZMod (q * ℓ),
          (⇑(Sw v) ∣[(4 : ℤ)] ModularCurve.FullLevel.conjElemN (q * ℓ) ρ) =
            ⇑(Sw ![v 0 * ((ρ 1 1 : ℤ) : ZMod (q * ℓ)) + v 1 * ((ρ 0 1 : ℤ) : ZMod (q * ℓ)),
                  v 0 * ((ρ 1 0 : ℤ) : ZMod (q * ℓ)) + v 1 * ((ρ 0 0 : ℤ) : ZMod (q * ℓ))])) := by
  haveI hne : NeZero (q * ℓ) := ⟨Nat.mul_ne_zero (Fact.out : q.Prime).ne_zero (Fact.out : ℓ.Prime).ne_zero⟩
  have hcop : Nat.Coprime (q * ℓ) M' :=
    Nat.Coprime.mul_left ((Nat.Prime.coprime_iff_not_dvd Fact.out).mpr hqM')
      ((Nat.Prime.coprime_iff_not_dvd Fact.out).mpr hℓM')
  obtain ⟨C4, hC4q, hC4inv⟩ := ModularCurve.FullLevel.AuxLevel.exists_modularForm_weight_four_qExpansion_eq_c4
    q hq M' hqM' ℓ hℓ3 hℓq hℓM' L ξ hξ ι hι
  set cG : ℂ := ((q * ℓ : ℕ) : ℂ) / (2 * Real.pi * Complex.I) ^ 4 with hcG
  set c4 : ℂ := (144 : ℂ)⁻¹ with hc4
  refine ⟨fun v => cG • X4Asm.S hcop (X4Asm.swap v) + c4 • C4, C4, ?_, hC4q, fun ρ hρ => ⟨(hC4inv ρ hρ), fun v => ?_⟩⟩
  ·
    intro v hv

    have hN0 : (q * ℓ) ≠ 0 := NeZero.ne (q * ℓ)
    have hNC : ((q * ℓ : ℕ) : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr hN0
    have h2pi : (2 * (Real.pi : ℂ) * Complex.I) ≠ 0 := by
      simp [Real.pi_ne_zero, Complex.I_ne_zero]
    have hqC : (q : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr (Fact.out : q.Prime).ne_zero
    have hℓC : (ℓ : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr (Fact.out : ℓ.Prime).ne_zero
    have hπ : (Real.pi : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
    set ξu : Lˣ := (hξ.isUnit (Nat.mul_ne_zero (Fact.out : q.Prime).ne_zero (Fact.out : ℓ.Prime).ne_zero)).unit with hξu_def
    have hξu_coe : (ξu : L) = ξ := IsUnit.unit_spec _
    have hξu : IsPrimitiveRoot (ξu : L) (q * ℓ) := by rw [hξu_coe]; exact hξ
    have hιξ : ∀ t : ℕ, ι ((ξu ^ t : Lˣ) : L) = Complex.exp (2 * Real.pi * Complex.I / (q * ℓ : ℕ)) ^ t := by
      intro t; rw [Units.val_pow_eq_pow_val, map_pow, hξu_coe, hι]; push_cast; ring_nf
    have hιξi : ∀ t : ℕ, ι ((ξu⁻¹ ^ t : Lˣ) : L) = (Complex.exp (2 * Real.pi * Complex.I / (q * ℓ : ℕ)))⁻¹ ^ t := by
      intro t; rw [Units.val_pow_eq_pow_val, map_pow, Units.val_inv_eq_inv_val, map_inv₀, hξu_coe, hι]; push_cast; ring_nf
    have hΓ1 := @W1xLA.one_mem_strictPeriods (q * ℓ) M'

    have hS : ∀ n : ℕ, (qExpansion 1 (⇑(X4Asm.S hcop (X4Asm.swap v)))).coeff n =
        ((q * ℓ : ℕ) : ℂ) ^ ((4 : ℤ) - 1) * (qExpansion ((q * ℓ : ℕ) : ℝ) (⇑(X4Asm.G (X4Asm.swap v)))).coeff n :=
      fun n => R4GC.qExpansion_coeff_stretchGamma hcop _ n
    have hC4c : ∀ n : ℕ, (qExpansion 1 (⇑C4)).coeff n = ι (((ModularCurve.tateBase L (q * ℓ)).c₄).coeff (n : ℤ)) := by
      intro n
      have := congrArg (fun s : LaurentSeries ℂ => s.coeff (n : ℤ)) hC4q
      simpa only [HahnSeries.ofPowerSeries_apply_coeff, ModularCurve.coeffMap_coeff] using this
    have hLHS : ∀ n : ℕ, (qExpansion 1 (⇑(cG • X4Asm.S hcop (X4Asm.swap v) + c4 • C4))).coeff n =
        cG * (((q * ℓ : ℕ) : ℂ) ^ ((4 : ℤ) - 1) * (qExpansion ((q * ℓ : ℕ) : ℝ) (⇑(X4Asm.G (X4Asm.swap v)))).coeff n) +
          c4 * ι (((ModularCurve.tateBase L (q * ℓ)).c₄).coeff (n : ℤ)) := by
      intro n
      rw [ModularForm.coe_add, ModularForm.qExpansion_add one_pos hΓ1,
        show (⇑(cG • X4Asm.S hcop (X4Asm.swap v)) : ℍ → ℂ) = cG • ⇑(X4Asm.S hcop (X4Asm.swap v)) from rfl,
        show (⇑(c4 • C4) : ℍ → ℂ) = c4 • ⇑C4 from rfl,
        ModularForm.qExpansion_smul one_pos hΓ1, ModularForm.qExpansion_smul one_pos hΓ1, map_add,
        PowerSeries.coeff_smul, PowerSeries.coeff_smul, smul_eq_mul, smul_eq_mul, hS, hC4c]

    have hT : ∀ m : ℕ, PowerSeries.coeff m ModularCurve.tatePowerSeries.c₄ =
        (if m = 0 then 1 else 0) + 240 * ∑ d ∈ m.divisors, (d : ℤ) ^ 3 := by
      intro m
      have hc4 : ModularCurve.tatePowerSeries.c₄ = 1 - 48 * ModularCurve.tateA4 := by
        simp only [WeierstrassCurve.c₄, WeierstrassCurve.b₂, WeierstrassCurve.b₄, ModularCurve.tatePowerSeries]; ring
      rw [hc4, map_sub, PowerSeries.coeff_one,
        show (48 : PowerSeries ℤ) * ModularCurve.tateA4 = (48 : ℕ) • ModularCurve.tateA4 from by rw [nsmul_eq_mul, Nat.cast_ofNat],
        map_nsmul, ModularCurve.coeff_tateA4, nsmul_eq_mul, Nat.cast_ofNat, mul_neg, sub_neg_eq_add, Finset.mul_sum, Finset.mul_sum]
      congr 1; refine Finset.sum_congr rfl fun d _ => ?_; ring
    have hc4coeff : ∀ n : ℕ, ((ModularCurve.tateBase L (q * ℓ)).c₄).coeff (n : ℤ) =
        if (q * ℓ) ∣ n then ((if n / (q * ℓ) = 0 then 1 else 0) + 240 * ∑ d ∈ (n / (q * ℓ)).divisors, ((d : ℕ) : L) ^ 3) else 0 := by
      intro n
      rw [ModularCurve.tateBase, WeierstrassCurve.map_c₄, ModularCurve.tateLaurent, WeierstrassCurve.map_c₄]
      by_cases hdvd : (q * ℓ) ∣ n
      · obtain ⟨m, rfl⟩ := hdvd
        rw [if_pos (dvd_mul_right _ _), show (((q * ℓ) * m : ℕ) : ℤ) = ((q * ℓ : ℕ) : ℤ) * (m : ℤ) by push_cast; ring,
          ModularCurve.qExpand_coeff_mul, ModularCurve.laurentOfInt_apply, HahnSeries.ofPowerSeries_apply_coeff,
          PowerSeries.coeff_map, hT, Nat.mul_div_cancel_left _ (Nat.pos_of_ne_zero hN0), eq_intCast]
        push_cast
        rfl
      · rw [if_neg hdvd, ModularCurve.qExpand_coeff_of_not_dvd]
        exact fun h => hdvd (by exact_mod_cast h)

    have hconst : cG * (((q * ℓ : ℕ) : ℂ) ^ ((4 : ℤ) - 1) *
        ((-2 * (Real.pi : ℂ) * Complex.I) ^ 4 / ((4 - 1).factorial * ((q * ℓ : ℕ) : ℂ) ^ 4))) = (6 : ℂ)⁻¹ := by
      rw [hcG, show ((4 : ℤ) - 1) = ((3 : ℕ) : ℤ) by norm_num, zpow_natCast]
      norm_num [Nat.factorial]
      field_simp
    have hconst' : ∀ S : ℂ, cG * (((q * ℓ : ℕ) : ℂ) ^ ((4 : ℤ) - 1) *
        ((-2 * (Real.pi : ℂ) * Complex.I) ^ 4 / ((4 - 1).factorial * ((q * ℓ : ℕ) : ℂ) ^ 4) * S)) = 6⁻¹ * S := by
      intro S; rw [← hconst]; ring
    have hc40 : ((ModularCurve.tateBase L (q * ℓ)).c₄).coeff 0 = 1 := by
      have := hc4coeff 0
      rw [Nat.cast_zero] at this
      rw [this, if_pos (dvd_zero _), Nat.zero_div, if_pos rfl, Nat.divisors_zero, Finset.sum_empty, mul_zero, add_zero]

    ext j
    rw [ModularCurve.coeffMap_coeff]
    rcases lt_or_ge j 0 with hj | hj
    ·
      rw [ModularCurve.ofPowerSeries_coeff_of_neg _ hj]
      obtain ⟨f, hf⟩ : ∃ f : PowerSeries L, (ModularCurve.cuspPoint L (q * ℓ) ξu v).1 = HahnSeries.ofPowerSeries ℤ L f := by
        by_cases hv1 : v 1 = 0
        · rw [ModularCurve.cuspPoint_of_eq_zero ξu hv1, ModularCurve.tateToricPoint]; exact ⟨_, rfl⟩
        · rw [ModularCurve.cuspPoint_of_ne_zero ξu hv1, ModularCurve.nonToricPoint_fst]; exact ⟨_, rfl⟩
      rw [hf, ← HahnSeries.ofPowerSeries_C, ← map_add, ← map_pow, ModularCurve.ofPowerSeries_coeff_of_neg _ hj, map_zero]
    · obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le hj
      rw [HahnSeries.ofPowerSeries_apply_coeff, hLHS]
      rcases Nat.eq_zero_or_pos n with rfl | hn
      ·
        rw [EisensteinSeries.qExpansion_coeff_zero_of_apply_eq_tsum_eisSummand (q * ℓ) 4 (by norm_num) (X4Asm.swap v)
            (X4Asm.G (X4Asm.swap v)) ((X4Asm.G_spec (N := q * ℓ)).1 (X4Asm.swap v)),
          Nat.cast_zero, ModularCurve.coeff_zero_cuspPoint_fst_add_inv_twelve_sq L (q * ℓ) ξu hξu v hv, hc40]
        simp only [X4Asm.swap, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.head_cons]
        by_cases hv1 : v 1 = 0
        ·
          rw [if_pos hv1, if_pos hv1]
          have hv0 : v 0 ≠ 0 := by
            intro h0; apply hv; funext i; fin_cases i <;> simp [h0, hv1]
          have ht1 : 0 < (v 0).val := by rwa [Nat.pos_iff_ne_zero, Ne, ZMod.val_eq_zero]
          have ht2 : (v 0).val < q * ℓ := ZMod.val_lt (v 0)
          set uL : L := ((ξu ^ (v 0).val : Lˣ) : L) with huL
          have hU : ι uL = Complex.exp (2 * Real.pi * Complex.I / (q * ℓ : ℕ)) ^ (v 0).val := hιξ _
          have hu1 : ι uL ≠ 1 := by
            intro h
            have h' : uL = 1 := ι.injective (by rw [h, map_one])
            rw [huL, Units.val_pow_eq_pow_val] at h'
            have := (hξu.pow_eq_one_iff_dvd (v 0).val).mp h'
            exact absurd (Nat.le_of_dvd ht1 this) (not_le.mpr ht2)
          have h1u : (1 - ι uL) ≠ 0 := sub_ne_zero.mpr (Ne.symm hu1)

          have hx : ∀ n : ℤ, (((v 0).val : ℝ) / (q * ℓ : ℕ) : ℝ) ≠ n := by
            intro n h
            have h0 : (0 : ℝ) < ((v 0).val : ℝ) / (q * ℓ : ℕ) := by positivity
            have h1 : ((v 0).val : ℝ) / (q * ℓ : ℕ) < 1 := by
              rw [div_lt_one (by exact_mod_cast Nat.pos_of_ne_zero hN0)]; exact_mod_cast ht2
            rw [h] at h0 h1
            have : (0 : ℤ) < n := by exact_mod_cast h0
            have : n < 1 := by exact_mod_cast h1
            omega
          have hH := Complex.tsum_one_div_add_int_pow_four (((v 0).val : ℝ) / (q * ℓ : ℕ)) hx
          have hsum : (∑' n : ℤ, 1 / ((((v 0).val : ℕ) : ℂ) + ((q * ℓ : ℕ) : ℂ) * (n : ℂ)) ^ 4) =
              (((q * ℓ : ℕ) : ℂ) ^ 4)⁻¹ * ∑' n : ℤ, 1 / (((((v 0).val : ℝ) / (q * ℓ : ℕ) : ℝ) : ℂ) + n) ^ 4 := by
            rw [← tsum_mul_left]
            congr 1; funext n
            push_cast
            field_simp
          have hexp : Complex.exp (2 * Real.pi * Complex.I * ((((v 0).val : ℝ) / (q * ℓ : ℕ) : ℝ) : ℂ)) = ι uL := by
            rw [hU, ← Complex.exp_nat_mul]; congr 1; push_cast; field_simp
          rw [hsum, hH, hexp, map_pow, map_add, map_mul, map_pow, map_inv₀, map_sub, map_one, map_inv₀, map_ofNat, hcG, hc4]
          push_cast
          field_simp
          ring
        · rw [if_neg hv1, if_neg hv1, map_pow, map_inv₀, map_ofNat, map_one, hc4]
          ring
      ·
        rw [EisensteinSeries.qExpansion_coeff_of_apply_eq_tsum_eisSummand (q * ℓ) 4 (by norm_num) (X4Asm.swap v)
            (X4Asm.G (X4Asm.swap v)) ((X4Asm.G_spec (N := q * ℓ)).1 (X4Asm.swap v)) n hn,
          ModularCurve.coeff_cuspPoint_fst_add_inv_twelve_sq L (q * ℓ) ξu hξu v hv n hn, hc4coeff]

        rw [hconst']
        simp only [X4Asm.swap, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.head_cons, map_add, map_mul, map_sum,
          map_pow, map_natCast, apply_ite ι, map_zero, map_inv₀, map_ofNat, map_div₀, hιξ, hιξi]
        have he1 : ∀ t : ℕ, Complex.exp (2 * Real.pi * Complex.I * (t : ℂ) / (q * ℓ : ℕ)) =
            Complex.exp (2 * Real.pi * Complex.I / (q * ℓ : ℕ)) ^ t := by
          intro t; rw [← Complex.exp_nat_mul]; congr 1; ring
        have he2 : ∀ t : ℕ, Complex.exp (-(2 * Real.pi * Complex.I * (t : ℂ) / (q * ℓ : ℕ))) =
            (Complex.exp (2 * Real.pi * Complex.I / (q * ℓ : ℕ)))⁻¹ ^ t := by
          intro t; rw [← Complex.exp_neg, ← Complex.exp_nat_mul]; congr 1; ring
        simp only [he1, he2, mul_comm ((v 0).val : ℕ) _]
        have hterm : ∀ md ∈ n.divisorsAntidiagonal, ∀ (A A' B B' : ℂ), A = A' → B = B' →
            (md.2 : ℂ) ^ (4 - 1) * (A + (-1) ^ 4 * B) = (md.2 : ℂ) ^ 3 * (A' + B') := by
          intro md _ A A' B B' hA hB; subst hA hB; norm_num
        have hsums : ∀ (f g : ℕ × ℕ → ℂ), (∀ md ∈ n.divisorsAntidiagonal, f md = g md) →
            ∑ md ∈ n.divisorsAntidiagonal, f md = ∑ md ∈ n.divisorsAntidiagonal, g md := fun f g h => Finset.sum_congr rfl h
        by_cases hdv : (q * ℓ) ∣ n
        · have hnd : n / (q * ℓ) ≠ 0 := (Nat.div_pos (Nat.le_of_dvd hn hdv) (Nat.pos_of_ne_zero hN0)).ne'
          rw [if_pos hdv, if_pos hdv, if_neg hnd, hc4]
          push_cast
          rw [zero_add, ← mul_assoc, show ((144 : ℂ))⁻¹ * 240 = 240 / 144 by norm_num]
          congr 1
          congr 1
          refine hsums _ _ fun md hmd => hterm md hmd _ _ _ _ ?_ ?_
          · by_cases h1 : ((md.1 : ℕ) : ZMod (q * ℓ)) = v 1 <;> simp [h1, mul_comm]
          · by_cases h2 : ((md.1 : ℕ) : ZMod (q * ℓ)) = -v 1 <;> simp [h2, mul_comm]
        · rw [if_neg hdv, if_neg hdv, mul_zero, add_zero, add_zero]
          congr 1
          refine hsums _ _ fun md hmd => hterm md hmd _ _ _ _ ?_ ?_
          · by_cases h1 : ((md.1 : ℕ) : ZMod (q * ℓ)) = v 1 <;> simp [h1, mul_comm]
          · by_cases h2 : ((md.1 : ℕ) : ZMod (q * ℓ)) = -v 1 <;> simp [h2, mul_comm]

  ·
    have hσ : ∀ z : ℂ, UpperHalfPlane.σ (ModularCurve.FullLevel.conjElemN (q * ℓ) ρ) z = z := W1xLA.σ_conjElemN_apply ρ
    rw [ModularForm.coe_add, ModularForm.coe_add, SlashAction.add_slash]
    show (cG • ⇑(X4Asm.S hcop (X4Asm.swap v))) ∣[(4 : ℤ)] conjElemN (q * ℓ) ρ + (c4 • ⇑C4) ∣[(4 : ℤ)] conjElemN (q * ℓ) ρ =
      cG • ⇑(X4Asm.S hcop (X4Asm.swap _)) + c4 • ⇑C4
    rw [ModularForm.smul_slash, ModularForm.smul_slash, hσ, hσ, hC4inv ρ hρ]
    congr 2

    rw [X4Asm.S, R4GC.coe_stretchGamma, ← SlashAction.slash_mul, R4GC.Dr_mul_conjElem, SlashAction.slash_mul,
      (X4Asm.G_spec (N := q * ℓ)).2, X4Asm.S, R4GC.coe_stretchGamma]
    congr 2
    congr 1
    funext i
    fin_cases i <;>
      simp [X4Asm.swap, Matrix.vecMul, Matrix.map_apply, Matrix.vecHead, Matrix.vecTail] <;> ring
