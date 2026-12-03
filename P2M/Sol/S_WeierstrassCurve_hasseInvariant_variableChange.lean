import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.EllipticCurve.VariableChange
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.Data.FinEnum
import Mathlib.Data.Nat.Choose.Dvd
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib
import Definitions.Def_WeierstrassCurve_HasseInvariant
import Definitions.Def_Polynomial_DeuringPolynomial
import P2M.Util
namespace P2MW.S_WeierstrassCurve_hasseInvariant_variableChange

set_option autoImplicit false

p2m_open "Polynomial P2MW.S_WeierstrassCurve_hasseInvariant_variableChange.Polynomial"

noncomputable section

namespace Polynomial
p2m_export "Polynomial" "C C_comp X mul_comp coeff ofNat_comp natDegree_cubic_le monomial eval_finsetSum degree factor C_pow map eval_zero comp pow_comp X_comp natDegree as_sum_range' natDegree_pow_le add_comp C_mul_X_pow_eq_monomial coeff_X_pow_mul coeff_X_add_C_pow coeff_one C_neg coeff_C_mul finsetSum_coeff sum_comp coeff_eq_zero_of_natDegree_lt mod ring coeff_mul eval deuringPolynomial"
p2m_open "Polynomial"

theorem natCast_choose_prime_sub_one_eq_zero {R : Type*} [CommRing R] {q : ℕ} [hp : Fact q.Prime]
    [CharP R q] {k : ℕ} (h1 : q - 1 < k) (h2 : k ≤ 2 * q - 2) :
    ((k.choose (q - 1) : ℕ) : R) = 0 := by
  rw [CharP.cast_eq_zero_iff R q]
  have hq := hp.out.one_lt
  exact hp.out.dvd_choose (by omega) (by omega) (by omega)

