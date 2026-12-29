module
public import Mathlib
public import Definitions.Def_FLTPrelim_Modularity
public import P2M.Util
public import P2M.Sol.S_CuspForm_qCoeff_zero_eq_zero_gamma1
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open ModularFormClass
theorem CuspForm.qCoeff_zero_eq_zero_gamma1
    {M : ℕ} {k : ℤ} (f : CuspForm (CongruenceSubgroup.Gamma1 M) k) :
    ModularFormClass.qCoeff f 0 = 0 := by p2m_exact_reverting @_root_.P2MW.S_CuspForm_qCoeff_zero_eq_zero_gamma1.solution
