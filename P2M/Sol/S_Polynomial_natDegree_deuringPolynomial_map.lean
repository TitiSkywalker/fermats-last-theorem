module
public import Mathlib
public import Definitions.Def_Polynomial_DeuringPolynomial
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Polynomial_natDegree_deuringPolynomial_map

set_option autoImplicit false

p2m_open "Polynomial P2MW.S_Polynomial_natDegree_deuringPolynomial_map.Polynomial Finset"

namespace Polynomial
p2m_export "Polynomial" "C natDegree_iterate_derivative X eval_mul coeff_map derivative_add coeff coeff_iterate_derivative eval_finsetSum degree map_map coeff_sub map one_lt_rootMultiplicity_iff_isRoot mem_roots count_roots eval_zero derivative_X Monic comp roots coeff_X_mul natDegree_eq_of_le_of_coeff_ne_zero eval_pow derivative_one derivative_pow separable_map derivative_mul Separable coeff_zero natDegree eval_X eval_C derivative_sub eval₂_at_one eq_C_of_natDegree_le_zero coeff_zero_eq_eval_zero natDegree_map derivative natDegree_le_iff_coeff_eq_zero coeff_C_mul finsetSum_coeff nodup_roots eval_map ext coeff_C_mul_X_pow IsRoot ring coeff_X_mul_zero coeff_derivative eval monic_of_natDegree_le_of_coeff_eq_one splits_iff_card_roots nodup_roots_iff_of_splits derivative_natCast deuringPolynomial"
p2m_open "Polynomial"

section integer

variable (q : ℕ)

theorem coeff_deuringPolynomial (n : ℕ) :
    (deuringPolynomial q).coeff n = ((((q - 1) / 2).choose n : ℤ)) ^ 2 := by
  simp only [deuringPolynomial, finsetSum_coeff, coeff_C_mul_X_pow]
  simp only [Finset.sum_ite_eq, Finset.mem_range]
  split_ifs with h
  · rfl
  · rw [Nat.choose_eq_zero_of_lt (by omega)]
    simp

theorem natDegree_deuringPolynomial_le : (deuringPolynomial q).natDegree ≤ (q - 1) / 2 := by
  rw [natDegree_le_iff_coeff_eq_zero]
  intro n hn
  rw [coeff_deuringPolynomial, Nat.choose_eq_zero_of_lt (by exact_mod_cast hn)]
  simp

theorem deuringPolynomial_monic : (deuringPolynomial q).Monic :=
  monic_of_natDegree_le_of_coeff_eq_one _ (natDegree_deuringPolynomial_le q)
    (by rw [coeff_deuringPolynomial, Nat.choose_self]; simp)

theorem natDegree_deuringPolynomial : (deuringPolynomial q).natDegree = (q - 1) / 2 :=
  natDegree_eq_of_le_of_coeff_ne_zero (natDegree_deuringPolynomial_le q)
    (by rw [coeff_deuringPolynomial, Nat.choose_self]; simp)

end integer

section field

variable {F : Type*} [Field F] (q : ℕ)

theorem natDegree_deuringPolynomial_map' :
    ((deuringPolynomial q).map (Int.castRingHom F)).natDegree = (q - 1) / 2 := by
  rw [(deuringPolynomial_monic q).natDegree_map, natDegree_deuringPolynomial]

end field

section exported

end exported

end Polynomial

theorem solution {F : Type*} [Field F] (q : ℕ) :
    ((deuringPolynomial q).map (Int.castRingHom F)).natDegree = (q - 1) / 2 :=
  Polynomial.natDegree_deuringPolynomial_map' q
