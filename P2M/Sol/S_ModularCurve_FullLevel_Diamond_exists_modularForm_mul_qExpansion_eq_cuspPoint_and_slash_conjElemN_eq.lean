import Mathlib
import Definitions.Def_ModularCurve_WeierstrassGamma0Pow
import Definitions.Def_ModularCurve_XH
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
import Definitions.Def_ModularCurve_TateSlots
import Definitions.Def_ModularCurve_KatzLevelPCusps
import Theorems.Thm_ModularCurve_FullLevel_exists_modularForm_gammaH_levelH_weight_three_qExpansion_eq_cuspPoint
import Theorems.Thm_ModularCurve_FullLevel_exists_modularForm_gammaH_levelH_weight_four_qExpansion_eq_cuspPoint_sq_and_cFour
import Theorems.Thm_ModularCurve_FullLevel_exists_modularForm_gammaH_levelH_weight_six_qExpansion_eq_cSix_tateBase
import Theorems.Thm_ModularCurve_equation_tateBase_tateToricPoint
import Theorems.Thm_ModularCurve_equation_tateBase_nonToricPoint
import Theorems.Thm_ModularCurve_equation_tateBase_iff
import P2M.Util
namespace P2MW.S_ModularCurve_FullLevel_Diamond_exists_modularForm_mul_qExpansion_eq_cuspPoint_and_slash_conjElemN_eq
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

theorem Dr_mul_conjElem (γ : SL(2, ℤ)) : Dr m * conjElemN m γ = (γ : GL (Fin 2) ℝ) * Dr m := by
  refine Matrix.GeneralLinearGroup.ext fun i j => ?_
  simp only [Matrix.GeneralLinearGroup.coe_mul, Dr_coe, conjElemN_coe]
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_two, mul_div_assoc', mul_div_cancel_left₀ _ (mne m), mul_comm]

theorem conjElemN_eq (γ : SL(2, ℤ)) : conjElemN m γ = (Dr m)⁻¹ * (γ : GL (Fin 2) ℝ) * Dr m := by
  rw [mul_assoc, ← Dr_mul_conjElem, inv_mul_cancel_left]

theorem det_coeSL (γ : SL(2, ℤ)) : ((γ : GL (Fin 2) ℝ)).det = 1 := by
  ext
  simp

theorem det_conjElemN (γ : SL(2, ℤ)) : (conjElemN m γ).det = 1 := by
  rw [conjElemN_eq, map_mul, map_mul, map_inv, det_coeSL, mul_one, inv_mul_cancel]

private theorem _root_.W1xLA.det_conjElemN_val (γ : SL(2, ℤ)) : ((conjElemN m γ).det : ℝ) = 1 := by
  rw [det_conjElemN]; rfl

p2m_export "W1xLA" "det_conjElemN_val"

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
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_Diamond_exists_modularForm_mul_qExpansion_eq_cuspPoint_and_slash_conjElemN_eq.W1xLA"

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
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_Diamond_exists_modularForm_mul_qExpansion_eq_cuspPoint_and_slash_conjElemN_eq.W1xLA"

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
private theorem _root_.W1xLA.σ_conjElemN_apply (γ : SL(2, ℤ)) (z : ℂ) : UpperHalfPlane.σ (conjElemN m γ) z = z := by
  rw [UpperHalfPlane.σ, if_pos (by rw [det_conjElemN_val]; exact one_pos)]
  rfl

