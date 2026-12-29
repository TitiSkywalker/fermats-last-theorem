module
public import Mathlib
public import Definitions.Def_MvFormalGroup_NegV2
public import Definitions.Def_MvFormalGroup_CartierModule
public import Definitions.Def_MvFormalGroup_CartierModuleHomothety
public import Definitions.Def_MvFormalGroup_CartierModuleWittAction
public import Definitions.Def_MvFormalGroup_CartierModuleIntVerschiebung
public import Definitions.Def_MvFormalGroup_CartierModuleBaseChange
public import Definitions.Def_CerednikDrinfeld_SpecialFormalModule
public import Definitions.Def_CerednikDrinfeld_CartierGradedPiece
public import Definitions.Def_CerednikDrinfeld_CartierStructureConstants
public import P2M.Util
public import P2M.Sol.S_CerednikDrinfeld_FormalODModule_exists_free_lieZero_map_and_free_lieOne_map_of_isSpecial
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

theorem CerednikDrinfeld.FormalODModule.exists_free_lieZero_map_and_free_lieOne_map_of_isSpecial
    (p : ℕ) [Fact p.Prime] {B : Type u} [CommRing B]
    (j : CerednikDrinfeld.Zp2 p →+* B) (X : CerednikDrinfeld.FormalODModule p B) (hX : X.IsSpecial j)
    (x : PrimeSpectrum B) :
    ∃ f : B, f ∉ x.asIdeal ∧
      Module.Free (Localization.Away f)
        ↥((X.map (algebraMap B (Localization.Away f))).lieZero ((algebraMap B (Localization.Away f)).comp j)) ∧
      Module.Free (Localization.Away f)
        ↥((X.map (algebraMap B (Localization.Away f))).lieOne ((algebraMap B (Localization.Away f)).comp j)) := by p2m_exact_reverting @_root_.P2MW.S_CerednikDrinfeld_FormalODModule_exists_free_lieZero_map_and_free_lieOne_map_of_isSpecial.solution
