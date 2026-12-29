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
public import P2M.Sol.S_CerednikDrinfeld_FormalODModule_endAct_actEnd_eq_map_smul_of_frobenius_eq_of_isNilpotent
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

theorem CerednikDrinfeld.FormalODModule.endAct_actEnd_eq_map_smul_of_frobenius_eq_of_isNilpotent
    (p : ℕ) [Fact p.Prime] {B : Type u} [CommRing B] (j : CerednikDrinfeld.Zp2 p →+* B)
    (hB : IsNilpotent (p : B)) (X : CerednikDrinfeld.FormalODModule p B)
    (θ : CerednikDrinfeld.Zp2 p →+* WittVector p (CerednikDrinfeld.Zp2 p))
    (hθ : ∀ (a : CerednikDrinfeld.Zp2 p) (n : ℕ),
      WittVector.ghostComponent n (θ a) = (⇑(WittVector.frobenius (p := p) (R := GaloisField p 2)))^[n] a)
    (a : CerednikDrinfeld.Zp2 p) (ha : WittVector.frobenius a = a)
    (f : MvFormalGroup.CartierModule p X.F) :
    MvFormalGroup.CartierModule.endAct (X.actEnd a) f = WittVector.map j (θ a) • f := by p2m_exact_reverting @_root_.P2MW.S_CerednikDrinfeld_FormalODModule_endAct_actEnd_eq_map_smul_of_frobenius_eq_of_isNilpotent.solution
