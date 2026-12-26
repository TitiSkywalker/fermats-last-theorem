module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_orderOf_unitOfCoprime_pow_sub_one
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open Polynomial
theorem orderOf_unitOfCoprime_pow_sub_one (Q n : ℕ) (hQ : 1 < Q) (hn : 0 < n)
    (h : Q.Coprime (Q ^ n - 1)) : orderOf (ZMod.unitOfCoprime Q h) = n := by p2m_exact_reverting @_root_.P2MW.S_orderOf_unitOfCoprime_pow_sub_one.solution
