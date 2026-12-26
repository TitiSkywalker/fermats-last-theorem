module
public import Definitions.Def_FLTPrelim_Modularity
public import P2M.Util
public import P2M.Sol.S_WeierstrassCurve_card_pos
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem WeierstrassCurve.card_pos {F : Type*} [CommRing F] [Finite F]
    (W : WeierstrassCurve F) : 0 < W.card := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_card_pos.solution
