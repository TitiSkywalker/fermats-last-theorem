module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Polynomial_separable_sub_C_of_forall_eval_derivative

set_option autoImplicit false

open Polynomial

universe u

theorem solution
    {k : Type u} [Field k] [IsAlgClosed k] (P : k[X]) (c : k)
    (hc : ∀ x : k, (derivative P).eval x = 0 → P.eval x ≠ c) :
    (P - C c).Separable := by
  rw [Polynomial.separable_def, derivative_sub, derivative_C, sub_zero,
    Polynomial.isCoprime_iff_aeval_ne_zero_of_isAlgClosed k k]
  intro a
  by_cases h : (derivative P).eval a = 0
  · left
    rw [coe_aeval_eq_eval, eval_sub, eval_C]
    exact sub_ne_zero.mpr (hc a h)
  · right
    rwa [coe_aeval_eq_eval]

end S_Polynomial_separable_sub_C_of_forall_eval_derivative
end P2MW
end

-- merged from Theorems/Thm_Polynomial_separable_sub_C_of_forall_eval_derivative.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open Polynomial

universe u

theorem Polynomial.separable_sub_C_of_forall_eval_derivative
    {k : Type u} [Field k] [IsAlgClosed k] (P : k[X]) (c : k)
    (hc : ∀ x : k, (derivative P).eval x = 0 → P.eval x ≠ c) :
    (P - C c).Separable := by p2m_exact_reverting @_root_.P2MW.S_Polynomial_separable_sub_C_of_forall_eval_derivative.solution

end
