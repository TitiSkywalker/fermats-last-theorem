module

public import Mathlib
public import P2M.Sol.S_ModularForm_etaProductEleven_smul_of_apply_one_zero_eq
public import P2M.Sol.S_ModularForm_etaProductEleven_add_one
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularForm_etaProductEleven_transform

set_option autoImplicit false

p2m_open "Set Function Complex Function.Complex ModularForm~etaProductEleven_fricke CongruenceSubgroup Filter"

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
    simp
  show 0 < ((11 : ℂ) * z).im
  rw [h11]
  positivity

theorem etaProductEleven_ne_zero {z : ℂ} (hz : z ∈ ℍₒ) : etaProductEleven z ≠ 0 :=
  mul_ne_zero (pow_ne_zero 2 (eta_ne_zero hz))
    (pow_ne_zero 2 (eta_ne_zero (mem_upperHalfPlaneSet_eleven_mul hz)))

theorem differentiableAt_etaProductEleven {z : ℂ} (hz : z ∈ ℍₒ) :
    DifferentiableAt ℂ etaProductEleven z := by
  refine DifferentiableAt.mul ?_ ?_
  · exact (differentiableAt_eta_of_mem_upperHalfPlaneSet hz).pow 2
  · exact (((differentiableAt_eta_of_mem_upperHalfPlaneSet
      (mem_upperHalfPlaneSet_eleven_mul hz)).comp z (by fun_prop)).pow 2)

theorem etaProductEleven_T_invariant (z : ℂ) :
    etaProductEleven (z + 1) = etaProductEleven z :=
  ModularForm.etaProductEleven_add_one z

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

private lemma mem_Gamma0_one (γ : SL(2, ℤ)) : γ ∈ Gamma0 1 := by
  rw [Gamma0_mem]
  exact Subsingleton.elim _ _

private theorem _root_.ModularCurve.etaProductEleven_pow_twelve_smul {γ : SL(2, ℤ)} (hγ : γ ∈ Gamma0 11) (τ : ℍ) :
    etaProductEleven ((γ • τ : ℍ) : ℂ) ^ 12
      = denom γ τ ^ (24 : ℤ) * etaProductEleven (τ : ℂ) ^ 12 :=
  ModularForm.etaProductEleven_pow_twelve_smul hγ τ

p2m_export "ModularCurve" "etaProductEleven_pow_twelve_smul"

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

noncomputable def etaMultiplier (γ : SL(2, ℤ)) : ℂ := etaRatio γ UpperHalfPlane.I

private lemma etaRatio_eq_etaMultiplier {γ : SL(2, ℤ)} (hγ : γ ∈ Gamma0 11) (τ : ℍ) :
    etaRatio γ τ = etaMultiplier γ := by
  refine IsPreconnected.constant_of_mapsTo (T := {x : ℂ | x ^ 12 = 1}) (isPreconnected_univ)
    finite_twelfthRoots.isDiscrete (continuous_etaRatio γ).continuousOn
    (fun u _ => ?_) (mem_univ τ) (mem_univ UpperHalfPlane.I)
  exact etaRatio_pow_twelve hγ u

theorem etaProductEleven_smul {γ : SL(2, ℤ)} (hγ : γ ∈ Gamma0 11) (τ : ℍ) :
    etaProductEleven ((γ • τ : ℍ) : ℂ)
      = etaMultiplier γ * (denom γ τ ^ (2 : ℤ) * etaProductEleven (τ : ℂ)) := by
  rw [← etaRatio_eq_etaMultiplier hγ τ, etaRatio, div_mul_cancel₀]
  exact etaRatio_den_ne_zero γ τ

theorem etaProduct_slash_eq {γ : SL(2, ℤ)} (hγ : γ ∈ Gamma0 11) :
    (fun τ : ℍ => etaProductEleven (τ : ℂ)) ∣[(2 : ℤ)] γ
      = etaMultiplier γ • fun τ : ℍ => etaProductEleven (τ : ℂ) := by
  ext τ
  have hd : denom γ τ ^ (2 : ℤ) * (denom γ τ ^ (2 : ℤ))⁻¹ = 1 :=
    mul_inv_cancel₀ (zpow_ne_zero _ (denom_ne_zero _ τ))
  rw [SL_slash_apply]
  simp only [Pi.smul_apply]
  rw [etaProductEleven_smul hγ τ, zpow_neg]
  linear_combination (etaMultiplier γ * etaProductEleven (τ : ℂ)) * hd

