module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_IsNonarchimedean_apply_le_one_of_isIntegral_int

set_option autoImplicit false

namespace P2MC26

variable {K : Type*} [Field K] (μ : AbsoluteValue K ℝ)

theorem abv_intCast_le_one (hμ : IsNonarchimedean μ) (n : ℤ) : μ (n : K) ≤ 1 := by

  have hnat : ∀ m : ℕ, μ (m : K) ≤ 1 := by
    intro m
    induction m with
    | zero => simp
    | succ m ih =>
      rw [Nat.cast_succ]
      exact (hμ _ _).trans (max_le ih (by rw [map_one]))
  rcases Int.natAbs_eq n with h | h
  · rw [h, Int.cast_natCast]; exact hnat _
  · rw [h, Int.cast_neg, Int.cast_natCast, map_neg_eq_map]; exact hnat _

theorem apply_le_one_of_isIntegral (hμ : IsNonarchimedean μ) {x : K} (hx : IsIntegral ℤ x) : μ x ≤ 1 := by
  obtain ⟨p, hp, hpx⟩ := hx
  by_contra hgt
  push Not at hgt
  have hx0 : x ≠ 0 := fun h => by rw [h, map_zero] at hgt; exact absurd hgt (not_lt.mpr zero_le_one)
  have hn : 0 < p.natDegree := by
    rcases Nat.eq_zero_or_pos p.natDegree with h0 | h0
    · exfalso
      rw [Polynomial.eq_C_of_natDegree_eq_zero h0, Polynomial.eval₂_C] at hpx
      have : p.coeff 0 = 1 := by
        have := hp; rw [Polynomial.Monic, Polynomial.leadingCoeff, h0] at this; exact this
      rw [this, map_one] at hpx; exact one_ne_zero hpx
    · exact h0

  have hsum := hp.as_sum
  have heval : x ^ p.natDegree = -(∑ i ∈ Finset.range p.natDegree, (p.coeff i : K) * x ^ i) := by
    have := hpx
    rw [hsum, Polynomial.eval₂_add, Polynomial.eval₂_pow, Polynomial.eval₂_X, Polynomial.eval₂_finsetSum] at this
    simp only [Polynomial.eval₂_mul, Polynomial.eval₂_C, Polynomial.eval₂_pow, Polynomial.eval₂_X] at this
    simp only [eq_intCast] at this
    linear_combination this
  have hne : (Finset.range p.natDegree).Nonempty := Finset.nonempty_range_iff.mpr (by omega)
  obtain ⟨i, hi, hle⟩ := IsNonarchimedean.finset_image_add (map_zero _) (apply_nonneg _) hμ (fun i => (p.coeff i : K) * x ^ i) (Finset.range p.natDegree)
  have hi := hi hne
  rw [Finset.mem_range] at hi
  have h1 : μ (x ^ p.natDegree) ≤ μ x ^ i := by
    rw [heval, map_neg_eq_map]
    refine hle.trans ?_
    rw [map_mul, map_pow]
    exact mul_le_of_le_one_left (pow_nonneg (μ.nonneg _) _) (abv_intCast_le_one μ hμ _)
  rw [map_pow] at h1
  have h2 : μ x ^ i < μ x ^ p.natDegree := pow_lt_pow_right₀ hgt hi
  exact absurd (lt_of_lt_of_le h2 h1) (lt_irrefl _)

end P2MC26

theorem solution {K : Type*} [Field K] (μ : AbsoluteValue K ℝ) (hμ : IsNonarchimedean μ)
    {x : K} (hx : IsIntegral ℤ x) : μ x ≤ 1 :=
  P2MC26.apply_le_one_of_isIntegral μ hμ hx

end S_IsNonarchimedean_apply_le_one_of_isIntegral_int
end P2MW
end

-- merged from Theorems/Thm_IsNonarchimedean_apply_le_one_of_isIntegral_int.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem IsNonarchimedean.apply_le_one_of_isIntegral_int
    {K : Type*} [Field K] (μ : AbsoluteValue K ℝ) (hμ : IsNonarchimedean μ)
    {x : K} (hx : IsIntegral ℤ x) : μ x ≤ 1 := by p2m_exact_reverting @_root_.P2MW.S_IsNonarchimedean_apply_le_one_of_isIntegral_int.solution

end
