module
public import Definitions.Def_IharaMennickeCarrier
public import P2M.Util
public import P2M.Sol.S_Ihara_normalClosure_mennickeA_eq_top
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open scoped MatrixGroups

theorem Ihara.normalClosure_mennickeA_eq_top (q : ℕ) [NeZero q] :
    Subgroup.normalClosure
        ({Ihara.slToAway q Ihara.mennickeA} : Set SL(2, Ihara.ZAway q)) = ⊤ := by p2m_exact_reverting @_root_.P2MW.S_Ihara_normalClosure_mennickeA_eq_top.solution
