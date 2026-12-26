module
public import Mathlib
public import Definitions.Def_MvFormalGroup_NegV2
public import Definitions.Def_MvFormalGroup_CartierModule
public import Definitions.Def_MvFormalGroup_CartierModuleHomothety
public import Definitions.Def_MvFormalGroup_CartierModuleWittAction
public import Definitions.Def_MvFormalGroup_CartierModuleBaseChange
public import Definitions.Def_CerednikDrinfeld_SpecialFormalModule
public import Definitions.Def_CerednikDrinfeld_CartierGradedPiece
public import Definitions.Def_CerednikDrinfeld_CriticalIndexChart
public import Definitions.Def_CerednikDrinfeld_CartierNModule
public import Definitions.Def_CerednikDrinfeld_CartierLMapFibre
public import P2M.Util
public import P2M.Sol.S_CerednikDrinfeld_SpecialFormalODModule_isCritical_or_isPiBijective_of_field
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-simp] MvPowerSeries.blockPermEmbed_apply

set_option autoImplicit false

universe u

theorem CerednikDrinfeld.SpecialFormalODModule.isCritical_or_isPiBijective_of_field
    (p : ℕ) [Fact p.Prime] {k : Type u} [Field k] [CharP k p]
    (j : CerednikDrinfeld.Zp2 p →+* k) (Φ : CerednikDrinfeld.SpecialFormalODModule p j) :
    (∀ n : ℕ, CerednikDrinfeld.FormalODModule.CritChart.IsCritical Φ.toFormalODModule j n ∨
        Φ.IsPiBijective j n) ∧
      (CerednikDrinfeld.FormalODModule.CritChart.IsCritical Φ.toFormalODModule j 0 ∨
        CerednikDrinfeld.FormalODModule.CritChart.IsCritical Φ.toFormalODModule j 1) := by p2m_exact_reverting @_root_.P2MW.S_CerednikDrinfeld_SpecialFormalODModule_isCritical_or_isPiBijective_of_field.solution
