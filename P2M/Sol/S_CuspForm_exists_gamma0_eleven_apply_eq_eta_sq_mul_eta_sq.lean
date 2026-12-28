module

public import Mathlib
public import P2M.Sol.S_ModularForm_etaProductEleven_transform
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CuspForm_exists_gamma0_eleven_apply_eq_eta_sq_mul_eta_sq
attribute [-simp] ModularForm.val_heckeDiagMatrix ModularForm.heckeU_zero ModularForm.heckeU_zero_left ModularForm.heckeT_zero ModularForm.val_heckeMatrix ModularForm.heckeMatrix_zero ModularForm.heckeT_zero_left ModularForm.heckeDiagMatrix_zero ModularForm.val_upperTriangularGL

set_option autoImplicit false

p2m_open "Set Function Complex Function.Complex ModularForm~etaProductEleven_pow_twelve_smul~etaProductEleven_fricke CongruenceSubgroup Filter"

open UpperHalfPlane hiding I

open scoped Real ModularForm MatrixGroups Topology Manifold

local notation "𝕢" => Periodic.qParam

local notation "ℍₒ" => upperHalfPlaneSet

noncomputable section

namespace ModularCurve

noncomputable def etaProductEleven (z : ℂ) : ℂ := η z ^ 2 * η (11 * z) ^ 2

lemma mem_upperHalfPlaneSet_eleven_mul {z : ℂ} (hz : z ∈ ℍₒ) : (11 : ℂ) * z ∈ ℍₒ := by
  have hz' : 0 < z.im := hz
  have h11 : ((11 : ℂ) * z).im = 11 * z.im := by
    simp [Complex.mul_im]
  show 0 < ((11 : ℂ) * z).im
  rw [h11]
  positivity

private theorem etaProductEleven_ne_zero {z : ℂ} (hz : z ∈ ℍₒ) : etaProductEleven z ≠ 0 :=
  mul_ne_zero (pow_ne_zero 2 (eta_ne_zero hz))
    (pow_ne_zero 2 (eta_ne_zero (mem_upperHalfPlaneSet_eleven_mul hz)))

theorem differentiableAt_etaProductEleven {z : ℂ} (hz : z ∈ ℍₒ) :
    DifferentiableAt ℂ etaProductEleven z := by
  refine DifferentiableAt.mul ?_ ?_
  · exact (differentiableAt_eta_of_mem_upperHalfPlaneSet hz).pow 2
  · exact (((differentiableAt_eta_of_mem_upperHalfPlaneSet
      (mem_upperHalfPlaneSet_eleven_mul hz)).comp z (by fun_prop)).pow 2)

def EtaProductIsCuspForm : Prop :=
  ∃ f : CuspForm (Gamma0 11) 2, ∀ z : ℍ, f z = etaProductEleven z

end ModularCurve

namespace ModularCurve

lemma csqrt_sq {w : ℂ} (hw : w ≠ 0) : Complex.sqrt w ^ 2 = w := by
  rw [sqrt_eq_exp hw, ← Complex.exp_nat_mul]
  rw [show ((2 : ℕ) : ℂ) * (Complex.log w / 2) = Complex.log w by push_cast; ring]
  exact Complex.exp_log hw

theorem eta_sq_S {w : ℂ} (hw : w ∈ ℍₒ) :
    η (-1 / w) ^ 2 = -Complex.I * w * η w ^ 2 := by
  have hw0 : w ≠ 0 := by
    rintro rfl
    simp only [mem_setOf_eq, Complex.zero_im, lt_self_iff_false] at hw
  have h := eta_comp_eq_csqrt_I_inv hw
  simp only [Function.comp_apply, Pi.smul_apply, Pi.mul_apply, smul_eq_mul] at h
  rw [h, mul_pow, mul_pow, inv_pow, csqrt_sq Complex.I_ne_zero, csqrt_sq hw0, Complex.inv_I]
  ring

theorem etaProductEleven_fricke {w : ℂ} (hw : w ∈ ℍₒ) :
    etaProductEleven (-1 / (11 * w)) = -(11 * w ^ 2) * etaProductEleven w := by
  have hw0 : w ≠ 0 := by
    rintro rfl
    simp only [mem_setOf_eq, Complex.zero_im, lt_self_iff_false] at hw
  have h11w : (11 : ℂ) * w ∈ ℍₒ := mem_upperHalfPlaneSet_eleven_mul hw
  have key : (11 : ℂ) * (-1 / (11 * w)) = -1 / w := by
    field_simp
  rw [etaProductEleven, key, eta_sq_S h11w, eta_sq_S hw, etaProductEleven]
  rw [show -Complex.I * ((11 : ℂ) * w) * η ((11 : ℂ) * w) ^ 2 * (-Complex.I * w * η w ^ 2)
      = Complex.I ^ 2 * ((11 : ℂ) * w ^ 2) * (η w ^ 2 * η ((11 : ℂ) * w) ^ 2) by ring,
    Complex.I_sq]
  ring

