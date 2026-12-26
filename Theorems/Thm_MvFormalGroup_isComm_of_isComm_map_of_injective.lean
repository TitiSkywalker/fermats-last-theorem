module
public import Mathlib
public import Definitions.Def_MvFormalGroup_NegV2
public import Definitions.Def_MvFormalGroup_CartierModule
public import Definitions.Def_MvFormalGroup_CartierModuleHomothety
public import Definitions.Def_MvFormalGroup_CartierModuleWittAction
public import Definitions.Def_MvFormalGroup_CartierModuleIntVerschiebung
public import P2M.Util
public import P2M.Sol.S_MvFormalGroup_isComm_of_isComm_map_of_injective
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

theorem MvFormalGroup.isComm_of_isComm_map_of_injective
    {g : ℕ} {R : Type u} {S : Type*} [CommRing R] [CommRing S]
    (φ : R →+* S) (hφ : Function.Injective φ) (F : MvFormalGroup g R)
    (hc : (MvFormalGroup.map φ F).IsComm) : F.IsComm := by p2m_exact_reverting @_root_.P2MW.S_MvFormalGroup_isComm_of_isComm_map_of_injective.solution
