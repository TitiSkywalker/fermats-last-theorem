import Mathlib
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
import Theorems.Thm_ModularCurve_FullLevel_AuxLevel_exists_modularForm_mul_qExpansion_eq_cuspPoint_and_slash_conjElemN_eq
import P2M.Util
namespace P2MW.S_ModularCurve_FullLevel_exists_variableChange_weightOne_tateBase_mem_laurentBaseChange_and_cuspData_mem
attribute [-simp] TateCurve.curve_a₂ TateCurve.b_one TateCurve.curve_a₁ TateCurve.term_zero TateCurve.curve_a₆ TateCurve.curve_a₄ TateCurve.curve_a₃ TateCurve.yfun_zero TateCurve.xfun_zero TateCurve.yTerm_zero TateCurve.xTerm_zero TateCurve.xCoeffFull_succ TateCurve.a₆Coeff_zero TateCurve.a₄Coeff_succ TateCurve.a₄Coeff_zero TateCurve.cauchyMul_zero TateCurve.a₆Coeff_succ TateCurve.yCoeffFull_succ TateCurve.xCoeffFull_zero TateCurve.yCoeffFull_zero TateCurve.cauchyMulInt_zero TateCurve.cauchyMulInt3_zero TateCurve.tent_one TateCurve.Gz_zero TateCurve.cauchyMulInt_one TateCurve.tent_zero TateCurve.Fz_zero FLT.DivisorConvolution.sigma_zero_right FLT.DivisorConvolution.sigma_one_right FLT.DivisorConvolution.sigmaConv_one FLT.DivisorConvolution.sigmaConv_zero

open scoped MatrixGroups
open Matrix ModularCurve ModularCurve.FullLevel CongruenceSubgroup
open scoped Pointwise

set_option autoImplicit false
set_option linter.unusedSectionVars false

noncomputable section

namespace W1xLA
variable (m : ℕ) [NeZero m]

theorem mpos : 0 < m := Nat.pos_of_ne_zero (NeZero.ne m)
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
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_exists_variableChange_weightOne_tateBase_mem_laurentBaseChange_and_cuspData_mem.W1xLA"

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
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_exists_variableChange_weightOne_tateBase_mem_laurentBaseChange_and_cuspData_mem.W1xLA"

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

