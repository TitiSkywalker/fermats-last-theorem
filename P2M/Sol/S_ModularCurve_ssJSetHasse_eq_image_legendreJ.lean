module
public import Mathlib
public import Definitions.Def_WeierstrassCurve_HasseInvariant
public import Definitions.Def_Polynomial_DeuringPolynomial
public import Definitions.Def_ModularCurve_LegendreJ
public import Theorems.Thm_WeierstrassCurve_isElliptic_legendreCurve_iff
public import Theorems.Thm_WeierstrassCurve_j_legendreCurve
public import Theorems.Thm_WeierstrassCurve_hasseInvariant_legendreCurve
public import Theorems.Thm_WeierstrassCurve_hasseInvariant_variableChange
public import Theorems.Thm_ModularCurve_exists_legendreJ_eq
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_ssJSetHasse_eq_image_legendreJ

set_option autoImplicit false

p2m_open "Polynomial P2MW.S_ModularCurve_ssJSetHasse_eq_image_legendreJ.Polynomial"

noncomputable section

namespace Polynomial
p2m_export "Polynomial" "C C_comp X mul_comp coeff monomial eval_finsetSum degree C_pow map eval_zero comp roots pow_comp X_comp natDegree as_sum_range' C_mul_X_pow_eq_monomial coeff_X_pow_mul coeff_X_add_C_pow C_neg coeff_C_mul finsetSum_coeff sum_comp coeff_eq_zero_of_natDegree_lt mod ext ring coeff_mul eval deuringPolynomial"
p2m_open "Polynomial"

theorem eval_map_deuringPolynomial {R : Type*} [CommRing R] (q : ℕ) (t : R) :
    ((deuringPolynomial q).map (Int.castRingHom R)).eval t
      = ∑ i ∈ Finset.range ((q - 1) / 2 + 1), ((((q - 1) / 2).choose i : R)) ^ 2 * t ^ i := by
  simp [deuringPolynomial, Polynomial.map_sum, eval_finsetSum]

