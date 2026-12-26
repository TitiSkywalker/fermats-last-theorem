module
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Complex.Basic
public import Definitions.Def_ModularForm_HeckeOperator
public import P2M.Util
public import P2M.Sol.S_ModularForm_eq_zero_of_coeffHecke_eigen_of_apply_one_eq_zero
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem ModularForm.eq_zero_of_coeffHecke_eigen_of_apply_one_eq_zero (k : ℤ) (N : ℕ) (a c : ℕ → ℂ)
    (hT : ∀ p : ℕ, p.Prime → ¬ p ∣ N → ∀ n : ℕ, ModularForm.coeffHeckeT k p a n = c p * a n)
    (hU : ∀ p : ℕ, p.Prime → p ∣ N → ∀ n : ℕ, ModularForm.coeffHeckeU p a n = c p * a n)
    (h1 : a 1 = 0) : ∀ n : ℕ, n ≠ 0 → a n = 0 := by p2m_exact_reverting @_root_.P2MW.S_ModularForm_eq_zero_of_coeffHecke_eigen_of_apply_one_eq_zero.solution
