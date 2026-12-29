module
public import Mathlib.NumberTheory.ModularForms.Basic
public import Mathlib.NumberTheory.ModularForms.CongruenceSubgroups
public import P2M.Util
public import P2M.Sol.S_CuspForm_eq_zero_of_gamma0_one_weight_two
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem CuspForm.eq_zero_of_gamma0_one_weight_two (f : CuspForm (CongruenceSubgroup.Gamma0 1) 2) : f = 0 := by p2m_exact_reverting @_root_.P2MW.S_CuspForm_eq_zero_of_gamma0_one_weight_two.solution