theorem coeff_comp_C_mul_X_sub_C_of_charP {R : Type*} [CommRing R] {q : ℕ} [hp : Fact q.Prime]
    [CharP R q] (P : R[X]) (hP : P.natDegree ≤ 2 * q - 2) (a r : R) :
    (P.comp (C a * (X - C r))).coeff (q - 1) = a ^ (q - 1) * P.coeff (q - 1) := by
  have hq := hp.out.one_lt
  conv_lhs => rw [P.as_sum_range' (2 * q - 1) (by omega), sum_comp, finsetSum_coeff]
  have hterm : ∀ i, ((monomial i (P.coeff i)).comp (C a * (X - C r))).coeff (q - 1)
      = P.coeff i * (a ^ i * ((-r) ^ (i - (q - 1)) * (i.choose (q - 1) : R))) := by
    intro i
    rw [← C_mul_X_pow_eq_monomial, mul_comp, C_comp, pow_comp, X_comp, mul_pow, ← C_pow, coeff_C_mul,
      coeff_C_mul, sub_eq_add_neg, ← C_neg, coeff_X_add_C_pow]
  simp_rw [hterm]
  rw [Finset.sum_eq_single (q - 1)]
  · simp
    ring
  · intro i _ hi
    rcases lt_or_gt_of_ne hi with hlt | hgt
    · rw [Nat.choose_eq_zero_of_lt hlt]; simp
    · by_cases hi2 : i ≤ 2 * q - 2
      · rw [natCast_choose_prime_sub_one_eq_zero (R := R) hgt hi2]; simp
      · have : P.coeff i = 0 := P.coeff_eq_zero_of_natDegree_lt (by omega)
        rw [this]; simp
  · intro h; exact absurd (Finset.mem_range.mpr (by omega)) h

end Polynomial

namespace WeierstrassCurve
p2m_export "WeierstrassCurve" "map variableChange_b₂ twoTorsionPolynomial variableChange_b₆ variableChange_b₄ VariableChange hasseInvariant"
p2m_open "WeierstrassCurve"

theorem twoTorsionPolynomial_variableChange_comp {R : Type*} [CommRing R] (W : WeierstrassCurve R)
    (v : VariableChange R) :
    ((v • W).twoTorsionPolynomial.toPoly).comp (C ((v.u⁻¹ : Rˣ) : R) ^ 2 * (X - C v.r))
      = C (((v.u⁻¹ : Rˣ) : R) ^ 6) * W.twoTorsionPolynomial.toPoly := by
  simp only [twoTorsionPolynomial, Cubic.toPoly, variableChange_b₂, variableChange_b₄,
    variableChange_b₆, add_comp, mul_comp, pow_comp, X_comp, C_comp, ofNat_comp,
    map_mul, map_add, map_pow, map_ofNat]
  ring

theorem hasseInvariant_variableChange' {R : Type*} [CommRing R] {q : ℕ} [hp : Fact q.Prime]
    [CharP R q] (W : WeierstrassCurve R) (v : VariableChange R) :
    (v • W).hasseInvariant q = ((v.u⁻¹ : Rˣ) : R) ^ (q - 1) * W.hasseInvariant q := by
  rcases hp.out.eq_two_or_odd' with h2 | hodd
  · subst h2; simp [hasseInvariant, coeff_one]
  obtain ⟨m, hm⟩ := hodd
  have hm1 : (q - 1) / 2 = m := by omega
  have hm2 : q - 1 = 2 * m := by omega
  set ui : R := ((v.u⁻¹ : Rˣ) : R) with hui
  have key := congrArg (fun P => (P ^ m).coeff (q - 1)) (twoTorsionPolynomial_variableChange_comp W v)
  have hdeg : ((v • W).twoTorsionPolynomial.toPoly ^ m).natDegree ≤ 2 * q - 2 := by
    refine natDegree_pow_le.trans ?_
    have h3 : (v • W).twoTorsionPolynomial.toPoly.natDegree ≤ 3 := natDegree_cubic_le
    calc m * (v • W).twoTorsionPolynomial.toPoly.natDegree ≤ m * 3 := Nat.mul_le_mul_left m h3
      _ ≤ 2 * q - 2 := by omega
  rw [← pow_comp, ← C_pow, coeff_comp_C_mul_X_sub_C_of_charP _ hdeg, mul_pow, ← C_pow, coeff_C_mul]
    at key

  rw [hasseInvariant, hasseInvariant, hm1]
  have key' : (((v.u⁻¹ ^ (4 * m) : Rˣ)) : R) * ((v • W).twoTorsionPolynomial.toPoly ^ m).coeff (q - 1)
      = (((v.u⁻¹ ^ (4 * m) : Rˣ)) : R) *
        (ui ^ (q - 1) * (W.twoTorsionPolynomial.toPoly ^ m).coeff (q - 1)) := by
    rw [Units.val_pow_eq_pow_val, ← hui, hm2]
    rw [hm2] at key
    calc ui ^ (4 * m) * ((v • W).twoTorsionPolynomial.toPoly ^ m).coeff (2 * m)
        = (ui ^ 2) ^ (2 * m) * ((v • W).twoTorsionPolynomial.toPoly ^ m).coeff (2 * m) := by ring
      _ = (ui ^ 6) ^ m * (W.twoTorsionPolynomial.toPoly ^ m).coeff (2 * m) := key
      _ = ui ^ (4 * m) * (ui ^ (2 * m) * (W.twoTorsionPolynomial.toPoly ^ m).coeff (2 * m)) := by
          ring
  exact (Units.mul_right_inj _).mp key'

end WeierstrassCurve

end

p2m_open "Polynomial P2MW.S_WeierstrassCurve_hasseInvariant_variableChange.Polynomial WeierstrassCurve P2MW.S_WeierstrassCurve_hasseInvariant_variableChange.WeierstrassCurve"

theorem solution {R : Type*} [CommRing R] {q : ℕ} [Fact q.Prime]
    [CharP R q] (W : WeierstrassCurve R) (v : VariableChange R) :
    (v • W).hasseInvariant q = ((v.u⁻¹ : Rˣ) : R) ^ (q - 1) * W.hasseInvariant q :=
  WeierstrassCurve.hasseInvariant_variableChange' W v