lemma Gamma0_one_eq_top : (Gamma0 1 : Subgroup SL(2, ℤ)) = ⊤ := by
  ext A
  simp [CongruenceSubgroup.Gamma0_mem, eq_iff_true_of_subsingleton]

lemma coe_Gamma0_one_eq_SL :
    ((Gamma0 1 : Subgroup SL(2, ℤ)) : Subgroup (GL (Fin 2) ℝ)) = 𝒮ℒ := by
  rw [Gamma0_one_eq_top]
  ext x
  simp [Subgroup.mem_map]

def transportCuspForm {Γ₁ Γ₂ : Subgroup (GL (Fin 2) ℝ)} {k : ℤ} (h : Γ₁ = Γ₂) (f : CuspForm Γ₁ k) :
    CuspForm Γ₂ k := h ▸ f

@[scoped simp] lemma transportCuspForm_coe {Γ₁ Γ₂ : Subgroup (GL (Fin 2) ℝ)} {k : ℤ} (h : Γ₁ = Γ₂)
    (f : CuspForm Γ₁ k) : ⇑(transportCuspForm h f) = ⇑f := by subst h; rfl

def deltaGamma0 : CuspForm (Gamma0 1) 12 :=
  transportCuspForm coe_Gamma0_one_eq_SL.symm CuspForm.discriminant

@[scoped simp] lemma deltaGamma0_coe : ⇑deltaGamma0 = ModularForm.discriminant := by
  simp [deltaGamma0]

private lemma eleven_mul_one_dvd : 11 * 1 ∣ 11 := by norm_num

def deltaEleven : CuspForm (Gamma0 11) 12 :=
  (CuspForm.exists_gamma0_apply_eq_eta_mul_pow_twentyfour 11).choose

lemma deltaEleven_apply (τ : ℍ) : deltaEleven τ = η ((11 : ℂ) * τ) ^ 24 := by
  have h := (CuspForm.exists_gamma0_apply_eq_eta_mul_pow_twentyfour 11).choose_spec τ
  first
    | simpa using h
    | (simpa using (h :))
    | (simpa [Function.comp_def] using h)
    | exact h
    | (have h__ := h; (try simp at h__); (try simp); exact h__)

def deltaElevenFun : ℍ → ℂ := ⇑deltaEleven

lemma deltaElevenFun_apply (τ : ℍ) :
    deltaElevenFun τ = η ((11 : ℂ) * τ) ^ 24 :=
  deltaEleven_apply τ

lemma etaProductEleven_pow_twelve (τ : ℍ) :
    etaProductEleven (τ : ℂ) ^ 12 = ModularForm.discriminant τ * deltaElevenFun τ := by
  rw [deltaElevenFun_apply, etaProductEleven]
  show (η (τ : ℂ) ^ 2 * η ((11 : ℂ) * τ) ^ 2) ^ 12 = η (τ : ℂ) ^ 24 * η ((11 : ℂ) * τ) ^ 24
  ring

private lemma mem_Gamma0_one (γ : SL(2, ℤ)) : γ ∈ Gamma0 1 := by
  rw [Gamma0_mem]
  exact Subsingleton.elim _ _

lemma discriminant_smul (γ : SL(2, ℤ)) (τ : ℍ) :
    ModularForm.discriminant (γ • τ) = denom γ τ ^ (12 : ℤ) * ModularForm.discriminant τ := by
  have h := SlashInvariantForm.slash_action_eqn_SL'' deltaGamma0 (mem_Gamma0_one γ) τ
  rwa [deltaGamma0_coe] at h

lemma deltaElevenFun_smul {γ : SL(2, ℤ)} (hγ : γ ∈ Gamma0 11) (τ : ℍ) :
    deltaElevenFun (γ • τ) = denom γ τ ^ (12 : ℤ) * deltaElevenFun τ :=
  SlashInvariantForm.slash_action_eqn_SL'' deltaEleven hγ τ

theorem etaProductEleven_pow_twelve_smul {γ : SL(2, ℤ)} (hγ : γ ∈ Gamma0 11) (τ : ℍ) :
    etaProductEleven ((γ • τ : ℍ) : ℂ) ^ 12
      = denom γ τ ^ (24 : ℤ) * etaProductEleven (τ : ℂ) ^ 12 := by
  calc etaProductEleven ((γ • τ : ℍ) : ℂ) ^ 12
      = ModularForm.discriminant (γ • τ) * deltaElevenFun (γ • τ) :=
        etaProductEleven_pow_twelve (γ • τ)
    _ = (denom γ τ ^ (12 : ℤ) * denom γ τ ^ (12 : ℤ))
          * (ModularForm.discriminant τ * deltaElevenFun τ) := by
        rw [discriminant_smul γ τ, deltaElevenFun_smul hγ τ]; ring
    _ = denom γ τ ^ (24 : ℤ) * etaProductEleven (τ : ℂ) ^ 12 := by
        rw [← zpow_add₀ (denom_ne_zero _ τ), etaProductEleven_pow_twelve τ]
        norm_num