theorem eval_zero_map_deuringPolynomial' {R : Type*} [CommRing R] (q : ℕ) :
    ((deuringPolynomial q).map (Int.castRingHom R)).eval 0 = 1 := by
  rw [eval_map_deuringPolynomial, Finset.sum_range_succ']
  simp

theorem eval_one_map_deuringPolynomial_ne_zero' {K : Type*} [Field K] (q : ℕ) [hp : Fact q.Prime]
    [CharP K q] : ((deuringPolynomial q).map (Int.castRingHom K)).eval 1 ≠ 0 := by
  rw [eval_map_deuringPolynomial]
  simp only [one_pow, mul_one, ← Nat.cast_pow, ← Nat.cast_sum, Nat.sum_range_choose_sq, Ne,
    CharP.cast_eq_zero_iff K q]
  intro h
  have hq := hp.out.two_le
  set m := (q - 1) / 2 with hm
  have hdvd : (2 * m).choose m ∣ (2 * m).factorial :=
    ⟨m.factorial * (2 * m - m).factorial, by
      rw [← mul_assoc]; exact (Nat.choose_mul_factorial_mul_factorial (by omega)).symm⟩
  have := (hp.out.dvd_factorial).mp (h.trans hdvd)
  omega

end Polynomial

namespace WeierstrassCurve
p2m_export "WeierstrassCurve" "map exists_variableChange_of_j_eq j legendreCurve isElliptic_legendreCurve_iff j_legendreCurve hasseInvariant_legendreCurve hasseInvariant_variableChange"
p2m_open "WeierstrassCurve"

theorem isElliptic_legendreCurve {K : Type*} [Field K] (t : K) (h2 : (2 : K) ≠ 0) (h0 : t ≠ 0)
    (h1 : t ≠ 1) : (legendreCurve t).IsElliptic :=
  (isElliptic_legendreCurve_iff t h2).mpr ⟨h0, h1⟩

end WeierstrassCurve

namespace ModularCurve
p2m_export "ModularCurve" "ssJSetHasse legendreJ exists_legendreJ_eq"
p2m_open "ModularCurve"

p2m_open "WeierstrassCurve P2MW.S_ModularCurve_ssJSetHasse_eq_image_legendreJ.WeierstrassCurve"

theorem two_ne_zero_of_charP_of_ne_two (K : Type*) [Field K] {q : ℕ} [hp : Fact q.Prime]
    [CharP K q] (hq2 : q ≠ 2) : (2 : K) ≠ 0 := by
  have : ((2 : ℕ) : K) ≠ 0 := by
    rw [Ne, CharP.cast_eq_zero_iff K q]
    intro h
    exact hq2 ((Nat.prime_dvd_prime_iff_eq hp.out Nat.prime_two).mp h)
  exact this

theorem exists_param_of_mem_ssJSetHasse {K : Type*} [Field K] [IsAlgClosed K] {q : ℕ}
    [hp : Fact q.Prime] [CharP K q] (hq2 : q ≠ 2) {j : K} (hj : j ∈ ssJSetHasse q K) :
    ∃ t : K, t ≠ 0 ∧ t ≠ 1 ∧ ((deuringPolynomial q).map (Int.castRingHom K)).eval t = 0 ∧
      legendreJ t = j := by
  have h2 := two_ne_zero_of_charP_of_ne_two K hq2
  obtain ⟨t, ht0, ht1, rfl⟩ := exists_legendreJ_eq h2 j
  haveI := isElliptic_legendreCurve t h2 ht0 ht1
  have h := hj (legendreCurve t) (j_legendreCurve t)
  rw [hasseInvariant_legendreCurve (hp.out.odd_of_ne_two hq2)] at h
  refine ⟨t, ht0, ht1, ?_, rfl⟩
  have h4 : (-4 : K) ^ ((q - 1) / 2) ≠ 0 := by
    refine pow_ne_zero _ (neg_ne_zero.mpr ?_)
    rw [show (4 : K) = 2 ^ 2 by norm_num]; exact pow_ne_zero _ h2
  exact (mul_eq_zero.mp h).resolve_left h4

theorem legendreJ_mem_ssJSetHasse {K : Type*} [Field K] [IsAlgClosed K] {q : ℕ} [hp : Fact q.Prime]
    [CharP K q] (hq2 : q ≠ 2) {t : K} (ht0 : t ≠ 0) (ht1 : t ≠ 1)
    (hH : ((deuringPolynomial q).map (Int.castRingHom K)).eval t = 0) :
    legendreJ t ∈ ssJSetHasse q K := by
  have h2 := two_ne_zero_of_charP_of_ne_two K hq2
  haveI := isElliptic_legendreCurve t h2 ht0 ht1
  haveI := IsSepClosed.of_isAlgClosed K
  rw [ssJSetHasse, Set.mem_setOf_eq]
  intro W _ hW
  obtain ⟨v, rfl⟩ := exists_variableChange_of_j_eq (legendreCurve t) W (by rw [hW, j_legendreCurve])
  rw [hasseInvariant_variableChange, hasseInvariant_legendreCurve (hp.out.odd_of_ne_two hq2), hH]
  simp

theorem ssJSetHasse_eq_image_of_eval_ne_zero {K : Type*} [Field K] [IsAlgClosed K] {q : ℕ}
    [Fact q.Prime] [CharP K q] (hq2 : q ≠ 2)
    (H0 : ((deuringPolynomial q).map (Int.castRingHom K)).eval 0 ≠ 0)
    (H1 : ((deuringPolynomial q).map (Int.castRingHom K)).eval 1 ≠ 0) :
    ssJSetHasse q K
      = legendreJ '' {t | ((deuringPolynomial q).map (Int.castRingHom K)).eval t = 0} := by
  ext j
  constructor
  · intro hj
    obtain ⟨t, -, -, hH, rfl⟩ := exists_param_of_mem_ssJSetHasse hq2 hj
    exact ⟨t, hH, rfl⟩
  · rintro ⟨t, hH, rfl⟩
    refine legendreJ_mem_ssJSetHasse hq2 ?_ ?_ hH
    · rintro rfl; exact H0 hH
    · rintro rfl; exact H1 hH

theorem ssJSetHasse_eq_image_legendreJ' (q : ℕ) [Fact q.Prime] (hq : q ≠ 2) (K : Type*) [Field K]
    [IsAlgClosed K] [CharP K q] :
    ssJSetHasse q K
      = legendreJ '' {t | ((Polynomial.deuringPolynomial q).map (Int.castRingHom K)).eval t = 0} := by
  refine ssJSetHasse_eq_image_of_eval_ne_zero hq ?_ ?_
  · rw [eval_zero_map_deuringPolynomial']; exact one_ne_zero
  · exact eval_one_map_deuringPolynomial_ne_zero' q

end ModularCurve

end

p2m_open "Polynomial P2MW.S_ModularCurve_ssJSetHasse_eq_image_legendreJ.Polynomial ModularCurve P2MW.S_ModularCurve_ssJSetHasse_eq_image_legendreJ.ModularCurve"

theorem solution (q : ℕ) [Fact q.Prime] (hq : q ≠ 2) (K : Type*) [Field K]
    [IsAlgClosed K] [CharP K q] :
    ssJSetHasse q K
      = legendreJ '' {t | ((Polynomial.deuringPolynomial q).map (Int.castRingHom K)).eval t = 0} :=
  ModularCurve.ssJSetHasse_eq_image_legendreJ' q hq K
