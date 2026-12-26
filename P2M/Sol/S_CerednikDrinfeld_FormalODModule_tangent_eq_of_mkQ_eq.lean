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
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CerednikDrinfeld_FormalODModule_tangent_eq_of_mkQ_eq

set_option autoImplicit false

universe u

theorem solution
    (p : ℕ) [Fact p.Prime] {B : Type} [CommRing B] (j : CerednikDrinfeld.Zp2 p →+* B)
    (X : CerednikDrinfeld.FormalODModule p B) (hc : IsCompl (X.gradedPiece j 0) (X.gradedPiece j 1))
    (m m' : MvFormalGroup.CartierModule p X.F)
    (h : (X.toGradedCartierModuleData j hc).vRange.mkQ m = (X.toGradedCartierModuleData j hc).vRange.mkQ m') :
    MvFormalGroup.CartierModule.tangent m = MvFormalGroup.CartierModule.tangent m' := by

  have hmem : m - m' ∈ (X.toGradedCartierModuleData j hc).vRange := (Submodule.Quotient.eq _).mp h
  obtain ⟨y, hy⟩ := ((X.toGradedCartierModuleData j hc).mem_vRange_iff _).mp hmem
  have hV : MvFormalGroup.CartierModule.tangent (MvFormalGroup.CartierModule.verschiebungInt y) = 0 :=
    MvFormalGroup.CartierModule.tangent_verschiebungInt y
  have hy' : MvFormalGroup.CartierModule.verschiebungInt y = m - m' := by
    rw [← CerednikDrinfeld.FormalODModule.toGradedCartierModuleData_verschiebung_apply X j hc y]; exact hy
  rw [hy', map_sub, sub_eq_zero] at hV
  exact hV
