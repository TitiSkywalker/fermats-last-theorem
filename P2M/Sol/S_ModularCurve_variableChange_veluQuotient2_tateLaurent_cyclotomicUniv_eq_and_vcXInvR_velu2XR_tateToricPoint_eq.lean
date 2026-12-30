module
public import Mathlib
public import Definitions.Def_CyclotomicUniv_Base
public import Definitions.Def_ModularCurve_TateVeluRingTwo
public import Definitions.Def_ModularCurve_TateVeluRing
public import Theorems.Thm_ModularCurve_coeffMap_qExpand
public import Theorems.Thm_ModularCurve_coeffMap_injective
public import Theorems.Thm_WeierstrassCurve_map_veluQuotient_image
public import Theorems.Thm_ModularCurve_exists_variableChange_veluQuotient2_toricPoint_neg_one_tateLaurent_map_qExpand_eq_map_qExpand_mul_two
public import Theorems.Thm_ModularCurve_vcXInv_velu2X_and_vcYInv_velu2Y_toricPoint_tateLaurent_map_qExpand_eq_toricPoint_sq
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_variableChange_veluQuotient2_tateLaurent_cyclotomicUniv_eq_and_vcXInvR_velu2XR_tateToricPoint_eq
attribute [-instance] instDecEqAlgebraicClosureRat WeierstrassCurve.Affine.Point.instDistribMulActionAlgEquiv WeierstrassCurve.Affine.Point.instModuleZModTorsionBy WeierstrassCurve.Affine.Point.instSMulTorsionBy WeierstrassCurve.Affine.Point.instDistribMulActionTorsionBy WeierstrassCurve.Affine.Point.instSMulAlgEquiv WeierstrassCurve.instIsEllipticBaseChange WeierstrassCurve.Univ.Affine.instAddGroupPointFieldBaseChangeMvPolynomialCoeffIntCurve WeierstrassCurve.Univ.instIsEllipticFieldPointedCurve WeierstrassCurve.Univ.instCommRingPoly
attribute [-simp] TateCurve.curve_a₂ TateCurve.b_one TateCurve.curve_a₁ TateCurve.term_zero TateCurve.curve_a₆ TateCurve.curve_a₄ TateCurve.curve_a₃ TateCurve.yfun_zero TateCurve.xfun_zero TateCurve.yTerm_zero TateCurve.xTerm_zero TateCurve.xCoeffFull_succ TateCurve.a₆Coeff_zero TateCurve.a₄Coeff_succ TateCurve.a₄Coeff_zero TateCurve.cauchyMul_zero TateCurve.a₆Coeff_succ TateCurve.yCoeffFull_succ TateCurve.xCoeffFull_zero TateCurve.yCoeffFull_zero TateCurve.cauchyMulInt_zero TateCurve.cauchyMulInt3_zero TateCurve.tent_one TateCurve.Gz_zero TateCurve.cauchyMulInt_one TateCurve.tent_zero TateCurve.Fz_zero FLT.DivisorConvolution.sigma_zero_right FLT.DivisorConvolution.sigma_one_right FLT.DivisorConvolution.sigmaConv_one FLT.DivisorConvolution.sigmaConv_zero TateCurve.tateTorsionPoint_zero_zero WeierstrassCurve.Affine.Point.netCol_one WeierstrassCurve.Affine.Point.xOrZero_zero WeierstrassCurve.Affine.Point.netPairing_zero_right WeierstrassCurve.Affine.Point.netW20_some WeierstrassCurve.Affine.Point.netCol_zero WeierstrassCurve.Affine.Point.netPairing_zero_left WeierstrassCurve.Affine.Point.xOrZero_some WeierstrassCurve.Affine.Point.netW20_zero
attribute [-simp] compl₂EDSAux_neg_two compl₂EDSAux_zero WeierstrassCurve.ωe_zero WeierstrassCurve.Univ.pointedCurve_a₁ WeierstrassCurve.Univ.polyToField_polynomial WeierstrassCurve.Coeff.A₁.sizeOf_spec compl₂EDS_zero compl₂EDS_one WeierstrassCurve.Univ.Affine.smulY_zero Param.C.sizeOf_spec EllSequence.redInvarDenom_zero compl₂EDSAux_two compl₂EDSAux_neg_one compl₂EDSAux_one WeierstrassCurve.Coeff.A₆.sizeOf_spec WeierstrassCurve.ψc_neg WeierstrassCurve.Univ.Affine.smulY_one WeierstrassCurve.Univ.Affine.smulX_one WeierstrassCurve.Coeff.A₂.sizeOf_spec WeierstrassCurve.Univ.pointedCurve_a₄ compl₂EDS_neg WeierstrassCurve.Univ.pointedCurve_a₃ EllSequence.redInvarDenom_two WeierstrassCurve.Univ.pointedCurve_a₆ Param.D.sizeOf_spec WeierstrassCurve.ωe_one WeierstrassCurve.Univ.Affine.smulX_zero WeierstrassCurve.Coeff.A₃.sizeOf_spec EllSequence.redInvarDenom_one WeierstrassCurve.Coeff.A₄.sizeOf_spec WeierstrassCurve.Univ.pointedCurve_a₂ Param.B.sizeOf_spec compl₂EDS_two

