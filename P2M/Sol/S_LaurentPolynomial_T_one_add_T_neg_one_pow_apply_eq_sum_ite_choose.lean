module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_LaurentPolynomial_T_one_add_T_neg_one_pow_apply_eq_sum_ite_choose

set_option autoImplicit false

theorem solution (R : Type*) [CommSemiring R] (k : ℕ) (m : ℤ) :
    ((LaurentPolynomial.T 1 + LaurentPolynomial.T (-1)) ^ k : LaurentPolynomial R).coeff m =
      ∑ i ∈ Finset.range (k + 1), if (2 * (i : ℤ) - k = m) then ((k.choose i : ℕ) : R) else 0 := by
  classical
  have hcomm : Commute (LaurentPolynomial.T 1 : LaurentPolynomial R) (LaurentPolynomial.T (-1)) :=
    Commute.all _ _
  have hterm : ∀ i ∈ Finset.range (k + 1),
      ((LaurentPolynomial.T 1 : LaurentPolynomial R) ^ i * LaurentPolynomial.T (-1) ^ (k - i) *
          (k.choose i : LaurentPolynomial R)) =
        AddMonoidAlgebra.single (2 * (i : ℤ) - k) ((k.choose i : ℕ) : R) := by
    intro i hi
    have hik : i ≤ k := Nat.lt_succ_iff.mp (Finset.mem_range.mp hi)
    rw [LaurentPolynomial.T_pow, LaurentPolynomial.T_pow, ← LaurentPolynomial.T_add]
    have hexp : (i : ℤ) * 1 + ((k - i : ℕ) : ℤ) * (-1) = 2 * (i : ℤ) - k := by
      push_cast [hik]; ring
    rw [hexp, show ((k.choose i : ℕ) : LaurentPolynomial R) = LaurentPolynomial.C ((k.choose i : ℕ) : R) by
      simp]
    rw [LaurentPolynomial.single_eq_C_mul_T]
    exact mul_comm _ _
  have hsum : ((LaurentPolynomial.T 1 + LaurentPolynomial.T (-1)) ^ k : LaurentPolynomial R) =
      ∑ i ∈ Finset.range (k + 1), AddMonoidAlgebra.single (2 * (i : ℤ) - k) ((k.choose i : ℕ) : R) := by
    rw [hcomm.add_pow]
    exact Finset.sum_congr rfl hterm
  rw [hsum, AddMonoidAlgebra.coeff_sum, Finsupp.finset_sum_apply]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [AddMonoidAlgebra.coeff_single, Finsupp.single_apply]

end S_LaurentPolynomial_T_one_add_T_neg_one_pow_apply_eq_sum_ite_choose
end P2MW
end

-- merged from Theorems/Thm_LaurentPolynomial_T_one_add_T_neg_one_pow_apply_eq_sum_ite_choose.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem LaurentPolynomial.T_one_add_T_neg_one_pow_apply_eq_sum_ite_choose
    (R : Type*) [CommSemiring R] (k : ℕ) (m : ℤ) :
    ((LaurentPolynomial.T 1 + LaurentPolynomial.T (-1)) ^ k : LaurentPolynomial R).coeff m =
      ∑ i ∈ Finset.range (k + 1), if (2 * (i : ℤ) - k = m) then ((k.choose i : ℕ) : R) else 0 := by p2m_exact_reverting @_root_.P2MW.S_LaurentPolynomial_T_one_add_T_neg_one_pow_apply_eq_sum_ite_choose.solution

end
