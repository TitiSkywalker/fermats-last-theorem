module
public import Mathlib
public import Definitions.Def_ModularCurve_WeierstrassLevelCarrier
public import Definitions.Def_ModularCurve_WeierstrassGamma0Sqf
public import Definitions.Def_AlgebraicCurve_SymmetricPower
public import Definitions.Def_ModularCurve_JqCoeff
public import Definitions.Def_ModularCurve_WeierstrassGamma0Pow
public import Definitions.Def_WeierstrassCurve_OddOrderSummingSet
public import P2M.Sol.S_WeierstrassCurve_Affine_Point_zsmul_x_mul_psi_sq
public import P2M.Sol.S_WeierstrassCurve_Affine_Point_eval_psiSq_eq_zero_of_smul_eq_zero
public import P2M.Sol.S_WeierstrassCurve_Affine_evalEval_phi
public import P2M.Sol.S_WeierstrassCurve_Affine_evalEval_psi_sq
public import P2M.Sol.S_WeierstrassCurve_isCoprime_Phi_PsiSq
public import Theorems.Thm_WeierstrassCurve_prePsi_dvd_prePsi_of_dvd
public import P2M.Sol.S_WeierstrassCurve_exists_nonsingular_nsmul_eq_zero_and_two_nsmul_ne_zero_of_eval_prePsi_eq_zero
public import P2M.Sol.S_WeierstrassCurve_separable_prePsi_of_isUnit
public import P2M.Sol.S_WeierstrassCurve_separable_prePsi_of_isUnit_of_even
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_WeierstrassCurve_IsCyclicGenKernel_exists_addOrderOf_eq_and_isRoot
attribute [-instance] WeierstrassCurve.instIsEllipticBaseChange WeierstrassCurve.Univ.Affine.instAddGroupPointFieldBaseChangeMvPolynomialCoeffIntCurve WeierstrassCurve.Univ.instIsEllipticFieldPointedCurve WeierstrassCurve.Univ.instCommRingPoly instDecEqAlgebraicClosureRat WeierstrassCurve.Affine.Point.instDistribMulActionAlgEquiv WeierstrassCurve.Affine.Point.instModuleZModTorsionBy WeierstrassCurve.Affine.Point.instSMulTorsionBy WeierstrassCurve.Affine.Point.instDistribMulActionTorsionBy WeierstrassCurve.Affine.Point.instSMulAlgEquiv
attribute [-simp] compl₂EDSAux_neg_two compl₂EDSAux_zero WeierstrassCurve.ωe_zero WeierstrassCurve.Univ.pointedCurve_a₁ WeierstrassCurve.Univ.polyToField_polynomial WeierstrassCurve.Coeff.A₁.sizeOf_spec compl₂EDS_zero compl₂EDS_one WeierstrassCurve.Univ.Affine.smulY_zero Param.C.sizeOf_spec EllSequence.redInvarDenom_zero compl₂EDSAux_two compl₂EDSAux_neg_one compl₂EDSAux_one WeierstrassCurve.Coeff.A₆.sizeOf_spec WeierstrassCurve.ψc_neg WeierstrassCurve.Univ.Affine.smulY_one WeierstrassCurve.Univ.Affine.smulX_one WeierstrassCurve.Coeff.A₂.sizeOf_spec WeierstrassCurve.Univ.pointedCurve_a₄ compl₂EDS_neg WeierstrassCurve.Univ.pointedCurve_a₃ EllSequence.redInvarDenom_two WeierstrassCurve.Univ.pointedCurve_a₆ Param.D.sizeOf_spec WeierstrassCurve.ωe_one WeierstrassCurve.Univ.Affine.smulX_zero WeierstrassCurve.Coeff.A₃.sizeOf_spec EllSequence.redInvarDenom_one WeierstrassCurve.Coeff.A₄.sizeOf_spec WeierstrassCurve.Univ.pointedCurve_a₂ Param.B.sizeOf_spec compl₂EDS_two

set_option autoImplicit false
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false

noncomputable section

open Polynomial WeierstrassCurve

namespace P2MtkGenKernel

universe u

variable {F : Type u} [Field F] [DecidableEq F] (W : WeierstrassCurve F) [W.IsElliptic]
variable {N : ℕ} (Q : W.toAffine.Point)

abbrev xOf (P : W.toAffine.Point) : F := (P.coordsOrZero).1

theorem xOf_some {x y : F} (h : W.toAffine.Nonsingular x y) : xOf W (Affine.Point.some x y h) = x := rfl