theorem etaMultiplier_mul {γ₁ γ₂ : SL(2, ℤ)} (h₁ : γ₁ ∈ Gamma0 11) (h₂ : γ₂ ∈ Gamma0 11) :
    etaMultiplier (γ₁ * γ₂) = etaMultiplier γ₁ * etaMultiplier γ₂ := by
  have key : (etaMultiplier (γ₁ * γ₂)) • (fun τ : ℍ => etaProductEleven (τ : ℂ))
      = (etaMultiplier γ₁ * etaMultiplier γ₂) • (fun τ : ℍ => etaProductEleven (τ : ℂ)) := by
    rw [← etaProduct_slash_eq (mul_mem h₁ h₂), SlashAction.slash_mul, etaProduct_slash_eq h₁,
      ModularForm.SL_smul_slash, etaProduct_slash_eq h₂, smul_smul]
  have h := congr_fun key UpperHalfPlane.I
  simp only [Pi.smul_apply, smul_eq_mul] at h
  exact mul_right_cancel₀ (etaProductEleven_ne_zero UpperHalfPlane.I.2) h

theorem etaMultiplier_T : etaMultiplier ModularGroup.T = 1 := by
  rw [etaMultiplier, etaRatio]
  have hsmul : ((ModularGroup.T • UpperHalfPlane.I : ℍ) : ℂ) = (UpperHalfPlane.I : ℂ) + 1 := by
    rw [modular_T_smul]
    simp [UpperHalfPlane.coe_vadd, add_comm]
  have hden : denom ModularGroup.T (UpperHalfPlane.I : ℂ) = 1 := by
    simp [UpperHalfPlane.denom, ModularGroup.T]
  rw [hsmul, hden, etaProductEleven_T_invariant, one_zpow, one_mul, div_self]
  exact etaProductEleven_ne_zero (by simp [UpperHalfPlane.coe_I])

lemma T_mem_Gamma0 : ModularGroup.T ∈ Gamma0 11 := by
  rw [Gamma0_mem]
  simp [ModularGroup.T]

theorem etaMultiplier_neg_one : etaMultiplier (-1) = 1 := by
  rw [etaMultiplier, etaRatio]
  have hsmul : ((-1 : SL(2, ℤ)) • UpperHalfPlane.I : ℍ) = UpperHalfPlane.I := by
    rw [show (-1 : SL(2, ℤ)) = -(1 : SL(2, ℤ)) from rfl, ModularGroup.SL_neg_smul, one_smul]
  have hden : denom (-1 : SL(2, ℤ)) (UpperHalfPlane.I : ℂ) = -1 := by
    simp [UpperHalfPlane.denom]
  rw [hsmul, hden]
  rw [show ((-1 : ℂ) ^ (2 : ℤ)) = 1 by norm_num, one_mul, div_self]
  exact etaProductEleven_ne_zero (by simp [UpperHalfPlane.coe_I])

private lemma neg_one_mem_Gamma0 : (-1 : SL(2, ℤ)) ∈ Gamma0 11 := by
  rw [Gamma0_mem]
  simp

def EtaMultiplierTrivial : Prop :=
  ∀ γ : SL(2, ℤ), γ ∈ Gamma0 11 → etaMultiplier γ = 1

theorem etaProductEleven_smul_of_trivial (h : EtaMultiplierTrivial) {γ : SL(2, ℤ)}
    (hγ : γ ∈ Gamma0 11) (τ : ℍ) :
    etaProductEleven ((γ • τ : ℍ) : ℂ) = denom γ τ ^ (2 : ℤ) * etaProductEleven (τ : ℂ) := by
  rw [etaProductEleven_smul hγ τ, h γ hγ, one_mul]

