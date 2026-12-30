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
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_WeierstrassCurve_IsCyclicGenKernel_eq_prod_X_sub_C_coordsOrZero_nsmul
attribute [-instance] WeierstrassCurve.instIsEllipticBaseChange WeierstrassCurve.Univ.Affine.instAddGroupPointFieldBaseChangeMvPolynomialCoeffIntCurve WeierstrassCurve.Univ.instIsEllipticFieldPointedCurve WeierstrassCurve.Univ.instCommRingPoly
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

theorem eq_or_eq_neg_of_x_eq {x₁ y₁ x₂ y₂ : F} (h₁ : W.toAffine.Nonsingular x₁ y₁)
    (h₂ : W.toAffine.Nonsingular x₂ y₂) (hx : x₁ = x₂) :
    Affine.Point.some x₁ y₁ h₁ = Affine.Point.some x₂ y₂ h₂ ∨
      Affine.Point.some x₁ y₁ h₁ = -Affine.Point.some x₂ y₂ h₂ := by
  subst hx
  rcases Affine.Y_eq_of_X_eq h₁.1 h₂.1 rfl with hy | hy
  · left; subst hy; rfl
  · right
    rw [Affine.Point.neg_some]
    subst hy; rfl

abbrev xOf (P : W.toAffine.Point) : F := (P.coordsOrZero).1

theorem xOf_some {x y : F} (h : W.toAffine.Nonsingular x y) : xOf W (Affine.Point.some x y h) = x := rfl