p2m_export "W1xLA" "σ_conjElemN_apply"
@[scoped simp]
theorem coe_sl {k : ℤ} (γ : SL(2, ℤ)) (hγ : γ ∈ Gamma0 M') (f : ModularForm (Γ m M') k) :
    ⇑(sl hmM' γ hγ f) = ⇑f ∣[k] conjElemN m γ := rfl

theorem sl_mul_apply {k₁ k₂ : ℤ} (γ : SL(2, ℤ)) (hγ : γ ∈ Gamma0 M')
    (f : ModularForm (Γ m M') k₁) (g : ModularForm (Γ m M') k₂) :
    ⇑(sl hmM' γ hγ (f.mul g)) = ⇑(sl hmM' γ hγ f) * ⇑(sl hmM' γ hγ g) := by
  simp only [coe_sl, ModularForm.coe_mul, ModularForm.mul_slash, det_conjElemN_val, abs_one, one_smul]

end Slash
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_Diamond_exists_modularForm_mul_qExpansion_eq_cuspPoint_and_slash_conjElemN_eq.W1xLA"

section QExp

private def _root_.W1xLA.qC (F : ℍ → ℂ) : LaurentSeries ℂ := ofPowerSeries ℤ ℂ (qExpansion 1 F)

p2m_export "W1xLA" "qC"
private theorem _root_.W1xLA.qC_mul {k₁ k₂ : ℤ} (f : ModularForm (Γ m M') k₁) (g : ModularForm (Γ m M') k₂) :
    qC (⇑f * ⇑g) = qC f * qC g := by
  rw [qC, qC, qC, ← map_mul, ← ModularForm.coe_mul,
    ModularForm.qExpansion_mul one_pos one_mem_strictPeriods]

p2m_export "W1xLA" "qC_mul"
theorem qC_eq_zero_iff {k : ℤ} (f : ModularForm (Γ m M') k) : qC f = 0 ↔ f = 0 := by
  rw [qC, ← ModularForm.qExpansion_eq_zero_iff one_pos one_mem_strictPeriods f]
  exact map_eq_zero_iff _ HahnSeries.ofPowerSeries_injective

theorem qC_zero : qC (0 : ℍ → ℂ) = 0 := by rw [qC, qExpansion_zero, map_zero]

variable (hmM' : Nat.Coprime m M')
include hmM'

end QExp
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_Diamond_exists_modularForm_mul_qExpansion_eq_cuspPoint_and_slash_conjElemN_eq.W1xLA"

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
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_Diamond_exists_modularForm_mul_qExpansion_eq_cuspPoint_and_slash_conjElemN_eq.W1xLA"

end W1xLA
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_Diamond_exists_modularForm_mul_qExpansion_eq_cuspPoint_and_slash_conjElemN_eq.W1xLA"

namespace W1xLA

open UpperHalfPlane IntermediateField HahnSeries
open scoped ModularForm

variable {m : ℕ} [NeZero m] {M' : ℕ} [NeZero M'] {L : Type} [Field L] [CharZero L]

section Emb

abbrev KL (L : Type) [Field L] [CharZero L] (m M' : ℕ) : IntermediateField L (LaurentSeries L) :=
  laurentBaseChange L (xHFunctionField (m ^ 2 * M') (levelH m M'))

abbrev ιC : LaurentSeries ℚ →+* LaurentSeries ℂ := coeffMap (algebraMap ℚ ℂ)

variable (ι₀ : L →+* ℂ)

private abbrev _root_.W1xLA.ιB : LaurentSeries L →+* LaurentSeries ℂ := coeffMap ι₀

p2m_export "W1xLA" "ιB"
omit [NeZero m] in
private theorem _root_.W1xLA.ιB_injective : Function.Injective (ιB ι₀) := fun x y h =>
  HahnSeries.ext (funext fun n => ι₀.injective (by
    have := congrArg (fun z : LaurentSeries ℂ => z.coeff n) h
    simpa using this))

p2m_export "W1xLA" "ιB_injective"
end Emb
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_Diamond_exists_modularForm_mul_qExpansion_eq_cuspPoint_and_slash_conjElemN_eq.W1xLA"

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
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_Diamond_exists_modularForm_mul_qExpansion_eq_cuspPoint_and_slash_conjElemN_eq.W1xLA"

end W1xLA
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_Diamond_exists_modularForm_mul_qExpansion_eq_cuspPoint_and_slash_conjElemN_eq.W1xLA"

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
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_Diamond_exists_modularForm_mul_qExpansion_eq_cuspPoint_and_slash_conjElemN_eq.W1xLA"

section Auto

variable (hmM' : Nat.Coprime m M') (ξ : L) (ι₀ : L →+* ℂ) (hι₀ : ι₀ ξ = eq m)
  (γ : SL(2, ℤ)) (hγ : γ ∈ Gamma0 M')

end Auto
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_Diamond_exists_modularForm_mul_qExpansion_eq_cuspPoint_and_slash_conjElemN_eq.W1xLA"

section Emb0

variable (L : Type) [Field L] [CharZero L]

end Emb0
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_Diamond_exists_modularForm_mul_qExpansion_eq_cuspPoint_and_slash_conjElemN_eq.W1xLA"

end W1xLA
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_Diamond_exists_modularForm_mul_qExpansion_eq_cuspPoint_and_slash_conjElemN_eq.W1xLA"

end
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_Diamond_exists_modularForm_mul_qExpansion_eq_cuspPoint_and_slash_conjElemN_eq.W1xLA"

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

theorem σ_conjElemN_apply (γ : SL(2, ℤ)) (z : ℂ) : UpperHalfPlane.σ (conjElemN m γ) z = z := by
  rw [UpperHalfPlane.σ, if_pos (by rw [det_conjElemN_val]; exact one_pos)]
  rfl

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

theorem one_mem_strictPeriods : (1 : ℝ) ∈ (Γ m M').strictPeriods := by
  rw [Subgroup.strictPeriods_eq_zmultiples_one_of_T_mem (translation_mem_GammaH _ _)]
  exact AddSubgroup.mem_zmultiples _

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
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_Diamond_exists_modularForm_mul_qExpansion_eq_cuspPoint_and_slash_conjElemN_eq.W1xLA"

section Frame

variable {n m : ℕ} [NeZero n] [NeZero m] {M' : ℕ}

variable (n m M') in

abbrev Hgp : Subgroup (GL (Fin 2) ℝ) := (Δ n M').map (shp m)

scoped instance : (Hgp n m M').HasDetOne :=
  ⟨by rintro _ ⟨δ, _, rfl⟩; exact det_conjElemN m δ⟩

variable (hmM' : Nat.Coprime m M') (hnm : n ∣ m)
include hmM' hnm

end Frame
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_Diamond_exists_modularForm_mul_qExpansion_eq_cuspPoint_and_slash_conjElemN_eq.W1xLA"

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
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_Diamond_exists_modularForm_mul_qExpansion_eq_cuspPoint_and_slash_conjElemN_eq.W1xLA"

def qC (F : ℍ → ℂ) : LaurentSeries ℂ := ofPowerSeries ℤ ℂ (qExpansion 1 F)

theorem qC_mul {k₁ k₂ : ℤ} (f : ModularForm (Γ m M') k₁) (g : ModularForm (Γ m M') k₂) :
    qC (⇑f * ⇑g) = qC f * qC g := by
  rw [qC, qC, qC, ← map_mul, ModularForm.qExpansion_mul_coe one_pos one_mem_strictPeriods f g]

theorem qC_add {k : ℤ} (f g : ModularForm (Γ m M') k) : qC (⇑f + ⇑g) = qC f + qC g := by
  rw [qC, qC, qC, ← map_add, ModularForm.qExpansion_add one_pos one_mem_strictPeriods f g]

theorem qC_smul {k : ℤ} (c : ℂ) (f : ModularForm (Γ m M') k) : qC (c • ⇑f) = HahnSeries.C c * qC f := by
  rw [qC, qC, ModularForm.qExpansion_smul one_pos one_mem_strictPeriods c f,
    ← HahnSeries.ofPowerSeries_C, ← map_mul, PowerSeries.smul_eq_C_mul]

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

theorem ιB_injective : Function.Injective (ιB ι₀) := fun x y h =>
  HahnSeries.ext (funext fun n => ι₀.injective (by
    have := congrArg (fun z : LaurentSeries ℂ => z.coeff n) h
    simpa using this))

abbrev em (m : ℕ) : ℂ := Complex.exp (2 * Real.pi * Complex.I / m)

def Efield : Subfield (LaurentSeries ℂ) := (ιB ι₀).fieldRange

def InE (F : ℍ → ℂ) : Prop := qC F ∈ Efield ι₀

end Analytic
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_Diamond_exists_modularForm_mul_qExpansion_eq_cuspPoint_and_slash_conjElemN_eq.W1xLA"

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
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_Diamond_exists_modularForm_mul_qExpansion_eq_cuspPoint_and_slash_conjElemN_eq.W1xLA"

section Norm

variable {n m : ℕ} [NeZero n] [NeZero m] {M' : ℕ} [NeZero M'] (hmM' : Nat.Coprime m M') (hnm : n ∣ m)
variable {L : Type} [Field L] [CharZero L] {ξ : L} (ι₀ : L →+* ℂ)

include hmM' hnm

end Norm
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_Diamond_exists_modularForm_mul_qExpansion_eq_cuspPoint_and_slash_conjElemN_eq.W1xLA"

section Unstretch

variable {q ℓ : ℕ} [NeZero q] [NeZero ℓ] {M' : ℕ} [NeZero M']
variable {L : Type} [Field L] [CharZero L] (ι₀ : L →+* ℂ)

scoped instance : NeZero (q * ℓ) := ⟨mul_ne_zero (NeZero.ne q) (NeZero.ne ℓ)⟩

end Unstretch
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_Diamond_exists_modularForm_mul_qExpansion_eq_cuspPoint_and_slash_conjElemN_eq.W1xLA"

end R4GC
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_Diamond_exists_modularForm_mul_qExpansion_eq_cuspPoint_and_slash_conjElemN_eq.W1xLA P2MW.S_ModularCurve_FullLevel_Diamond_exists_modularForm_mul_qExpansion_eq_cuspPoint_and_slash_conjElemN_eq.R4GC"

end
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_Diamond_exists_modularForm_mul_qExpansion_eq_cuspPoint_and_slash_conjElemN_eq.W1xLA P2MW.S_ModularCurve_FullLevel_Diamond_exists_modularForm_mul_qExpansion_eq_cuspPoint_and_slash_conjElemN_eq.R4GC"

namespace W1xLA

open UpperHalfPlane IntermediateField HahnSeries ModularCurve ModularCurve.FullLevel CongruenceSubgroup
open scoped MatrixGroups ModularForm

section FAG

variable {m : ℕ} [NeZero m] {M' : ℕ} [NeZero M'] (hmM' : Nat.Coprime m M')
variable {L : Type} [Field L] [CharZero L] (ξ : L) (ι₀ : L →+* ℂ) (hι₀ : ι₀ ξ = eq m)

end FAG
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_Diamond_exists_modularForm_mul_qExpansion_eq_cuspPoint_and_slash_conjElemN_eq.W1xLA P2MW.S_ModularCurve_FullLevel_Diamond_exists_modularForm_mul_qExpansion_eq_cuspPoint_and_slash_conjElemN_eq.R4GC"

end W1xLA
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_Diamond_exists_modularForm_mul_qExpansion_eq_cuspPoint_and_slash_conjElemN_eq.W1xLA P2MW.S_ModularCurve_FullLevel_Diamond_exists_modularForm_mul_qExpansion_eq_cuspPoint_and_slash_conjElemN_eq.R4GC"

namespace W1xLA

open UpperHalfPlane IntermediateField HahnSeries ModularCurve ModularCurve.FullLevel CongruenceSubgroup
open scoped MatrixGroups ModularForm

section FAGK

variable {m : ℕ} [NeZero m] {M' : ℕ} [NeZero M'] (hmM' : Nat.Coprime m M')
variable {L : Type} [Field L] [CharZero L] (ξ : L) (ι₀ : L →+* ℂ) (hι₀ : ι₀ ξ = eq m)

end FAGK
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_Diamond_exists_modularForm_mul_qExpansion_eq_cuspPoint_and_slash_conjElemN_eq.W1xLA P2MW.S_ModularCurve_FullLevel_Diamond_exists_modularForm_mul_qExpansion_eq_cuspPoint_and_slash_conjElemN_eq.R4GC"

end W1xLA
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_Diamond_exists_modularForm_mul_qExpansion_eq_cuspPoint_and_slash_conjElemN_eq.W1xLA P2MW.S_ModularCurve_FullLevel_Diamond_exists_modularForm_mul_qExpansion_eq_cuspPoint_and_slash_conjElemN_eq.R4GC"

namespace R4GC
section TF
variable {m : ℕ} [NeZero m] {M' : ℕ} [NeZero M']
theorem qC_add' {k : ℤ} (f g : ModularForm (Γ m M') k) : qC (⇑(f + g)) = qC (⇑f) + qC (⇑g) := by
  rw [ModularForm.coe_add, qC_add]
theorem qC_smul' {k : ℤ} (c : ℂ) (f : ModularForm (Γ m M') k) : qC (⇑(c • f)) = HahnSeries.C c * qC (⇑f) := by
  rw [ModularForm.IsGLPos.coe_smul, qC_smul]
end TF
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_Diamond_exists_modularForm_mul_qExpansion_eq_cuspPoint_and_slash_conjElemN_eq.W1xLA P2MW.S_ModularCurve_FullLevel_Diamond_exists_modularForm_mul_qExpansion_eq_cuspPoint_and_slash_conjElemN_eq.R4GC"
end R4GC
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_Diamond_exists_modularForm_mul_qExpansion_eq_cuspPoint_and_slash_conjElemN_eq.W1xLA P2MW.S_ModularCurve_FullLevel_Diamond_exists_modularForm_mul_qExpansion_eq_cuspPoint_and_slash_conjElemN_eq.R4GC"

set_option maxHeartbeats 16000000 in
open R4GC in
theorem cuspForms_levelH
    (q : ℕ) [Fact q.Prime] (M' : ℕ) [NeZero M'] (hqM' : ¬ q ∣ M')
    (L : Type) [Field L] [CharZero L]
    (ξ : L) (hξ : IsPrimitiveRoot ξ q)
    (ι : L →+* ℂ) (hι : ι ξ = Complex.exp (2 * Real.pi * Complex.I / q)) :
    haveI : NeZero q := ⟨(Fact.out : q.Prime).ne_zero⟩
    letI ξu : Lˣ := (hξ.isUnit (Fact.out : q.Prime).ne_zero).unit
    ∃ (Aw : (Fin 2 → ZMod q) → ModularForm (CohCarrier.GammaH (q ^ 2 * M') (ModularCurve.FullLevel.levelH q M') :
            Subgroup (GL (Fin 2) ℝ)) 6)
      (Bw : (Fin 2 → ZMod q) → ModularForm (CohCarrier.GammaH (q ^ 2 * M') (ModularCurve.FullLevel.levelH q M') :
            Subgroup (GL (Fin 2) ℝ)) 4)
      (Rw : (Fin 2 → ZMod q) → ModularForm (CohCarrier.GammaH (q ^ 2 * M') (ModularCurve.FullLevel.levelH q M') :
            Subgroup (GL (Fin 2) ℝ)) 3)
      (C4 : ModularForm (CohCarrier.GammaH (q ^ 2 * M') (ModularCurve.FullLevel.levelH q M') :
            Subgroup (GL (Fin 2) ℝ)) 4)
      (C6 : ModularForm (CohCarrier.GammaH (q ^ 2 * M') (ModularCurve.FullLevel.levelH q M') :
            Subgroup (GL (Fin 2) ℝ)) 6),
      (∀ v : Fin 2 → ZMod q, v ≠ 0 →
        HahnSeries.ofPowerSeries ℤ ℂ (UpperHalfPlane.qExpansion 1 (⇑(Bw v))) ≠ 0 ∧
        (∃ b : LaurentSeries L, HahnSeries.ofPowerSeries ℤ ℂ (UpperHalfPlane.qExpansion 1 (⇑(Bw v))) = ModularCurve.coeffMap ι b) ∧
        ModularCurve.coeffMap ι ((ModularCurve.cuspPoint L q ξu v).1 + HahnSeries.C ((12 : L)⁻¹)) *
            HahnSeries.ofPowerSeries ℤ ℂ (UpperHalfPlane.qExpansion 1 (⇑(Bw v))) =
          HahnSeries.ofPowerSeries ℤ ℂ (UpperHalfPlane.qExpansion 1 (⇑(Aw v))) ∧
        HahnSeries.ofPowerSeries ℤ ℂ (UpperHalfPlane.qExpansion 1 (⇑(Rw v))) =
          ModularCurve.coeffMap ι (2 * (ModularCurve.cuspPoint L q ξu v).2 + (ModularCurve.cuspPoint L q ξu v).1)) ∧
      HahnSeries.ofPowerSeries ℤ ℂ (UpperHalfPlane.qExpansion 1 (⇑C4)) =
        ModularCurve.coeffMap ι (ModularCurve.tateBase L q).c₄ ∧
      HahnSeries.ofPowerSeries ℤ ℂ (UpperHalfPlane.qExpansion 1 (⇑C6)) =
        ModularCurve.coeffMap ι (ModularCurve.tateBase L q).c₆ ∧
      (∀ ρ : SL(2, ℤ), ρ ∈ CongruenceSubgroup.Gamma0 M' →
        (⇑C4 ∣[(4 : ℤ)] ModularCurve.FullLevel.conjElemN q ρ) = ⇑C4 ∧
        (⇑C6 ∣[(6 : ℤ)] ModularCurve.FullLevel.conjElemN q ρ) = ⇑C6 ∧
        ∀ v : Fin 2 → ZMod q,
          (⇑(Aw v) ∣[(6 : ℤ)] ModularCurve.FullLevel.conjElemN q ρ) = ⇑(Aw ![v 0 * ((ρ 1 1 : ℤ) : ZMod q) + v 1 * ((ρ 0 1 : ℤ) : ZMod q),
                  v 0 * ((ρ 1 0 : ℤ) : ZMod q) + v 1 * ((ρ 0 0 : ℤ) : ZMod q)]) ∧
          (⇑(Bw v) ∣[(4 : ℤ)] ModularCurve.FullLevel.conjElemN q ρ) = ⇑(Bw ![v 0 * ((ρ 1 1 : ℤ) : ZMod q) + v 1 * ((ρ 0 1 : ℤ) : ZMod q),
                  v 0 * ((ρ 1 0 : ℤ) : ZMod q) + v 1 * ((ρ 0 0 : ℤ) : ZMod q)]) ∧
          (⇑(Rw v) ∣[(3 : ℤ)] ModularCurve.FullLevel.conjElemN q ρ) = ⇑(Rw ![v 0 * ((ρ 1 1 : ℤ) : ZMod q) + v 1 * ((ρ 0 1 : ℤ) : ZMod q),
                  v 0 * ((ρ 1 0 : ℤ) : ZMod q) + v 1 * ((ρ 0 0 : ℤ) : ZMod q)])) := by
  haveI hN : NeZero q := ⟨(Fact.out : q.Prime).ne_zero⟩
  have hN1 : 1 < q := (Fact.out : q.Prime).one_lt
  haveI : Fact (1 < q) := ⟨hN1⟩
  obtain ⟨Rw, hRq, hRs⟩ := ModularCurve.FullLevel.exists_modularForm_gammaH_levelH_weight_three_qExpansion_eq_cuspPoint q M' hqM' L ξ hξ ι hι
  obtain ⟨Sw, C4, hSq, hC4q, hS4⟩ := ModularCurve.FullLevel.exists_modularForm_gammaH_levelH_weight_four_qExpansion_eq_cuspPoint_sq_and_cFour q M' hqM' L ξ hξ ι hι
  obtain ⟨C6, hC6q, hC6s⟩ := ModularCurve.FullLevel.exists_modularForm_gammaH_levelH_weight_six_qExpansion_eq_cSix_tateBase q M' hqM' L ι
  set ξu : Lˣ := (hξ.isUnit (Fact.out : q.Prime).ne_zero).unit with hξu

  have hw : (3 : ℤ) + 3 = 6 := by norm_num
  let Aw : (Fin 2 → ZMod q) → ModularForm (R4GC.Γ q M') 6 := fun v =>
    ModularForm.mcast hw ((Rw v).mul (Rw v)) + ((216 : ℂ)⁻¹) • C6
  let Bw : (Fin 2 → ZMod q) → ModularForm (R4GC.Γ q M') 4 := fun v =>
    (4 : ℂ) • Sw v + (-(12 : ℂ)⁻¹) • C4
  have hAq : ∀ v, R4GC.qC (⇑(Aw v)) = R4GC.qC (⇑(Rw v)) ^ 2 + HahnSeries.C ((216 : ℂ)⁻¹) * R4GC.qC (⇑C6) := by
    intro v
    dsimp only [Aw]
    rw [R4GC.qC_add', R4GC.qC_smul', ModularForm.coe_mcast, ModularForm.coe_mul, R4GC.qC_mul, sq]
  have hBq : ∀ v, R4GC.qC (⇑(Bw v)) = HahnSeries.C (4 : ℂ) * R4GC.qC (⇑(Sw v)) + HahnSeries.C (-(12 : ℂ)⁻¹) * R4GC.qC (⇑C4) := by
    intro v
    dsimp only [Bw]
    rw [R4GC.qC_add', R4GC.qC_smul', R4GC.qC_smul']
  refine ⟨Aw, Bw, Rw, C4, C6, ?_, hC4q, hC6q, ?_⟩
  · intro v hv0
    obtain ⟨hSv⟩ := (⟨(hSq v hv0)⟩ : PLift _)
    have hRv := hRq v hv0

    have hSv' : R4GC.qC (⇑(Sw v)) = R4GC.ιB ι (((ModularCurve.cuspPoint L q ξu v).1 + HahnSeries.C ((12 : L)⁻¹)) ^ 2) := hSv
    have hRv' : R4GC.qC (⇑(Rw v)) = R4GC.ιB ι (2 * (ModularCurve.cuspPoint L q ξu v).2 + (ModularCurve.cuspPoint L q ξu v).1) := hRv
    have hC4' : R4GC.qC (⇑C4) = R4GC.ιB ι (ModularCurve.tateBase L q).c₄ := hC4q
    have hC6' : R4GC.qC (⇑C6) = R4GC.ιB ι (ModularCurve.tateBase L q).c₆ := hC6q
    have hιC : ∀ a : L, R4GC.ιB ι (HahnSeries.C a) = HahnSeries.C (ι a) := fun a => by
      rw [HahnSeries.C_apply, R4GC.ιB, coeffMap_single, HahnSeries.C_apply]
    set x := (ModularCurve.cuspPoint L q ξu v).1 with hxdef
    set y := (ModularCurve.cuspPoint L q ξu v).2 with hydef

    have hBι : R4GC.qC (⇑(Bw v)) =
        R4GC.ιB ι (HahnSeries.C (4 : L) * (x + HahnSeries.C ((12 : L)⁻¹)) ^ 2 +
          HahnSeries.C (-(12 : L)⁻¹) * (ModularCurve.tateBase L q).c₄) := by
      rw [hBq v, hSv', hC4']
      simp only [map_add, map_mul, map_pow, map_neg, map_inv₀, map_ofNat]
    have hAι : R4GC.qC (⇑(Aw v)) =
        R4GC.ιB ι ((2 * y + x) ^ 2 + HahnSeries.C ((216 : L)⁻¹) * (ModularCurve.tateBase L q).c₆) := by
      rw [hAq v, hRv', hC6']
      simp only [map_add, map_mul, map_pow, map_neg, map_inv₀, map_ofNat, hιC]

    have ha1 : (ModularCurve.tateBase L q).a₁ = 1 := by simp [ModularCurve.tateBase, ModularCurve.tateLaurent]
    have ha2 : (ModularCurve.tateBase L q).a₂ = 0 := by simp [ModularCurve.tateBase, ModularCurve.tateLaurent]
    have ha3 : (ModularCurve.tateBase L q).a₃ = 0 := by simp [ModularCurve.tateBase, ModularCurve.tateLaurent]
    have ha4 : (ModularCurve.tateBase L q).a₄ = ModularCurve.qExpand L q (ModularCurve.laurentOfInt L ModularCurve.tateA4) := by
      simp [ModularCurve.tateBase]
    have ha6 : (ModularCurve.tateBase L q).a₆ = ModularCurve.qExpand L q (ModularCurve.laurentOfInt L ModularCurve.tateA6) := by
      simp [ModularCurve.tateBase]
    have hon : (ModularCurve.tateBase L q).toAffine.Equation x y := by
      by_cases hv1 : v 1 = 0
      · have hv0' : v 0 ≠ 0 := by
          intro h0; apply hv0; funext i; fin_cases i <;> simp [h0, hv1]
        rw [hxdef, hydef, ModularCurve.cuspPoint_of_eq_zero _ hv1]
        apply ModularCurve.equation_tateBase_tateToricPoint
        rw [isUnit_iff_ne_zero, sub_ne_zero, ne_comm, Units.val_pow_eq_pow_val, IsUnit.unit_spec]
        intro h1
        have hd := (hξ.pow_eq_one_iff_dvd _).mp h1
        have hlt : (v 0).val < q := ZMod.val_lt _
        have hpos : 0 < (v 0).val := by
          rw [Nat.pos_iff_ne_zero]; exact fun e => hv0' ((ZMod.val_eq_zero _).mp e)
        exact absurd (Nat.le_of_dvd hpos hd) (not_le.mpr hlt)
      · rw [hxdef, hydef, ModularCurve.cuspPoint_of_ne_zero _ hv1]
        apply ModularCurve.equation_tateBase_nonToricPoint
        · rw [Nat.pos_iff_ne_zero]; exact fun e => hv1 ((ZMod.val_eq_zero _).mp e)
        · exact ZMod.val_lt _
    have heq : y ^ 2 + x * y = x ^ 3 + (ModularCurve.tateBase L q).a₄ * x + (ModularCurve.tateBase L q).a₆ := by
      rw [ha4, ha6]; exact (ModularCurve.equation_tateBase_iff L q x y).mp hon

    have hc4def : (ModularCurve.tateBase L q).c₄ = 1 - 48 * (ModularCurve.tateBase L q).a₄ := by
      simp only [WeierstrassCurve.c₄, WeierstrassCurve.b₂, WeierstrassCurve.b₄, ha1, ha2, ha3]; ring
    have hc6def : (ModularCurve.tateBase L q).c₆ =
        -1 + 72 * (ModularCurve.tateBase L q).a₄ - 864 * (ModularCurve.tateBase L q).a₆ := by
      simp only [WeierstrassCurve.c₆, WeierstrassCurve.b₂, WeierstrassCurve.b₄, WeierstrassCurve.b₆, ha1, ha2, ha3]; ring
    have h4 : (HahnSeries.C (4 : L) : LaurentSeries L) = 4 := map_ofNat _ 4
    have hneg : (HahnSeries.C (-(12 : L)⁻¹) : LaurentSeries L) = -HahnSeries.C ((12 : L)⁻¹) := map_neg _ _
    have hu : 12 * (HahnSeries.C ((12 : L)⁻¹) : LaurentSeries L) = 1 := by
      rw [← map_ofNat (HahnSeries.C (Γ := ℤ) (R := L)) 12, ← map_mul, mul_inv_cancel₀ (by norm_num), map_one]
    have hw : (HahnSeries.C ((216 : L)⁻¹) : LaurentSeries L) = 8 * HahnSeries.C ((12 : L)⁻¹) ^ 3 := by
      rw [← map_ofNat (HahnSeries.C (Γ := ℤ) (R := L)) 8, ← map_pow, ← map_mul]; congr 1; norm_num
    have hid : (x + HahnSeries.C ((12 : L)⁻¹)) *
        (HahnSeries.C (4 : L) * (x + HahnSeries.C ((12 : L)⁻¹)) ^ 2 + HahnSeries.C (-(12 : L)⁻¹) * (ModularCurve.tateBase L q).c₄) =
        (2 * y + x) ^ 2 + HahnSeries.C ((216 : L)⁻¹) * (ModularCurve.tateBase L q).c₆ := by
      rw [h4, hneg, hc4def, hc6def]
      set u : LaurentSeries L := HahnSeries.C ((12 : L)⁻¹) with hudef
      set w : LaurentSeries L := HahnSeries.C ((216 : L)⁻¹) with hwdef
      set a₄ := (ModularCurve.tateBase L q).a₄
      set a₆ := (ModularCurve.tateBase L q).a₆
      linear_combination (-4) * heq +
        (x ^ 2 + x * u + 4 * a₄ * x + u ^ 2 - 48 * a₄ * u ^ 2 + 4 * a₆ * (144 * u ^ 2 + 12 * u + 1)) * hu +
        (1 - 72 * a₄ + 864 * a₆) * hw
    refine ⟨?_, ⟨_, hBι⟩, ?_, hRv⟩
    ·
      show R4GC.qC (⇑(Bw v)) ≠ 0
      rw [hBι]
      intro h0
      have hb0 := R4GC.ιB_injective ι (h0.trans (map_zero _).symm)

      have hC0 : ∀ a : L, (HahnSeries.C a : LaurentSeries L).coeff 0 = a := fun a => by
        rw [HahnSeries.C_apply, HahnSeries.coeff_single_same]
      have hCmul : ∀ (a : L) (z : LaurentSeries L), (HahnSeries.C a * z).coeff 0 = a * z.coeff 0 := fun a z => by
        rw [HahnSeries.C_mul_eq_smul, HahnSeries.coeff_smul, smul_eq_mul]
      have ha40 : (ModularCurve.tateBase L q).a₄.coeff 0 = 0 := by
        rw [ha4, show (0 : ℤ) = ((q : ℕ) : ℤ) * 0 by ring, ModularCurve.qExpand_coeff_mul,
          ModularCurve.laurentOfInt_apply, show (0 : ℤ) = ((0 : ℕ) : ℤ) from rfl,
          HahnSeries.ofPowerSeries_apply_coeff, PowerSeries.coeff_map, PowerSeries.coeff_zero_eq_constantCoeff_apply,
          ModularCurve.constantCoeff_tateA4, map_zero]
      have hc40 : (ModularCurve.tateBase L q).c₄.coeff 0 = 1 := by
        rw [hc4def, HahnSeries.coeff_sub', Pi.sub_apply, show (48 : LaurentSeries L) = HahnSeries.C (48 : L) from
          (map_ofNat _ 48).symm, hCmul, ha40, mul_zero, sub_zero, ← hC0 1, map_one]

      obtain ⟨px, hpx⟩ : ∃ px : PowerSeries L, x = HahnSeries.ofPowerSeries ℤ L px := by
        by_cases hv1 : v 1 = 0
        · exact ⟨_, by rw [hxdef, ModularCurve.cuspPoint_of_eq_zero _ hv1, ModularCurve.tateToricPoint_fst]⟩
        · exact ⟨_, by rw [hxdef, ModularCurve.cuspPoint_of_ne_zero _ hv1, ModularCurve.nonToricPoint_fst]⟩
      have hX2 : ((x + HahnSeries.C ((12 : L)⁻¹)) ^ 2).coeff 0 = (PowerSeries.constantCoeff px + (12 : L)⁻¹) ^ 2 := by
        rw [hpx, ← HahnSeries.ofPowerSeries_C, ← map_add, ← map_pow, show (0 : ℤ) = ((0 : ℕ) : ℤ) from rfl,
          HahnSeries.ofPowerSeries_apply_coeff, PowerSeries.coeff_zero_eq_constantCoeff_apply, map_pow, map_add,
          PowerSeries.constantCoeff_C]
      have hβ : (4 : L) * (PowerSeries.constantCoeff px + (12 : L)⁻¹) ^ 2 + (-(12 : L)⁻¹) * 1 = 0 := by
        have := congrArg (fun z : LaurentSeries L => z.coeff 0) hb0
        simp only [HahnSeries.coeff_add', Pi.add_apply] at this
        rw [hCmul, hCmul, hX2, hc40] at this
        exact this
      have hpx0 : (x.coeff 0 : L) = PowerSeries.constantCoeff px := by
        rw [hpx, show (0 : ℤ) = ((0 : ℕ) : ℤ) from rfl, HahnSeries.ofPowerSeries_apply_coeff,
          PowerSeries.coeff_zero_eq_constantCoeff_apply]
      by_cases hv1 : v 1 = 0
      ·
        have hv0' : v 0 ≠ 0 := by
          intro h0'; apply hv0; funext i; fin_cases i <;> simp [h0', hv1]
        set c : L := ((ξu ^ (v 0).val : Lˣ) : L) with hcdef
        have hcξ : c = ξ ^ (v 0).val := by rw [hcdef, Units.val_pow_eq_pow_val, IsUnit.unit_spec]
        have hc1 : c ≠ 1 := by
          rw [hcξ]; intro h1
          have hd := (hξ.pow_eq_one_iff_dvd _).mp h1
          have hlt : (v 0).val < q := ZMod.val_lt _
          have hpos : 0 < (v 0).val := by
            rw [Nat.pos_iff_ne_zero]; exact fun e => hv0' ((ZMod.val_eq_zero _).mp e)
          exact absurd (Nat.le_of_dvd hpos hd) (not_le.mpr hlt)
        have h1c : (1 - c) ≠ 0 := sub_ne_zero.mpr (Ne.symm hc1)
        have hx0 : x.coeff 0 = c * ((1 - c)⁻¹) ^ 2 := by
          rw [hxdef, ModularCurve.cuspPoint_of_eq_zero _ hv1, ModularCurve.tateToricPoint_fst,
            show (0 : ℤ) = ((0 : ℕ) : ℤ) from rfl, HahnSeries.ofPowerSeries_apply_coeff, PowerSeries.coeff_mk,
            if_pos rfl, Ring.inverse_eq_inv']
        rw [← hpx0, hx0] at hβ

        set ω : ℂ := ι c with hω
        have hωN : ω ^ q = 1 := by
          rw [hω, hcξ, ← map_pow, ← pow_mul, mul_comm, pow_mul, hξ.pow_eq_one, one_pow, map_one]
        have hω1 : ‖ω‖ = 1 := Complex.norm_eq_one_of_pow_eq_one hωN (NeZero.ne _)
        have hωne : 1 - ω ≠ 0 := by
          rw [hω, ← map_one ι, ← map_sub]; exact (map_ne_zero ι).mpr h1c
        have hβ' := congrArg ι hβ
        simp only [map_add, map_mul, map_pow, map_inv₀, map_sub, map_one, map_neg, map_ofNat, map_zero] at hβ'
        rw [← hω] at hβ'

        set t : ℂ := ω * ((1 - ω)⁻¹) ^ 2 with ht
        have hnt : (4 : ℝ)⁻¹ ≤ ‖t‖ := by
          rw [ht, norm_mul, norm_pow, norm_inv, hω1, one_mul]
          have hle : ‖1 - ω‖ ≤ 2 := by
            calc ‖1 - ω‖ ≤ ‖(1 : ℂ)‖ + ‖ω‖ := norm_sub_le _ _
              _ = 2 := by rw [norm_one, hω1]; norm_num
          have hpos : 0 < ‖1 - ω‖ := norm_pos_iff.mpr hωne
          have hge : (2 : ℝ)⁻¹ ≤ ‖1 - ω‖⁻¹ := by rw [inv_le_inv₀ (by norm_num) hpos]; exact hle
          nlinarith [hge]
        have hts : (6 : ℝ)⁻¹ ≤ ‖t + 12⁻¹‖ := by
          have htri : ‖t‖ ≤ ‖t + 12⁻¹‖ + ‖(12 : ℂ)⁻¹‖ := by
            calc ‖t‖ = ‖(t + 12⁻¹) - 12⁻¹‖ := by ring_nf
              _ ≤ ‖t + 12⁻¹‖ + ‖(12 : ℂ)⁻¹‖ := norm_sub_le _ _
          rw [norm_inv, RCLike.norm_ofNat] at htri
          linarith
        have hfin : (4 : ℂ) * (t + 12⁻¹) ^ 2 = 12⁻¹ := by linear_combination hβ'
        have hn := congrArg norm hfin
        rw [norm_mul, norm_pow, norm_inv, RCLike.norm_ofNat, RCLike.norm_ofNat] at hn
        nlinarith [hts, hn]
      ·
        have hj0 : 0 < (v 1).val := by
          rw [Nat.pos_iff_ne_zero]; exact fun e => hv1 ((ZMod.val_eq_zero _).mp e)
        have hjN : (v 1).val < q := ZMod.val_lt _
        have hx0 : x.coeff 0 = 0 := by
          rw [hxdef, ModularCurve.cuspPoint_of_ne_zero _ hv1, ModularCurve.nonToricPoint_fst,
            show (0 : ℤ) = ((0 : ℕ) : ℤ) from rfl, HahnSeries.ofPowerSeries_apply_coeff,
            PowerSeries.coeff_zero_eq_constantCoeff_apply, ModularCurve.slotSubst]
          have hX0' : MvPowerSeries.constantCoeff (PowerSeries.X : PowerSeries L) = 0 := PowerSeries.constantCoeff_X
          apply MvPowerSeries.constantCoeff_subst_eq_zero
          · apply MvPowerSeries.hasSubst_of_constantCoeff_zero
            intro s
            fin_cases s <;>
              simp [ModularCurve.slotFamily, map_mul, map_pow, hX0', hj0.ne', (Nat.sub_pos_of_lt hjN).ne']
          · intro s
            fin_cases s <;>
              simp [ModularCurve.slotFamily, map_mul, map_pow, hX0', hj0.ne', (Nat.sub_pos_of_lt hjN).ne']
          · rw [← MvPowerSeries.coeff_zero_eq_constantCoeff_apply, ModularCurve.tateUnivX_apply]
            simp
        rw [← hpx0, hx0, zero_add] at hβ
        norm_num at hβ
    · show R4GC.ιB ι (x + HahnSeries.C ((12 : L)⁻¹)) * R4GC.qC (⇑(Bw v)) = R4GC.qC (⇑(Aw v))
      rw [hBι, hAι, ← map_mul, hid]
  ·
    intro ρ hρ
    obtain ⟨h4C, h4S⟩ := hS4 ρ hρ
    refine ⟨h4C, hC6s ρ hρ, fun v => ⟨?_, ?_, hRs ρ hρ v⟩⟩
    ·
      dsimp only [Aw]
      simp only [ModularForm.coe_add, ModularForm.IsGLPos.coe_smul, ModularForm.coe_mcast, ModularForm.coe_mul]
      rw [SlashAction.add_slash, ModularForm.smul_slash, R4GC.σ_conjElemN_apply, hC6s ρ hρ]
      congr 1
      rw [show (6 : ℤ) = 3 + 3 by norm_num, ModularForm.mul_slash, R4GC.det_conjElemN_val, abs_one, one_smul,
        hRs ρ hρ v]
    ·
      dsimp only [Bw]
      simp only [ModularForm.coe_add, ModularForm.IsGLPos.coe_smul]
      rw [SlashAction.add_slash, ModularForm.smul_slash, ModularForm.smul_slash, R4GC.σ_conjElemN_apply,
        R4GC.σ_conjElemN_apply, h4S v, h4C]

theorem solution
    (q : ℕ) [Fact q.Prime] (M' : ℕ) [NeZero M'] (hqM' : ¬ q ∣ M')
    (ℓg : ℕ) (hℓg : ℓg.Prime) (hℓg12 : ℓg % 12 = 11) (hℓgM' : ℓg ∣ M')
    (L : Type) [Field L] [CharZero L]
    (ξ : L) (hξ : IsPrimitiveRoot ξ (q * ℓg))
    (ι : L →+* ℂ) (hι : ι ξ = Complex.exp (2 * Real.pi * Complex.I / (q * ℓg)))
    (H₁ : Subgroup (ZMod (q ^ 2 * M'))ˣ)
    (hH₁ : H₁ = ModularCurve.FullLevel.levelH q M' ⊓ (ZMod.unitsMap (Dvd.dvd.mul_left hℓgM' (q ^ 2))).ker) :
    haveI : NeZero q := ⟨(Fact.out : q.Prime).ne_zero⟩
    letI ξu : Lˣ := (hξ.isUnit (Nat.mul_ne_zero (Fact.out : q.Prime).ne_zero hℓg.ne_zero)).unit ^ ℓg
    ∃ (Aw : (Fin 2 → ZMod q) → ModularForm (CohCarrier.GammaH (q ^ 2 * M') H₁ :
            Subgroup (GL (Fin 2) ℝ)) 6)
      (Bw : (Fin 2 → ZMod q) → ModularForm (CohCarrier.GammaH (q ^ 2 * M') H₁ :
            Subgroup (GL (Fin 2) ℝ)) 4)
      (Rw : (Fin 2 → ZMod q) → ModularForm (CohCarrier.GammaH (q ^ 2 * M') H₁ :
            Subgroup (GL (Fin 2) ℝ)) 3)
      (C4 : ModularForm (CohCarrier.GammaH (q ^ 2 * M') H₁ :
            Subgroup (GL (Fin 2) ℝ)) 4)
      (C6 : ModularForm (CohCarrier.GammaH (q ^ 2 * M') H₁ :
            Subgroup (GL (Fin 2) ℝ)) 6),
      (∀ v : Fin 2 → ZMod q, v ≠ 0 →
        HahnSeries.ofPowerSeries ℤ ℂ (UpperHalfPlane.qExpansion 1 (⇑(Bw v))) ≠ 0 ∧
        (∃ b : LaurentSeries L, HahnSeries.ofPowerSeries ℤ ℂ (UpperHalfPlane.qExpansion 1 (⇑(Bw v))) = ModularCurve.coeffMap ι b) ∧
        ModularCurve.coeffMap ι ((ModularCurve.cuspPoint L q ξu v).1 + HahnSeries.C ((12 : L)⁻¹)) *
            HahnSeries.ofPowerSeries ℤ ℂ (UpperHalfPlane.qExpansion 1 (⇑(Bw v))) =
          HahnSeries.ofPowerSeries ℤ ℂ (UpperHalfPlane.qExpansion 1 (⇑(Aw v))) ∧
        HahnSeries.ofPowerSeries ℤ ℂ (UpperHalfPlane.qExpansion 1 (⇑(Rw v))) =
          ModularCurve.coeffMap ι (2 * (ModularCurve.cuspPoint L q ξu v).2 + (ModularCurve.cuspPoint L q ξu v).1)) ∧
      HahnSeries.ofPowerSeries ℤ ℂ (UpperHalfPlane.qExpansion 1 (⇑C4)) =
        ModularCurve.coeffMap ι (ModularCurve.tateBase L q).c₄ ∧
      HahnSeries.ofPowerSeries ℤ ℂ (UpperHalfPlane.qExpansion 1 (⇑C6)) =
        ModularCurve.coeffMap ι (ModularCurve.tateBase L q).c₆ ∧
      (∀ ρ : SL(2, ℤ), ρ ∈ CongruenceSubgroup.Gamma0 M' →
        (⇑C4 ∣[(4 : ℤ)] ModularCurve.FullLevel.conjElemN q ρ) = ⇑C4 ∧
        (⇑C6 ∣[(6 : ℤ)] ModularCurve.FullLevel.conjElemN q ρ) = ⇑C6 ∧
        ∀ v : Fin 2 → ZMod q,
          (⇑(Aw v) ∣[(6 : ℤ)] ModularCurve.FullLevel.conjElemN q ρ) = ⇑(Aw ![v 0 * ((ρ 1 1 : ℤ) : ZMod q) + v 1 * ((ρ 0 1 : ℤ) : ZMod q),
                  v 0 * ((ρ 1 0 : ℤ) : ZMod q) + v 1 * ((ρ 0 0 : ℤ) : ZMod q)]) ∧
          (⇑(Bw v) ∣[(4 : ℤ)] ModularCurve.FullLevel.conjElemN q ρ) = ⇑(Bw ![v 0 * ((ρ 1 1 : ℤ) : ZMod q) + v 1 * ((ρ 0 1 : ℤ) : ZMod q),
                  v 0 * ((ρ 1 0 : ℤ) : ZMod q) + v 1 * ((ρ 0 0 : ℤ) : ZMod q)]) ∧
          (⇑(Rw v) ∣[(3 : ℤ)] ModularCurve.FullLevel.conjElemN q ρ) = ⇑(Rw ![v 0 * ((ρ 1 1 : ℤ) : ZMod q) + v 1 * ((ρ 0 1 : ℤ) : ZMod q),
                  v 0 * ((ρ 1 0 : ℤ) : ZMod q) + v 1 * ((ρ 0 0 : ℤ) : ZMod q)])) := by
  haveI hq0 : NeZero q := ⟨(Fact.out : q.Prime).ne_zero⟩
  have hqℓ0 : q * ℓg ≠ 0 := Nat.mul_ne_zero (Fact.out : q.Prime).ne_zero hℓg.ne_zero

  have hξ' : IsPrimitiveRoot (ξ ^ ℓg) q := hξ.pow (Nat.pos_of_ne_zero hqℓ0) (mul_comm q ℓg)
  have hqC : (q : ℂ) ≠ 0 := by exact_mod_cast (Fact.out : q.Prime).ne_zero
  have hℓC : (ℓg : ℂ) ≠ 0 := by exact_mod_cast hℓg.ne_zero
  have hι' : ι (ξ ^ ℓg) = Complex.exp (2 * Real.pi * Complex.I / q) := by
    rw [map_pow, hι, ← Complex.exp_nat_mul]
    congr 1
    push_cast
    field_simp
  obtain ⟨Aw, Bw, Rw, C4, C6, hv, hC4, hC6, hsl⟩ := cuspForms_levelH q M' hqM' L (ξ ^ ℓg) hξ' ι hι'

  have hu : (hξ.isUnit hqℓ0).unit ^ ℓg = (hξ'.isUnit (Fact.out : q.Prime).ne_zero).unit := by
    ext; rw [Units.val_pow_eq_pow_val, IsUnit.unit_spec, IsUnit.unit_spec]

  have hle : ((CohCarrier.GammaH (q ^ 2 * M') H₁ : Subgroup SL(2, ℤ)) : Subgroup (GL (Fin 2) ℝ)) ≤
      ((CohCarrier.GammaH (q ^ 2 * M') (ModularCurve.FullLevel.levelH q M') : Subgroup SL(2, ℤ)) : Subgroup (GL (Fin 2) ℝ)) := by
    apply Subgroup.map_mono
    rw [hH₁]
    exact ModularCurve.GammaH_mono inf_le_left
  rw [hu]
  exact ⟨fun v => ModularCurve.restrictForm hle (Aw v), fun v => ModularCurve.restrictForm hle (Bw v),
    fun v => ModularCurve.restrictForm hle (Rw v), ModularCurve.restrictForm hle C4, ModularCurve.restrictForm hle C6,
    hv, hC4, hC6, hsl⟩
