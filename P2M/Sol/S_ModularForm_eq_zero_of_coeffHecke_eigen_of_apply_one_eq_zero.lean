module
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Complex.Basic
public import Mathlib.Tactic.Linarith
public import Definitions.Def_ModularForm_HeckeOperator
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularForm_eq_zero_of_coeffHecke_eigen_of_apply_one_eq_zero

namespace ModularForm
p2m_export "ModularForm" "coeffHeckeT coeffHeckeU coeffHeckeT_apply coeffHeckeU_apply"
p2m_open "ModularForm"

theorem eq_zero_of_coeffHecke_eigen_of_apply_one_eq_zero' (k : ℤ) (N : ℕ) (a c : ℕ → ℂ)
    (hT : ∀ p : ℕ, p.Prime → ¬ p ∣ N → ∀ n : ℕ, ModularForm.coeffHeckeT k p a n = c p * a n)
    (hU : ∀ p : ℕ, p.Prime → p ∣ N → ∀ n : ℕ, ModularForm.coeffHeckeU p a n = c p * a n)
    (h1 : a 1 = 0) : ∀ n : ℕ, n ≠ 0 → a n = 0 := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    intro hn
    rcases Nat.lt_or_ge n 2 with hlt | hge
    · obtain rfl : n = 1 := by omega
      exact h1
    · obtain ⟨p, hp, hpn⟩ := Nat.exists_prime_and_dvd (show n ≠ 1 by omega)
      obtain ⟨m, rfl⟩ := hpn
      have hm0 : m ≠ 0 := by rintro rfl; simp at hn
      have hmpos : 0 < m := Nat.pos_of_ne_zero hm0
      have hmlt : m < p * m := by nlinarith [hp.two_le]
      have ham : a m = 0 := ih m hmlt hm0
      by_cases hpN : p ∣ N
      · have h := hU p hp hpN m
        rw [ModularForm.coeffHeckeU_apply, ham, mul_zero, mul_comm m p] at h
        exact h
      · have h := hT p hp hpN m
        rw [ModularForm.coeffHeckeT_apply, ham, mul_zero, mul_comm m p] at h
        by_cases hpm : p ∣ m
        · obtain ⟨q, rfl⟩ := hpm
          have hq0 : q ≠ 0 := by rintro rfl; simp at hm0
          have hqlt : q < p * (p * q) := by
            have hqpos : 0 < q := Nat.pos_of_ne_zero hq0
            nlinarith [hp.two_le]
          have haq : a q = 0 := ih q hqlt hq0
          rw [if_pos (dvd_mul_right p q), Nat.mul_div_cancel_left q hp.pos, haq, mul_zero,
            add_zero] at h
          exact h
        · rw [if_neg hpm, add_zero] at h
          exact h

end ModularForm

theorem solution (k : ℤ) (N : ℕ) (a c : ℕ → ℂ)
    (hT : ∀ p : ℕ, p.Prime → ¬ p ∣ N → ∀ n : ℕ, ModularForm.coeffHeckeT k p a n = c p * a n)
    (hU : ∀ p : ℕ, p.Prime → p ∣ N → ∀ n : ℕ, ModularForm.coeffHeckeU p a n = c p * a n)
    (h1 : a 1 = 0) : ∀ n : ℕ, n ≠ 0 → a n = 0 :=
  ModularForm.eq_zero_of_coeffHecke_eigen_of_apply_one_eq_zero' k N a c hT hU h1
