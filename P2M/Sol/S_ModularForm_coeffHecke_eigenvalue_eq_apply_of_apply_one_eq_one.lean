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
namespace P2MW.S_ModularForm_coeffHecke_eigenvalue_eq_apply_of_apply_one_eq_one

namespace ModularForm
p2m_export "ModularForm" "coeffHeckeT coeffHeckeU coeffHeckeT_apply coeffHeckeU_apply"
p2m_open "ModularForm"

theorem coeffHecke_eigenvalue_eq_apply_of_apply_one_eq_one' (k : ℤ) (N : ℕ) (a c : ℕ → ℂ)
    (hT : ∀ p : ℕ, p.Prime → ¬ p ∣ N → ∀ n : ℕ, ModularForm.coeffHeckeT k p a n = c p * a n)
    (hU : ∀ p : ℕ, p.Prime → p ∣ N → ∀ n : ℕ, ModularForm.coeffHeckeU p a n = c p * a n)
    (h1 : a 1 = 1) : ∀ p : ℕ, p.Prime → c p = a p := by
  intro p hp
  by_cases hpN : p ∣ N
  · have h := hU p hp hpN 1
    rw [ModularForm.coeffHeckeU_apply, one_mul, h1, mul_one] at h
    exact h.symm
  · have h := hT p hp hpN 1
    rw [ModularForm.coeffHeckeT_apply, if_neg hp.not_dvd_one, add_zero, one_mul, h1, mul_one] at h
    exact h.symm

end ModularForm

theorem solution (k : ℤ) (N : ℕ) (a c : ℕ → ℂ)
    (hT : ∀ p : ℕ, p.Prime → ¬ p ∣ N → ∀ n : ℕ, ModularForm.coeffHeckeT k p a n = c p * a n)
    (hU : ∀ p : ℕ, p.Prime → p ∣ N → ∀ n : ℕ, ModularForm.coeffHeckeU p a n = c p * a n)
    (h1 : a 1 = 1) : ∀ p : ℕ, p.Prime → c p = a p :=
  ModularForm.coeffHecke_eigenvalue_eq_apply_of_apply_one_eq_one' k N a c hT hU h1