private lemma finite_twelfthRoots : {x : ℂ | x ^ 12 = 1}.Finite := by
  have hsub : {x : ℂ | x ^ 12 = 1}
      ⊆ {x : ℂ | Polynomial.IsRoot (Polynomial.X ^ 12 - Polynomial.C 1 : Polynomial ℂ) x} := by
    intro x hx
    simp only [mem_setOf_eq, Polynomial.IsRoot, Polynomial.eval_sub, Polynomial.eval_pow,
      Polynomial.eval_X, Polynomial.eval_C]
    rw [Set.mem_setOf_eq] at hx
    rw [hx]
    ring
  exact (Polynomial.finite_setOf_isRoot
    (Polynomial.X_pow_sub_C_ne_zero (n := 12) (by norm_num) 1)).subset hsub

private noncomputable def etaRatio (γ : SL(2, ℤ)) (τ : ℍ) : ℂ :=
  etaProductEleven ((γ • τ : ℍ) : ℂ) / (denom γ τ ^ (2 : ℤ) * etaProductEleven (τ : ℂ))

private lemma etaRatio_den_ne_zero (γ : SL(2, ℤ)) (τ : ℍ) :
    denom γ τ ^ (2 : ℤ) * etaProductEleven (τ : ℂ) ≠ 0 :=
  mul_ne_zero (zpow_ne_zero _ (denom_ne_zero _ τ)) (etaProductEleven_ne_zero τ.2)

private lemma etaRatio_pow_twelve {γ : SL(2, ℤ)} (hγ : γ ∈ Gamma0 11) (τ : ℍ) :
    etaRatio γ τ ^ 12 = 1 := by
  rw [etaRatio, div_pow, mul_pow, etaProductEleven_pow_twelve_smul hγ τ]
  rw [show ((denom γ τ ^ (2 : ℤ)) ^ (12 : ℕ)) = denom γ τ ^ (24 : ℤ) by
    rw [← zpow_natCast (denom γ τ ^ (2 : ℤ)) 12, ← zpow_mul]; norm_num]
  rw [div_eq_one_iff_eq (by
    exact mul_ne_zero (zpow_ne_zero _ (denom_ne_zero _ τ))
      (pow_ne_zero _ (etaProductEleven_ne_zero τ.2)))]

private lemma continuousOn_etaProductEleven : ContinuousOn etaProductEleven ℍₒ :=
  fun _ hw => (differentiableAt_etaProductEleven hw).continuousAt.continuousWithinAt

private lemma continuous_etaRatio (γ : SL(2, ℤ)) : Continuous (etaRatio γ) := by
  have hsmul : Continuous fun τ : ℍ => ((γ • τ : ℍ) : ℂ) :=
    UpperHalfPlane.continuous_coe.comp (continuous_const_smul (γ : GL (Fin 2) ℝ))
  apply Continuous.div
  ·

    exact continuousOn_etaProductEleven.comp_continuous hsmul fun τ => (γ • τ).2
  ·
    apply Continuous.mul
    · have hden : Continuous fun τ : ℍ => denom γ (τ : ℂ) := by
        simp only [UpperHalfPlane.denom]
        fun_prop
      exact hden.zpow₀ 2 fun τ => Or.inl (denom_ne_zero _ τ)
    · exact continuousOn_etaProductEleven.comp_continuous UpperHalfPlane.continuous_coe
        fun τ => τ.2
  · exact fun τ => etaRatio_den_ne_zero γ τ

private noncomputable def etaMultiplier (γ : SL(2, ℤ)) : ℂ := etaRatio γ UpperHalfPlane.I

private lemma etaRatio_eq_etaMultiplier {γ : SL(2, ℤ)} (hγ : γ ∈ Gamma0 11) (τ : ℍ) :
    etaRatio γ τ = etaMultiplier γ := by
  refine IsPreconnected.constant_of_mapsTo (T := {x : ℂ | x ^ 12 = 1}) (isPreconnected_univ)
    finite_twelfthRoots.isDiscrete (continuous_etaRatio γ).continuousOn
    (fun u _ => ?_) (mem_univ τ) (mem_univ UpperHalfPlane.I)
  exact etaRatio_pow_twelve hγ u

private theorem etaProductEleven_smul {γ : SL(2, ℤ)} (hγ : γ ∈ Gamma0 11) (τ : ℍ) :
    etaProductEleven ((γ • τ : ℍ) : ℂ)
      = etaMultiplier γ * (denom γ τ ^ (2 : ℤ) * etaProductEleven (τ : ℂ)) := by
  rw [← etaRatio_eq_etaMultiplier hγ τ, etaRatio, div_mul_cancel₀]
  exact etaRatio_den_ne_zero γ τ

