import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.EllipticCurve.NormalForms
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.Data.FinEnum
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ENatToNat
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib
import Definitions.Def_WeierstrassCurve_HasseInvariant
import Definitions.Def_Polynomial_DeuringPolynomial
import P2M.Util
namespace P2MW.S_WeierstrassCurve_hasseInvariant_legendreCurve

set_option autoImplicit false

p2m_open "Polynomial P2MW.S_WeierstrassCurve_hasseInvariant_legendreCurve.Polynomial"

noncomputable section

namespace Polynomial
p2m_export "Polynomial" "C C_comp X mul_comp coeff monomial eval_finsetSum degree C_pow map eval_zero comp pow_comp X_comp natDegree as_sum_range' C_mul_X_pow_eq_monomial coeff_X_pow_mul coeff_X_add_C_pow C_neg coeff_C_mul finsetSum_coeff sum_comp coeff_eq_zero_of_natDegree_lt mod ring coeff_mul eval deuringPolynomial"
p2m_open "Polynomial"

theorem coeff_X_sub_one_mul_X_sub_C_pow_self {R : Type*} [CommRing R] (t : R) (m : ℕ) :
    (((X - C 1) * (X - C t)) ^ m).coeff m
      = (-1) ^ m * ∑ i ∈ Finset.range (m + 1), ((m.choose i : R) ^ 2) * t ^ i := by
  rw [mul_pow, coeff_mul, Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk, Finset.mul_sum]
  refine Finset.sum_congr rfl fun i hi => ?_
  have hi' : i ≤ m := Nat.lt_succ_iff.mp (Finset.mem_range.mp hi)
  simp only [sub_eq_add_neg, ← C_neg, coeff_X_add_C_pow]
  rw [Nat.choose_symm hi', Nat.sub_sub_self hi']
  have : (-1 : R) ^ m = (-1) ^ (m - i) * (-1) ^ i := by rw [← pow_add, Nat.sub_add_cancel hi']
  rw [this, neg_pow t]
  ring

theorem coeff_C_mul_X_pow_mul' {R : Type*} [CommRing R] (c : R) (p : R[X]) (m d : ℕ) :
    (C c * X ^ m * p).coeff (d + m) = c * p.coeff d := by
  rw [mul_assoc, coeff_C_mul, coeff_X_pow_mul]

theorem eval_map_deuringPolynomial {R : Type*} [CommRing R] (q : ℕ) (t : R) :
    ((deuringPolynomial q).map (Int.castRingHom R)).eval t
      = ∑ i ∈ Finset.range ((q - 1) / 2 + 1), ((((q - 1) / 2).choose i : R)) ^ 2 * t ^ i := by
  simp [deuringPolynomial, Polynomial.map_sum, eval_finsetSum]

end Polynomial

namespace WeierstrassCurve
p2m_export "WeierstrassCurve" "isUnit_Δ a₃ a₁ map b₂ twoTorsionPolynomial coe_Δ' a₄ a₂ a₆ b₆ b₈ Δ c₄ j b₄ hasseInvariant legendreCurve"
p2m_open "WeierstrassCurve"

section invariants

variable {R : Type*} [CommRing R] (t : R)

@[scoped simp] lemma legendreCurve_a₁ : (legendreCurve t).a₁ = 0 := rfl
@[scoped simp] lemma legendreCurve_a₂ : (legendreCurve t).a₂ = -(1 + t) := rfl
@[scoped simp] lemma legendreCurve_a₃ : (legendreCurve t).a₃ = 0 := rfl
@[scoped simp] lemma legendreCurve_a₄ : (legendreCurve t).a₄ = t := rfl
@[scoped simp] lemma legendreCurve_a₆ : (legendreCurve t).a₆ = 0 := rfl

@[scoped simp] lemma legendreCurve_b₂ : (legendreCurve t).b₂ = -4 * (1 + t) := by
  simp [b₂]; ring
@[scoped simp] lemma legendreCurve_b₄ : (legendreCurve t).b₄ = 2 * t := by
  simp [b₄]
@[scoped simp] lemma legendreCurve_b₆ : (legendreCurve t).b₆ = 0 := by
  simp [b₆]
@[scoped simp] lemma legendreCurve_b₈ : (legendreCurve t).b₈ = -t ^ 2 := by
  simp [b₈]
@[scoped simp] lemma legendreCurve_c₄ : (legendreCurve t).c₄ = 16 * (t ^ 2 - t + 1) := by
  simp [c₄]; ring
@[scoped simp] lemma legendreCurve_Δ : (legendreCurve t).Δ = 16 * t ^ 2 * (t - 1) ^ 2 := by
  simp [Δ]; ring

theorem twoTorsionPolynomial_legendreCurve_toPoly :
    (legendreCurve t).twoTorsionPolynomial.toPoly = C 4 * X * ((X - C 1) * (X - C t)) := by
  simp only [twoTorsionPolynomial, Cubic.toPoly, legendreCurve_b₂, legendreCurve_b₄, legendreCurve_b₆,
    map_neg, map_mul, map_add, map_one, map_zero, map_ofNat]
  ring

end invariants

theorem hasseInvariant_legendreCurve' {R : Type*} [CommRing R] {q : ℕ} (hq : Odd q) (t : R) :
    (legendreCurve t).hasseInvariant q
      = (-4) ^ ((q - 1) / 2) * ((deuringPolynomial q).map (Int.castRingHom R)).eval t := by
  obtain ⟨k, rfl⟩ := hq
  have hm : (2 * k + 1 - 1) / 2 = k := by omega
  have h2m : 2 * k + 1 - 1 = k + k := by omega
  rw [eval_map_deuringPolynomial, hasseInvariant, hm, h2m, twoTorsionPolynomial_legendreCurve_toPoly,
    mul_pow, mul_pow, ← C_pow, coeff_C_mul_X_pow_mul', coeff_X_sub_one_mul_X_sub_C_pow_self]
  rw [show (-4 : R) = (-1) * 4 by norm_num, mul_pow]
  ring

end WeierstrassCurve
p2m_reactivate "P2MW.S_WeierstrassCurve_hasseInvariant_legendreCurve.WeierstrassCurve"

end
p2m_reactivate "P2MW.S_WeierstrassCurve_hasseInvariant_legendreCurve.WeierstrassCurve"

p2m_open "Polynomial P2MW.S_WeierstrassCurve_hasseInvariant_legendreCurve.Polynomial WeierstrassCurve P2MW.S_WeierstrassCurve_hasseInvariant_legendreCurve.WeierstrassCurve"

theorem solution {R : Type*} [CommRing R] {q : ℕ} (hq : Odd q) (t : R) :
    (legendreCurve t).hasseInvariant q
      = (-4) ^ ((q - 1) / 2) * ((Polynomial.deuringPolynomial q).map (Int.castRingHom R)).eval t :=
  WeierstrassCurve.hasseInvariant_legendreCurve' hq t
