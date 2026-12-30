module
public import Mathlib
public import Definitions.Def_TateCurve_QShift
public import Theorems.Thm_TateCurve_defectCoeff_one
public import Theorems.Thm_TateCurve_pointX_inv
public import Theorems.Thm_TateCurve_pointX_q_mul
public import Theorems.Thm_TateCurve_pointX_zpow_mul
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open scoped NNReal
open IsUltrametricDist Filter

namespace TateCurve

variable {K : Type*} [NontriviallyNormedField K] [IsUltrametricDist K]

section SymPolynomials

variable (q x₁ x₂ : K)

noncomputable def symSumNum : K :=
  2 * (x₁ * x₂) * (x₁ + x₂) + x₁ * x₂ + 2 * a₄ q * (x₁ + x₂) + 4 * a₆ q

noncomputable def symProdNum : K :=
  (x₁ * x₂) ^ 2 - 2 * a₄ q * (x₁ * x₂) - 4 * a₆ q * (x₁ + x₂) - a₆ q + (a₄ q) ^ 2

variable {q x₁ x₂}

lemma symSumNum_comm : symSumNum q x₂ x₁ = symSumNum q x₁ x₂ := by
  unfold symSumNum; ring

lemma curve_b₂ : (curve q).b₂ = 1 := by
  simp only [WeierstrassCurve.b₂, curve_a₁, curve_a₂]; ring

lemma curve_b₄ : (curve q).b₄ = 2 * a₄ q := by
  simp only [WeierstrassCurve.b₄, curve_a₃, curve_a₄]; ring

lemma curve_b₆ : (curve q).b₆ = 4 * a₆ q := by
  simp only [WeierstrassCurve.b₆, curve_a₃, curve_a₆]; ring

lemma curve_b₈ : (curve q).b₈ = a₆ q - (a₄ q) ^ 2 := by
  simp only [WeierstrassCurve.b₈, curve_a₁, curve_a₂, curve_a₃, curve_a₄, curve_a₆]; ring

lemma symSumNum_eq_b :
    symSumNum q x₁ x₂ =
      2 * (x₁ * x₂) * (x₁ + x₂) + (curve q).b₂ * (x₁ * x₂) + (curve q).b₄ * (x₁ + x₂) +
        (curve q).b₆ := by
  rw [curve_b₂, curve_b₄, curve_b₆]; unfold symSumNum; ring

lemma symProdNum_eq_b :
    symProdNum q x₁ x₂ =
      (x₁ * x₂) ^ 2 - (curve q).b₄ * (x₁ * x₂) - (curve q).b₆ * (x₁ + x₂) - (curve q).b₈ := by
  rw [curve_b₄, curve_b₆, curve_b₈]; unfold symProdNum; ring

end SymPolynomials

section Admissibility

variable {q u v w : K}

abbrev OffLattice (q w : K) : Prop := ∀ n : ℤ, q ^ n * w ≠ 1

lemma OffLattice.zpow_mul (hq0 : q ≠ 0) (k : ℤ) (h : OffLattice q w) :
    OffLattice q (q ^ k * w) := by
  intro n hn
  apply h (n + k)
  rwa [← mul_assoc, ← zpow_add₀ hq0] at hn

lemma OffLattice.q_mul (hq0 : q ≠ 0) (h : OffLattice q w) : OffLattice q (q * w) := by
  have h1 := h.zpow_mul hq0 1
  rwa [zpow_one] at h1

lemma OffLattice.inv (hq0 : q ≠ 0) (h : OffLattice q w) : OffLattice q w⁻¹ := by
  intro n hn
  have hw : w ≠ 0 := by
    intro h0
    rw [h0, inv_zero, mul_zero] at hn
    exact zero_ne_one hn

  have hwq : q ^ n = w := by
    have h1 : q ^ n * w⁻¹ * w = 1 * w := by rw [hn]
    rwa [mul_assoc, inv_mul_cancel₀ hw, mul_one, one_mul] at h1
  apply h (-n)
  rw [← hwq, zpow_neg]
  exact inv_mul_cancel₀ (zpow_ne_zero n hq0)

structure AddParams (q u v : K) : Prop where
  q_ne_zero : q ≠ 0
  u_ne_zero : u ≠ 0
  v_ne_zero : v ≠ 0
  offLattice_u : OffLattice q u
  offLattice_v : OffLattice q v
  offLattice_mul : OffLattice q (u * v)
  offLattice_div : OffLattice q (u * v⁻¹)

namespace AddParams

lemma swap (h : AddParams q u v) : AddParams q v u where
  q_ne_zero := h.q_ne_zero
  u_ne_zero := h.v_ne_zero
  v_ne_zero := h.u_ne_zero
  offLattice_u := h.offLattice_v
  offLattice_v := h.offLattice_u
  offLattice_mul := by rw [mul_comm]; exact h.offLattice_mul
  offLattice_div := by
    have h1 := OffLattice.inv h.q_ne_zero h.offLattice_div
    rwa [mul_inv_rev, inv_inv] at h1

