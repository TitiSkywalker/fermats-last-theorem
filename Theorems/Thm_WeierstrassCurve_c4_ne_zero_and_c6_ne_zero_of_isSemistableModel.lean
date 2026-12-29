module
public import Definitions.Def_FLTPrelim_Modularity
public import P2M.Util
public import P2M.Sol.S_WeierstrassCurve_c4_ne_zero_and_c6_ne_zero_of_isSemistableModel
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open WeierstrassCurve
theorem WeierstrassCurve.c4_ne_zero_and_c6_ne_zero_of_isSemistableModel (W : WeierstrassCurve ℤ) (hW : W.IsSemistableModel) : W.c₄ ≠ 0 ∧ W.c₆ ≠ 0 := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_c4_ne_zero_and_c6_ne_zero_of_isSemistableModel.solution