@[scoped simp]
theorem coe_sl {k : ℤ} (γ : SL(2, ℤ)) (hγ : γ ∈ Gamma0 M') (f : ModularForm (Γ m M') k) :
    ⇑(sl hmM' γ hγ f) = ⇑f ∣[k] conjElemN m γ := rfl

theorem sl_mul_apply {k₁ k₂ : ℤ} (γ : SL(2, ℤ)) (hγ : γ ∈ Gamma0 M')
    (f : ModularForm (Γ m M') k₁) (g : ModularForm (Γ m M') k₂) :
    ⇑(sl hmM' γ hγ (f.mul g)) = ⇑(sl hmM' γ hγ f) * ⇑(sl hmM' γ hγ g) := by
  simp only [coe_sl, ModularForm.coe_mul, ModularForm.mul_slash, det_conjElemN_val, abs_one, one_smul]

end Slash
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_exists_variableChange_weightOne_tateBase_mem_laurentBaseChange_and_cuspData_mem.W1xLA"

section QExp

private def _root_.W1xLA.qC (F : ℍ → ℂ) : LaurentSeries ℂ := ofPowerSeries ℤ ℂ (qExpansion 1 F)

p2m_export "W1xLA" "qC"
private theorem _root_.W1xLA.qC_mul {k₁ k₂ : ℤ} (f : ModularForm (Γ m M') k₁) (g : ModularForm (Γ m M') k₂) :
    qC (⇑f * ⇑g) = qC f * qC g := by
  rw [qC, qC, qC, ← map_mul, ← ModularForm.coe_mul,
    ModularForm.qExpansion_mul one_pos one_mem_strictPeriods]

p2m_export "W1xLA" "qC_mul"
private theorem _root_.W1xLA.qC_smul {k : ℤ} (c : ℂ) (f : ModularForm (Γ m M') k) : qC (c • ⇑f) = HahnSeries.C c * qC f := by
  rw [qC, qC, ModularForm.qExpansion_smul one_pos one_mem_strictPeriods c f,
    ← HahnSeries.ofPowerSeries_C, ← map_mul, PowerSeries.smul_eq_C_mul]

p2m_export "W1xLA" "qC_smul"
theorem qC_eq_zero_iff {k : ℤ} (f : ModularForm (Γ m M') k) : qC f = 0 ↔ f = 0 := by
  rw [qC, ← ModularForm.qExpansion_eq_zero_iff one_pos one_mem_strictPeriods f]
  exact map_eq_zero_iff _ HahnSeries.ofPowerSeries_injective

theorem qC_zero : qC (0 : ℍ → ℂ) = 0 := by rw [qC, qExpansion_zero, map_zero]

variable (hmM' : Nat.Coprime m M')
include hmM'

end QExp
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_exists_variableChange_weightOne_tateBase_mem_laurentBaseChange_and_cuspData_mem.W1xLA"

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
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_exists_variableChange_weightOne_tateBase_mem_laurentBaseChange_and_cuspData_mem.W1xLA"

end W1xLA
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_exists_variableChange_weightOne_tateBase_mem_laurentBaseChange_and_cuspData_mem.W1xLA"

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
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_exists_variableChange_weightOne_tateBase_mem_laurentBaseChange_and_cuspData_mem.W1xLA"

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
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_exists_variableChange_weightOne_tateBase_mem_laurentBaseChange_and_cuspData_mem.W1xLA"

end W1xLA
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_exists_variableChange_weightOne_tateBase_mem_laurentBaseChange_and_cuspData_mem.W1xLA"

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
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_exists_variableChange_weightOne_tateBase_mem_laurentBaseChange_and_cuspData_mem.W1xLA"

section Auto

variable (hmM' : Nat.Coprime m M') (ξ : L) (ι₀ : L →+* ℂ) (hι₀ : ι₀ ξ = eq m)
  (γ : SL(2, ℤ)) (hγ : γ ∈ Gamma0 M')

end Auto
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_exists_variableChange_weightOne_tateBase_mem_laurentBaseChange_and_cuspData_mem.W1xLA"

section Emb0

variable (L : Type) [Field L] [CharZero L]

private theorem _root_.W1xLA.exists_emb [IsCyclotomicExtension {m} ℚ L] (ξ : L) (hξ : IsPrimitiveRoot ξ m) :
    ∃ ι₀ : L →+* ℂ, ι₀ ξ = eq m := by
  haveI : Module.Finite ℚ L := IsCyclotomicExtension.finite_of_singleton (n := m) ℚ L
  haveI : Algebra.IsAlgebraic ℚ L := Algebra.IsAlgebraic.of_finite ℚ L
  have hmin : minpoly ℚ ξ = Polynomial.cyclotomic m ℚ :=
    (Polynomial.cyclotomic_eq_minpoly_rat hξ (mpos m)).symm
  have hroot : eq m ∈ (minpoly ℚ ξ).rootSet ℂ := by
    rw [hmin, Polynomial.mem_rootSet]
    refine ⟨Polynomial.cyclotomic_ne_zero m ℚ, ?_⟩
    rw [Polynomial.aeval_def, Polynomial.eval₂_eq_eval_map, Polynomial.map_cyclotomic]
    exact (Polynomial.isRoot_cyclotomic_iff.mpr (Complex.isPrimitiveRoot_exp m (NeZero.ne m))).eq_zero
  rw [← Algebra.IsAlgebraic.range_eval_eq_rootSet_minpoly ℂ ξ] at hroot
  obtain ⟨ψ, hψ⟩ := hroot
  exact ⟨ψ.toRingHom, hψ⟩

p2m_export "W1xLA" "exists_emb"
end Emb0
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_exists_variableChange_weightOne_tateBase_mem_laurentBaseChange_and_cuspData_mem.W1xLA"

end W1xLA
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_exists_variableChange_weightOne_tateBase_mem_laurentBaseChange_and_cuspData_mem.W1xLA"

end
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_exists_variableChange_weightOne_tateBase_mem_laurentBaseChange_and_cuspData_mem.W1xLA"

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
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_exists_variableChange_weightOne_tateBase_mem_laurentBaseChange_and_cuspData_mem.W1xLA"

section Frame

variable {n m : ℕ} [NeZero n] [NeZero m] {M' : ℕ}

variable (n m M') in

abbrev Hgp : Subgroup (GL (Fin 2) ℝ) := (Δ n M').map (shp m)

scoped instance : (Hgp n m M').HasDetOne :=
  ⟨by rintro _ ⟨δ, _, rfl⟩; exact det_conjElemN m δ⟩

variable (hmM' : Nat.Coprime m M') (hnm : n ∣ m)
include hmM' hnm

end Frame
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_exists_variableChange_weightOne_tateBase_mem_laurentBaseChange_and_cuspData_mem.W1xLA"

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
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_exists_variableChange_weightOne_tateBase_mem_laurentBaseChange_and_cuspData_mem.W1xLA"

def qC (F : ℍ → ℂ) : LaurentSeries ℂ := ofPowerSeries ℤ ℂ (qExpansion 1 F)

theorem qC_mul {k₁ k₂ : ℤ} (f : ModularForm (Γ m M') k₁) (g : ModularForm (Γ m M') k₂) :
    qC (⇑f * ⇑g) = qC f * qC g := by
  rw [qC, qC, qC, ← map_mul, ModularForm.qExpansion_mul_coe one_pos one_mem_strictPeriods f g]

theorem qC_smul {k : ℤ} (c : ℂ) (f : ModularForm (Γ m M') k) : qC (c • ⇑f) = HahnSeries.C c * qC f := by
  rw [qC, qC, ModularForm.qExpansion_smul one_pos one_mem_strictPeriods c f,
    ← HahnSeries.ofPowerSeries_C, ← map_mul, PowerSeries.smul_eq_C_mul]

theorem qC_eq_zero_iff {k : ℤ} (f : ModularForm (Γ m M') k) : qC f = 0 ↔ f = 0 := by
  rw [qC, ← ModularForm.qExpansion_eq_zero_iff one_pos one_mem_strictPeriods f]
  exact map_eq_zero_iff _ HahnSeries.ofPowerSeries_injective

theorem qC_zero : qC (0 : ℍ → ℂ) = 0 := by rw [qC, qExpansion_zero, map_zero]

theorem qC_one : qC (1 : ℍ → ℂ) = 1 := by rw [qC, qExpansion_one, map_one]

theorem qC_coeff_neg (F : ℍ → ℂ) {n : ℤ} (hn : n < 0) : (qC F).coeff n = 0 :=
  ModularCurve.ofPowerSeries_coeff_of_neg _ hn

theorem qC_coeff_nat (F : ℍ → ℂ) (n : ℕ) : (qC F).coeff (n : ℤ) = (qExpansion 1 F).coeff n :=
  ofPowerSeries_apply_coeff _ _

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

variable (L) in
theorem exists_emb [IsCyclotomicExtension {m} ℚ L] (ξ : L) (hξ : IsPrimitiveRoot ξ m) :
    ∃ ι₀ : L →+* ℂ, ι₀ ξ = em m := by
  haveI : Module.Finite ℚ L := IsCyclotomicExtension.finite_of_singleton (n := m) ℚ L
  haveI : Algebra.IsAlgebraic ℚ L := Algebra.IsAlgebraic.of_finite ℚ L
  have hmin : minpoly ℚ ξ = Polynomial.cyclotomic m ℚ :=
    (Polynomial.cyclotomic_eq_minpoly_rat hξ (Nat.pos_of_ne_zero (NeZero.ne m))).symm
  have hroot : em m ∈ (minpoly ℚ ξ).rootSet ℂ := by
    rw [hmin, Polynomial.mem_rootSet]
    refine ⟨Polynomial.cyclotomic_ne_zero m ℚ, ?_⟩
    rw [Polynomial.aeval_def, Polynomial.eval₂_eq_eval_map, Polynomial.map_cyclotomic]
    exact (Polynomial.isRoot_cyclotomic_iff.mpr (Complex.isPrimitiveRoot_exp m (NeZero.ne m))).eq_zero
  rw [← Algebra.IsAlgebraic.range_eval_eq_rootSet_minpoly ℂ ξ] at hroot
  obtain ⟨ψ, hψ⟩ := hroot
  exact ⟨ψ.toRingHom, hψ⟩

def Efield : Subfield (LaurentSeries ℂ) := (ιB ι₀).fieldRange

theorem mem_Efield_iff (x : LaurentSeries ℂ) : x ∈ Efield ι₀ ↔ ∀ n : ℤ, x.coeff n ∈ Set.range ι₀ := by
  constructor
  · rintro ⟨y, rfl⟩ n
    exact ⟨y.coeff n, (coeffMap_coeff ι₀ y n).symm⟩
  · intro h
    have h0 : ∀ n, x.coeff n = 0 → (h n).choose = 0 := fun n hn => ι₀.injective (by
      rw [(h n).choose_spec, hn, map_zero])
    let y : LaurentSeries L :=
      { coeff := fun n => (h n).choose
        isPWO_support' := x.isPWO_support.mono (fun n hn => by
          intro hx
          exact hn (h0 n hx)) }
    refine ⟨y, ?_⟩
    ext n
    rw [coeffMap_coeff]
    exact (h n).choose_spec

def InE (F : ℍ → ℂ) : Prop := qC F ∈ Efield ι₀

theorem inE_iff (F : ℍ → ℂ) : InE ι₀ F ↔ ∀ n : ℕ, (qExpansion 1 F).coeff n ∈ Set.range ι₀ := by
  rw [InE, mem_Efield_iff]
  constructor
  · intro h n
    rw [← qC_coeff_nat]; exact h n
  · intro h n
    rcases lt_or_ge n 0 with hn | hn
    · rw [qC_coeff_neg _ hn]; exact ⟨0, map_zero _⟩
    · obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le hn
      rw [qC_coeff_nat]; exact h n

end Analytic
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_exists_variableChange_weightOne_tateBase_mem_laurentBaseChange_and_cuspData_mem.W1xLA"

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
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_exists_variableChange_weightOne_tateBase_mem_laurentBaseChange_and_cuspData_mem.W1xLA"

section Norm

variable {n m : ℕ} [NeZero n] [NeZero m] {M' : ℕ} [NeZero M'] (hmM' : Nat.Coprime m M') (hnm : n ∣ m)
variable {L : Type} [Field L] [CharZero L] {ξ : L} (ι₀ : L →+* ℂ)

include hmM' hnm

end Norm
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_exists_variableChange_weightOne_tateBase_mem_laurentBaseChange_and_cuspData_mem.W1xLA"

section Unstretch

variable {q ℓ : ℕ} [NeZero q] [NeZero ℓ] {M' : ℕ} [NeZero M']
variable {L : Type} [Field L] [CharZero L] (ι₀ : L →+* ℂ)

scoped instance : NeZero (q * ℓ) := ⟨mul_ne_zero (NeZero.ne q) (NeZero.ne ℓ)⟩

end Unstretch
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_exists_variableChange_weightOne_tateBase_mem_laurentBaseChange_and_cuspData_mem.W1xLA"

end R4GC
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_exists_variableChange_weightOne_tateBase_mem_laurentBaseChange_and_cuspData_mem.W1xLA P2MW.S_ModularCurve_FullLevel_exists_variableChange_weightOne_tateBase_mem_laurentBaseChange_and_cuspData_mem.R4GC"

end
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_exists_variableChange_weightOne_tateBase_mem_laurentBaseChange_and_cuspData_mem.W1xLA P2MW.S_ModularCurve_FullLevel_exists_variableChange_weightOne_tateBase_mem_laurentBaseChange_and_cuspData_mem.R4GC"

namespace W1xLA

open UpperHalfPlane IntermediateField HahnSeries ModularCurve ModularCurve.FullLevel CongruenceSubgroup
open scoped MatrixGroups ModularForm

section FAG

variable {m : ℕ} [NeZero m] {M' : ℕ} [NeZero M'] (hmM' : Nat.Coprime m M')
variable {L : Type} [Field L] [CharZero L] (ξ : L) (ι₀ : L →+* ℂ) (hι₀ : ι₀ ξ = eq m)

end FAG
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_exists_variableChange_weightOne_tateBase_mem_laurentBaseChange_and_cuspData_mem.W1xLA P2MW.S_ModularCurve_FullLevel_exists_variableChange_weightOne_tateBase_mem_laurentBaseChange_and_cuspData_mem.R4GC"

end W1xLA
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_exists_variableChange_weightOne_tateBase_mem_laurentBaseChange_and_cuspData_mem.W1xLA P2MW.S_ModularCurve_FullLevel_exists_variableChange_weightOne_tateBase_mem_laurentBaseChange_and_cuspData_mem.R4GC"

namespace W1xLA

open UpperHalfPlane IntermediateField HahnSeries ModularCurve ModularCurve.FullLevel CongruenceSubgroup
open scoped MatrixGroups ModularForm

section FAGK

variable {m : ℕ} [NeZero m] {M' : ℕ} [NeZero M'] (hmM' : Nat.Coprime m M')
variable {L : Type} [Field L] [CharZero L] (ξ : L) (ι₀ : L →+* ℂ) (hι₀ : ι₀ ξ = eq m)

end FAGK
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_exists_variableChange_weightOne_tateBase_mem_laurentBaseChange_and_cuspData_mem.W1xLA P2MW.S_ModularCurve_FullLevel_exists_variableChange_weightOne_tateBase_mem_laurentBaseChange_and_cuspData_mem.R4GC"

end W1xLA
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_exists_variableChange_weightOne_tateBase_mem_laurentBaseChange_and_cuspData_mem.W1xLA P2MW.S_ModularCurve_FullLevel_exists_variableChange_weightOne_tateBase_mem_laurentBaseChange_and_cuspData_mem.R4GC"

namespace R4GC

open UpperHalfPlane IntermediateField HahnSeries ModularCurve ModularCurve.FullLevel CongruenceSubgroup
open scoped MatrixGroups ModularForm

section TMK

variable {m : ℕ} [NeZero m] {M' : ℕ} [NeZero M']
variable {L : Type} [Field L] [CharZero L] (ι₀ : L →+* ℂ)

theorem qC_pow {k : ℤ} (f : ModularForm (Γ m M') k) (n : ℕ) : qC (⇑(f.pow n)) = qC (⇑f) ^ n := by
  induction n with
  | zero =>
      rw [pow_zero, ModularForm.coe_pow, pow_zero, qC_one]
  | succ n ih =>
      rw [pow_succ, ← ih, ModularForm.coe_pow, pow_succ, ← ModularForm.coe_pow, ← qC_mul]

theorem mem_KL_of_ιB_mul_qC_eq {k : ℤ} (Φ Ψ : ModularForm (Γ m M') k) (hΨ : qC (⇑Ψ) ≠ 0)
    (b : LaurentSeries L) (hb : qC (⇑Ψ) = ιB ι₀ b) (z : LaurentSeries L) (hz : ιB ι₀ z * qC (⇑Ψ) = qC (⇑Φ)) :
    z ∈ KL L m M' := by
  have hΨ' : Ψ ≠ 0 := fun e => hΨ (by rw [e, ModularForm.coe_zero, qC_zero])
  have hcoefΨ : ∀ n : ℕ, (qExpansion 1 (⇑Ψ)).coeff n ∈ Set.range ι₀ :=
    (inE_iff ι₀ _).mp (by rw [InE, hb]; exact ⟨b, rfl⟩)
  have hcoefΦ : ∀ n : ℕ, (qExpansion 1 (⇑Φ)).coeff n ∈ Set.range ι₀ :=
    (inE_iff ι₀ _).mp (by rw [InE, ← hz, hb, ← map_mul]; exact ⟨z * b, rfl⟩)
  obtain ⟨x, hx, hxe⟩ :=
    ModularCurve.exists_mem_laurentBaseChange_coeffMap_mul_qExpansion_eq_of_forall_coeff_mem_range
      (m ^ 2 * M') (levelH m M') Φ Ψ hΨ' L ι₀ hcoefΦ hcoefΨ
  have heq : ιB ι₀ x = ιB ι₀ z := mul_right_cancel₀ hΨ (hxe.trans hz.symm)
  rwa [ιB_injective ι₀ heq] at hx

end TMK
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_exists_variableChange_weightOne_tateBase_mem_laurentBaseChange_and_cuspData_mem.W1xLA P2MW.S_ModularCurve_FullLevel_exists_variableChange_weightOne_tateBase_mem_laurentBaseChange_and_cuspData_mem.R4GC"

end R4GC
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_exists_variableChange_weightOne_tateBase_mem_laurentBaseChange_and_cuspData_mem.W1xLA P2MW.S_ModularCurve_FullLevel_exists_variableChange_weightOne_tateBase_mem_laurentBaseChange_and_cuspData_mem.R4GC"

set_option maxHeartbeats 16000000 in
open R4GC in
theorem solution
    (q : ℕ) [Fact q.Prime] (hq : 5 ≤ q) (M' : ℕ) [NeZero M'] (hqM' : ¬ q ∣ M')
    (ℓ : ℕ) [Fact ℓ.Prime] (hℓ3 : 3 ≤ ℓ) (hℓq : ℓ ≠ q) (hℓM' : ¬ ℓ ∣ M')
    (L : Type) [Field L] [CharZero L] [IsCyclotomicExtension {q * ℓ} ℚ L]
    (ζ : L) (hζ : IsPrimitiveRoot ζ q)
    (ξ : L) (hξ : IsPrimitiveRoot ξ (q * ℓ))
    (K : IntermediateField L (LaurentSeries L))
    (hK : K = ModularCurve.laurentBaseChange L
      (ModularCurve.xHFunctionField ((q * ℓ) ^ 2 * M')
        (ModularCurve.FullLevel.levelH (q * ℓ) M'))) :
    haveI : NeZero (q * ℓ) := ⟨Nat.mul_ne_zero (Fact.out : q.Prime).ne_zero (Fact.out : ℓ.Prime).ne_zero⟩
    ∃ C : WeierstrassCurve.VariableChange (LaurentSeries L),
      ((C.u : (LaurentSeries L)ˣ) : LaurentSeries L) *
          (2 * (ModularCurve.cuspPoint L (q * ℓ)
            (hξ.isUnit (Nat.mul_ne_zero (Fact.out : q.Prime).ne_zero (Fact.out : ℓ.Prime).ne_zero)).unit ![1, 0]).1 +
            HahnSeries.C ((6 : L)⁻¹)) =
        2 * (ModularCurve.cuspPoint L (q * ℓ)
            (hξ.isUnit (Nat.mul_ne_zero (Fact.out : q.Prime).ne_zero (Fact.out : ℓ.Prime).ne_zero)).unit ![1, 0]).2 +
          (ModularCurve.cuspPoint L (q * ℓ)
            (hξ.isUnit (Nat.mul_ne_zero (Fact.out : q.Prime).ne_zero (Fact.out : ℓ.Prime).ne_zero)).unit ![1, 0]).1 ∧
      C.r = HahnSeries.C (-(12 : L)⁻¹) ∧ C.s = HahnSeries.C (-(2 : L)⁻¹) ∧ C.t = HahnSeries.C ((24 : L)⁻¹) ∧
      (C • ModularCurve.tateBase L (q * ℓ)).a₁ ∈ Set.range ((↑) : ↥K → LaurentSeries L) ∧
      (C • ModularCurve.tateBase L (q * ℓ)).a₂ ∈ Set.range ((↑) : ↥K → LaurentSeries L) ∧
      (C • ModularCurve.tateBase L (q * ℓ)).a₃ ∈ Set.range ((↑) : ↥K → LaurentSeries L) ∧
      (C • ModularCurve.tateBase L (q * ℓ)).a₄ ∈ Set.range ((↑) : ↥K → LaurentSeries L) ∧
      (C • ModularCurve.tateBase L (q * ℓ)).a₆ ∈ Set.range ((↑) : ↥K → LaurentSeries L) ∧
      ∀ v w : Fin 2 → ZMod (q * ℓ), v ≠ 0 → w ≠ 0 →
        ((ModularCurve.cuspData L (q * ℓ) (hξ.isUnit (Nat.mul_ne_zero (Fact.out : q.Prime).ne_zero (Fact.out : ℓ.Prime).ne_zero)).unit v w).variableChange C).xP ∈ Set.range ((↑) : ↥K → LaurentSeries L) ∧
        ((ModularCurve.cuspData L (q * ℓ) (hξ.isUnit (Nat.mul_ne_zero (Fact.out : q.Prime).ne_zero (Fact.out : ℓ.Prime).ne_zero)).unit v w).variableChange C).yP ∈ Set.range ((↑) : ↥K → LaurentSeries L) := by
  haveI hN : NeZero (q * ℓ) := ⟨Nat.mul_ne_zero (Fact.out : q.Prime).ne_zero (Fact.out : ℓ.Prime).ne_zero⟩
  have hN1 : 1 < q * ℓ := by
    have h1 : 2 ≤ q := (Fact.out : q.Prime).two_le
    have h2 : 2 ≤ ℓ := (Fact.out : ℓ.Prime).two_le
    nlinarith
  haveI : Fact (1 < q * ℓ) := ⟨hN1⟩
  obtain ⟨ι, hι⟩ := R4GC.exists_emb L ξ hξ
  have hι' : ι ξ = Complex.exp (2 * Real.pi * Complex.I / (q * ℓ)) := by rw [hι, R4GC.em, Nat.cast_mul]
  obtain ⟨Aw, Bw, Rw, C4, C6, hv, hC4, hC6, -⟩ :=
    ModularCurve.FullLevel.AuxLevel.exists_modularForm_mul_qExpansion_eq_cuspPoint_and_slash_conjElemN_eq
      q hq M' hqM' ℓ hℓ3 hℓq hℓM' L ξ hξ ι hι'
  subst hK
  set ξu : Lˣ := (hξ.isUnit (Nat.mul_ne_zero (Fact.out : q.Prime).ne_zero (Fact.out : ℓ.Prime).ne_zero)).unit with hξu
  set X : (Fin 2 → ZMod (q * ℓ)) → LaurentSeries L :=
    fun v => (ModularCurve.cuspPoint L (q * ℓ) ξu v).1 + HahnSeries.C ((12 : L)⁻¹) with hXdef
  set R : (Fin 2 → ZMod (q * ℓ)) → LaurentSeries L :=
    fun v => 2 * (ModularCurve.cuspPoint L (q * ℓ) ξu v).2 + (ModularCurve.cuspPoint L (q * ℓ) ξu v).1 with hRdef
  have hw₀ : (![1, 0] : Fin 2 → ZMod (q * ℓ)) ≠ 0 := by
    intro h
    have := congr_fun h 0
    simp at this
  obtain ⟨hB0, ⟨b₀, hb₀⟩, hXB0, hRq0⟩ := hv ![1, 0] hw₀

  have hv10 : (![1, 0] : Fin 2 → ZMod (q * ℓ)) 1 = 0 := by simp
  have hv00 : ((![1, 0] : Fin 2 → ZMod (q * ℓ)) 0).val = 1 := by simp [ZMod.val_one]
  have hcp : ModularCurve.cuspPoint L (q * ℓ) ξu ![1, 0] = ModularCurve.tateToricPoint L (q * ℓ) ξu := by
    rw [ModularCurve.cuspPoint_of_eq_zero _ hv10, hv00, pow_one]
  have hξu : ((ξu : Lˣ) : L) = ξ := IsUnit.unit_spec _
  have hξ1 : ξ ≠ 1 := hξ.ne_one hN1
  have h1ξ : (1 - ξ) ≠ 0 := sub_ne_zero.mpr (Ne.symm hξ1)
  have hinv : Ring.inverse (1 - ((ξu : Lˣ) : L)) = (1 - ξ)⁻¹ := by rw [hξu, Ring.inverse_eq_inv']

  have hx0 : (ModularCurve.cuspPoint L (q * ℓ) ξu ![1, 0]).1.coeff 0 = ξ * ((1 - ξ)⁻¹) ^ 2 := by
    rw [hcp, ModularCurve.tateToricPoint_fst, show (0 : ℤ) = ((0 : ℕ) : ℤ) from rfl,
      HahnSeries.ofPowerSeries_apply_coeff, PowerSeries.coeff_mk, if_pos rfl, hinv, hξu]
  have hy0 : (ModularCurve.cuspPoint L (q * ℓ) ξu ![1, 0]).2.coeff 0 = ξ ^ 2 * ((1 - ξ)⁻¹) ^ 3 := by
    rw [hcp, ModularCurve.tateToricPoint_snd, show (0 : ℤ) = ((0 : ℕ) : ℤ) from rfl,
      HahnSeries.ofPowerSeries_apply_coeff, PowerSeries.coeff_mk, if_pos rfl, hinv, hξu]
  have hC0 : ∀ a : L, (HahnSeries.C a : LaurentSeries L).coeff 0 = a := fun a => by
    rw [HahnSeries.C_apply, HahnSeries.coeff_single_same]

  have hX0 : X ![1, 0] ≠ 0 := by
    intro h
    have hc : (X ![1, 0]).coeff 0 = 0 := by rw [h]; rfl
    rw [hXdef] at hc
    simp only [HahnSeries.coeff_add', Pi.add_apply] at hc
    rw [hx0, hC0] at hc

    set ω : ℂ := ι ξ with hω
    have hωN : ω ^ (q * ℓ) = 1 := by rw [hω, ← map_pow, hξ.pow_eq_one, map_one]
    have hω1 : ‖ω‖ = 1 := Complex.norm_eq_one_of_pow_eq_one hωN (NeZero.ne _)
    have hc' := congrArg ι hc
    rw [map_add, map_mul, map_pow, map_inv₀, map_sub, map_one, map_inv₀, map_ofNat, map_zero, ← hω] at hc'

    have hc'' : ω * ((1 - ω)⁻¹) ^ 2 = -(12 : ℂ)⁻¹ := by linear_combination hc'
    have hn := congrArg norm hc''
    rw [norm_mul, norm_pow, norm_inv, hω1, one_mul, norm_neg, norm_inv, RCLike.norm_ofNat] at hn
    have hle : ‖1 - ω‖ ≤ 2 := by
      calc ‖1 - ω‖ ≤ ‖(1 : ℂ)‖ + ‖ω‖ := norm_sub_le _ _
        _ = 2 := by rw [norm_one, hω1]; norm_num
    have hpos : 0 ≤ ‖1 - ω‖ := norm_nonneg _
    by_cases hz : ‖1 - ω‖ = 0
    · rw [hz, _root_.inv_zero, zero_pow two_ne_zero] at hn; norm_num at hn
    · have hge : (2 : ℝ)⁻¹ ≤ ‖1 - ω‖⁻¹ := by
        rw [inv_le_inv₀ (by norm_num) (lt_of_le_of_ne hpos (Ne.symm hz))]; exact hle
      have : (4 : ℝ)⁻¹ ≤ ‖1 - ω‖⁻¹ ^ 2 := by nlinarith [hge, inv_nonneg.mpr hpos]
      rw [hn] at this; norm_num at this
  have hR0 : R ![1, 0] ≠ 0 := by
    intro h
    have hc : (R ![1, 0]).coeff 0 = 0 := by rw [h]; rfl
    rw [hRdef] at hc
    simp only [two_mul, HahnSeries.coeff_add', Pi.add_apply] at hc
    rw [hx0, hy0] at hc
    have hξm1 : 1 + ξ ≠ 0 := by
      intro e
      have e' : ξ = -1 := by linear_combination e
      have h2 : ξ ^ 2 = 1 := by rw [e']; norm_num
      have hd := (hξ.pow_eq_one_iff_dvd 2).mp h2
      have : q * ℓ ≤ 2 := Nat.le_of_dvd two_pos hd
      nlinarith
    have hξ0 : ξ ≠ 0 := hξ.ne_zero (NeZero.ne _)
    have key : ξ ^ 2 * ((1 - ξ)⁻¹) ^ 3 + ξ ^ 2 * ((1 - ξ)⁻¹) ^ 3 + ξ * ((1 - ξ)⁻¹) ^ 2 =
        ξ * (1 + ξ) * ((1 - ξ)⁻¹) ^ 3 := by
      have ha : (1 - ξ) * (1 - ξ)⁻¹ = 1 := mul_inv_cancel₀ h1ξ
      linear_combination (-ξ * ((1 - ξ)⁻¹) ^ 2) * ha
    rw [key] at hc
    exact (mul_ne_zero (mul_ne_zero hξ0 hξm1) (pow_ne_zero 3 (inv_ne_zero h1ξ))) hc

  have h2 : (2 : LaurentSeries L) ≠ 0 := by
    rw [← map_ofNat (HahnSeries.C (Γ := ℤ) (R := L)) 2]; exact HahnSeries.C_ne_zero two_ne_zero
  have hu0 : R ![1, 0] / (2 * X ![1, 0]) ≠ 0 := div_ne_zero hR0 (mul_ne_zero h2 hX0)
  set u : (LaurentSeries L)ˣ := Units.mk0 _ hu0 with hudef

  have hX0' : (ModularCurve.cuspPoint L (q * ℓ) ξu ![1, 0]).1 + HahnSeries.C ((12 : L)⁻¹) ≠ 0 := hX0
  have h2X : 2 * ((ModularCurve.cuspPoint L (q * ℓ) ξu ![1, 0]).1 + HahnSeries.C ((12 : L)⁻¹)) =
      2 * (ModularCurve.cuspPoint L (q * ℓ) ξu ![1, 0]).1 + HahnSeries.C ((6 : L)⁻¹) := by
    rw [mul_add, ← map_ofNat (HahnSeries.C (Γ := ℤ) (R := L)) 2, ← map_mul]
    congr 1
    congr 1
    norm_num
  have ha1 : (ModularCurve.tateBase L (q * ℓ)).a₁ = 1 := by
    simp [ModularCurve.tateBase, ModularCurve.tateLaurent]
  have ha2 : (ModularCurve.tateBase L (q * ℓ)).a₂ = 0 := by
    simp [ModularCurve.tateBase, ModularCurve.tateLaurent]
  have ha3 : (ModularCurve.tateBase L (q * ℓ)).a₃ = 0 := by
    simp [ModularCurve.tateBase, ModularCurve.tateLaurent]

  have hCinj : Function.Injective (HahnSeries.C (Γ := ℤ) (R := L)) := HahnSeries.C_injective
  have k1 : (1 : LaurentSeries L) + 2 * HahnSeries.C (-(2 : L)⁻¹) = 0 := by
    rw [← map_ofNat (HahnSeries.C (Γ := ℤ) (R := L)) 2, ← map_mul, ← (HahnSeries.C (Γ := ℤ) (R := L)).map_one,
      ← map_add, ← (HahnSeries.C (Γ := ℤ) (R := L)).map_zero]
    congr 1; norm_num
  have k2 : (0 : LaurentSeries L) - HahnSeries.C (-(2 : L)⁻¹) * 1 + 3 * HahnSeries.C (-(12 : L)⁻¹)
      - HahnSeries.C (-(2 : L)⁻¹) ^ 2 = 0 := by
    rw [← map_ofNat (HahnSeries.C (Γ := ℤ) (R := L)) 3, mul_one, ← map_mul, ← map_pow,
      ← (HahnSeries.C (Γ := ℤ) (R := L)).map_zero, ← map_sub, ← map_add, ← map_sub]
    congr 1; norm_num
  have k3 : (0 : LaurentSeries L) + HahnSeries.C (-(12 : L)⁻¹) * 1 + 2 * HahnSeries.C ((24 : L)⁻¹) = 0 := by
    rw [← map_ofNat (HahnSeries.C (Γ := ℤ) (R := L)) 2, mul_one, ← map_mul,
      ← (HahnSeries.C (Γ := ℤ) (R := L)).map_zero, ← map_add, ← map_add]
    congr 1; norm_num
  refine ⟨⟨u, HahnSeries.C (-(12 : L)⁻¹), HahnSeries.C (-(2 : L)⁻¹), HahnSeries.C ((24 : L)⁻¹)⟩,
    ?_, rfl, rfl, rfl, ?_, ?_, ?_, ?_, ?_, ?_⟩
  ·
    show (u : LaurentSeries L) * _ = _
    rw [hudef, Units.val_mk0, ← h2X, div_mul_cancel₀ _ (mul_ne_zero h2 hX0')]
  · refine ⟨0, ?_⟩
    rw [WeierstrassCurve.variableChange_a₁, ha1]
    show ((0 : ↥(KL L (q * ℓ) M')) : LaurentSeries L) = _
    rw [k1, mul_zero]; rfl
  · refine ⟨0, ?_⟩
    rw [WeierstrassCurve.variableChange_a₂, ha1, ha2]
    show ((0 : ↥(KL L (q * ℓ) M')) : LaurentSeries L) = _
    rw [k2, mul_zero]; rfl
  · refine ⟨0, ?_⟩
    rw [WeierstrassCurve.variableChange_a₃, ha1, ha3]
    show ((0 : ↥(KL L (q * ℓ) M')) : LaurentSeries L) = _
    rw [k3, mul_zero]; rfl
  ·
    have hc4def : (ModularCurve.tateBase L (q * ℓ)).c₄ = 1 - 48 * (ModularCurve.tateBase L (q * ℓ)).a₄ := by
      simp only [WeierstrassCurve.c₄, WeierstrassCurve.b₂, WeierstrassCurve.b₄, ha1, ha2, ha3]; ring
    have hκ : (-((24 : L)⁻¹ + (-(12 : L)⁻¹) * (-(2 : L)⁻¹)) + 3 * (-(12 : L)⁻¹) ^ 2
        - 2 * (-(2 : L)⁻¹) * (24 : L)⁻¹ : L) = -(48 : L)⁻¹ := by norm_num
    have hκ' := congrArg (HahnSeries.C (Γ := ℤ) (R := L)) hκ
    simp only [map_add, map_sub, map_mul, map_neg, map_pow, map_ofNat] at hκ'
    have h48 : HahnSeries.C ((48 : L)⁻¹) * (48 : LaurentSeries L) = 1 := by
      rw [← map_ofNat (HahnSeries.C (Γ := ℤ) (R := L)) 48, ← map_mul, inv_mul_cancel₀ (by norm_num), map_one]
    have hr : (HahnSeries.C (-(12 : L)⁻¹) : LaurentSeries L) = -HahnSeries.C ((12 : L)⁻¹) := map_neg _ _
    have hs : (HahnSeries.C (-(2 : L)⁻¹) : LaurentSeries L) = -HahnSeries.C ((2 : L)⁻¹) := map_neg _ _
    have hinner : (ModularCurve.tateBase L (q * ℓ)).a₄ - HahnSeries.C (-(2 : L)⁻¹) * 0
        + 2 * HahnSeries.C (-(12 : L)⁻¹) * 0
        - (HahnSeries.C ((24 : L)⁻¹) + HahnSeries.C (-(12 : L)⁻¹) * HahnSeries.C (-(2 : L)⁻¹)) * 1
        + 3 * HahnSeries.C (-(12 : L)⁻¹) ^ 2 - 2 * HahnSeries.C (-(2 : L)⁻¹) * HahnSeries.C ((24 : L)⁻¹) =
        -(HahnSeries.C ((48 : L)⁻¹) * (ModularCurve.tateBase L (q * ℓ)).c₄) := by
      rw [hr, hs, hc4def]
      linear_combination hκ' + (-(ModularCurve.tateBase L (q * ℓ)).a₄) * h48
    have hu : ((u⁻¹ : (LaurentSeries L)ˣ) : LaurentSeries L) = 2 * X ![1, 0] / R ![1, 0] := by
      rw [Units.val_inv_eq_inv_val, hudef, Units.val_mk0, inv_div]
    have hval : ((⟨u, HahnSeries.C (-(12 : L)⁻¹), HahnSeries.C (-(2 : L)⁻¹), HahnSeries.C ((24 : L)⁻¹)⟩ :
        WeierstrassCurve.VariableChange (LaurentSeries L)) • ModularCurve.tateBase L (q * ℓ)).a₄ =
        -(HahnSeries.C ((48 : L)⁻¹) * (ModularCurve.tateBase L (q * ℓ)).c₄ *
          (2 * X ![1, 0]) ^ 4 / (R ![1, 0]) ^ 4) := by
      rw [WeierstrassCurve.variableChange_a₄, ha1, ha2, ha3]
      show ((u⁻¹ : (LaurentSeries L)ˣ) : LaurentSeries L) ^ 4 * _ = _
      rw [hinner, hu, div_pow]
      ring
    rw [hval]

    have hRq0' : R4GC.qC (⇑(Rw ![1, 0])) = R4GC.ιB ι (R ![1, 0]) := by simp only [hRdef]; exact hRq0
    have hXB0' : R4GC.ιB ι (X ![1, 0]) * R4GC.qC (⇑(Bw ![1, 0])) = R4GC.qC (⇑(Aw ![1, 0])) := by
      simp only [hXdef]; exact hXB0
    have hb₀' : R4GC.qC (⇑(Bw ![1, 0])) = R4GC.ιB ι b₀ := hb₀
    have hB0' : R4GC.qC (⇑(Bw ![1, 0])) ≠ 0 := hB0
    have hC4' : R4GC.qC (⇑C4) = R4GC.ιB ι (ModularCurve.tateBase L (q * ℓ)).c₄ := hC4
    have hRne : R4GC.qC (⇑(Rw ![1, 0])) ≠ 0 := by
      rw [hRq0']; exact fun e => hR0 (R4GC.ιB_injective ι (by rw [e, map_zero]))
    have hιC : ∀ a : L, R4GC.ιB ι (HahnSeries.C a) = HahnSeries.C (ι a) := fun a => by
      rw [HahnSeries.C_apply, R4GC.ιB, coeffMap_single, HahnSeries.C_apply]

    let Ψ : ModularForm (R4GC.Γ (q * ℓ) M') 28 :=
      ModularForm.mcast (by norm_num) (((Rw ![1, 0]).pow 4).mul ((Bw ![1, 0]).pow 4))
    let Φ : ModularForm (R4GC.Γ (q * ℓ) M') 28 :=
      ModularForm.mcast (by norm_num) ((-(3 : ℂ)⁻¹) • (C4.mul ((Aw ![1, 0]).pow 4)))
    have hΨq : R4GC.qC (⇑Ψ) = R4GC.qC (⇑(Rw ![1, 0])) ^ 4 * R4GC.qC (⇑(Bw ![1, 0])) ^ 4 := by
      show R4GC.qC (⇑(ModularForm.mcast _ _)) = _
      rw [ModularForm.coe_mcast, ModularForm.coe_mul, R4GC.qC_mul, R4GC.qC_pow, R4GC.qC_pow]
    have hΦq : R4GC.qC (⇑Φ) = HahnSeries.C (-(3 : ℂ)⁻¹) * (R4GC.qC (⇑C4) * R4GC.qC (⇑(Aw ![1, 0])) ^ 4) := by
      show R4GC.qC (⇑(ModularForm.mcast _ _)) = _
      rw [ModularForm.coe_mcast, ModularForm.IsGLPos.coe_smul, R4GC.qC_smul, ModularForm.coe_mul, R4GC.qC_mul,
        R4GC.qC_pow]
    have hΨne : R4GC.qC (⇑Ψ) ≠ 0 := by
      rw [hΨq]; exact mul_ne_zero (pow_ne_zero _ hRne) (pow_ne_zero _ hB0')
    have hbΨ : R4GC.qC (⇑Ψ) = R4GC.ιB ι ((R ![1, 0]) ^ 4 * b₀ ^ 4) := by
      rw [hΨq, hRq0', hb₀', map_mul, map_pow, map_pow]
    have hcoef : -(HahnSeries.C (ι (48 : L)⁻¹) : LaurentSeries ℂ) * 16 = HahnSeries.C (-(3 : ℂ)⁻¹) := by
      rw [map_inv₀, map_ofNat, ← map_ofNat (HahnSeries.C (Γ := ℤ) (R := ℂ)) 16, ← map_neg, ← map_mul]
      congr 1; norm_num
    have hz : R4GC.ιB ι (-(HahnSeries.C ((48 : L)⁻¹) * (ModularCurve.tateBase L (q * ℓ)).c₄ *
          (2 * X ![1, 0]) ^ 4 / (R ![1, 0]) ^ 4)) * R4GC.qC (⇑Ψ) = R4GC.qC (⇑Φ) := by
      rw [hΨq, hΦq, hRq0', ← hXB0', hC4', map_neg, map_div₀, map_mul, map_mul, map_pow, map_pow, map_mul,
        map_ofNat, hιC]
      have hR4 : R4GC.ιB ι (R ![1, 0]) ^ 4 ≠ 0 := pow_ne_zero _ (by rw [← hRq0']; exact hRne)
      have key : ∀ (c a x r b : LaurentSeries ℂ), r ≠ 0 →
          -(c * a * (2 * x) ^ 4 / r ^ 4) * (r ^ 4 * b ^ 4) = (-c * 16) * (a * (x * b) ^ 4) := by
        intro c a x r b hr
        field_simp
        ring
      rw [key _ _ _ _ _ (by rw [← hRq0']; exact hRne), hcoef]
    exact ⟨⟨_, R4GC.mem_KL_of_ιB_mul_qC_eq ι Φ Ψ hΨne _ hbΨ _ hz⟩, rfl⟩
  ·
    have hc6def : (ModularCurve.tateBase L (q * ℓ)).c₆ =
        -1 + 72 * (ModularCurve.tateBase L (q * ℓ)).a₄ - 864 * (ModularCurve.tateBase L (q * ℓ)).a₆ := by
      simp only [WeierstrassCurve.c₆, WeierstrassCurve.b₂, WeierstrassCurve.b₄, WeierstrassCurve.b₆, ha1, ha2, ha3]; ring
    have hκ : ((-(12 : L)⁻¹) ^ 3 - ((24 : L)⁻¹) ^ 2 - (-(12 : L)⁻¹) * (24 : L)⁻¹ : L) = (864 : L)⁻¹ := by norm_num
    have hκ' := congrArg (HahnSeries.C (Γ := ℤ) (R := L)) hκ
    simp only [map_sub, map_mul, map_neg, map_pow] at hκ'
    have h864 : HahnSeries.C ((864 : L)⁻¹) * (864 : LaurentSeries L) = 1 := by
      rw [← map_ofNat (HahnSeries.C (Γ := ℤ) (R := L)) 864, ← map_mul, inv_mul_cancel₀ (by norm_num), map_one]
    have h72 : HahnSeries.C ((864 : L)⁻¹) * (72 : LaurentSeries L) = HahnSeries.C ((12 : L)⁻¹) := by
      rw [← map_ofNat (HahnSeries.C (Γ := ℤ) (R := L)) 72, ← map_mul]; congr 1; norm_num
    have hr : (HahnSeries.C (-(12 : L)⁻¹) : LaurentSeries L) = -HahnSeries.C ((12 : L)⁻¹) := map_neg _ _
    have hinner : (ModularCurve.tateBase L (q * ℓ)).a₆ + HahnSeries.C (-(12 : L)⁻¹) * (ModularCurve.tateBase L (q * ℓ)).a₄
        + HahnSeries.C (-(12 : L)⁻¹) ^ 2 * 0 + HahnSeries.C (-(12 : L)⁻¹) ^ 3 - HahnSeries.C ((24 : L)⁻¹) * 0
        - HahnSeries.C ((24 : L)⁻¹) ^ 2 - HahnSeries.C (-(12 : L)⁻¹) * HahnSeries.C ((24 : L)⁻¹) * 1 =
        -(HahnSeries.C ((864 : L)⁻¹) * (ModularCurve.tateBase L (q * ℓ)).c₆) := by
      rw [hr, hc6def]
      linear_combination hκ' + (-(ModularCurve.tateBase L (q * ℓ)).a₆) * h864 +
        (ModularCurve.tateBase L (q * ℓ)).a₄ * h72
    have hu : ((u⁻¹ : (LaurentSeries L)ˣ) : LaurentSeries L) = 2 * X ![1, 0] / R ![1, 0] := by
      rw [Units.val_inv_eq_inv_val, hudef, Units.val_mk0, inv_div]
    have hval : ((⟨u, HahnSeries.C (-(12 : L)⁻¹), HahnSeries.C (-(2 : L)⁻¹), HahnSeries.C ((24 : L)⁻¹)⟩ :
        WeierstrassCurve.VariableChange (LaurentSeries L)) • ModularCurve.tateBase L (q * ℓ)).a₆ =
        -(HahnSeries.C ((864 : L)⁻¹) * (ModularCurve.tateBase L (q * ℓ)).c₆ *
          (2 * X ![1, 0]) ^ 6 / (R ![1, 0]) ^ 6) := by
      rw [WeierstrassCurve.variableChange_a₆, ha1, ha2, ha3]
      show ((u⁻¹ : (LaurentSeries L)ˣ) : LaurentSeries L) ^ 6 * _ = _
      rw [hinner, hu, div_pow]
      ring
    rw [hval]
    have hRq0' : R4GC.qC (⇑(Rw ![1, 0])) = R4GC.ιB ι (R ![1, 0]) := by simp only [hRdef]; exact hRq0
    have hXB0' : R4GC.ιB ι (X ![1, 0]) * R4GC.qC (⇑(Bw ![1, 0])) = R4GC.qC (⇑(Aw ![1, 0])) := by
      simp only [hXdef]; exact hXB0
    have hb₀' : R4GC.qC (⇑(Bw ![1, 0])) = R4GC.ιB ι b₀ := hb₀
    have hB0' : R4GC.qC (⇑(Bw ![1, 0])) ≠ 0 := hB0
    have hC6' : R4GC.qC (⇑C6) = R4GC.ιB ι (ModularCurve.tateBase L (q * ℓ)).c₆ := hC6
    have hRne : R4GC.qC (⇑(Rw ![1, 0])) ≠ 0 := by
      rw [hRq0']; exact fun e => hR0 (R4GC.ιB_injective ι (by rw [e, map_zero]))
    have hιC : ∀ a : L, R4GC.ιB ι (HahnSeries.C a) = HahnSeries.C (ι a) := fun a => by
      rw [HahnSeries.C_apply, R4GC.ιB, coeffMap_single, HahnSeries.C_apply]
    let Ψ : ModularForm (R4GC.Γ (q * ℓ) M') 42 :=
      ModularForm.mcast (by norm_num) (((Rw ![1, 0]).pow 6).mul ((Bw ![1, 0]).pow 6))
    let Φ : ModularForm (R4GC.Γ (q * ℓ) M') 42 :=
      ModularForm.mcast (by norm_num) ((-(2 : ℂ) / 27) • (C6.mul ((Aw ![1, 0]).pow 6)))
    have hΨq : R4GC.qC (⇑Ψ) = R4GC.qC (⇑(Rw ![1, 0])) ^ 6 * R4GC.qC (⇑(Bw ![1, 0])) ^ 6 := by
      show R4GC.qC (⇑(ModularForm.mcast _ _)) = _
      rw [ModularForm.coe_mcast, ModularForm.coe_mul, R4GC.qC_mul, R4GC.qC_pow, R4GC.qC_pow]
    have hΦq : R4GC.qC (⇑Φ) = HahnSeries.C (-(2 : ℂ) / 27) * (R4GC.qC (⇑C6) * R4GC.qC (⇑(Aw ![1, 0])) ^ 6) := by
      show R4GC.qC (⇑(ModularForm.mcast _ _)) = _
      rw [ModularForm.coe_mcast, ModularForm.IsGLPos.coe_smul, R4GC.qC_smul, ModularForm.coe_mul, R4GC.qC_mul,
        R4GC.qC_pow]
    have hΨne : R4GC.qC (⇑Ψ) ≠ 0 := by
      rw [hΨq]; exact mul_ne_zero (pow_ne_zero _ hRne) (pow_ne_zero _ hB0')
    have hbΨ : R4GC.qC (⇑Ψ) = R4GC.ιB ι ((R ![1, 0]) ^ 6 * b₀ ^ 6) := by
      rw [hΨq, hRq0', hb₀', map_mul, map_pow, map_pow]
    have hcoef : -(HahnSeries.C (ι (864 : L)⁻¹) : LaurentSeries ℂ) * 64 = HahnSeries.C (-(2 : ℂ) / 27) := by
      rw [map_inv₀, map_ofNat, ← map_ofNat (HahnSeries.C (Γ := ℤ) (R := ℂ)) 64, ← map_neg, ← map_mul]
      congr 1; norm_num
    have hz : R4GC.ιB ι (-(HahnSeries.C ((864 : L)⁻¹) * (ModularCurve.tateBase L (q * ℓ)).c₆ *
          (2 * X ![1, 0]) ^ 6 / (R ![1, 0]) ^ 6)) * R4GC.qC (⇑Ψ) = R4GC.qC (⇑Φ) := by
      rw [hΨq, hΦq, hRq0', ← hXB0', hC6', map_neg, map_div₀, map_mul, map_mul, map_pow, map_pow, map_mul,
        map_ofNat, hιC]
      have key : ∀ (c a x r b : LaurentSeries ℂ), r ≠ 0 →
          -(c * a * (2 * x) ^ 6 / r ^ 6) * (r ^ 6 * b ^ 6) = (-c * 64) * (a * (x * b) ^ 6) := by
        intro c a x r b hr
        field_simp
        ring
      rw [key _ _ _ _ _ (by rw [← hRq0']; exact hRne), hcoef]
    exact ⟨⟨_, R4GC.mem_KL_of_ιB_mul_qC_eq ι Φ Ψ hΨne _ hbΨ _ hz⟩, rfl⟩
  ·
    intro v w hv0 hw0
    obtain ⟨hBv, ⟨bv, hbv⟩, hXBv, hRqv⟩ := hv v hv0
    have hRq0' : R4GC.qC (⇑(Rw ![1, 0])) = R4GC.ιB ι (R ![1, 0]) := by simp only [hRdef]; exact hRq0
    have hXB0' : R4GC.ιB ι (X ![1, 0]) * R4GC.qC (⇑(Bw ![1, 0])) = R4GC.qC (⇑(Aw ![1, 0])) := by
      simp only [hXdef]; exact hXB0
    have hb₀' : R4GC.qC (⇑(Bw ![1, 0])) = R4GC.ιB ι b₀ := hb₀
    have hB0' : R4GC.qC (⇑(Bw ![1, 0])) ≠ 0 := hB0
    have hRqv' : R4GC.qC (⇑(Rw v)) = R4GC.ιB ι (R v) := by simp only [hRdef]; exact hRqv
    have hXBv' : R4GC.ιB ι (X v) * R4GC.qC (⇑(Bw v)) = R4GC.qC (⇑(Aw v)) := by
      simp only [hXdef]; exact hXBv
    have hbv' : R4GC.qC (⇑(Bw v)) = R4GC.ιB ι bv := hbv
    have hBv' : R4GC.qC (⇑(Bw v)) ≠ 0 := hBv
    have hRne : R4GC.qC (⇑(Rw ![1, 0])) ≠ 0 := by
      rw [hRq0']; exact fun e => hR0 (R4GC.ιB_injective ι (by rw [e, map_zero]))
    have hRιne : R4GC.ιB ι (R ![1, 0]) ≠ 0 := by rw [← hRq0']; exact hRne
    have hιC : ∀ a : L, R4GC.ιB ι (HahnSeries.C a) = HahnSeries.C (ι a) := fun a => by
      rw [HahnSeries.C_apply, R4GC.ιB, coeffMap_single, HahnSeries.C_apply]
    have hu : ((u⁻¹ : (LaurentSeries L)ˣ) : LaurentSeries L) = 2 * X ![1, 0] / R ![1, 0] := by
      rw [Units.val_inv_eq_inv_val, hudef, Units.val_mk0, inv_div]
    have hr : (HahnSeries.C (-(12 : L)⁻¹) : LaurentSeries L) = -HahnSeries.C ((12 : L)⁻¹) := map_neg _ _
    have hs : (HahnSeries.C (-(2 : L)⁻¹) : LaurentSeries L) = -HahnSeries.C ((2 : L)⁻¹) := map_neg _ _
    have h2inv : HahnSeries.C ((2 : L)⁻¹) * (2 : LaurentSeries L) = 1 := by
      rw [← map_ofNat (HahnSeries.C (Γ := ℤ) (R := L)) 2, ← map_mul, inv_mul_cancel₀ (by norm_num), map_one]
    have h24 : (HahnSeries.C ((2 : L)⁻¹) : LaurentSeries L) * HahnSeries.C ((12 : L)⁻¹) = HahnSeries.C ((24 : L)⁻¹) := by
      rw [← map_mul]; congr 1; norm_num
    refine ⟨?_, ?_⟩
    ·
      have hval : ((ModularCurve.cuspData L (q * ℓ) ξu v w).variableChange
            (⟨u, HahnSeries.C (-(12 : L)⁻¹), HahnSeries.C (-(2 : L)⁻¹), HahnSeries.C ((24 : L)⁻¹)⟩ :
              WeierstrassCurve.VariableChange (LaurentSeries L))).xP =
          (2 * X ![1, 0] / R ![1, 0]) ^ 2 * X v := by
        rw [ModularCurve.LevelPData.variableChange_xP, ModularCurve.cuspData_xP]
        show ((u⁻¹ : (LaurentSeries L)ˣ) : LaurentSeries L) ^ 2 * _ = _
        rw [hu]
        simp only [hXdef, hr, sub_neg_eq_add]
      rw [hval]
      let Ψ : ModularForm (R4GC.Γ (q * ℓ) M') 18 :=
        ModularForm.mcast (by norm_num) ((((Rw ![1, 0]).pow 2).mul ((Bw ![1, 0]).pow 2)).mul (Bw v))
      let Φ : ModularForm (R4GC.Γ (q * ℓ) M') 18 :=
        ModularForm.mcast (by norm_num) ((4 : ℂ) • ((Aw v).mul ((Aw ![1, 0]).pow 2)))
      have hΨq : R4GC.qC (⇑Ψ) = R4GC.qC (⇑(Rw ![1, 0])) ^ 2 * R4GC.qC (⇑(Bw ![1, 0])) ^ 2 * R4GC.qC (⇑(Bw v)) := by
        show R4GC.qC (⇑(ModularForm.mcast _ _)) = _
        rw [ModularForm.coe_mcast, ModularForm.coe_mul, R4GC.qC_mul, ModularForm.coe_mul, R4GC.qC_mul,
          R4GC.qC_pow, R4GC.qC_pow]
      have hΦq : R4GC.qC (⇑Φ) = HahnSeries.C (4 : ℂ) * (R4GC.qC (⇑(Aw v)) * R4GC.qC (⇑(Aw ![1, 0])) ^ 2) := by
        show R4GC.qC (⇑(ModularForm.mcast _ _)) = _
        rw [ModularForm.coe_mcast, ModularForm.IsGLPos.coe_smul, R4GC.qC_smul, ModularForm.coe_mul, R4GC.qC_mul,
          R4GC.qC_pow]
      have hΨne : R4GC.qC (⇑Ψ) ≠ 0 := by
        rw [hΨq]; exact mul_ne_zero (mul_ne_zero (pow_ne_zero _ hRne) (pow_ne_zero _ hB0')) hBv'
      have hbΨ : R4GC.qC (⇑Ψ) = R4GC.ιB ι ((R ![1, 0]) ^ 2 * b₀ ^ 2 * bv) := by
        rw [hΨq, hRq0', hb₀', hbv', map_mul, map_mul, map_pow, map_pow]
      have hcoef : (HahnSeries.C (4 : ℂ) : LaurentSeries ℂ) = 4 := map_ofNat _ 4
      have hz : R4GC.ιB ι ((2 * X ![1, 0] / R ![1, 0]) ^ 2 * X v) * R4GC.qC (⇑Ψ) = R4GC.qC (⇑Φ) := by
        rw [hΨq, hΦq, hRq0', ← hXB0', ← hXBv', map_mul, map_pow, map_div₀, map_mul, map_ofNat, hcoef]
        have key : ∀ (x₀ r xv b₀ b : LaurentSeries ℂ), r ≠ 0 →
            (2 * x₀ / r) ^ 2 * xv * (r ^ 2 * b₀ ^ 2 * b) = 4 * (xv * b * (x₀ * b₀) ^ 2) := by
          intro x₀ r xv b₀ b hr
          field_simp
          ring
        rw [key _ _ _ _ _ hRιne]
      exact ⟨⟨_, R4GC.mem_KL_of_ιB_mul_qC_eq ι Φ Ψ hΨne _ hbΨ _ hz⟩, rfl⟩
    ·
      have hys : (ModularCurve.cuspPoint L (q * ℓ) ξu v).2 - HahnSeries.C (-(2 : L)⁻¹) * (X v) - HahnSeries.C ((24 : L)⁻¹)
          = HahnSeries.C ((2 : L)⁻¹) * R v := by
        simp only [hXdef, hRdef, hs]
        linear_combination (-(ModularCurve.cuspPoint L (q * ℓ) ξu v).2) * h2inv + h24
      have hval : ((ModularCurve.cuspData L (q * ℓ) ξu v w).variableChange
            (⟨u, HahnSeries.C (-(12 : L)⁻¹), HahnSeries.C (-(2 : L)⁻¹), HahnSeries.C ((24 : L)⁻¹)⟩ :
              WeierstrassCurve.VariableChange (LaurentSeries L))).yP =
          (2 * X ![1, 0] / R ![1, 0]) ^ 3 * (HahnSeries.C ((2 : L)⁻¹) * R v) := by
        rw [ModularCurve.LevelPData.variableChange_yP, ModularCurve.cuspData_yP, ModularCurve.cuspData_xP]
        show ((u⁻¹ : (LaurentSeries L)ˣ) : LaurentSeries L) ^ 3 * _ = _
        rw [hu, ← hys]
        simp only [hXdef, hr, sub_neg_eq_add]
      rw [hval]
      let Ψ : ModularForm (R4GC.Γ (q * ℓ) M') 21 :=
        ModularForm.mcast (by norm_num) (((Rw ![1, 0]).pow 3).mul ((Bw ![1, 0]).pow 3))
      let Φ : ModularForm (R4GC.Γ (q * ℓ) M') 21 :=
        ModularForm.mcast (by norm_num) ((4 : ℂ) • ((Rw v).mul ((Aw ![1, 0]).pow 3)))
      have hΨq : R4GC.qC (⇑Ψ) = R4GC.qC (⇑(Rw ![1, 0])) ^ 3 * R4GC.qC (⇑(Bw ![1, 0])) ^ 3 := by
        show R4GC.qC (⇑(ModularForm.mcast _ _)) = _
        rw [ModularForm.coe_mcast, ModularForm.coe_mul, R4GC.qC_mul, R4GC.qC_pow, R4GC.qC_pow]
      have hΦq : R4GC.qC (⇑Φ) = HahnSeries.C (4 : ℂ) * (R4GC.qC (⇑(Rw v)) * R4GC.qC (⇑(Aw ![1, 0])) ^ 3) := by
        show R4GC.qC (⇑(ModularForm.mcast _ _)) = _
        rw [ModularForm.coe_mcast, ModularForm.IsGLPos.coe_smul, R4GC.qC_smul, ModularForm.coe_mul, R4GC.qC_mul,
          R4GC.qC_pow]
      have hΨne : R4GC.qC (⇑Ψ) ≠ 0 := by
        rw [hΨq]; exact mul_ne_zero (pow_ne_zero _ hRne) (pow_ne_zero _ hB0')
      have hbΨ : R4GC.qC (⇑Ψ) = R4GC.ιB ι ((R ![1, 0]) ^ 3 * b₀ ^ 3) := by
        rw [hΨq, hRq0', hb₀', map_mul, map_pow, map_pow]
      have hcoef : (HahnSeries.C (ι (2 : L)⁻¹) : LaurentSeries ℂ) * 8 = HahnSeries.C (4 : ℂ) := by
        rw [map_inv₀, map_ofNat, ← map_ofNat (HahnSeries.C (Γ := ℤ) (R := ℂ)) 8, ← map_mul]
        congr 1; norm_num
      have hz : R4GC.ιB ι ((2 * X ![1, 0] / R ![1, 0]) ^ 3 * (HahnSeries.C ((2 : L)⁻¹) * R v)) * R4GC.qC (⇑Ψ) =
          R4GC.qC (⇑Φ) := by
        rw [hΨq, hΦq, hRq0', hRqv', ← hXB0', map_mul, map_mul, map_pow, map_div₀, map_mul, map_ofNat, hιC, ← hcoef]
        have key : ∀ (c x₀ r ρ b₀ : LaurentSeries ℂ), r ≠ 0 →
            (2 * x₀ / r) ^ 3 * (c * ρ) * (r ^ 3 * b₀ ^ 3) = (c * 8) * (ρ * (x₀ * b₀) ^ 3) := by
          intro c x₀ r ρ b₀ hr
          field_simp
          ring
        rw [key _ _ _ _ _ hRιne]
      exact ⟨⟨_, R4GC.mem_KL_of_ιB_mul_qC_eq ι Φ Ψ hΨne _ hbΨ _ hz⟩, rfl⟩