lemma inv_left (h : AddParams q u v) : AddParams q u⁻¹ v where
  q_ne_zero := h.q_ne_zero
  u_ne_zero := inv_ne_zero h.u_ne_zero
  v_ne_zero := h.v_ne_zero
  offLattice_u := OffLattice.inv h.q_ne_zero h.offLattice_u
  offLattice_v := h.offLattice_v
  offLattice_mul := by
    have h1 := OffLattice.inv h.q_ne_zero h.offLattice_div
    rwa [mul_inv_rev, inv_inv, mul_comm] at h1
  offLattice_div := by
    have h1 := OffLattice.inv h.q_ne_zero h.offLattice_mul
    rwa [mul_inv_rev, mul_comm] at h1

lemma inv_right (h : AddParams q u v) : AddParams q u v⁻¹ where
  q_ne_zero := h.q_ne_zero
  u_ne_zero := h.u_ne_zero
  v_ne_zero := inv_ne_zero h.v_ne_zero
  offLattice_u := h.offLattice_u
  offLattice_v := OffLattice.inv h.q_ne_zero h.offLattice_v
  offLattice_mul := h.offLattice_div
  offLattice_div := by
    rw [inv_inv]
    exact h.offLattice_mul

end AddParams

end Admissibility

section Defects

variable [CompleteSpace K] {q u v w : K}

variable (q u v)

noncomputable def addDefectSum : K :=
  (pointX q (u * v) + pointX q (u * v⁻¹)) * (pointX q u - pointX q v) ^ 2 -
    symSumNum q (pointX q u) (pointX q v)

variable {q u v}

lemma addDefectSum_eq_zero_iff :
    addDefectSum q u v = 0 ↔
      (pointX q (u * v) + pointX q (u * v⁻¹)) * (pointX q u - pointX q v) ^ 2 =
        symSumNum q (pointX q u) (pointX q v) := by
  unfold addDefectSum; exact sub_eq_zero

theorem addDefectSum_q_mul_left (hq0 : q ≠ 0) :
    addDefectSum q (q * u) v = addDefectSum q u v := by
  unfold addDefectSum
  rw [mul_assoc q u v, mul_assoc q u v⁻¹, pointX_q_mul hq0, pointX_q_mul hq0,
    pointX_q_mul hq0]

end Defects

section Nodal

variable {u v : K}

theorem nodal_symSum (hu0 : u ≠ 0) (hv0 : v ≠ 0) (hu1 : u ≠ 1) (hv1 : v ≠ 1)
    (huv : u * v ≠ 1) (huv' : u * v⁻¹ ≠ 1) :
    (xfun (u * v) + xfun (u * v⁻¹)) * (xfun u - xfun v) ^ 2 =
      2 * (xfun u * xfun v) * (xfun u + xfun v) + xfun u * xfun v := by
  have h1u : (1 : K) - u ≠ 0 := sub_ne_zero.mpr (Ne.symm hu1)
  have h1v : (1 : K) - v ≠ 0 := sub_ne_zero.mpr (Ne.symm hv1)
  have h1uv : (1 : K) - u * v ≠ 0 := sub_ne_zero.mpr (Ne.symm huv)
  have h1uv' : (1 : K) - u * v⁻¹ ≠ 0 := sub_ne_zero.mpr (Ne.symm huv')
  have hne : u ≠ v := by
    intro h
    exact huv' (by rw [h, mul_inv_cancel₀ hv0])
  have hsub : u - v ≠ 0 := sub_ne_zero.mpr hne
  have hsub' : v - u ≠ 0 := sub_ne_zero.mpr (Ne.symm hne)
  unfold xfun
  field_simp
  ring

end Nodal

section Region

variable [CompleteSpace K] {q u v : K}

