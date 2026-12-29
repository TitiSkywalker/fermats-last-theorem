module
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import P2M.Util
public import P2M.Sol.S_AlgebraicClosure_exists_apply_eq_pow_of_pow_eq_one
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem AlgebraicClosure.exists_apply_eq_pow_of_pow_eq_one (n : ℕ) (hn : n ≠ 0)
    (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) :
    ∃ a : ℕ, ∀ μ : AlgebraicClosure ℚ, μ ^ n = 1 → σ μ = μ ^ a := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicClosure_exists_apply_eq_pow_of_pow_eq_one.solution
