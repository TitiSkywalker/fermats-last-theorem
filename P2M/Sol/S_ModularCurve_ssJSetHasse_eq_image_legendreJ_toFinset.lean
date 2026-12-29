module
public import Mathlib
public import Definitions.Def_WeierstrassCurve_HasseInvariant
public import Definitions.Def_Polynomial_DeuringPolynomial
public import Definitions.Def_ModularCurve_LegendreJ
public import Theorems.Thm_ModularCurve_ssJSetHasse_eq_image_legendreJ
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_ssJSetHasse_eq_image_legendreJ_toFinset

set_option autoImplicit false

p2m_open "Polynomial P2MW.S_ModularCurve_ssJSetHasse_eq_image_legendreJ_toFinset.Polynomial"

noncomputable section

namespace Polynomial
p2m_export "Polynomial" "C mem_roots' C_comp X mul_comp coeff monomial eval_finsetSum degree C_pow map eval_zero comp roots pow_comp X_comp natDegree as_sum_range' C_mul_X_pow_eq_monomial coeff_X_pow_mul coeff_X_add_C_pow C_neg coeff_C_mul finsetSum_coeff sum_comp coeff_eq_zero_of_natDegree_lt mod ext ring coeff_mul eval deuringPolynomial"
p2m_open "Polynomial"

theorem eval_map_deuringPolynomial {R : Type*} [CommRing R] (q : ℕ) (t : R) :
    ((deuringPolynomial q).map (Int.castRingHom R)).eval t
      = ∑ i ∈ Finset.range ((q - 1) / 2 + 1), ((((q - 1) / 2).choose i : R)) ^ 2 * t ^ i := by
  simp [deuringPolynomial, Polynomial.map_sum, eval_finsetSum]

theorem eval_zero_map_deuringPolynomial' {R : Type*} [CommRing R] (q : ℕ) :
    ((deuringPolynomial q).map (Int.castRingHom R)).eval 0 = 1 := by
  rw [eval_map_deuringPolynomial, Finset.sum_range_succ']
  simp

theorem map_deuringPolynomial_ne_zero' {R : Type*} [CommRing R] [Nontrivial R] (q : ℕ) :
    (deuringPolynomial q).map (Int.castRingHom R) ≠ 0 := fun h => by
  have := eval_zero_map_deuringPolynomial' (R := R) q
  rw [h, eval_zero] at this
  exact zero_ne_one this

end Polynomial

namespace ModularCurve
p2m_export "ModularCurve" "ssJSetHasse legendreJ ssJSetHasse_eq_image_legendreJ"
p2m_open "ModularCurve"

open WeierstrassCurve

theorem ssJSetHasse_eq_image_legendreJ_toFinset' (q : ℕ) [Fact q.Prime] (hq : q ≠ 2) (K : Type*)
    [Field K] [IsAlgClosed K] [CharP K q] [DecidableEq K] :
    ssJSetHasse q K
      = legendreJ '' ↑(((Polynomial.deuringPolynomial q).map (Int.castRingHom K)).roots.toFinset) := by
  rw [ssJSetHasse_eq_image_legendreJ q hq K]
  congr 1
  ext t
  simp [map_deuringPolynomial_ne_zero']

end ModularCurve

end

p2m_open "Polynomial P2MW.S_ModularCurve_ssJSetHasse_eq_image_legendreJ_toFinset.Polynomial ModularCurve P2MW.S_ModularCurve_ssJSetHasse_eq_image_legendreJ_toFinset.ModularCurve"

theorem solution (q : ℕ) [Fact q.Prime] (hq : q ≠ 2) (K : Type*)
    [Field K] [IsAlgClosed K] [CharP K q] [DecidableEq K] :
    ssJSetHasse q K
      = legendreJ '' ↑(((Polynomial.deuringPolynomial q).map (Int.castRingHom K)).roots.toFinset) :=
  ModularCurve.ssJSetHasse_eq_image_legendreJ_toFinset' q hq K