end ModularCurve
p2m_reactivate "P2MW.S_ModularForm_etaProductEleven_transform.ModularCurve"

namespace ModularCurve

end ModularCurve
p2m_reactivate "P2MW.S_ModularForm_etaProductEleven_transform.ModularCurve"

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

def transversal : Set SL(2, ℤ) := Set.range repOfLabel

lemma one_mem_transversal : (1 : SL(2, ℤ)) ∈ transversal := ⟨none, rfl⟩

def label (g : SL(2, ℤ)) : Option (ZMod 11) :=
  if (g 1 0 : ZMod 11) = 0 then none
  else some ((g 1 1 : ZMod 11) / (g 1 0 : ZMod 11))

private lemma intCast_val (k : ZMod 11) : (((k.val : ℕ) : ℤ) : ZMod 11) = k := by
  exact_mod_cast ZMod.natCast_rightInverse k

lemma apply_one_one_ne_zero (g : SL(2, ℤ)) (hc : (g 1 0 : ZMod 11) = 0) :
    (g 1 1 : ZMod 11) ≠ 0 := by
  intro hd
  have hdet : (g 0 0 : ℤ) * g 1 1 - g 0 1 * g 1 0 = 1 := by
    have h2 := g.2
    rw [Matrix.det_fin_two] at h2
    exact h2
  have hcast : (g 0 0 : ZMod 11) * (g 1 1 : ZMod 11)
      - (g 0 1 : ZMod 11) * (g 1 0 : ZMod 11) = 1 := by
    have h3 : (((g 0 0 : ℤ) * g 1 1 - g 0 1 * g 1 0 : ℤ) : ZMod 11) = ((1 : ℤ) : ZMod 11) := by
      rw [hdet]
    push_cast at h3
    exact h3
  rw [hc, hd, mul_zero, mul_zero, sub_zero] at hcast
  exact zero_ne_one hcast

