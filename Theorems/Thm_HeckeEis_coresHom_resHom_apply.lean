module
public import Definitions.Def_Gamma0HeckeOperatorHom
public import P2M.Util
public import P2M.Sol.S_HeckeEis_coresHom_resHom_apply
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open Subgroup
theorem HeckeEis.coresHom_resHom_apply {G : Type*} [Group G] (H : Subgroup G) {A : Type*}
    [AddCommGroup A] [H.FiniteIndex] (φ : Additive G →+ A) (g : G) :
    HeckeEis.coresHom H (HeckeEis.resHom H φ) (Additive.ofMul g) =
      H.index • φ (Additive.ofMul g) := by p2m_exact_reverting @_root_.P2MW.S_HeckeEis_coresHom_resHom_apply.solution
