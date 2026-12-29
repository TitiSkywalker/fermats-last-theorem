module
public import Definitions.Def_Gamma0HeckeOperatorHom
public import Mathlib.GroupTheory.Transfer
public import P2M.Util
public import P2M.Sol.S_HeckeEis_coresHom_eq_transfer
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem HeckeEis.coresHom_eq_transfer {G : Type*} [Group G] (H : Subgroup G) [H.FiniteIndex]
    {A : Type*} [AddCommGroup A] (φ : Additive ↥H →+ A) :
    HeckeEis.coresHom (H := H) φ
      = MonoidHom.toAdditiveLeft
          (MonoidHom.transfer (AddMonoidHom.toMultiplicativeRight φ)) := by p2m_exact_reverting @_root_.P2MW.S_HeckeEis_coresHom_eq_transfer.solution
