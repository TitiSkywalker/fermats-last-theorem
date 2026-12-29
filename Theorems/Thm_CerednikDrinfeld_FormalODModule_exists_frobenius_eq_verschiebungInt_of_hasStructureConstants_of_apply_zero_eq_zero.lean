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
public import P2M.Sol.S_CerednikDrinfeld_FormalODModule_exists_frobenius_eq_verschiebungInt_of_hasStructureConstants_of_apply_zero_eq_zero
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

open CerednikDrinfeld CerednikDrinfeld.SpecialFormal MvFormalGroup MvFormalGroup.CartierModule in

theorem CerednikDrinfeld.FormalODModule.exists_frobenius_eq_verschiebungInt_of_hasStructureConstants_of_apply_zero_eq_zero
    {q : ℕ} [Fact q.Prime] {k : Type u} [Field k] [CharP k q]
    (X₀ : FormalODModule q k)
    (hV : Function.Injective (MvFormalGroup.CartierModule.verschiebungInt (p := q) (Φ := X₀.F)))
    (γ : Fin 2 → MvFormalGroup.CartierModule q X₀.F) (a : ℕ → Fin 2 → k) (ha : X₀.HasStructureConstants γ a)
    (i₀ : Fin 2) (h0 : a 0 i₀ = 0) :
    ∃ y : MvFormalGroup.CartierModule q X₀.F,
      MvFormalGroup.CartierModule.frobenius (γ i₀) = MvFormalGroup.CartierModule.verschiebungInt y := by p2m_exact_reverting @_root_.P2MW.S_CerednikDrinfeld_FormalODModule_exists_frobenius_eq_verschiebungInt_of_hasStructureConstants_of_apply_zero_eq_zero.solution