private theorem etaProduct_slash_eq {γ : SL(2, ℤ)} (hγ : γ ∈ Gamma0 11) :
    (fun τ : ℍ => etaProductEleven (τ : ℂ)) ∣[(2 : ℤ)] γ
      = etaMultiplier γ • fun τ : ℍ => etaProductEleven (τ : ℂ) := by
  ext τ
  have hd : denom γ τ ^ (2 : ℤ) * (denom γ τ ^ (2 : ℤ))⁻¹ = 1 :=
    mul_inv_cancel₀ (zpow_ne_zero _ (denom_ne_zero _ τ))
  rw [SL_slash_apply]
  simp only [Pi.smul_apply, smul_eq_mul]
  rw [etaProductEleven_smul hγ τ, zpow_neg]
  linear_combination (etaMultiplier γ * etaProductEleven (τ : ℂ)) * hd

private theorem etaMultiplier_mul {γ₁ γ₂ : SL(2, ℤ)} (h₁ : γ₁ ∈ Gamma0 11) (h₂ : γ₂ ∈ Gamma0 11) :
    etaMultiplier (γ₁ * γ₂) = etaMultiplier γ₁ * etaMultiplier γ₂ := by
  have key : (etaMultiplier (γ₁ * γ₂)) • (fun τ : ℍ => etaProductEleven (τ : ℂ))
      = (etaMultiplier γ₁ * etaMultiplier γ₂) • (fun τ : ℍ => etaProductEleven (τ : ℂ)) := by
    rw [← etaProduct_slash_eq (mul_mem h₁ h₂), SlashAction.slash_mul, etaProduct_slash_eq h₁,
      ModularForm.SL_smul_slash, etaProduct_slash_eq h₂, smul_smul]
  have h := congr_fun key UpperHalfPlane.I
  simp only [Pi.smul_apply] at h
  exact mul_right_cancel₀ (etaProductEleven_ne_zero UpperHalfPlane.I.2) h

private lemma neg_one_mem_Gamma0 : (-1 : SL(2, ℤ)) ∈ Gamma0 11 := by
  rw [Gamma0_mem]
  simp

end ModularCurve
p2m_reactivate "P2MW.S_CuspForm_exists_gamma0_eleven_apply_eq_eta_sq_mul_eta_sq.ModularCurve"

namespace ModularCurve

theorem etaProductEleven_pow_twelve_classical (τ : ℍ) :
    etaProductEleven (τ : ℂ) ^ 12 = ModularForm.discriminant τ * deltaEleven τ :=
  etaProductEleven_pow_twelve τ

theorem mdifferentiable_etaProductEleven :
    MDifferentiable 𝓘(ℂ) 𝓘(ℂ) (fun τ : ℍ => etaProductEleven (τ : ℂ)) := by
  rw [UpperHalfPlane.mdifferentiable_iff]
  refine DifferentiableOn.congr (f := etaProductEleven)
    (fun z hz => (differentiableAt_etaProductEleven hz).differentiableWithinAt)
    (fun z hz => ?_)
  simp [Function.comp_apply, ofComplex_apply_of_im_pos hz]

def EtaProductVanishesAtCusps : Prop :=
  ∀ ⦃c : OnePoint ℝ⦄, IsCusp c ((Gamma0 11 : Subgroup SL(2, ℤ)) : Subgroup (GL (Fin 2) ℝ)) →
    OnePoint.IsZeroAt c (fun τ : ℍ => etaProductEleven (τ : ℂ)) 2

end ModularCurve
p2m_reactivate "P2MW.S_CuspForm_exists_gamma0_eleven_apply_eq_eta_sq_mul_eta_sq.ModularCurve"

namespace ModularCurve

namespace Gamma0Eleven

open Matrix CongruenceSubgroup Subgroup
open scoped MatrixGroups Pointwise

scoped instance fact_prime_eleven_gamma0Gens : Fact (Nat.Prime 11) := ⟨by norm_num⟩

def repOfLabel : Option (ZMod 11) → SL(2, ℤ)
  | none => 1
  | some k => ⟨!![0, -1; 1, (k.val : ℤ)], by simp [Matrix.det_fin_two_of]⟩

@[scoped simp] lemma repOfLabel_none : repOfLabel none = 1 := rfl

@[scoped simp] lemma repOfLabel_some_one_zero (k : ZMod 11) : repOfLabel (some k) 1 0 = 1 := rfl

@[scoped simp] lemma repOfLabel_some_one_one (k : ZMod 11) :
    repOfLabel (some k) 1 1 = (k.val : ℤ) := rfl

@[scoped simp] lemma one_apply_one_zero : (1 : SL(2, ℤ)) 1 0 = 0 := rfl

@[scoped simp] lemma one_apply_one_one : (1 : SL(2, ℤ)) 1 1 = 1 := rfl

private def label (g : SL(2, ℤ)) : Option (ZMod 11) :=
  if (g 1 0 : ZMod 11) = 0 then none
  else some ((g 1 1 : ZMod 11) / (g 1 0 : ZMod 11))

private lemma intCast_val (k : ZMod 11) : (((k.val : ℕ) : ℤ) : ZMod 11) = k := by
  exact_mod_cast ZMod.natCast_rightInverse k

