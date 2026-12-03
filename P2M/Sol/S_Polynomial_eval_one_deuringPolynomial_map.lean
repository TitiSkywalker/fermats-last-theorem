import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Div
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.BigOperators
import Mathlib.Data.Nat.Choose.Dvd
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib
import Definitions.Def_Polynomial_DeuringPolynomial
import P2M.Util
namespace P2MW.S_Polynomial_eval_one_deuringPolynomial_map

set_option autoImplicit false

p2m_open "Polynomial P2MW.S_Polynomial_eval_one_deuringPolynomial_map.Polynomial Finset"

namespace Polynomial
p2m_export "Polynomial" "C natDegree_iterate_derivative X eval_mul coeff_map derivative_add coeff coeff_iterate_derivative eval_finsetSum degree map_map coeff_sub map one_lt_rootMultiplicity_iff_isRoot mem_roots count_roots eval_zero derivative_X Monic comp roots coeff_X_mul natDegree_eq_of_le_of_coeff_ne_zero eval_pow derivative_one derivative_pow separable_map derivative_mul Separable coeff_zero natDegree eval_X eval_C derivative_sub eval₂_at_one eq_C_of_natDegree_le_zero coeff_zero_eq_eval_zero natDegree_map derivative natDegree_le_iff_coeff_eq_zero coeff_C_mul finsetSum_coeff nodup_roots eval_map ext coeff_C_mul_X_pow IsRoot ring coeff_X_mul_zero coeff_derivative eval monic_of_natDegree_le_of_coeff_eq_one splits_iff_card_roots nodup_roots_iff_of_splits derivative_natCast deuringPolynomial"
p2m_open "Polynomial"

section integer

variable (q : ℕ)

theorem deuringPolynomial_eq_one {q : ℕ} (h : (q - 1) / 2 = 0) : deuringPolynomial q = 1 := by
  simp [deuringPolynomial, h]

theorem eval_one_deuringPolynomial :
    (deuringPolynomial q).eval 1 = ((2 * ((q - 1) / 2)).choose ((q - 1) / 2) : ℤ) := by
  simp only [deuringPolynomial, eval_finsetSum, eval_mul, eval_C, eval_pow, eval_X, one_pow, mul_one]
  exact_mod_cast Nat.sum_range_choose_sq ((q - 1) / 2)

end integer

theorem cast_choose_prime_sub_one {R : Type*} [CommRing R] {q : ℕ} (hq : q.Prime) [CharP R q] :
    ∀ {i : ℕ}, i < q → (((q - 1).choose i : ℕ) : R) = (-1) ^ i
  | 0, _ => by simp
  | i + 1, hi => by
    have h := Nat.choose_succ_succ' (q - 1) i
    rw [Nat.sub_add_cancel hq.one_le] at h
    have h0 : ((q.choose (i + 1) : ℕ) : R) = 0 :=
      (CharP.cast_eq_zero_iff R q _).2 (hq.dvd_choose_self (Nat.succ_ne_zero i) hi)
    rw [h, Nat.cast_add, cast_choose_prime_sub_one hq (by omega)] at h0
    rw [pow_succ]
    linear_combination h0

section field

variable {F : Type*} [Field F] (q : ℕ)

theorem eval_one_deuringPolynomial_map_of_ne_two [Fact q.Prime] [CharP F q] (hq2 : q ≠ 2) :
    ((deuringPolynomial q).map (Int.castRingHom F)).eval 1 = (-1) ^ ((q - 1) / 2) := by
  have hq : q.Prime := Fact.out
  obtain ⟨k, hk⟩ := hq.odd_of_ne_two hq2
  rw [eval_map, eval₂_at_one, eval_one_deuringPolynomial]
  have h2m : 2 * ((q - 1) / 2) = q - 1 := by omega
  rw [h2m]
  simp only [map_natCast]
  exact cast_choose_prime_sub_one hq (by omega)

end field

section exported

theorem eval_one_deuringPolynomial_map' {F : Type*} [Field F] (q : ℕ) [Fact q.Prime] [CharP F q] :
    ((deuringPolynomial q).map (Int.castRingHom F)).eval 1 = (-1) ^ ((q - 1) / 2) := by
  rcases eq_or_ne q 2 with rfl | hq2
  · simp [deuringPolynomial_eq_one]
  · exact eval_one_deuringPolynomial_map_of_ne_two q hq2

end exported

end Polynomial

theorem solution {F : Type*} [Field F] (q : ℕ) [Fact q.Prime]
    [CharP F q] : ((deuringPolynomial q).map (Int.castRingHom F)).eval 1 = (-1) ^ ((q - 1) / 2) :=
  Polynomial.eval_one_deuringPolynomial_map' q
