import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.CStarAlgebra.Classes
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.GroupTheory.IsPerfect
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.Polynomial.Basic
import Mathlib
import Definitions.Def_Polynomial_DeuringPolynomial
import P2M.Util
namespace P2MW.S_Polynomial_pow_mul_eval_inv_deuringPolynomial_map

set_option autoImplicit false

p2m_open "Polynomial P2MW.S_Polynomial_pow_mul_eval_inv_deuringPolynomial_map.Polynomial"

namespace Polynomial
p2m_export "Polynomial" "C C_comp natDegree_mul_le X mul_comp coeff monomial eval_finsetSum degree C_pow map comp pow_comp sum X_comp natDegree as_sum_range' natDegree_pow_le natDegree_X_le C_mul_X_pow_eq_monomial coeff_X_pow_mul coeff_X_add_C_pow C_neg coeff_C_mul finsetSum_coeff sum_comp coeff_eq_zero_of_natDegree_lt sub_comp ring natDegree_X_sub_C_le coeff_mul eval deuringPolynomial"
p2m_open "Polynomial"

open Finset

theorem deuringPolynomial_map_eq {R : Type*} [CommRing R] (q : ℕ) :
    (deuringPolynomial q).map (Int.castRingHom R)
      = ∑ i ∈ range ((q - 1) / 2 + 1), C ((((q - 1) / 2).choose i : R) ^ 2) * X ^ i := by
  simp [deuringPolynomial, Polynomial.map_sum]

theorem eval_deuringPolynomial_map {R : Type*} [CommRing R] (q : ℕ) (t : R) :
    ((deuringPolynomial q).map (Int.castRingHom R)).eval t
      = ∑ i ∈ range ((q - 1) / 2 + 1), (((q - 1) / 2).choose i : R) ^ 2 * t ^ i := by
  simp [deuringPolynomial_map_eq, eval_finsetSum]

theorem pow_mul_eval_inv_deuringPolynomial_map' {F : Type*} [Field F] (q : ℕ) (t : F) (ht : t ≠ 0) :
    t ^ ((q - 1) / 2) * ((deuringPolynomial q).map (Int.castRingHom F)).eval t⁻¹
      = ((deuringPolynomial q).map (Int.castRingHom F)).eval t := by
  set m := (q - 1) / 2 with hm
  rw [eval_deuringPolynomial_map, eval_deuringPolynomial_map, ← hm, Finset.mul_sum]
  calc ∑ i ∈ range (m + 1), t ^ m * ((m.choose i : F) ^ 2 * t⁻¹ ^ i)
      = ∑ i ∈ range (m + 1), (m.choose (m - i) : F) ^ 2 * t ^ (m - i) := by
        refine Finset.sum_congr rfl fun i hi => ?_
        have hi' : i ≤ m := Nat.lt_succ_iff.mp (Finset.mem_range.mp hi)
        rw [Nat.choose_symm hi', pow_sub₀ t ht hi', inv_pow]
        ring
    _ = ∑ i ∈ range (m + 1), (m.choose i : F) ^ 2 * t ^ i := by
        have h := Finset.sum_range_reflect (fun i => (m.choose i : F) ^ 2 * t ^ i) (m + 1)
        simpa only [Nat.add_sub_cancel] using h

namespace C2Aux

variable {R : Type*} [CommRing R]

end C2Aux

end Polynomial

theorem solution {F : Type*} [Field F] (q : ℕ) (t : F)
    (ht : t ≠ 0) :
    t ^ ((q - 1) / 2) * ((deuringPolynomial q).map (Int.castRingHom F)).eval t⁻¹
      = ((deuringPolynomial q).map (Int.castRingHom F)).eval t :=
  Polynomial.pow_mul_eval_inv_deuringPolynomial_map' q t ht