private def schreierGen (l : Option (ZMod 11)) (s : SL(2, ℤ)) : SL(2, ℤ) :=
  repOfLabel l * s * (repOfLabel (label (repOfLabel l * s)))⁻¹

end Gamma0Eleven
p2m_reactivate "P2MW.S_CuspForm_exists_gamma0_eleven_apply_eq_eta_sq_mul_eta_sq.ModularCurve P2MW.S_CuspForm_exists_gamma0_eleven_apply_eq_eta_sq_mul_eta_sq.ModularCurve.Gamma0Eleven"

end ModularCurve
p2m_reactivate "P2MW.S_CuspForm_exists_gamma0_eleven_apply_eq_eta_sq_mul_eta_sq.ModularCurve P2MW.S_CuspForm_exists_gamma0_eleven_apply_eq_eta_sq_mul_eta_sq.ModularCurve.Gamma0Eleven"

namespace ModularCurve

private lemma neg_eq_neg_one_mul (g : SL(2, ℤ)) : -g = -1 * g := by
  apply Subtype.ext
  simp only [Matrix.SpecialLinearGroup.coe_neg, Matrix.SpecialLinearGroup.coe_one]
  exact (neg_one_mul _).symm

private lemma neg_mem_Gamma0 {g : SL(2, ℤ)} (hg : g ∈ Gamma0 11) : -g ∈ Gamma0 11 := by
  rw [neg_eq_neg_one_mul]
  exact mul_mem neg_one_mem_Gamma0 hg

section Fricke

private lemma sqrt_eleven_mul_I_sq : ((Real.sqrt 11 : ℂ) * Complex.I) ^ 2 = -11 := by
  rw [mul_pow, Complex.I_sq, ← Complex.ofReal_pow, Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 11)]
  norm_num