lemma offLattice_of_norm_eq_one (hq0 : q ≠ 0) (hq : ‖q‖ < 1) (hv : ‖v‖ = 1) (hv1 : v ≠ 1) :
    OffLattice q v := by
  intro n hn
  have hq0' : (0 : ℝ) < ‖q‖ := norm_pos_iff.mpr hq0

  have hnorm : ‖q‖ ^ n = 1 := by
    have h1 := congrArg norm hn
    rwa [norm_mul, norm_zpow, hv, mul_one, norm_one] at h1

  have hn0 : n = 0 := by
    rcases lt_trichotomy n 0 with hneg | hzero | hpos
    · exfalso
      have h2 : ‖q‖ ^ (-n) ≤ ‖q‖ ^ (1 : ℤ) :=
        zpow_le_zpow_right_of_le_one₀ hq0' (le_of_lt hq) (by omega)
      have h3 : ‖q‖ ^ (-n) * ‖q‖ ^ n = 1 := by
        rw [← zpow_add₀ (ne_of_gt hq0')]
        simp
      rw [hnorm, mul_one] at h3
      rw [zpow_one, h3] at h2
      linarith
    · exact hzero
    · exfalso
      have h2 : ‖q‖ ^ n ≤ ‖q‖ ^ (1 : ℤ) :=
        zpow_le_zpow_right_of_le_one₀ hq0' (le_of_lt hq) (by omega)
      rw [zpow_one, hnorm] at h2
      linarith
  rw [hn0, zpow_zero, one_mul] at hn
  exact hv1 hn

end Region

end TateCurve

set_option linter.unusedSectionVars false

open scoped NNReal
open IsUltrametricDist Filter Finset

namespace TateCurve

variable {K : Type*} [NontriviallyNormedField K] [IsUltrametricDist K] [CompleteSpace K]

section UnitSpectator

variable {q u v : K}

lemma norm_zpow_eq_one_of_norm_eq_one (hv : ‖v‖ = 1) (j : ℤ) : ‖v ^ j‖ = 1 := by
  rw [norm_zpow, hv, one_zpow]

lemma norm_finsetSum_mul_zpow_le_of_norm_eq_one (hv : ‖v‖ = 1) {s : Finset ℤ} {a : ℤ → K}
    {B : ℝ} (hB : 0 ≤ B) (ha : ∀ j ∈ s, ‖a j‖ ≤ B) :
    ‖∑ j ∈ s, a j * v ^ j‖ ≤ B := by
  refine norm_sum_le_of_forall_le_of_nonneg hB fun j hj => ?_
  rw [norm_mul, norm_zpow_eq_one_of_norm_eq_one hv, mul_one]
  exact ha j hj

end UnitSpectator

section BoundedDescent

variable (c : ℕ → ℕ → K)

noncomputable def specTail (w : K) (M : ℕ) : K :=
  ∑' k : ℕ, if 1 ≤ k then c (M + k) k * w⁻¹ ^ k else 0

noncomputable def specAlpha (w : K) (M : ℕ) : K :=
  ∑ p ∈ (Finset.HasAntidiagonal.antidiagonal M).filter (fun p => 1 ≤ p.2 ∧ p.2 ≤ p.1), c p.1 p.2 * w ^ p.2

noncomputable def specGamma (M : ℕ) : K :=
  ∑ k ∈ Finset.Icc 1 M, (-2 : K) * c M k

variable {c} {B : ℝ} {w : K}

lemma summable_specTail_term (hB : 0 ≤ B) (hc : ∀ N k, ‖c N k‖ ≤ B) (hw : 1 < ‖w‖) (M : ℕ) :
    Summable fun k : ℕ => if 1 ≤ k then c (M + k) k * w⁻¹ ^ k else 0 := by
  refine Summable.of_norm ?_
  have hgeom : Summable fun k : ℕ => B * ‖w⁻¹‖ ^ k :=
    (summable_geometric_of_lt_one (norm_nonneg _)
      (norm_inv_lt_one_of_one_lt_norm hw)).mul_left B
  refine Summable.of_nonneg_of_le (fun k => norm_nonneg _) (fun k => ?_) hgeom
  by_cases hk : 1 ≤ k
  · rw [if_pos hk, norm_mul, norm_pow]
    have h1 : ‖c (M + k) k‖ ≤ B := hc _ _
    have h2 : (0 : ℝ) ≤ ‖w⁻¹‖ ^ k := pow_nonneg (norm_nonneg _) k
    nlinarith
  · rw [if_neg hk]
    simp only [norm_zero]
    have h2 : (0 : ℝ) ≤ ‖w⁻¹‖ ^ k := pow_nonneg (norm_nonneg _) k
    nlinarith

lemma norm_specTail_le (hB : 0 ≤ B) (hc : ∀ N k, ‖c N k‖ ≤ B) (hw : 1 < ‖w‖) (M : ℕ) :
    ‖specTail c w M‖ ≤ B := by
  refine norm_tsum_le_of_forall_le_of_nonneg hB fun k => ?_
  by_cases hk : 1 ≤ k
  · rw [if_pos hk, norm_mul, norm_pow]
    have h1 : ‖c (M + k) k‖ ≤ B := hc _ _
    have h2 : ‖w⁻¹‖ ^ k ≤ 1 :=
      pow_le_one₀ (norm_nonneg _) (norm_inv_le_one_of_one_lt_norm hw)
    nlinarith [norm_nonneg (c (M + k) k), pow_nonneg (norm_nonneg w⁻¹) k]
  · rw [if_neg hk, norm_zero]
    exact hB

end BoundedDescent

end TateCurve
