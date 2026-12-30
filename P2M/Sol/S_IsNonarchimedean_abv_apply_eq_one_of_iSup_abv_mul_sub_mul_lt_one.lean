module

public import Mathlib
public import Definitions.Def_AlgebraicCurve_ChordalProximity
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_IsNonarchimedean_abv_apply_eq_one_of_iSup_abv_mul_sub_mul_lt_one

set_option autoImplicit false

open AlgebraicCurve

namespace P2MCH

theorem bddAbove_range {ι : Type*} [Fintype ι] (f : ι → ℝ) : BddAbove (Set.range f) :=
  (Set.finite_range f).bddAbove

theorem le_ciSup_fin {ι : Type*} [Fintype ι] (f : ι → ℝ) (i : ι) : f i ≤ ⨆ j, f j :=
  le_ciSup (bddAbove_range f) i

variable {K : Type*} [Field K] (μ : AbsoluteValue K ℝ)

theorem abv_sub_eq_of_lt (hμ : IsNonarchimedean μ) {a b : K} (ha : μ a = 1) (hb : μ b < 1) : μ (a - b) = 1 := by
  apply le_antisymm
  · have := hμ a (-b); rw [← sub_eq_add_neg, map_neg_eq_map] at this
    exact this.trans (max_le ha.le hb.le)
  · have h2 := hμ (a - b) b
    rw [sub_add_cancel, ha] at h2
    rcases le_max_iff.mp h2 with h | h
    · exact h
    · exact absurd h (not_le.mpr hb)

theorem CH3 (hμ : IsNonarchimedean μ) {r : ℕ}
    (x v : Fin r → K) (hx : ∀ l, μ (x l) ≤ 1) (hv : ∀ l, μ (v l) ≤ 1) (hv1 : ∃ j, μ (v j) = 1)
    (hlt : (⨆ p : Fin r × Fin r, μ (x p.1 * v p.2 - x p.2 * v p.1)) < 1)
    (i : Fin r) (hi : μ (x i) = 1) : μ (v i) = 1 := by
  by_contra hne
  have hvi : μ (v i) < 1 := lt_of_le_of_ne (hv i) hne
  obtain ⟨j, hj⟩ := hv1
  have h1 : μ (x i * v j) = 1 := by rw [map_mul, hi, hj, one_mul]
  have h2 : μ (x j * v i) < 1 := by
    rw [map_mul]
    calc μ (x j) * μ (v i) ≤ 1 * μ (v i) := mul_le_mul_of_nonneg_right (hx j) (μ.nonneg _)
      _ < 1 := by rw [one_mul]; exact hvi
  have h3 : μ (x i * v j - x j * v i) = 1 := abv_sub_eq_of_lt μ hμ h1 h2
  have h4 := le_ciSup_fin (fun p : Fin r × Fin r => μ (x p.1 * v p.2 - x p.2 * v p.1)) (i, j)
  simp only at h4
  rw [h3] at h4
  exact absurd (lt_of_le_of_lt h4 hlt) (lt_irrefl 1)

end P2MCH

theorem solution {K : Type*} [Field K] (μ : AbsoluteValue K ℝ) (hμ : IsNonarchimedean μ) {r : ℕ}
    (x v : Fin r → K) (hx : ∀ l, μ (x l) ≤ 1) (hv : ∀ l, μ (v l) ≤ 1) (hv1 : ∃ j, μ (v j) = 1)
    (hlt : (⨆ p : Fin r × Fin r, μ (x p.1 * v p.2 - x p.2 * v p.1)) < 1)
    (i : Fin r) (hi : μ (x i) = 1) : μ (v i) = 1 :=
  P2MCH.CH3 μ hμ x v hx hv hv1 hlt i hi

end S_IsNonarchimedean_abv_apply_eq_one_of_iSup_abv_mul_sub_mul_lt_one
end P2MW
end

-- merged from Theorems/Thm_IsNonarchimedean_abv_apply_eq_one_of_iSup_abv_mul_sub_mul_lt_one.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open AlgebraicCurve

theorem IsNonarchimedean.abv_apply_eq_one_of_iSup_abv_mul_sub_mul_lt_one
    {K : Type*} [Field K] (μ : AbsoluteValue K ℝ) (hμ : IsNonarchimedean μ) {r : ℕ}
    (x v : Fin r → K) (hx : ∀ l, μ (x l) ≤ 1) (hv : ∀ l, μ (v l) ≤ 1) (hv1 : ∃ j, μ (v j) = 1)
    (hlt : (⨆ p : Fin r × Fin r, μ (x p.1 * v p.2 - x p.2 * v p.1)) < 1)
    (i : Fin r) (hi : μ (x i) = 1) : μ (v i) = 1 := by p2m_exact_reverting @_root_.P2MW.S_IsNonarchimedean_abv_apply_eq_one_of_iSup_abv_mul_sub_mul_lt_one.solution

end
