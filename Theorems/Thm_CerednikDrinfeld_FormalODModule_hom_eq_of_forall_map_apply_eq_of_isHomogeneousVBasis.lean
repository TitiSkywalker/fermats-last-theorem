module
public import Mathlib
public import Definitions.Def_MvFormalGroup_NegV2
public import Definitions.Def_MvFormalGroup_CartierModule
public import Definitions.Def_MvFormalGroup_CartierModuleHomothety
public import Definitions.Def_MvFormalGroup_CartierModuleWittAction
public import Definitions.Def_MvFormalGroup_CartierModuleIntVerschiebung
public import Definitions.Def_MvFormalGroup_CartierModuleBaseChange
public import Definitions.Def_CerednikDrinfeld_SpecialFormalModule
public import Definitions.Def_CerednikDrinfeld_CartierStructureConstants
public import P2M.Util
public import P2M.Sol.S_CerednikDrinfeld_FormalODModule_hom_eq_of_forall_map_apply_eq_of_isHomogeneousVBasis
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-simp] MvPowerSeries.blockPermEmbed_apply

set_option autoImplicit false

open CerednikDrinfeld MvFormalGroup MvFormalGroup.CartierModule

theorem CerednikDrinfeld.FormalODModule.hom_eq_of_forall_map_apply_eq_of_isHomogeneousVBasis
    (p : ℕ) [Fact p.Prime] {B : Type} [CommRing B] [CharP B p] (j : CerednikDrinfeld.Zp2 p →+* B)
    (X : CerednikDrinfeld.FormalODModule p B) {d' : ℕ} (G : MvFormalGroup d' B) [G.IsComm]
    (γ : Fin 2 → MvFormalGroup.CartierModule p X.F) (hγ : X.IsHomogeneousVBasis j γ)
    (φ ψ : MvFormalGroup.Hom X.F G)
    (h : ∀ i : Fin 2, MvFormalGroup.CartierModule.map φ (γ i) = MvFormalGroup.CartierModule.map ψ (γ i)) :
    φ = ψ := by p2m_exact_reverting @_root_.P2MW.S_CerednikDrinfeld_FormalODModule_hom_eq_of_forall_map_apply_eq_of_isHomogeneousVBasis.solution
