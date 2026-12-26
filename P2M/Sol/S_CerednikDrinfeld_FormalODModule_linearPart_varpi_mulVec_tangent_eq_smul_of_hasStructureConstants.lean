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
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CerednikDrinfeld_FormalODModule_linearPart_varpi_mulVec_tangent_eq_smul_of_hasStructureConstants

set_option autoImplicit false

universe u

open scoped Matrix in
theorem solution
    (p : ℕ) [Fact p.Prime] {B : Type u} [CommRing B]
    (X : CerednikDrinfeld.FormalODModule p B)
    (γ : Fin 2 → MvFormalGroup.CartierModule p X.F) (a : ℕ → Fin 2 → B)
    (ha : X.HasStructureConstants γ a) (i : Fin 2) :
    MvFormalGroup.linearPart X.varpi *ᵥ MvFormalGroup.CartierModule.tangent (γ i) =
      a 0 i • MvFormalGroup.CartierModule.tangent (γ (CerednikDrinfeld.FormalODModule.piIndex 0 i)) := by
  obtain ⟨h, hh⟩ := ha i 1
  have ht := congrArg MvFormalGroup.CartierModule.tangent hh
  rw [MvFormalGroup.CartierModule.endAct_apply, MvFormalGroup.CartierModule.tangent_map,
    CerednikDrinfeld.FormalODModule.varpiEnd_toPowerSeries] at ht
  rw [ht]
  simp only [Fin.sum_univ_one, Fin.val_zero, Function.iterate_zero, id_eq, Function.iterate_one, map_add,
    MvFormalGroup.CartierModule.tangent_homothety, MvFormalGroup.CartierModule.tangent_verschiebungInt, add_zero]

