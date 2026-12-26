module
public import Mathlib
public import Definitions.Def_MvFormalGroup_NegV2
public import Definitions.Def_MvFormalGroup_CartierModule
public import Definitions.Def_MvFormalGroup_CartierModuleHomothety
public import Definitions.Def_CerednikDrinfeld_SpecialFormalModule
public import Definitions.Def_CerednikDrinfeld_CartierGradedPiece
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CerednikDrinfeld_FormalODModule_IsODHom_map_mem_gradedPiece

set_option autoImplicit false

universe u

open MvFormalGroup MvFormalGroup.CartierModule CerednikDrinfeld CerednikDrinfeld.SpecialFormal

theorem solution
    (p : ℕ) [Fact p.Prime] {B : Type u} [CommRing B] (j : CerednikDrinfeld.Zp2 p →+* B)
    (X Y : CerednikDrinfeld.FormalODModule p B) (φ : CerednikDrinfeld.SpecialFormal.Series B)
    (hφ : CerednikDrinfeld.FormalODModule.IsODHom X Y φ) (n : ℕ)
    (m : MvFormalGroup.CartierModule p X.F) (hm : m ∈ X.gradedPiece j n) :
    MvFormalGroup.CartierModule.map hφ.1.toHom m ∈ Y.gradedPiece j n := by
  rw [CerednikDrinfeld.FormalODModule.mem_gradedPiece_iff] at hm ⊢
  intro c
  rw [endAct_apply, ← map_comp]
  have hcomm : (Y.actEnd (WittVector.teichmuller p c)).comp hφ.1.toHom =
      hφ.1.toHom.comp (X.actEnd (WittVector.teichmuller p c)) := by
    apply MvFormalGroup.Hom.ext
    exact (hφ.2.1 (WittVector.teichmuller p c)).symm
  rw [hcomm, map_comp, ← endAct_apply (X.actEnd _), hm c, map_homothety]