private lemma etaMultiplier_eq_one_of_apply_eq_aux (γ : SL(2, ℤ))
    (hsym : γ 1 0 = 11 * γ 0 1) (hA : 0 < γ 0 0) : etaMultiplier γ = 1 := by

  have hdet : γ 0 0 * γ 1 1 - γ 0 1 * γ 1 0 = 1 := by
    have h2 := γ.2
    rw [Matrix.det_fin_two] at h2
    exact h2
  have hAD : (γ 0 0 : ℤ) * γ 1 1 = 1 + 11 * γ 0 1 ^ 2 := by
    linear_combination hdet + γ 0 1 * hsym

  have hγ : γ ∈ Gamma0 11 := by
    rw [Gamma0_mem, hsym]
    push_cast
    exact mul_eq_zero_of_left (by decide +kernel) _

  have hADc : ((γ 0 0 : ℤ) : ℂ) * ((γ 1 1 : ℤ) : ℂ) = 1 + 11 * ((γ 0 1 : ℤ) : ℂ) ^ 2 := by
    exact_mod_cast congrArg (fun n : ℤ => (n : ℂ)) hAD
  have hsymc : ((γ 1 0 : ℤ) : ℂ) = 11 * ((γ 0 1 : ℤ) : ℂ) := by exact_mod_cast hsym
  have hAne : ((γ 0 0 : ℤ) : ℂ) ≠ 0 := by
    exact_mod_cast (Int.cast_ne_zero (α := ℂ)).mpr hA.ne'

  obtain ⟨s, hs_def⟩ : ∃ s : ℂ, s = (Real.sqrt 11 : ℂ) * Complex.I := ⟨_, rfl⟩
  have hs2 : s ^ 2 = -11 := by rw [hs_def]; exact sqrt_eleven_mul_I_sq

  obtain ⟨z₀, hz₀_def⟩ :
      ∃ z : ℂ, z = (-(11 * ((γ 0 1 : ℤ) : ℂ)) + s) / (11 * ((γ 0 0 : ℤ) : ℂ)) := ⟨_, rfl⟩
  have h11A : (11 : ℂ) * ((γ 0 0 : ℤ) : ℂ) ≠ 0 := mul_ne_zero (by norm_num) hAne
  have hz₀_mul : 11 * ((γ 0 0 : ℤ) : ℂ) * z₀ = -(11 * ((γ 0 1 : ℤ) : ℂ)) + s := by
    rw [hz₀_def]
    field_simp

  have hz₀ : z₀ ∈ ℍₒ := by
    show (0 : ℝ) < z₀.im
    have hnum : (-(11 * ((γ 0 1 : ℤ) : ℂ)) + s).im = Real.sqrt 11 := by
      rw [hs_def]
      simp
    have hden : (11 : ℂ) * ((γ 0 0 : ℤ) : ℂ) = (((11 * γ 0 0 : ℤ)) : ℂ) := by push_cast; ring
    rw [hz₀_def, hden, Complex.div_intCast_im, hnum]
    apply div_pos (Real.sqrt_pos.mpr (by norm_num))
    exact_mod_cast Int.mul_pos (by norm_num) hA
  have hz₀ne : z₀ ≠ 0 := by
    intro h
    rw [h] at hz₀
    simp only [Set.mem_setOf_eq, Complex.zero_im, lt_self_iff_false] at hz₀

  have key1 : 11 * ((γ 0 0 : ℤ) : ℂ) * z₀ ^ 2 + 22 * ((γ 0 1 : ℤ) : ℂ) * z₀
      + ((γ 1 1 : ℤ) : ℂ) = 0 := by
    apply mul_left_cancel₀ h11A
    rw [mul_zero]
    calc 11 * ((γ 0 0 : ℤ) : ℂ)
          * (11 * ((γ 0 0 : ℤ) : ℂ) * z₀ ^ 2 + 22 * ((γ 0 1 : ℤ) : ℂ) * z₀ + ((γ 1 1 : ℤ) : ℂ))
        = (11 * ((γ 0 0 : ℤ) : ℂ) * z₀) ^ 2
            + 22 * ((γ 0 1 : ℤ) : ℂ) * (11 * ((γ 0 0 : ℤ) : ℂ) * z₀)
            + 11 * (((γ 0 0 : ℤ) : ℂ) * ((γ 1 1 : ℤ) : ℂ)) := by ring
      _ = (-(11 * ((γ 0 1 : ℤ) : ℂ)) + s) ^ 2
            + 22 * ((γ 0 1 : ℤ) : ℂ) * (-(11 * ((γ 0 1 : ℤ) : ℂ)) + s)
            + 11 * (1 + 11 * ((γ 0 1 : ℤ) : ℂ) ^ 2) := by rw [hz₀_mul, hADc]
      _ = 0 := by linear_combination hs2

  have key2 : (11 * ((γ 0 1 : ℤ) : ℂ) * z₀ + ((γ 1 1 : ℤ) : ℂ)) ^ 2 = -(11 * z₀ ^ 2) := by

    have h1 : 11 * ((γ 0 1 : ℤ) : ℂ) * z₀ + ((γ 1 1 : ℤ) : ℂ) = -(z₀ * s) := by
      linear_combination key1 - z₀ * hz₀_mul
    rw [h1, neg_sq, mul_pow, hs2]
    ring

  have hden : 11 * ((γ 0 1 : ℤ) : ℂ) * z₀ + ((γ 1 1 : ℤ) : ℂ) ≠ 0 := by
    intro h
    have h0 : (11 : ℂ) * z₀ ^ 2 = 0 := by
      linear_combination key2 - (11 * ((γ 0 1 : ℤ) : ℂ) * z₀ + ((γ 1 1 : ℤ) : ℂ)) * h
    exact (mul_ne_zero (by norm_num) (pow_ne_zero 2 hz₀ne)) h0
  have h11z : (11 : ℂ) * z₀ ≠ 0 := mul_ne_zero (by norm_num) hz₀ne

  set τ₀ : ℍ := ⟨z₀, hz₀⟩
  have hcoe : (τ₀ : ℂ) = z₀ := rfl

  have hsmul : ((γ • τ₀ : ℍ) : ℂ) = -1 / (11 * z₀) := by
    rw [UpperHalfPlane.coe_specialLinearGroup_apply]
    simp only [eq_intCast]
    push_cast
    rw [hcoe, hsymc, div_eq_div_iff hden h11z]
    linear_combination key1

  have hdenom : UpperHalfPlane.denom γ τ₀ = 11 * ((γ 0 1 : ℤ) : ℂ) * z₀ + ((γ 1 1 : ℤ) : ℂ) := by
    rw [ModularGroup.denom_apply, hcoe, hsymc]

  have hlaw := etaProductEleven_smul hγ τ₀
  rw [hsmul, hcoe, etaProductEleven_fricke hz₀, hdenom] at hlaw
  rw [show (2 : ℤ) = ((2 : ℕ) : ℤ) from rfl, zpow_natCast, key2] at hlaw

  have hX : -(11 * z₀ ^ 2) * etaProductEleven z₀ ≠ 0 := by
    apply mul_ne_zero
    · simpa using mul_ne_zero (show (11 : ℂ) ≠ 0 by norm_num) (pow_ne_zero 2 hz₀ne)
    · exact etaProductEleven_ne_zero hz₀
  have h1 : (1 : ℂ) * (-(11 * z₀ ^ 2) * etaProductEleven z₀)
      = etaMultiplier γ * (-(11 * z₀ ^ 2) * etaProductEleven z₀) := by
    rw [one_mul]
    exact hlaw
  exact (mul_right_cancel₀ hX h1).symm

end Fricke
p2m_reactivate "P2MW.S_CuspForm_exists_gamma0_eleven_apply_eq_eta_sq_mul_eta_sq.ModularCurve P2MW.S_CuspForm_exists_gamma0_eleven_apply_eq_eta_sq_mul_eta_sq.ModularCurve.Gamma0Eleven"

section Generators

open ModularCurve.Gamma0Eleven