theorem ne_zero_of_isCoprime_of_eval_eq {f g : F[X]} (hfg : IsCoprime f g) {x : F} (hg : g.eval x = 0) :
    f.eval x ≠ 0 := by
  intro hf
  obtain ⟨u, v, huv⟩ := hfg
  have := congrArg (Polynomial.eval x) huv
  rw [eval_add, eval_mul, eval_mul, hf, hg, mul_zero, mul_zero, add_zero, eval_one] at this
  exact zero_ne_one this

theorem PsiSq_ne_zero_and_Phi_eq {x y : F} (h : W.toAffine.Nonsingular x y) (m : ℕ)
    (hm : m • Affine.Point.some x y h ≠ 0) :
    (W.ΨSq (m : ℤ)).eval x ≠ 0 ∧
      (W.Φ (m : ℤ)).eval x = xOf W (m • Affine.Point.some x y h) * (W.ΨSq (m : ℤ)).eval x := by
  generalize hP' : m • Affine.Point.some x y h = P' at hm
  rcases P' with _ | ⟨x', y', h'⟩
  · exact absurd rfl hm
  have hz : (m : ℤ) • Affine.Point.some x y h = Affine.Point.some x' y' h' := by
    rw [natCast_zsmul, hP']
  have hform := Affine.Point.zsmul_x_mul_psi_sq W (m : ℤ) h h' hz
  rw [Affine.evalEval_psi_sq W h.1, Affine.evalEval_phi W h.1] at hform
  refine ⟨fun h0 => ?_, ?_⟩
  · apply ne_zero_of_isCoprime_of_eval_eq (WeierstrassCurve.isCoprime_Phi_PsiSq W (m : ℤ)) h0
    rw [← hform, h0, mul_zero]
  · rw [xOf_some, ← hform]

theorem prePsi_eval_eq_zero {x y : F} (h : W.toAffine.Nonsingular x y) (M : ℕ)
    (hM : M • Affine.Point.some x y h = 0) (h2 : 2 • Affine.Point.some x y h ≠ 0) :
    (W.preΨ (M : ℤ)).eval x = 0 := by
  have hΨ := Affine.Point.eval_psiSq_eq_zero_of_smul_eq_zero (W := W) (n := (M : ℤ)) h
    (by rw [natCast_zsmul]; exact hM)
  have h2' := (PsiSq_ne_zero_and_Phi_eq W h 2 h2).1
  rw [show ((2 : ℕ) : ℤ) = 2 from rfl, WeierstrassCurve.ΨSq_two] at h2'
  simp only [WeierstrassCurve.ΨSq, eval_mul, eval_pow] at hΨ
  split_ifs at hΨ
  · rcases mul_eq_zero.mp hΨ with h0 | h0
    · exact (pow_eq_zero_iff (n := 2) (by norm_num)).mp h0
    · exact absurd h0 h2'
  · rw [eval_one, mul_one] at hΨ
    exact (pow_eq_zero_iff (n := 2) (by norm_num)).mp hΨ

variable (p : ℕ) [Fact p.Prime]

variable (k : ℕ)

end P2MtkGenKernel

end

universe u

open Polynomial in

theorem solution
    {Ω : Type u} [Field Ω] [IsAlgClosed Ω] [DecidableEq Ω] (W : WeierstrassCurve Ω) [W.IsElliptic]
    (p k : ℕ) [Fact p.Prime] (hp : (p : Ω) ≠ 0) (hpk : 3 ≤ p ^ k)
    (h : Polynomial Ω) (hh : W.IsCyclicGenKernel p k h) :
    ∃ (x y : Ω) (hxy : W.toAffine.Nonsingular x y),
      addOrderOf (WeierstrassCurve.Affine.Point.some x y hxy) = p ^ k ∧ h.IsRoot x := by
  have hp' : p.Prime := Fact.out
  have hN2 : p ^ k ≠ 2 := by omega
  have hk : 0 < k := by
    rcases Nat.eq_zero_or_pos k with rfl | hk
    · simp at hpk
    · exact hk

  have hdegh : h.natDegree = Nat.totient (p ^ k) / 2 := by
    refine le_antisymm hh.natDegree_le ?_
    exact Polynomial.le_natDegree_of_ne_zero (by rw [hh.coeff_eq_one]; exact one_ne_zero)
  have htot : 2 ≤ Nat.totient (p ^ k) := by
    rw [Nat.totient_prime_pow hp' hk]
    rcases hp'.eq_two_or_odd' with rfl | hodd
    · have hk2 : 2 ≤ k := by
        by_contra hlt
        have : k = 1 := by omega
        subst this; simp at hN2
      calc 2 = 2 ^ (2 - 1) * (2 - 1) := by norm_num
        _ ≤ 2 ^ (k - 1) * (2 - 1) := by
          apply Nat.mul_le_mul_right; exact Nat.pow_le_pow_right (by norm_num) (by omega)
    · have h3 : 3 ≤ p := by
        rcases hodd with ⟨r, hr⟩; have := hp'.two_le; omega
      calc 2 ≤ 1 * (3 - 1) := by norm_num
        _ ≤ p ^ (k - 1) * (p - 1) := Nat.mul_le_mul (Nat.one_le_pow _ _ hp'.pos) (by omega)
  have hdpos : 0 < h.degree := by
    rw [Polynomial.degree_eq_natDegree hh.monic.ne_zero]
    exact_mod_cast (show 0 < h.natDegree by rw [hdegh]; omega)
  obtain ⟨x₀, hx₀⟩ := IsAlgClosed.exists_root h hdpos.ne'

  have hpre : (W.preΨ' (p ^ k)).eval x₀ = 0 := by
    obtain ⟨c, hc⟩ := hh.mul_preΨ_dvd
    have := congrArg (Polynomial.eval x₀) hc
    rw [show W.preΨ (p ^ k) = W.preΨ' (p ^ k) from by exact_mod_cast W.preΨ_ofNat (p ^ k)] at this
    rw [this, eval_mul, eval_mul, hx₀.eq_zero, zero_mul, zero_mul]
  have hnΩ : ((p ^ k : ℕ) : Ω) ≠ 0 := by push_cast; exact pow_ne_zero _ hp
  obtain ⟨y₀, h₀, hn0, h20⟩ :=
    WeierstrassCurve.exists_nonsingular_nsmul_eq_zero_and_two_nsmul_ne_zero_of_eval_prePsi_eq_zero W (p ^ k) hnΩ x₀ hpre
  refine ⟨x₀, y₀, h₀, ?_, hx₀⟩

  have hdvd : addOrderOf (WeierstrassCurve.Affine.Point.some x₀ y₀ h₀) ∣ p ^ k :=
    addOrderOf_dvd_of_nsmul_eq_zero hn0
  obtain ⟨j, hj, hPj⟩ := (Nat.dvd_prime_pow hp').mp hdvd
  rw [hPj]
  rcases Nat.eq_or_lt_of_le hj with hjk | hjk
  · rw [hjk]

  exfalso
  have hkill : (p ^ (k - 1)) • WeierstrassCurve.Affine.Point.some x₀ y₀ h₀ = 0 := by
    apply addOrderOf_dvd_iff_nsmul_eq_zero.mp
    rw [hPj]; exact pow_dvd_pow p (by omega)
  have hpre' : (W.preΨ ((p ^ (k - 1) : ℕ) : ℤ)).eval x₀ = 0 :=
    P2MtkGenKernel.prePsi_eval_eq_zero W h₀ (p ^ (k - 1)) hkill h20

  have hu : IsUnit (((p ^ k : ℕ) : Ω) * W.Δ) := (isUnit_iff_ne_zero.mpr hnΩ).mul W.isUnit_Δ
  have hsep : (W.preΨ' (p ^ k)).Separable := by
    rcases Nat.even_or_odd (p ^ k) with he | ho
    · exact WeierstrassCurve.separable_prePsi_of_isUnit_of_even W he hu
    · exact WeierstrassCurve.separable_prePsi_of_isUnit W ho hu
  have hsq := hsep.squarefree (X - C x₀) ?_
  · exact (Polynomial.not_isUnit_X_sub_C x₀) hsq

  have h1 : X - C x₀ ∣ h := dvd_iff_isRoot.mpr hx₀
  have h2 : X - C x₀ ∣ W.preΨ ((p ^ (k - 1) : ℕ) : ℤ) := dvd_iff_isRoot.mpr hpre'
  have h12 := mul_dvd_mul h1 h2
  have h3 := hh.mul_preΨ_dvd
  rw [show W.preΨ (p ^ k) = W.preΨ' (p ^ k) from by exact_mod_cast W.preΨ_ofNat (p ^ k)] at h3
  exact dvd_trans h12 (by exact_mod_cast h3)
