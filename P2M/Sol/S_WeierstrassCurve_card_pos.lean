module
public import Definitions.Def_FLTPrelim_Modularity
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_WeierstrassCurve_card_pos

theorem solution {F : Type*} [CommRing F] [Finite F]
    (W : WeierstrassCurve F) : 0 < W.card :=
  Nat.card_pos
