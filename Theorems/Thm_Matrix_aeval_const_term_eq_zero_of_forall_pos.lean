module
public import Mathlib.Data.Matrix.Basic
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Data.Complex.Basic
public import P2M.Util
public import P2M.Sol.S_Matrix_aeval_const_term_eq_zero_of_forall_pos
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem
Matrix.aeval_const_term_eq_zero_of_forall_pos
    {R d : ℕ} (M : Fin (d + 1) → Matrix (Fin R) (Fin R) ℂ) (q : Polynomial ℂ)
    (h : ∀ y : ℝ, 0 < y → Polynomial.aeval (∑ a : Fin (d + 1), ((y : ℂ) ^ (a : ℕ)) • M a) q = 0) :
    Polynomial.aeval (M 0) q = 0 := by p2m_exact_reverting @_root_.P2MW.S_Matrix_aeval_const_term_eq_zero_of_forall_pos.solution