set_option autoImplicit false
set_option linter.unusedSectionVars false

open ModularCurve WeierstrassCurve

namespace TateTransfer
namespace Arith

open CyclotomicUniv

section Consts

variable (N : ℕ) {ℓ : ℕ} (h : ℓ ∣ N)

private noncomputable def tB : base N := -(invNat N ℓ h * (((ℓ ^ 2 - 1) * ℓ / 24 : ℕ) : base N))

variable {N} [NeZero N] {F : Type*} [Field F] {z : F} (hz : IsPrimitiveRoot z N)
include hz

end Consts

section Units

variable (N : ℕ) [NeZero N]

theorem ζ_pow_eq_pow_mod (e : ℕ) : ζ N ^ e = ζ N ^ (e % N) := by
  conv_lhs => rw [← Nat.mod_add_div e N, pow_add, pow_mul, (isPrimitiveRoot_ζ N).pow_eq_one, one_pow, mul_one]

theorem isUnit_one_sub_ζ_pow_of_not_dvd (e : ℕ) (he : ¬ N ∣ e) : IsUnit (1 - ζ N ^ e) := by
  rw [ζ_pow_eq_pow_mod N e]
  exact isUnit_one_sub_ζ_pow N (Nat.pos_of_ne_zero fun h0 => he (Nat.dvd_of_mod_eq_zero h0)) (Nat.mod_lt e (NeZero.pos N))

