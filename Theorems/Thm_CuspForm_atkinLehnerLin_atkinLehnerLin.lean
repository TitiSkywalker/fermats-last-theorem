module
public import Mathlib
public import Definitions.Def_CuspForm_AtkinLehnerOperator
public import P2M.Sol.S_CuspForm_atkinLehnerLin_atkinLehnerLin
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem CuspForm.atkinLehnerLin_atkinLehnerLin {M q : ℕ} [NeZero M]
    (W : ModularForm.AtkinLehnerDatum M q) (f : CuspForm (CongruenceSubgroup.Gamma0 M) 2) :
    CuspForm.atkinLehnerLin W 2 (CuspForm.atkinLehnerLin W 2 f) = f := by p2m_exact_reverting @_root_.P2MW.S_CuspForm_atkinLehnerLin_atkinLehnerLin.solution
