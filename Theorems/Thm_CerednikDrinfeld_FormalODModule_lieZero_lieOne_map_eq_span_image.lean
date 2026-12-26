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
public import P2M.Sol.S_CerednikDrinfeld_FormalODModule_lieZero_lieOne_map_eq_span_image
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

theorem CerednikDrinfeld.FormalODModule.lieZero_lieOne_map_eq_span_image
    (p : ℕ) [Fact p.Prime] {B S : Type u} [CommRing B] [CommRing S] (j : CerednikDrinfeld.Zp2 p →+* B)
    (g : B →+* S) (X : CerednikDrinfeld.FormalODModule p B) :
    (Submodule.span S ((fun m : X.Lie => fun i => g (m i)) '' (X.lieZero j : Set X.Lie)) ≤
        (X.map g).lieZero (g.comp j) ∧
      Submodule.span S ((fun m : X.Lie => fun i => g (m i)) '' (X.lieOne j : Set X.Lie)) ≤
        (X.map g).lieOne (g.comp j)) ∧
    (IsCompl (X.lieZero j) (X.lieOne j) →
      Submodule.span S ((fun m : X.Lie => fun i => g (m i)) '' (X.lieZero j : Set X.Lie)) =
          (X.map g).lieZero (g.comp j) ∧
        Submodule.span S ((fun m : X.Lie => fun i => g (m i)) '' (X.lieOne j : Set X.Lie)) =
          (X.map g).lieOne (g.comp j)) := by p2m_exact_reverting @_root_.P2MW.S_CerednikDrinfeld_FormalODModule_lieZero_lieOne_map_eq_span_image.solution
