module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_eq_add_sub_mul_natCast_of_sub_two_mul_add_eq_zero

set_option autoImplicit false

namespace ARITHPROG

theorem main {R : Type*} [CommRing R] (e : ℕ) (a : ℕ → R)
    (h : ∀ k : ℕ, k + 1 < e → a k - 2 * a (k + 1) + a (k + 2) = 0) :
    ∀ n : ℕ, n + 1 ≤ e →
      a n = a 0 + (a 1 - a 0) * n ∧ a (n + 1) = a 0 + (a 1 - a 0) * (n + 1 : ℕ) := by
  intro n
  induction n with
  | zero =>
    intro _
    constructor <;> simp
  | succ n ih =>
    intro hn
    obtain ⟨h1, h2⟩ := ih (by omega)
    refine ⟨h2, ?_⟩
    have h3 := h n (by omega)
    push_cast at h1 h2 ⊢
    linear_combination h3 - h1 + 2 * h2

end ARITHPROG

theorem solution
    {R : Type*} [CommRing R] (e : ℕ) (a : ℕ → R)
    (h : ∀ k : ℕ, k + 1 < e → a k - 2 * a (k + 1) + a (k + 2) = 0)
    (k : ℕ) (hk : k ≤ e) :
    a k = a 0 + (a 1 - a 0) * k := by
  rcases k with _ | n
  · simp
  · exact (ARITHPROG.main e a h n hk).2

end S_eq_add_sub_mul_natCast_of_sub_two_mul_add_eq_zero
end P2MW
end

-- merged from Theorems/Thm_eq_add_sub_mul_natCast_of_sub_two_mul_add_eq_zero.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem eq_add_sub_mul_natCast_of_sub_two_mul_add_eq_zero
    {R : Type*} [CommRing R] (e : ℕ) (a : ℕ → R)
    (h : ∀ k : ℕ, k + 1 < e → a k - 2 * a (k + 1) + a (k + 2) = 0)
    (k : ℕ) (hk : k ≤ e) :
    a k = a 0 + (a 1 - a 0) * k := by p2m_exact_reverting @_root_.P2MW.S_eq_add_sub_mul_natCast_of_sub_two_mul_add_eq_zero.solution

end