private lemma eq_one_of_mul_left {g h : SL(2, ℤ)} (hg : g ∈ Gamma0 11) (hh : h ∈ Gamma0 11)
    (h1 : etaMultiplier (h * g) = 1) (h2 : etaMultiplier h = 1) : etaMultiplier g = 1 := by
  rw [etaMultiplier_mul hh hg, h2, one_mul] at h1
  exact h1

private lemma eq_one_of_mul_right {g h : SL(2, ℤ)} (hg : g ∈ Gamma0 11) (hh : h ∈ Gamma0 11)
    (h1 : etaMultiplier (g * h) = 1) (h2 : etaMultiplier h = 1) : etaMultiplier g = 1 := by
  rw [etaMultiplier_mul hg hh, h2, mul_one] at h1
  exact h1

private lemma schreierGen_T_eq_one : ∀ k : ZMod 11, k ≠ 10 →
    schreierGen (some k) ModularGroup.T = 1 := by decide +kernel

end Generators
p2m_reactivate "P2MW.S_CuspForm_exists_gamma0_eleven_apply_eq_eta_sq_mul_eta_sq.ModularCurve P2MW.S_CuspForm_exists_gamma0_eleven_apply_eq_eta_sq_mul_eta_sq.ModularCurve.Gamma0Eleven"

private theorem _root_.ModularCurve.etaProductEleven_transform {γ : SL(2, ℤ)} (hγ : γ ∈ Gamma0 11) (τ : ℍ) :
    etaProductEleven ((γ • τ : ℍ) : ℂ)
      = UpperHalfPlane.denom γ τ ^ (2 : ℤ) * etaProductEleven (τ : ℂ) :=
  ModularForm.etaProductEleven_transform hγ τ

p2m_export "ModularCurve" "etaProductEleven_transform"

theorem etaProductEleven_slash_invariant {γ : SL(2, ℤ)} (hγ : γ ∈ Gamma0 11) :
    (fun τ : ℍ => etaProductEleven (τ : ℂ)) ∣[(2 : ℤ)] γ
      = fun τ : ℍ => etaProductEleven (τ : ℂ) := by
  ext τ
  rw [SL_slash_apply, etaProductEleven_transform hγ τ, zpow_neg, mul_comm,
    inv_mul_cancel_left₀ (zpow_ne_zero _ (denom_ne_zero _ τ))]

