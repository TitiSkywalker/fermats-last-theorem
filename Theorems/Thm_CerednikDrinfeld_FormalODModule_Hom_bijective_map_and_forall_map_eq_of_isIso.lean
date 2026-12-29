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
public import Definitions.Def_CerednikDrinfeld_GradedCartierModuleData
public import Definitions.Def_CerednikDrinfeld_GradedCartierNModule
public import Definitions.Def_CerednikDrinfeld_CartierModuleModel
public import P2M.Util
public import P2M.Sol.S_CerednikDrinfeld_FormalODModule_Hom_bijective_map_and_forall_map_eq_of_isIso
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

theorem CerednikDrinfeld.FormalODModule.Hom.bijective_map_and_forall_map_eq_of_isIso
    (p : ℕ) [Fact p.Prime] {B : Type} [CommRing B] (j : CerednikDrinfeld.Zp2 p →+* B)
    (Y X : CerednikDrinfeld.FormalODModule p B) (u : Y.Hom X) (hu : u.IsIso)
    (g : MvFormalGroup.CartierModule p Y.F →+ MvFormalGroup.CartierModule p X.F)
    (hg : g = MvFormalGroup.CartierModule.map u.toLawHom) :
    Function.Bijective g ∧
    (∀ (w : WittVector p B) (m : MvFormalGroup.CartierModule p Y.F),
      g (w • m) = w • g m) ∧
    (∀ m : MvFormalGroup.CartierModule p Y.F,
      g (MvFormalGroup.CartierModule.frobenius m) =
        MvFormalGroup.CartierModule.frobenius (g m)) ∧
    (∀ m : MvFormalGroup.CartierModule p Y.F,
      g (MvFormalGroup.CartierModule.verschiebungInt m) =
        MvFormalGroup.CartierModule.verschiebungInt (g m)) ∧
    (∀ m : MvFormalGroup.CartierModule p Y.F,
      g (MvFormalGroup.CartierModule.endAct Y.varpiEnd m) =
        MvFormalGroup.CartierModule.endAct X.varpiEnd (g m)) ∧
    (∀ (i : ℕ) (m : MvFormalGroup.CartierModule p Y.F),
      m ∈ Y.gradedPiece j i → g m ∈ X.gradedPiece j i) := by p2m_exact_reverting @_root_.P2MW.S_CerednikDrinfeld_FormalODModule_Hom_bijective_map_and_forall_map_eq_of_isIso.solution
