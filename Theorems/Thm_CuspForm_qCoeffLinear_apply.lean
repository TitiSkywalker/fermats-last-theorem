module
public import Mathlib
public import Definitions.Def_CuspForm_QCoeffLinear
public import P2M.Util
public import P2M.Sol.S_CuspForm_qCoeffLinear_apply
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem CuspForm.qCoeffLinear_apply (M : ℕ) (k : ℤ) (n : ℕ) (f : CuspForm (CongruenceSubgroup.Gamma0 M) k) :
    CuspForm.qCoeffLinear M k n f = ModularFormClass.qCoeff (⇑f) n := by p2m_exact_reverting @_root_.P2MW.S_CuspForm_qCoeffLinear_apply.solution