theorem isUnit_ζ_pow_sub_ζ_pow (a b : ℕ) (h : a % N ≠ b % N) : IsUnit (ζ N ^ a - ζ N ^ b) := by
  have hζu : IsUnit (ζ N) := (isPrimitiveRoot_ζ N).isUnit (NeZero.ne N)
  rw [ζ_pow_eq_pow_mod N a, ζ_pow_eq_pow_mod N b]
  set a' := a % N with ha'
  set b' := b % N with hb'
  have ha : a' < N := Nat.mod_lt a (NeZero.pos N)
  have hb : b' < N := Nat.mod_lt b (NeZero.pos N)
  rcases lt_or_gt_of_ne h with hlt | hlt
  ·
    have e : ζ N ^ a' - ζ N ^ b' = ζ N ^ a' * (1 - ζ N ^ (b' - a')) := by
      rw [mul_sub, mul_one, ← pow_add, Nat.add_sub_cancel' hlt.le]
    rw [e]
    exact (hζu.pow a').mul (isUnit_one_sub_ζ_pow N (by omega) (by omega))
  · have e : ζ N ^ a' - ζ N ^ b' = -(ζ N ^ b' * (1 - ζ N ^ (a' - b'))) := by
      rw [mul_sub, mul_one, ← pow_add, Nat.add_sub_cancel' hlt.le, neg_sub]
    rw [e]
    exact ((hζu.pow b').mul (isUnit_one_sub_ζ_pow N (by omega) (by omega))).neg

end Units

section Roots

variable {M : Type*} [CommMonoid M] {N : ℕ} {z : M} (hz : IsPrimitiveRoot z N)
include hz

theorem isPrimitiveRoot_pow_div {ℓ : ℕ} (hℓ : ℓ ∣ N) (hN : 0 < N) : IsPrimitiveRoot (z ^ (N / ℓ)) ℓ :=
  hz.pow hN (Nat.div_mul_cancel hℓ).symm

theorem pow_pow_eq_one_iff (n ℓ : ℕ) : (z ^ n) ^ ℓ = 1 ↔ N ∣ n * ℓ := by
  rw [← pow_mul, hz.pow_eq_one_iff_dvd]

end Roots

section Exponents

variable {N ℓ n : ℕ} (hℓ : ℓ ∣ N) (hn : ¬ N ∣ n * ℓ)
include hℓ hn

theorem mod_ne_mul_mod (k : ℕ) : n % N ≠ (N / ℓ * k) % N := by
  intro h
  apply hn
  have hN : N = N / ℓ * ℓ := (Nat.div_mul_cancel hℓ).symm

  have h1 : (n * ℓ) % N = (N / ℓ * k * ℓ) % N := by
    rw [Nat.mul_mod, h, ← Nat.mul_mod]
  rw [Nat.dvd_iff_mod_eq_zero, h1, show N / ℓ * k * ℓ = N * k by
    conv_rhs => rw [hN]
    ring]
  exact Nat.mul_mod_right N k

theorem not_dvd_add_mul (k : ℕ) : ¬ N ∣ n + N / ℓ * k := by
  intro h
  apply hn
  have hN : N / ℓ * k * ℓ = N * k := by
    conv_rhs => rw [← Nat.div_mul_cancel hℓ]
    ring
  have h2 : N ∣ (n + N / ℓ * k) * ℓ := Dvd.dvd.mul_right h ℓ
  rw [add_mul, hN] at h2
  exact (Nat.dvd_add_right (Dvd.intro k rfl)).mp (by rwa [add_comm] at h2)

end Exponents

end TateTransfer.Arith

namespace TateTransfer
namespace Shared

open CyclotomicUniv ModularCurve.TateVeluRing TateTransfer.Arith
open scoped Classical

theorem tateLaurent_map_qExpand_map_coeffMap {A B : Type*} [CommRing A] [CommRing B] (f : A →+* B) (n : ℕ) [NeZero n] :
    ((tateLaurent A).map (qExpand A n)).map (coeffMap f) = (tateLaurent B).map (qExpand B n) := by
  rw [WeierstrassCurve.map_map, show (coeffMap f).comp (qExpand A n) = (qExpand B n).comp (coeffMap f) from
    RingHom.ext fun x => coeffMap_qExpand f n x, ← WeierstrassCurve.map_map, tateLaurent_map_coeffMap]

theorem toricPoint_fst_ne (K : Type*) [Field K] (p : ℕ) {c d : K} (hc1 : c ≠ 1) (hd1 : d ≠ 1) (hcd : c ≠ d)
    (hcd' : c * d ≠ 1) : (toricPoint K p c).1 ≠ (toricPoint K p d).1 := by
  intro h
  have hx := congrArg (fun f : LaurentSeries K => f.coeff (0 : ℤ)) h
  have h0 : ∀ u : K, (toricPoint K p u).1.coeff (0 : ℤ) = u / (1 - u) ^ 2 := fun u => by
    rw [toricPoint_fst, show (0 : ℤ) = ((0 : ℕ) : ℤ) from rfl, HahnSeries.ofPowerSeries_apply_coeff,
      PowerSeries.coeff_mk, if_pos rfl]
  simp only [h0] at hx
  rw [div_eq_div_iff (pow_ne_zero 2 (sub_ne_zero.mpr (Ne.symm hc1)))
    (pow_ne_zero 2 (sub_ne_zero.mpr (Ne.symm hd1)))] at hx
  have hkey : (c - d) * (1 - c * d) = 0 := by linear_combination hx
  rcases mul_eq_zero.mp hkey with h0 | h0
  · exact hcd (sub_eq_zero.mp h0)
  · exact hcd' (by linear_combination -h0)

section

variable (N : ℕ) [NeZero N] {F : Type*} [Field F] {z : F} (hz : IsPrimitiveRoot z N)

local notation "Bs" => CyclotomicUniv.base N

theorem val_ζUnit_pow (a : ℕ) : ((ζUnit N ^ a : (Bs)ˣ) : Bs) = ζ N ^ a := by
  rw [Units.val_pow_eq_pow_val, val_ζUnit]

include hz

theorem map_tateToricPoint (p : ℕ) {a : ℕ} (ha : ¬ N ∣ a) :
    Prod.map (coeffMap (lift hz)) (coeffMap (lift hz)) (tateToricPoint Bs p (ζUnit N ^ a)) = toricPoint F p (z ^ a) := by
  have hunit : IsUnit (1 - ((ζUnit N ^ a : (Bs)ˣ) : Bs)) := by
    rw [val_ζUnit_pow]; exact isUnit_one_sub_ζ_pow_of_not_dvd N a ha
  rw [tateToricPoint_map _ p _ hunit, tateToricPoint_eq_toricPoint]
  congr 1
  rw [Units.coe_map, MonoidHom.coe_coe, val_ζUnit_pow, map_pow, lift_ζ]

variable {ℓ : ℕ} (hℓN : ℓ ∣ N) (hℓ : ℓ.Prime)
include hℓN hℓ

omit hz in
theorem not_dvd_div_mul {k : ℕ} (hk : k ∈ Finset.Icc 1 (ℓ / 2)) : ¬ N ∣ N / ℓ * k := by
  rw [Finset.mem_Icc] at hk
  have hNℓ : 0 < N / ℓ := Nat.div_pos (Nat.le_of_dvd (NeZero.pos N) hℓN) hℓ.pos
  intro h
  have hkℓ : k < ℓ := by have := Nat.div_le_self ℓ 2; have := hℓ.two_le; omega
  have h1 : N / ℓ * k < N := by
    calc N / ℓ * k < N / ℓ * ℓ := Nat.mul_lt_mul_of_pos_left hkℓ hNℓ
      _ = N := Nat.div_mul_cancel hℓN
  have h2 : 0 < N / ℓ * k := Nat.mul_pos hNℓ (by omega)
  exact absurd (Nat.le_of_dvd h2 h) (not_le.mpr h1)

theorem image_kernel (p : ℕ) :
    ((Finset.Icc 1 (ℓ / 2)).image fun k => tateToricPoint Bs p ((ζUnit N ^ (N / ℓ)) ^ k)).image
        (Prod.map (coeffMap (lift hz)) (coeffMap (lift hz))) =
      (Finset.Icc 1 (ℓ / 2)).image fun k => toricPoint F p ((z ^ (N / ℓ)) ^ k) := by
  rw [Finset.image_image]
  refine Finset.image_congr fun k hk => ?_
  rw [Function.comp_apply, ← pow_mul, map_tateToricPoint N hz p (not_dvd_div_mul N hℓN hℓ hk), pow_mul]

theorem injOn_kernel (hℓ2 : ℓ ≠ 2) (p : ℕ) :
    Set.InjOn (Prod.map (coeffMap (lift hz)) (coeffMap (lift hz)))
      ((Finset.Icc 1 (ℓ / 2)).image fun k => tateToricPoint Bs p ((ζUnit N ^ (N / ℓ)) ^ k) : Finset _) := by
  intro Q hQ Q' hQ' h
  rw [Finset.coe_image, Set.mem_image] at hQ hQ'
  obtain ⟨k, hk, rfl⟩ := hQ
  obtain ⟨k', hk', rfl⟩ := hQ'
  rw [Finset.mem_coe] at hk hk'
  rw [← pow_mul, ← pow_mul, map_tateToricPoint N hz p (not_dvd_div_mul N hℓN hℓ hk),
    map_tateToricPoint N hz p (not_dvd_div_mul N hℓN hℓ hk'), pow_mul, pow_mul] at h
  suffices hkk : k = k' by rw [hkk]
  have hz' : IsPrimitiveRoot (z ^ (N / ℓ)) ℓ := isPrimitiveRoot_pow_div hz hℓN (NeZero.pos N)
  rw [Finset.mem_Icc] at hk hk'
  have hodd : Odd ℓ := hℓ.odd_of_ne_two hℓ2
  have hone : ∀ j : ℕ, 0 < j → j < ℓ → (z ^ (N / ℓ)) ^ j ≠ 1 := fun j h1 h2 =>
    hz'.pow_ne_one_of_pos_of_lt h1.ne' h2
  by_contra hne
  have h1 : (z ^ (N / ℓ)) ^ k ≠ (z ^ (N / ℓ)) ^ k' := fun e => hne (hz'.pow_inj (by omega) (by omega) e)
  have h2 : (z ^ (N / ℓ)) ^ k * (z ^ (N / ℓ)) ^ k' ≠ 1 := by
    rw [← pow_add]; exact hone (k + k') (by omega) (by obtain ⟨t, rfl⟩ := hodd; omega)
  exact toricPoint_fst_ne F p (hone k (by omega) (by obtain ⟨t, rfl⟩ := hodd; omega))
    (hone k' (by omega) (by obtain ⟨t, rfl⟩ := hodd; omega)) h1 h2 (congrArg Prod.fst h)

omit hz in

theorem isUnit_sub_kernel (p : ℕ) {n : ℕ} (hn : ¬ N ∣ n * ℓ) :
    ∀ Q ∈ ((Finset.Icc 1 (ℓ / 2)).image fun k => tateToricPoint Bs p ((ζUnit N ^ (N / ℓ)) ^ k)),
      IsUnit ((tateToricPoint Bs p (ζUnit N ^ n)).1 - Q.1) := by
  intro Q hQ
  rw [Finset.mem_image] at hQ
  obtain ⟨k, hk, rfl⟩ := hQ
  rw [← pow_mul]
  have hn' : ¬ N ∣ n := fun h => hn (Dvd.dvd.mul_right h ℓ)
  refine isUnit_tateToricPoint_fst_sub p _ _ ?_ ?_ ?_ ?_
  · rw [val_ζUnit_pow]; exact isUnit_one_sub_ζ_pow_of_not_dvd N n hn'
  · rw [val_ζUnit_pow]; exact isUnit_one_sub_ζ_pow_of_not_dvd N _ (not_dvd_div_mul N hℓN hℓ hk)
  · rw [val_ζUnit_pow, val_ζUnit_pow]; exact isUnit_ζ_pow_sub_ζ_pow N _ _ (mod_ne_mul_mod hℓN hn k)
  · rw [val_ζUnit_pow, val_ζUnit_pow, ← pow_add]; exact isUnit_one_sub_ζ_pow_of_not_dvd N _ (not_dvd_add_mul hℓN hn k)

variable (m : ℕ) [NeZero m]

private theorem _root_.TateTransfer.Shared.map_veluXR (hℓ2 : ℓ ≠ 2) {n : ℕ} (hn : ¬ N ∣ n * ℓ) :
    coeffMap (lift hz) (veluXR ((tateLaurent Bs).map (qExpand Bs m))
        ((Finset.Icc 1 (ℓ / 2)).image fun k => tateToricPoint Bs m ((ζUnit N ^ (N / ℓ)) ^ k))
        (tateToricPoint Bs m (ζUnit N ^ n)).1) =
      ((tateLaurent F).map (qExpand F m)).veluX ((Finset.Icc 1 (ℓ / 2)).image fun k => toricPoint F m ((z ^ (N / ℓ)) ^ k))
        (toricPoint F m (z ^ n)).1 := by
  have hn' : ¬ N ∣ n := fun h => hn (Dvd.dvd.mul_right h ℓ)
  rw [TateVeluRing.map_veluXR _ _ _ _ (injOn_kernel N hz hℓN hℓ hℓ2 m) (isUnit_sub_kernel N hℓN hℓ m hn),
    tateLaurent_map_qExpand_map_coeffMap, image_kernel N hz hℓN hℓ, veluXR_eq_veluX,
    show coeffMap (lift hz) (tateToricPoint Bs m (ζUnit N ^ n)).1 = (toricPoint F m (z ^ n)).1 from
      congrArg Prod.fst (map_tateToricPoint N hz m hn')]

p2m_export "TateTransfer.Shared" "map_veluXR"

private theorem _root_.TateTransfer.Shared.map_veluYR (hℓ2 : ℓ ≠ 2) {n : ℕ} (hn : ¬ N ∣ n * ℓ) :
    coeffMap (lift hz) (veluYR ((tateLaurent Bs).map (qExpand Bs m))
        ((Finset.Icc 1 (ℓ / 2)).image fun k => tateToricPoint Bs m ((ζUnit N ^ (N / ℓ)) ^ k))
        (tateToricPoint Bs m (ζUnit N ^ n)).1 (tateToricPoint Bs m (ζUnit N ^ n)).2) =
      ((tateLaurent F).map (qExpand F m)).veluY ((Finset.Icc 1 (ℓ / 2)).image fun k => toricPoint F m ((z ^ (N / ℓ)) ^ k))
        (toricPoint F m (z ^ n)).1 (toricPoint F m (z ^ n)).2 := by
  have hn' : ¬ N ∣ n := fun h => hn (Dvd.dvd.mul_right h ℓ)
  have hP := map_tateToricPoint N hz m hn'
  rw [TateVeluRing.map_veluYR _ _ _ _ _ (injOn_kernel N hz hℓN hℓ hℓ2 m) (isUnit_sub_kernel N hℓN hℓ m hn),
    tateLaurent_map_qExpand_map_coeffMap, image_kernel N hz hℓN hℓ, veluYR_eq_veluY,
    show coeffMap (lift hz) (tateToricPoint Bs m (ζUnit N ^ n)).1 = (toricPoint F m (z ^ n)).1 from congrArg Prod.fst hP,
    show coeffMap (lift hz) (tateToricPoint Bs m (ζUnit N ^ n)).2 = (toricPoint F m (z ^ n)).2 from congrArg Prod.snd hP]

p2m_export "TateTransfer.Shared" "map_veluYR"

end

end TateTransfer.Shared

namespace TateTransfer
namespace Shared2

open CyclotomicUniv ModularCurve.TateVeluRing TateTransfer.Arith TateTransfer.Shared
open scoped Classical

variable (N : ℕ) [NeZero N] (h2N : 2 ∣ N)

local notation "Bs" => CyclotomicUniv.base N

include h2N

theorem isUnit_two : IsUnit (2 : Bs) := by
  have h := isUnit_natCast_of_dvd N h2N
  rwa [Nat.cast_ofNat] at h

theorem ζ_pow_div_two : ζ N ^ (N / 2) = -1 := by
  have hN2 : 0 < N / 2 := Nat.div_pos (Nat.le_of_dvd (NeZero.pos N) h2N) two_pos
  have hlt : N / 2 < N := Nat.div_lt_self (NeZero.pos N) one_lt_two
  have hsq : (ζ N ^ (N / 2)) ^ 2 = 1 := by
    rw [← pow_mul, Nat.div_mul_cancel h2N, (isPrimitiveRoot_ζ N).pow_eq_one]
  have hne : ζ N ^ (N / 2) ≠ 1 := (isPrimitiveRoot_ζ N).pow_ne_one_of_pos_of_lt hN2.ne' hlt
  have hfac : (ζ N ^ (N / 2) - 1) * (ζ N ^ (N / 2) + 1) = 0 := by
    linear_combination hsq
  rcases mul_eq_zero.mp hfac with h | h
  · exact absurd (sub_eq_zero.mp h) hne
  · linear_combination h

theorem isUnit_one_add_ζ_pow {n : ℕ} (hn : ¬ N ∣ n * 2) : IsUnit (1 + ζ N ^ n) := by
  have h : 1 + ζ N ^ n = 1 - ζ N ^ (n + N / 2 * 1) := by
    rw [mul_one, pow_add, ζ_pow_div_two N h2N]; ring
  rw [h]
  exact isUnit_one_sub_ζ_pow_of_not_dvd N _ (not_dvd_add_mul h2N hn 1)

variable {F : Type*} [Field F] {z : F} (hz : IsPrimitiveRoot z N)
include hz

theorem map_tateToricPoint_neg_one (p : ℕ) :
    Prod.map (coeffMap (lift hz)) (coeffMap (lift hz)) (tateToricPoint Bs p (-1)) = toricPoint F p (-1) := by
  have hunit : IsUnit (1 - ((-1 : (Bs)ˣ) : Bs)) := by
    rw [Units.val_neg, Units.val_one, sub_neg_eq_add, one_add_one_eq_two]; exact isUnit_two N h2N
  rw [tateToricPoint_map _ p _ hunit, tateToricPoint_eq_toricPoint]
  congr 1
  rw [Units.coe_map, MonoidHom.coe_coe, Units.val_neg, Units.val_one, map_neg, map_one]

theorem isUnit_sub_neg_one (p : ℕ) {n : ℕ} (hn : ¬ N ∣ n * 2) :
    IsUnit ((tateToricPoint Bs p (ζUnit N ^ n)).1 - (tateToricPoint Bs p (-1)).1) := by
  have hn' : ¬ N ∣ n := fun h => hn (Dvd.dvd.mul_right h 2)
  refine isUnit_tateToricPoint_fst_sub p _ _ ?_ ?_ ?_ ?_
  · rw [val_ζUnit_pow]; exact isUnit_one_sub_ζ_pow_of_not_dvd N n hn'
  · rw [Units.val_neg, Units.val_one, sub_neg_eq_add, one_add_one_eq_two]; exact isUnit_two N h2N
  · rw [val_ζUnit_pow, Units.val_neg, Units.val_one, sub_neg_eq_add, add_comm]; exact isUnit_one_add_ζ_pow N h2N hn
  · rw [val_ζUnit_pow, Units.val_neg, Units.val_one, mul_neg_one, sub_neg_eq_add]; exact isUnit_one_add_ζ_pow N h2N hn

variable (m : ℕ) [NeZero m]

private theorem _root_.TateTransfer.Shared2.map_velu2XR {n : ℕ} (hn : ¬ N ∣ n * 2) :
    coeffMap (lift hz) (velu2XR ((tateLaurent Bs).map (qExpand Bs m))
        (tateToricPoint Bs m (-1)).1 (tateToricPoint Bs m (-1)).2 (tateToricPoint Bs m (ζUnit N ^ n)).1) =
      ((tateLaurent F).map (qExpand F m)).velu2X (toricPoint F m (-1)).1 (toricPoint F m (-1)).2
        (toricPoint F m (z ^ n)).1 := by
  have hn' : ¬ N ∣ n := fun h => hn (Dvd.dvd.mul_right h 2)
  have hP := map_tateToricPoint N hz m hn'
  have hQ := map_tateToricPoint_neg_one N h2N hz m
  rw [TateVeluRing.map_velu2XR _ _ _ _ _ (isUnit_sub_neg_one N h2N hz m hn), tateLaurent_map_qExpand_map_coeffMap,
    velu2XR_eq_velu2X,
    show coeffMap (lift hz) (tateToricPoint Bs m (-1)).1 = (toricPoint F m (-1)).1 from congrArg Prod.fst hQ,
    show coeffMap (lift hz) (tateToricPoint Bs m (-1)).2 = (toricPoint F m (-1)).2 from congrArg Prod.snd hQ,
    show coeffMap (lift hz) (tateToricPoint Bs m (ζUnit N ^ n)).1 = (toricPoint F m (z ^ n)).1 from congrArg Prod.fst hP]

p2m_export "TateTransfer.Shared2" "map_velu2XR"
private theorem _root_.TateTransfer.Shared2.map_velu2YR {n : ℕ} (hn : ¬ N ∣ n * 2) :
    coeffMap (lift hz) (velu2YR ((tateLaurent Bs).map (qExpand Bs m))
        (tateToricPoint Bs m (-1)).1 (tateToricPoint Bs m (-1)).2
        (tateToricPoint Bs m (ζUnit N ^ n)).1 (tateToricPoint Bs m (ζUnit N ^ n)).2) =
      ((tateLaurent F).map (qExpand F m)).velu2Y (toricPoint F m (-1)).1 (toricPoint F m (-1)).2
        (toricPoint F m (z ^ n)).1 (toricPoint F m (z ^ n)).2 := by
  have hn' : ¬ N ∣ n := fun h => hn (Dvd.dvd.mul_right h 2)
  have hP := map_tateToricPoint N hz m hn'
  have hQ := map_tateToricPoint_neg_one N h2N hz m
  rw [TateVeluRing.map_velu2YR _ _ _ _ _ _ (isUnit_sub_neg_one N h2N hz m hn), tateLaurent_map_qExpand_map_coeffMap,
    velu2YR_eq_velu2Y,
    show coeffMap (lift hz) (tateToricPoint Bs m (-1)).1 = (toricPoint F m (-1)).1 from congrArg Prod.fst hQ,
    show coeffMap (lift hz) (tateToricPoint Bs m (-1)).2 = (toricPoint F m (-1)).2 from congrArg Prod.snd hQ,
    show coeffMap (lift hz) (tateToricPoint Bs m (ζUnit N ^ n)).1 = (toricPoint F m (z ^ n)).1 from congrArg Prod.fst hP,
    show coeffMap (lift hz) (tateToricPoint Bs m (ζUnit N ^ n)).2 = (toricPoint F m (z ^ n)).2 from congrArg Prod.snd hP]

p2m_export "TateTransfer.Shared2" "map_velu2YR"
private theorem _root_.TateTransfer.Shared2.map_veluQuotient2 (C : VariableChange (LaurentSeries Bs)) :
    (C • ((tateLaurent Bs).map (qExpand Bs m)).veluQuotient2
        (tateToricPoint Bs m (-1)).1 (tateToricPoint Bs m (-1)).2).map (coeffMap (lift hz)) =
      (C.map (coeffMap (lift hz))) • ((tateLaurent F).map (qExpand F m)).veluQuotient2
        (toricPoint F m (-1)).1 (toricPoint F m (-1)).2 := by
  have hQ := map_tateToricPoint_neg_one N h2N hz m
  rw [← map_variableChange, TateVeluRing.map_veluQuotient2, tateLaurent_map_qExpand_map_coeffMap,
    show coeffMap (lift hz) (tateToricPoint Bs m (-1)).1 = (toricPoint F m (-1)).1 from congrArg Prod.fst hQ,
    show coeffMap (lift hz) (tateToricPoint Bs m (-1)).2 = (toricPoint F m (-1)).2 from congrArg Prod.snd hQ]

p2m_export "TateTransfer.Shared2" "map_veluQuotient2"
theorem map_tateToricPoint_sq {n : ℕ} (hn : ¬ N ∣ n * 2) :
    Prod.map (coeffMap (lift hz)) (coeffMap (lift hz)) (tateToricPoint Bs (m * 2) ((ζUnit N ^ n) ^ 2)) =
      toricPoint F (m * 2) ((z ^ n) ^ 2) := by
  rw [← pow_mul, map_tateToricPoint N hz (m * 2) hn, pow_mul]

end TateTransfer.Shared2

open TateTransfer.Shared TateTransfer.Shared2 TateTransfer.Arith CyclotomicUniv ModularCurve.TateVeluRing in
open scoped Classical in
theorem solution
    (N : ℕ) [NeZero N] (h2N : 2 ∣ N) (m : ℕ) [NeZero m]
    (C : WeierstrassCurve.VariableChange (LaurentSeries (CyclotomicUniv.base N)))
    (hu : (C.u : LaurentSeries (CyclotomicUniv.base N)) = (2 : LaurentSeries (CyclotomicUniv.base N)))
    (hr : C.r = HahnSeries.C (CyclotomicUniv.invNat N 2 h2N ^ 2))
    (hs : C.s = HahnSeries.C (CyclotomicUniv.invNat N 2 h2N))
    (ht : C.t = HahnSeries.C (-(CyclotomicUniv.invNat N 2 h2N ^ 3))) :
    C • ((tateLaurent (CyclotomicUniv.base N)).map (qExpand (CyclotomicUniv.base N) m)).veluQuotient2
        (tateToricPoint (CyclotomicUniv.base N) m (-1)).1 (tateToricPoint (CyclotomicUniv.base N) m (-1)).2 =
      (tateLaurent (CyclotomicUniv.base N)).map (qExpand (CyclotomicUniv.base N) (m * 2)) ∧
    ∀ n : ℕ, ¬ N ∣ n * 2 →
      ModularCurve.TateVeluRing.vcXInvR C
          (ModularCurve.TateVeluRing.velu2XR ((tateLaurent (CyclotomicUniv.base N)).map (qExpand (CyclotomicUniv.base N) m))
            (tateToricPoint (CyclotomicUniv.base N) m (-1)).1 (tateToricPoint (CyclotomicUniv.base N) m (-1)).2
            (tateToricPoint (CyclotomicUniv.base N) m (CyclotomicUniv.ζUnit N ^ n)).1) =
        (tateToricPoint (CyclotomicUniv.base N) (m * 2) ((CyclotomicUniv.ζUnit N ^ n) ^ 2)).1 ∧
      ModularCurve.TateVeluRing.vcYInvR C
          (ModularCurve.TateVeluRing.velu2XR ((tateLaurent (CyclotomicUniv.base N)).map (qExpand (CyclotomicUniv.base N) m))
            (tateToricPoint (CyclotomicUniv.base N) m (-1)).1 (tateToricPoint (CyclotomicUniv.base N) m (-1)).2
            (tateToricPoint (CyclotomicUniv.base N) m (CyclotomicUniv.ζUnit N ^ n)).1)
          (ModularCurve.TateVeluRing.velu2YR ((tateLaurent (CyclotomicUniv.base N)).map (qExpand (CyclotomicUniv.base N) m))
            (tateToricPoint (CyclotomicUniv.base N) m (-1)).1 (tateToricPoint (CyclotomicUniv.base N) m (-1)).2
            (tateToricPoint (CyclotomicUniv.base N) m (CyclotomicUniv.ζUnit N ^ n)).1
            (tateToricPoint (CyclotomicUniv.base N) m (CyclotomicUniv.ζUnit N ^ n)).2) =
        (tateToricPoint (CyclotomicUniv.base N) (m * 2) ((CyclotomicUniv.ζUnit N ^ n) ^ 2)).2 := by
  haveI : NeZero ((N : ℕ) : ℚ) := ⟨Nat.cast_ne_zero.mpr (NeZero.ne N)⟩
  haveI : IsCyclotomicExtension {N} ℚ (CyclotomicField N ℚ) := CyclotomicField.isCyclotomicExtension N ℚ
  set z : CyclotomicField N ℚ := IsCyclotomicExtension.zeta N ℚ (CyclotomicField N ℚ) with hzdef
  have hz : IsPrimitiveRoot z N := IsCyclotomicExtension.zeta_spec N ℚ (CyclotomicField N ℚ)
  have hinj : Function.Injective (coeffMap (lift hz)) := coeffMap_injective (lift_injective hz)
  obtain ⟨C', hu', hr', hs', ht', hC'⟩ :=
    exists_variableChange_veluQuotient2_toricPoint_neg_one_tateLaurent_map_qExpand_eq_map_qExpand_mul_two
      (CyclotomicField N ℚ) m
  have h2 : lift hz (invNat N 2 h2N) = (2 : CyclotomicField N ℚ)⁻¹ := by rw [lift_invNat, Nat.cast_ofNat]
  have hCC : C.map (coeffMap (lift hz)) = C' := by
    ext
    · rw [VariableChange.map_u, Units.coe_map, MonoidHom.coe_coe, hu, map_ofNat, hu']
    · rw [VariableChange.map_r, hr, TateVeluRing.coeffMap_C, hr', map_pow, h2,
        show ((2 : CyclotomicField N ℚ)⁻¹) ^ 2 = (1 : CyclotomicField N ℚ) / 4 by norm_num]
    · rw [VariableChange.map_s, hs, TateVeluRing.coeffMap_C, hs', h2, inv_eq_one_div]
    · rw [VariableChange.map_t, ht, TateVeluRing.coeffMap_C, ht', map_neg, map_pow, h2,
        show ((2 : CyclotomicField N ℚ)⁻¹) ^ 3 = (1 : CyclotomicField N ℚ) / 8 by norm_num]
  refine ⟨?_, fun n hn => ?_⟩
  · apply WeierstrassCurve.map_injective hinj
    simp only
    rw [map_veluQuotient2 N h2N hz m C, hCC, hC', tateLaurent_map_qExpand_map_coeffMap]
  · have hc0 : z ^ n ≠ 0 := pow_ne_zero _ (hz.ne_zero (NeZero.ne N))
    have hc2 : (z ^ n) ^ 2 ≠ 1 := fun h => hn ((pow_pow_eq_one_iff hz n 2).mp h)
    obtain ⟨hX, hY⟩ := vcXInv_velu2X_and_vcYInv_velu2Y_toricPoint_tateLaurent_map_qExpand_eq_toricPoint_sq
      (CyclotomicField N ℚ) m C' hu' hr' hs' ht' (z ^ n) hc0 hc2
    have hT := map_tateToricPoint_sq N h2N hz m hn
    refine ⟨hinj ?_, hinj ?_⟩
    · rw [map_vcXInvR, vcXInvR_eq, map_velu2XR N h2N hz m hn, hCC, hX]
      exact (congrArg Prod.fst hT).symm
    · rw [map_vcYInvR, vcYInvR_eq, map_velu2XR N h2N hz m hn, map_velu2YR N h2N hz m hn, hCC, hY]
      exact (congrArg Prod.snd hT).symm