lemma mul_inv_apply_one_zero (g h : SL(2, ℤ)) :
    (g * h⁻¹) 1 0 = g 1 0 * h 1 1 - g 1 1 * h 1 0 := by
  show ((g : Matrix (Fin 2) (Fin 2) ℤ) * ((h⁻¹ : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ)) 1 0
      = (g : Matrix (Fin 2) (Fin 2) ℤ) 1 0 * (h : Matrix (Fin 2) (Fin 2) ℤ) 1 1
        - (g : Matrix (Fin 2) (Fin 2) ℤ) 1 1 * (h : Matrix (Fin 2) (Fin 2) ℤ) 1 0
  rw [Matrix.SpecialLinearGroup.coe_inv, Matrix.adjugate_fin_two, Matrix.mul_apply,
    Fin.sum_univ_two]
  show (g : Matrix (Fin 2) (Fin 2) ℤ) 1 0 * (h : Matrix (Fin 2) (Fin 2) ℤ) 1 1
      + (g : Matrix (Fin 2) (Fin 2) ℤ) 1 1 * -((h : Matrix (Fin 2) (Fin 2) ℤ) 1 0) = _
  ring

theorem mul_inv_mem_iff (g h : SL(2, ℤ)) :
    g * h⁻¹ ∈ Gamma0 11 ↔
      (g 1 0 : ZMod 11) * (h 1 1 : ZMod 11) = (g 1 1 : ZMod 11) * (h 1 0 : ZMod 11) := by
  rw [Gamma0_mem, mul_inv_apply_one_zero]
  push_cast
  exact sub_eq_zero

theorem mul_inv_repOfLabel_mem_iff (g : SL(2, ℤ)) (l : Option (ZMod 11)) :
    g * (repOfLabel l)⁻¹ ∈ Gamma0 11 ↔ l = label g := by
  rw [mul_inv_mem_iff]
  unfold label
  cases l with
  | none =>
    rw [repOfLabel_none, one_apply_one_one, one_apply_one_zero, Int.cast_one, mul_one,
      Int.cast_zero, mul_zero]
    by_cases hc : (g 1 0 : ZMod 11) = 0
    · rw [if_pos hc]
      exact iff_of_true hc rfl
    · rw [if_neg hc]
      exact iff_of_false hc (by simp)
  | some k =>
    rw [repOfLabel_some_one_one, repOfLabel_some_one_zero, Int.cast_one, mul_one,
      intCast_val]
    by_cases hc : (g 1 0 : ZMod 11) = 0
    · rw [if_pos hc]
      refine iff_of_false (fun hcontra => ?_) (by simp)
      rw [hc, zero_mul] at hcontra
      exact apply_one_one_ne_zero g hc hcontra.symm
    · rw [if_neg hc, Option.some_inj, eq_div_iff hc]
      constructor <;> intro h <;> linear_combination h

theorem isComplement_transversal :
    IsComplement (Gamma0 11 : Set SL(2, ℤ)) transversal := by
  rw [isComplement_iff_existsUnique_mul_inv_mem]
  intro g
  refine ⟨⟨repOfLabel (label g), ⟨label g, rfl⟩⟩, ?_, ?_⟩
  · exact (mul_inv_repOfLabel_mem_iff g (label g)).mpr rfl
  · rintro ⟨x, l, rfl⟩ ht
    exact Subtype.ext (congrArg repOfLabel ((mul_inv_repOfLabel_mem_iff g l).mp ht))

lemma coe_toRightFun (g : SL(2, ℤ)) :
    (isComplement_transversal.toRightFun g : SL(2, ℤ)) = repOfLabel (label g) := by
  have huniq := isComplement_iff_existsUnique_mul_inv_mem.mp isComplement_transversal g
  have h1 : g * ((isComplement_transversal.toRightFun g : SL(2, ℤ)))⁻¹
      ∈ (Gamma0 11 : Set SL(2, ℤ)) :=
    isComplement_transversal.mul_inv_toRightFun_mem g
  have h2 : g * (((⟨repOfLabel (label g), ⟨label g, rfl⟩⟩ : transversal) : SL(2, ℤ)))⁻¹
      ∈ (Gamma0 11 : Set SL(2, ℤ)) :=
    (mul_inv_repOfLabel_mem_iff g (label g)).mpr rfl
  exact congrArg Subtype.val (huniq.unique h1 h2)

def schreierGen (l : Option (ZMod 11)) (s : SL(2, ℤ)) : SL(2, ℤ) :=
  repOfLabel l * s * (repOfLabel (label (repOfLabel l * s)))⁻¹

theorem schreierGen_mem (l : Option (ZMod 11)) (s : SL(2, ℤ)) :
    schreierGen l s ∈ Gamma0 11 :=
  (mul_inv_repOfLabel_mem_iff (repOfLabel l * s) (label (repOfLabel l * s))).mpr rfl

def schreierGens : Set SL(2, ℤ) :=
  {x | ∃ l : Option (ZMod 11),
    x = schreierGen l ModularGroup.S ∨ x = schreierGen l ModularGroup.T}

theorem closure_schreierGens : Subgroup.closure schreierGens = Gamma0 11 := by
  refine le_antisymm ((Subgroup.closure_le _).mpr ?_) ?_
  · rintro x ⟨l, rfl | rfl⟩ <;> exact schreierGen_mem _ _
  · rw [← Subgroup.closure_mul_image_eq isComplement_transversal one_mem_transversal
      SpecialLinearGroup.SL2Z_generators]
    refine Subgroup.closure_mono ?_
    rintro x ⟨g, hg, rfl⟩
    rw [Set.mem_mul] at hg
    obtain ⟨r, hr, s, hs, rfl⟩ := hg
    obtain ⟨l, rfl⟩ := hr
    simp only [coe_toRightFun]
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hs
    rcases hs with rfl | rfl
    · exact ⟨l, Or.inl rfl⟩
    · exact ⟨l, Or.inr rfl⟩

theorem schreier_induction {p : (g : SL(2, ℤ)) → g ∈ Gamma0 11 → Prop}
    (gen : ∀ (l : Option (ZMod 11)) (s : SL(2, ℤ)),
      s = ModularGroup.S ∨ s = ModularGroup.T → p (schreierGen l s) (schreierGen_mem l s))
    (one : p 1 (one_mem _))
    (mul : ∀ x y hx hy, p x hx → p y hy → p (x * y) (mul_mem hx hy))
    (inv : ∀ x hx, p x hx → p x⁻¹ (inv_mem hx))
    {g : SL(2, ℤ)} (hg : g ∈ Gamma0 11) : p g hg := by
  have hg' : g ∈ Subgroup.closure schreierGens := by
    rw [closure_schreierGens]; exact hg
  have key : ∀ (x : SL(2, ℤ)) (hx : x ∈ Subgroup.closure schreierGens),
      p x (closure_schreierGens ▸ hx) := by
    intro x hx
    induction hx using Subgroup.closure_induction with
    | mem y hy =>
      obtain ⟨l, rfl | rfl⟩ := hy
      · exact gen l ModularGroup.S (Or.inl rfl)
      · exact gen l ModularGroup.T (Or.inr rfl)
    | one => exact one
    | mul y z hy hz hpy hpz => exact mul y z _ _ hpy hpz
    | inv y hy hpy => exact inv y _ hpy
  exact key g hg'

end Gamma0Eleven
p2m_reactivate "P2MW.S_ModularForm_etaProductEleven_transform.ModularCurve P2MW.S_ModularForm_etaProductEleven_transform.ModularCurve.Gamma0Eleven"

end ModularCurve
p2m_reactivate "P2MW.S_ModularForm_etaProductEleven_transform.ModularCurve P2MW.S_ModularForm_etaProductEleven_transform.ModularCurve.Gamma0Eleven"

namespace ModularCurve

theorem etaMultiplier_one : etaMultiplier 1 = 1 := by
  have h := etaMultiplier_mul T_mem_Gamma0 (one_mem _)
  rw [mul_one, etaMultiplier_T, one_mul] at h
  exact h.symm

theorem etaMultiplier_inv_eq_one {g : SL(2, ℤ)} (hg : g ∈ Gamma0 11)
    (h : etaMultiplier g = 1) : etaMultiplier g⁻¹ = 1 := by
  have h2 := etaMultiplier_mul (inv_mem hg) hg
  rw [inv_mul_cancel, etaMultiplier_one, h, mul_one] at h2
  exact h2.symm

theorem etaMultiplier_T_inv : etaMultiplier (ModularGroup.T)⁻¹ = 1 :=
  etaMultiplier_inv_eq_one T_mem_Gamma0 etaMultiplier_T

theorem etaMultiplier_T_pow (n : ℕ) : etaMultiplier (ModularGroup.T ^ n) = 1 := by
  induction n with
  | zero => simpa using etaMultiplier_one
  | succ n ih =>
    rw [pow_succ, etaMultiplier_mul (pow_mem T_mem_Gamma0 n) T_mem_Gamma0, ih,
      etaMultiplier_T, mul_one]

theorem etaMultiplier_T_pow_inv (n : ℕ) : etaMultiplier (ModularGroup.T ^ n)⁻¹ = 1 :=
  etaMultiplier_inv_eq_one (pow_mem T_mem_Gamma0 n) (etaMultiplier_T_pow n)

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

theorem etaMultiplier_eq_one_of_apply_eq (γ : SL(2, ℤ)) (hsym : γ 1 0 = 11 * γ 0 1) :
    etaMultiplier γ = 1 := by
  have h := ModularForm.etaProductEleven_smul_of_apply_one_zero_eq γ hsym UpperHalfPlane.I
  change etaProductEleven _ / _ = 1
  rw [div_eq_one_iff_eq (etaRatio_den_ne_zero γ _)]
  exact h

end Fricke
p2m_reactivate "P2MW.S_ModularForm_etaProductEleven_transform.ModularCurve P2MW.S_ModularForm_etaProductEleven_transform.ModularCurve.Gamma0Eleven"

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

theorem etaMultiplier_schreierGen (l : Option (ZMod 11)) (s : SL(2, ℤ))
    (hs : s = ModularGroup.S ∨ s = ModularGroup.T) :
    etaMultiplier (schreierGen l s) = 1 := by
  have hTinv : (ModularGroup.T)⁻¹ ∈ Gamma0 11 := inv_mem T_mem_Gamma0
  have hT2 : ModularGroup.T ^ 2 ∈ Gamma0 11 := pow_mem T_mem_Gamma0 2
  have hT2inv : (ModularGroup.T ^ 2)⁻¹ ∈ Gamma0 11 := inv_mem hT2
  rcases hs with rfl | rfl
  ·
    rcases l with _ | k
    ·
      rw [show schreierGen none ModularGroup.S = 1 by decide +kernel]
      exact etaMultiplier_one
    · fin_cases k
      ·
        refine Eq.trans (congrArg etaMultiplier ?_) etaMultiplier_neg_one
        decide
      ·
        refine eq_one_of_mul_left (schreierGen_mem _ _) hT2 ?_ (etaMultiplier_T_pow 2)
        exact etaMultiplier_eq_one_of_apply_eq _ (by decide +kernel)
      ·
        refine eq_one_of_mul_left (schreierGen_mem _ _) T_mem_Gamma0 ?_ etaMultiplier_T
        exact etaMultiplier_eq_one_of_apply_eq _ (by decide +kernel)
      ·
        refine eq_one_of_mul_left (schreierGen_mem _ _) T_mem_Gamma0 ?_ etaMultiplier_T
        exact etaMultiplier_eq_one_of_apply_eq _ (by decide +kernel)
      ·
        refine eq_one_of_mul_left (schreierGen_mem _ _) T_mem_Gamma0 ?_ etaMultiplier_T
        exact etaMultiplier_eq_one_of_apply_eq _ (by decide +kernel)
      ·
        refine eq_one_of_mul_right (schreierGen_mem _ _) hTinv ?_ etaMultiplier_T_inv
        exact etaMultiplier_eq_one_of_apply_eq _ (by decide +kernel)
      ·
        refine eq_one_of_mul_left (schreierGen_mem _ _) T_mem_Gamma0 ?_ etaMultiplier_T
        exact etaMultiplier_eq_one_of_apply_eq _ (by decide +kernel)
      ·
        refine eq_one_of_mul_right (schreierGen_mem _ _) hTinv ?_ etaMultiplier_T_inv
        exact etaMultiplier_eq_one_of_apply_eq _ (by decide +kernel)
      ·
        refine eq_one_of_mul_right (schreierGen_mem _ _) hTinv ?_ etaMultiplier_T_inv
        exact etaMultiplier_eq_one_of_apply_eq _ (by decide +kernel)
      ·
        refine eq_one_of_mul_right (schreierGen_mem _ _) hTinv ?_ etaMultiplier_T_inv
        exact etaMultiplier_eq_one_of_apply_eq _ (by decide +kernel)
      ·
        refine eq_one_of_mul_right (schreierGen_mem _ _) hT2inv ?_ (etaMultiplier_T_pow_inv 2)
        exact etaMultiplier_eq_one_of_apply_eq _ (by decide +kernel)
  ·
    rcases l with _ | k
    ·
      refine Eq.trans (congrArg etaMultiplier ?_) etaMultiplier_T
      decide
    · by_cases hk : k = 10
      ·
        subst hk
        refine eq_one_of_mul_left (schreierGen_mem _ _) hTinv ?_ etaMultiplier_T_inv
        exact etaMultiplier_eq_one_of_apply_eq _ (by decide +kernel)
      ·
        rw [schreierGen_T_eq_one k hk]
        exact etaMultiplier_one

end Generators
p2m_reactivate "P2MW.S_ModularForm_etaProductEleven_transform.ModularCurve P2MW.S_ModularForm_etaProductEleven_transform.ModularCurve.Gamma0Eleven"

theorem etaMultiplier_eq_one {γ : SL(2, ℤ)} (hγ : γ ∈ Gamma0 11) : etaMultiplier γ = 1 := by
  refine Gamma0Eleven.schreier_induction (p := fun g _ => etaMultiplier g = 1)
    (fun l s hs => etaMultiplier_schreierGen l s hs) etaMultiplier_one
    (fun x y hx hy hpx hpy => ?_) (fun x hx hpx => etaMultiplier_inv_eq_one hx hpx) hγ
  show etaMultiplier (x * y) = 1
  rw [etaMultiplier_mul hx hy, hpx, hpy, one_mul]

theorem etaMultiplier_trivial : EtaMultiplierTrivial := fun _ hγ => etaMultiplier_eq_one hγ

theorem etaProductEleven_transform {γ : SL(2, ℤ)} (hγ : γ ∈ Gamma0 11) (τ : ℍ) :
    etaProductEleven ((γ • τ : ℍ) : ℂ)
      = UpperHalfPlane.denom γ τ ^ (2 : ℤ) * etaProductEleven (τ : ℂ) :=
  etaProductEleven_smul_of_trivial etaMultiplier_trivial hγ τ

end ModularCurve
p2m_reactivate "P2MW.S_ModularForm_etaProductEleven_transform.ModularCurve P2MW.S_ModularForm_etaProductEleven_transform.ModularCurve.Gamma0Eleven"

namespace ModularCurve

open OnePoint Matrix.SpecialLinearGroup

private lemma zpow_neg_two_pow_twelve {x : ℂ} (hx : x ≠ 0) :
    (x ^ (-2 : ℤ)) ^ (12 : ℕ) = x ^ (-12 : ℤ) * x ^ (-12 : ℤ) := by
  rw [← zpow_natCast (x ^ (-2 : ℤ)) 12, ← zpow_mul, ← zpow_add₀ hx]
  norm_num

end ModularCurve
p2m_reactivate "P2MW.S_ModularForm_etaProductEleven_transform.ModularCurve P2MW.S_ModularForm_etaProductEleven_transform.ModularCurve.Gamma0Eleven"

theorem solution {γ : Matrix.SpecialLinearGroup (Fin 2) ℤ}
    (hγ : γ ∈ CongruenceSubgroup.Gamma0 11) (τ : UpperHalfPlane) :
    ModularForm.eta ((γ • τ : UpperHalfPlane) : ℂ) ^ 2 *
        ModularForm.eta (11 * ((γ • τ : UpperHalfPlane) : ℂ)) ^ 2 =
      UpperHalfPlane.denom (γ : Matrix.GeneralLinearGroup (Fin 2) ℝ) (τ : ℂ) ^ (2 : ℤ) *
        (ModularForm.eta (τ : ℂ) ^ 2 * ModularForm.eta (11 * (τ : ℂ)) ^ 2) :=
  ModularCurve.etaProductEleven_transform hγ τ

end
end S_ModularForm_etaProductEleven_transform
end P2MW
end

-- merged from Theorems/Thm_ModularForm_etaProductEleven_transform.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-simp] ModularForm.val_heckeDiagMatrix ModularForm.heckeU_zero ModularForm.heckeU_zero_left ModularForm.heckeT_zero ModularForm.val_heckeMatrix ModularForm.heckeMatrix_zero ModularForm.heckeT_zero_left ModularForm.heckeDiagMatrix_zero ModularForm.val_upperTriangularGL

theorem ModularForm.etaProductEleven_transform {γ : Matrix.SpecialLinearGroup (Fin 2) ℤ}
    (hγ : γ ∈ CongruenceSubgroup.Gamma0 11) (τ : UpperHalfPlane) :
    ModularForm.eta ((γ • τ : UpperHalfPlane) : ℂ) ^ 2 *
        ModularForm.eta (11 * ((γ • τ : UpperHalfPlane) : ℂ)) ^ 2 =
      UpperHalfPlane.denom (γ : Matrix.GeneralLinearGroup (Fin 2) ℝ) (τ : ℂ) ^ (2 : ℤ) *
        (ModularForm.eta (τ : ℂ) ^ 2 * ModularForm.eta (11 * (τ : ℂ)) ^ 2) := by p2m_exact_reverting @_root_.P2MW.S_ModularForm_etaProductEleven_transform.solution

end