theorem eq_or_eq_neg_of_xOf_eq {P P' : W.toAffine.Point} (hP : P ≠ 0) (hP' : P' ≠ 0)
    (hx : xOf W P = xOf W P') : P = P' ∨ P = -P' := by
  rcases P with _ | ⟨x, y, h⟩
  · exact absurd rfl hP
  rcases P' with _ | ⟨x', y', h'⟩
  · exact absurd rfl hP'
  exact eq_or_eq_neg_of_x_eq W h h' hx

theorem nsmul_ne_zero (hQ : addOrderOf Q = N) {k : ℕ} (hk : ¬ N ∣ k) : k • Q ≠ 0 := by
  intro h
  apply hk
  rw [← hQ]
  exact addOrderOf_dvd_iff_nsmul_eq_zero.mpr h

theorem eq_of_xOf_nsmul_eq (hQ : addOrderOf Q = N) {k k' : ℕ} (hk1 : 1 ≤ k) (hk : 2 * k < N)
    (hk1' : 1 ≤ k') (hk' : 2 * k' < N)
    (hx : xOf W (k • Q) = xOf W (k' • Q)) : k = k' := by
  have hkN : ¬ N ∣ k := fun h => by have := Nat.le_of_dvd (by omega) h; omega
  have hkN' : ¬ N ∣ k' := fun h => by have := Nat.le_of_dvd (by omega) h; omega
  rcases eq_or_eq_neg_of_xOf_eq W (nsmul_ne_zero W Q hQ hkN) (nsmul_ne_zero W Q hQ hkN') hx with h | h
  · have hz : ((k : ℤ) - k') • Q = 0 := by rw [sub_zsmul, natCast_zsmul, natCast_zsmul, h]; abel
    have hd : ((addOrderOf Q : ℕ) : ℤ) ∣ (k : ℤ) - k' := addOrderOf_dvd_iff_zsmul_eq_zero.mpr hz
    rw [hQ] at hd
    have habs : |((k : ℤ) - k')| < N := by rw [abs_lt]; constructor <;> omega
    have := Int.eq_zero_of_abs_lt_dvd hd habs
    omega
  · have hz : (k + k') • Q = 0 := by rw [add_nsmul, h, neg_add_cancel]
    have hd : N ∣ k + k' := by rw [← hQ]; exact addOrderOf_dvd_iff_nsmul_eq_zero.mpr hz
    have := Nat.le_of_dvd (by omega) hd
    omega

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

variable (p : ℕ) [Fact p.Prime]

variable (k : ℕ)

theorem two_mul_lt_of_mem (hk : 0 < k) (hN2 : p ^ k ≠ 2) {a : ℕ}
    (ha : a ∈ (Finset.Icc 1 (p ^ k / 2)).filter (fun a => ¬ p ∣ a)) :
    1 ≤ a ∧ 2 * a < p ^ k ∧ ¬ p ∣ a := by
  have hp : p.Prime := Fact.out
  simp only [Finset.mem_filter, Finset.mem_Icc] at ha
  obtain ⟨⟨ha1, ha2⟩, hpa⟩ := ha
  refine ⟨ha1, ?_, hpa⟩
  have h2a : 2 * a ≤ p ^ k := by omega
  rcases h2a.lt_or_eq with hlt | heq
  · exact hlt
  · exfalso
    have hpdvd : p ∣ 2 * a := heq ▸ dvd_pow_self p hk.ne'
    rcases hp.dvd_mul.mp hpdvd with h2 | h2
    · have hp2 : p = 2 := (Nat.prime_dvd_prime_iff_eq hp Nat.prime_two).mp h2
      subst hp2
      have hk2 : 2 ≤ k := by
        by_contra hlt
        have hk1 : k = 1 := by omega
        subst hk1
        exact hN2 rfl
      apply hpa
      obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le hk2
      refine ⟨2 ^ j, ?_⟩
      have : 2 ^ (2 + j) = 2 * (2 * 2 ^ j) := by ring
      omega
    · exact hpa h2

theorem card_filter_eq (hk : 0 < k) (hN2 : p ^ k ≠ 2) :
    ((Finset.Icc 1 (p ^ k / 2)).filter (fun a => ¬ p ∣ a)).card = Nat.totient (p ^ k) / 2 := by
  have hp : p.Prime := Fact.out
  have hsplit := Finset.card_filter_add_card_filter_not
    (s := Finset.Icc 1 (p ^ k / 2)) (p := fun a => p ∣ a)
  have hIcc : (Finset.Icc 1 (p ^ k / 2)).card = p ^ k / 2 := by simp
  have hdvd : ((Finset.Icc 1 (p ^ k / 2)).filter (fun a => p ∣ a)).card = p ^ k / 2 / p := by
    rw [show Finset.Icc 1 (p ^ k / 2) = Finset.Ioc 0 (p ^ k / 2) by ext a; simp; omega]
    exact Nat.Ioc_filter_dvd_card_eq_div _ p
  rw [hIcc, hdvd] at hsplit
  have hcard : ((Finset.Icc 1 (p ^ k / 2)).filter (fun a => ¬ p ∣ a)).card = p ^ k / 2 - p ^ k / 2 / p := by
    omega
  rw [hcard, Nat.totient_prime_pow hp hk]

  obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le' hk
  rw [Nat.add_sub_cancel]
  have hN : p ^ (j + 1) = p * p ^ j := by rw [pow_succ, mul_comm]
  rw [hN]
  rw [hN] at hN2
  rcases hp.eq_two_or_odd' with rfl | hodd
  ·
    have hj : j ≠ 0 := by rintro rfl; exact hN2 (by norm_num)
    obtain ⟨t, ht⟩ : ∃ t, 2 ^ j = 2 * t :=
      ⟨2 ^ (j - 1), by rw [← pow_succ', Nat.sub_add_cancel (Nat.pos_of_ne_zero hj)]⟩
    rw [ht]
    omega
  · obtain ⟨s, hs⟩ := hodd
    have hqodd : Odd (p ^ j) := Odd.pow ⟨s, hs⟩
    obtain ⟨t, ht⟩ := hqodd
    rw [ht, hs]
    have h1 : (2 * s + 1) * (2 * t + 1) / 2 = 2 * (s * t) + s + t := by
      rw [show (2 * s + 1) * (2 * t + 1) = 1 + 2 * (2 * (s * t) + s + t) by ring,
        Nat.add_mul_div_left _ _ (by norm_num)]
      norm_num
    have h2 : (2 * (s * t) + s + t) / (2 * s + 1) = t := by
      rw [show 2 * (s * t) + s + t = s + (2 * s + 1) * t by ring,
        Nat.add_mul_div_left _ _ (by omega), Nat.div_eq_of_lt (by omega), zero_add]
    have h3 : (2 * t + 1) * (2 * s + 1 - 1) / 2 = 2 * (s * t) + s := by
      rw [Nat.add_sub_cancel, show (2 * t + 1) * (2 * s) = 2 * (2 * (s * t) + s) by ring,
        Nat.mul_div_cancel_left _ (by norm_num)]
    rw [h1, h2, h3]
    omega

def genKer : F[X] :=
  ∏ a ∈ (Finset.Icc 1 (p ^ k / 2)).filter (fun a => ¬ p ∣ a), (X - C (xOf W (a • Q)))

theorem monic_genKer : (genKer W Q p k).Monic :=
  monic_prod_of_monic _ _ fun a _ => monic_X_sub_C _

theorem natDegree_genKer :
    (genKer W Q p k).natDegree = ((Finset.Icc 1 (p ^ k / 2)).filter (fun a => ¬ p ∣ a)).card := by
  rw [genKer, natDegree_prod_of_monic _ _ fun a _ => monic_X_sub_C _]
  simp

theorem genKer_dvd_of_eval_eq_zero (hQ : addOrderOf Q = p ^ k) (hk : 0 < k) (hN2 : p ^ k ≠ 2) (g : F[X])
    (hg : ∀ a ∈ (Finset.Icc 1 (p ^ k / 2)).filter (fun a => ¬ p ∣ a), g.eval (xOf W (a • Q)) = 0) :
    genKer W Q p k ∣ g := by
  apply Finset.prod_dvd_of_coprime
  · intro a ha a' ha' haa'
    obtain ⟨ha1, ha2, _⟩ := two_mul_lt_of_mem p k hk hN2 ha
    obtain ⟨ha1', ha2', _⟩ := two_mul_lt_of_mem p k hk hN2 ha'
    apply isCoprime_X_sub_C_of_isUnit_sub
    rw [isUnit_iff_ne_zero, sub_ne_zero]
    intro hx
    exact haa' (eq_of_xOf_nsmul_eq W Q hQ ha1 ha2 ha1' ha2' hx)
  · intro a ha
    rw [dvd_iff_isRoot, IsRoot.def]
    exact hg a ha

theorem eq_genKer_of_isRoot (h : F[X]) (hh : W.IsCyclicGenKernel p k h)
    (hQ : addOrderOf Q = p ^ k) (hpk : 3 ≤ p ^ k)
    {x y : F} (hxy : W.toAffine.Nonsingular x y) (hQe : Q = Affine.Point.some x y hxy) (hroot : h.eval x = 0) :
    h = genKer W Q p k := by
  have hp : p.Prime := Fact.out
  have hN2 : p ^ k ≠ 2 := by omega
  have hk : 0 < k := by
    rcases Nat.eq_zero_or_pos k with rfl | hk
    · simp at hpk
    · exact hk
  have hN0 : 0 < p ^ k := pow_pos hp.pos k
  have hpN : p ∣ p ^ k := dvd_pow_self p hk.ne'
  have hcard := card_filter_eq p k hk hN2
  set d := Nat.totient (p ^ k) / 2 with hd

  have hmon : h.Monic := hh.monic
  have hdegh : h.natDegree = d := by
    refine le_antisymm hh.natDegree_le ?_
    exact Polynomial.le_natDegree_of_ne_zero (by rw [hh.coeff_eq_one]; exact one_ne_zero)

  have hQne : ∀ m : ℕ, ¬ p ∣ m → m • Q ≠ 0 := by
    intro m hm
    refine nsmul_ne_zero W Q hQ fun hd' => hm (dvd_trans hpN hd')
  have hroots : ∀ a ∈ (Finset.Icc 1 (p ^ k / 2)).filter (fun a => ¬ p ∣ a), h.eval (xOf W (a • Q)) = 0 := by
    intro a ha
    obtain ⟨ha1, ha2, hpa⟩ := two_mul_lt_of_mem p k hk hN2 ha
    rcases Nat.eq_or_lt_of_le ha1 with h1 | h1
    · rw [← h1, one_nsmul, hQe, xOf_some]; exact hroot
    ·
      have hdv := hh.dvd_smulNumerator a (by omega) (by omega) hpa
      have hmQ : a • Affine.Point.some x y hxy ≠ 0 := by rw [← hQe]; exact hQne a hpa
      obtain ⟨hΨ, hΦ⟩ := PsiSq_ne_zero_and_Phi_eq W hxy a hmQ
      rw [← hQe] at hΦ
      set s := (W.ΨSq (a : ℤ)).eval x with hs
      set x' := xOf W (a • Q) with hx'
      have heval : (W.smulNumerator a d h).eval x =
          s ^ d * ∑ i ∈ Finset.range (d + 1), h.coeff i * x' ^ i := by
        rw [WeierstrassCurve.smulNumerator, eval_finsetSum, Finset.mul_sum]
        refine Finset.sum_congr rfl fun i hi => ?_
        rw [Finset.mem_range] at hi
        rw [eval_mul, eval_mul, eval_C, eval_pow, eval_pow, hΦ, mul_pow]
        have : s ^ d = s ^ i * s ^ (d - i) := by rw [← pow_add, Nat.add_sub_cancel' (by omega)]
        rw [this]; ring
      have hzero : (W.smulNumerator a d h).eval x = 0 := by
        obtain ⟨c, hc⟩ := hdv
        rw [hc, eval_mul, hroot, zero_mul]
      rw [heval, ← eval_eq_sum_range' (by rw [hdegh]; exact Nat.lt_succ_self d) x'] at hzero
      rcases mul_eq_zero.mp hzero with h0 | h0
      · exact absurd (pow_eq_zero_iff'.mp h0).1 hΨ
      · exact h0

  have hdvd : genKer W Q p k ∣ h := genKer_dvd_of_eval_eq_zero W Q p k hQ hk hN2 h hroots
  have hdegG : (genKer W Q p k).natDegree = d := by rw [natDegree_genKer, hcard]
  exact Polynomial.eq_of_monic_of_dvd_of_natDegree_le (monic_genKer W Q p k) hmon hdvd (by rw [hdegh, hdegG])

end P2MtkGenKernel

end

universe u

open Polynomial in

theorem solution
    {Ω : Type u} [Field Ω] [IsAlgClosed Ω] [DecidableEq Ω] (W : WeierstrassCurve Ω) [W.IsElliptic]
    (p k : ℕ) [Fact p.Prime] (hp : (p : Ω) ≠ 0) (hpk : 3 ≤ p ^ k)
    (h : Polynomial Ω) (hh : W.IsCyclicGenKernel p k h)
    (Q : W.toAffine.Point) (hQ : addOrderOf Q = p ^ k) (hroot : ∃ (x y : Ω) (hxy : W.toAffine.Nonsingular x y),
      Q = WeierstrassCurve.Affine.Point.some x y hxy ∧ h.IsRoot x) :
    h = ∏ a ∈ (Finset.Icc 1 (p ^ k / 2)).filter (fun a => ¬ p ∣ a), (X - C ((a • Q).coordsOrZero).1) := by
  obtain ⟨x, y, hxy, hQe, hr⟩ := hroot
  exact P2MtkGenKernel.eq_genKer_of_isRoot W Q p k h hh hQ hpk hxy hQe hr