theorem etaProductIsCuspForm_of_vanishesAtCusps (hcusp : EtaProductVanishesAtCusps) :
    EtaProductIsCuspForm := by
  refine ⟨{ toFun := fun τ : ℍ => etaProductEleven (τ : ℂ)
            slash_action_eq' := ?_
            holo' := mdifferentiable_etaProductEleven
            zero_at_cusps' := fun {c} hc => hcusp hc }, fun z => rfl⟩
  intro g hg
  obtain ⟨γ, hγ, rfl⟩ := Subgroup.mem_map.mp hg
  exact etaProductEleven_slash_invariant hγ

end ModularCurve
p2m_reactivate "P2MW.S_CuspForm_exists_gamma0_eleven_apply_eq_eta_sq_mul_eta_sq.ModularCurve P2MW.S_CuspForm_exists_gamma0_eleven_apply_eq_eta_sq_mul_eta_sq.ModularCurve.Gamma0Eleven"

namespace ModularCurve

open OnePoint Matrix.SpecialLinearGroup

lemma tendsto_zero_of_pow_tendsto_zero {α : Type*} {l : Filter α} {g : α → ℂ} {n : ℕ}
    (h : Tendsto (fun x => g x ^ n) l (𝓝 0)) : Tendsto g l (𝓝 0) := by
  rw [NormedAddGroup.tendsto_nhds_zero] at h ⊢
  intro ε hε
  filter_upwards [h (ε ^ n) (by positivity)] with x hx
  rw [norm_pow] at hx
  exact lt_of_pow_lt_pow_left₀ n hε.le hx

lemma discriminant_slash_isZeroAtImInfty (γ : SL(2, ℤ)) :
    IsZeroAtImInfty (ModularForm.discriminant ∣[(12 : ℤ)] γ) := by
  rw [SlashInvariantForm.slash_action_generators_SL2Z ModularForm.discriminant_S_invariant
    ModularForm.discriminant_T_invariant γ]
  exact ModularForm.discriminant_isZeroAtImInfty

lemma isCusp_mapGL_smul_infty_Gamma0 (γ : SL(2, ℤ)) :
    IsCusp (mapGL ℝ γ • (∞ : OnePoint ℝ))
      ((Gamma0 11 : Subgroup SL(2, ℤ)) : Subgroup (GL (Fin 2) ℝ)) := by
  rw [Subgroup.IsArithmetic.isCusp_iff_isCusp_SL2Z]
  exact isCusp_SL2Z_iff'.mpr ⟨γ, rfl⟩

lemma discriminantRescale_slash_isZeroAtImInfty (γ : SL(2, ℤ)) :
    IsZeroAtImInfty
      ((⇑(deltaEleven) : ℍ → ℂ) ∣[(12 : ℤ)] γ) :=
  (deltaEleven).zero_at_cusps' (isCusp_mapGL_smul_infty_Gamma0 γ)
    (mapGL ℝ γ) rfl

private lemma zpow_neg_two_pow_twelve {x : ℂ} (hx : x ≠ 0) :
    (x ^ (-2 : ℤ)) ^ (12 : ℕ) = x ^ (-12 : ℤ) * x ^ (-12 : ℤ) := by
  rw [← zpow_natCast (x ^ (-2 : ℤ)) 12, ← zpow_mul, ← zpow_add₀ hx]
  norm_num

lemma etaProductEleven_slash_pow_twelve (γ : SL(2, ℤ)) (τ : ℍ) :
    (((fun w : ℍ => etaProductEleven (w : ℂ)) ∣[(2 : ℤ)] γ) τ) ^ (12 : ℕ)
      = (ModularForm.discriminant ∣[(12 : ℤ)] γ) τ
        * ((⇑(deltaEleven) : ℍ → ℂ) ∣[(12 : ℤ)] γ) τ := by
  have hd : denom γ τ ≠ 0 := denom_ne_zero _ τ
  simp only [SL_slash_apply]
  rw [mul_pow, etaProductEleven_pow_twelve_classical (γ • τ), zpow_neg_two_pow_twelve hd]
  ring

theorem etaProductEleven_slash_isZeroAtImInfty (γ : SL(2, ℤ)) :
    IsZeroAtImInfty ((fun w : ℍ => etaProductEleven (w : ℂ)) ∣[(2 : ℤ)] γ) := by
  refine tendsto_zero_of_pow_tendsto_zero (n := 12) ?_
  have hprod : Tendsto
      (fun τ : ℍ => (ModularForm.discriminant ∣[(12 : ℤ)] γ) τ
        * ((⇑(deltaEleven) : ℍ → ℂ) ∣[(12 : ℤ)] γ) τ)
      atImInfty (𝓝 0) := by
    rw [show (0 : ℂ) = 0 * 0 by ring]
    exact (discriminant_slash_isZeroAtImInfty γ).mul
      (discriminantRescale_slash_isZeroAtImInfty γ)
  exact hprod.congr fun τ => (etaProductEleven_slash_pow_twelve γ τ).symm

theorem etaProductVanishesAtCusps : EtaProductVanishesAtCusps := by
  intro c hc
  rw [Subgroup.IsArithmetic.isCusp_iff_isCusp_SL2Z] at hc
  obtain ⟨γ, rfl⟩ := isCusp_SL2Z_iff'.mp hc
  exact (OnePoint.isZeroAt_iff_exists_SL2Z (isCusp_SL2Z_iff'.mpr ⟨γ, rfl⟩)).mpr
    ⟨γ, rfl, etaProductEleven_slash_isZeroAtImInfty γ⟩

theorem etaProductIsCuspForm : EtaProductIsCuspForm :=
  etaProductIsCuspForm_of_vanishesAtCusps etaProductVanishesAtCusps

end ModularCurve
p2m_reactivate "P2MW.S_CuspForm_exists_gamma0_eleven_apply_eq_eta_sq_mul_eta_sq.ModularCurve P2MW.S_CuspForm_exists_gamma0_eleven_apply_eq_eta_sq_mul_eta_sq.ModularCurve.Gamma0Eleven"

theorem solution :
    ∃ f : CuspForm (CongruenceSubgroup.Gamma0 11) 2,
      ∀ τ : UpperHalfPlane, f τ = ModularForm.eta (τ : ℂ) ^ 2 * ModularForm.eta (11 * (τ : ℂ)) ^ 2 :=
  ModularCurve.etaProductIsCuspForm

end
end S_CuspForm_exists_gamma0_eleven_apply_eq_eta_sq_mul_eta_sq
end P2MW
end

-- merged from Theorems/Thm_CuspForm_exists_gamma0_eleven_apply_eq_eta_sq_mul_eta_sq.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-simp] ModularForm.val_heckeDiagMatrix ModularForm.heckeU_zero ModularForm.heckeU_zero_left ModularForm.heckeT_zero ModularForm.val_heckeMatrix ModularForm.heckeMatrix_zero ModularForm.heckeT_zero_left ModularForm.heckeDiagMatrix_zero ModularForm.val_upperTriangularGL

theorem CuspForm.exists_gamma0_eleven_apply_eq_eta_sq_mul_eta_sq :
    ∃ f : CuspForm (CongruenceSubgroup.Gamma0 11) 2,
      ∀ τ : UpperHalfPlane, f τ = ModularForm.eta (τ : ℂ) ^ 2 * ModularForm.eta (11 * (τ : ℂ)) ^ 2 := by p2m_exact_reverting @_root_.P2MW.S_CuspForm_exists_gamma0_eleven_apply_eq_eta_sq_mul_eta_sq.solution

end
