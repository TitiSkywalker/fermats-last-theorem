module
public import Mathlib.NumberTheory.ModularForms.Basic
public import P2M.Util
public import P2M.Sol.S_CuspForm_subsingleton_gamma0_four_of_eq_one_or_eq_two
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem CuspForm.subsingleton_gamma0_four_of_eq_one_or_eq_two (N' : ℕ) (hN' : N' = 1 ∨ N' = 2) :
    Subsingleton (CuspForm (CongruenceSubgroup.Gamma0 N') (4 : ℤ)) := by p2m_exact_reverting @_root_.P2MW.S_CuspForm_subsingleton_gamma0_four_of_eq_one_or_eq_two.solution
