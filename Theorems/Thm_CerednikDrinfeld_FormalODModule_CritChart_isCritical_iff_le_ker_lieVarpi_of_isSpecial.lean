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
public import Definitions.Def_CerednikDrinfeld_CartierQuadruple
public import P2M.Util
public import P2M.Sol.S_CerednikDrinfeld_FormalODModule_CritChart_isCritical_iff_le_ker_lieVarpi_of_isSpecial
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-simp] MvPowerSeries.blockPermEmbed_apply

set_option autoImplicit false

theorem CerednikDrinfeld.FormalODModule.CritChart.isCritical_iff_le_ker_lieVarpi_of_isSpecial
    (p : ℕ) [Fact p.Prime] {K : Type} [Field K] [CharP K p]
    (j : CerednikDrinfeld.Zp2 p →+* K) (X : CerednikDrinfeld.FormalODModule p K)
    (hX : X.IsSpecial j) :
    (CerednikDrinfeld.FormalODModule.CritChart.IsCritical X j 0 ↔
        X.lieZero j ≤ LinearMap.ker X.lieVarpi) ∧
    (CerednikDrinfeld.FormalODModule.CritChart.IsCritical X j 1 ↔
        X.lieOne j ≤ LinearMap.ker X.lieVarpi) := by p2m_exact_reverting @_root_.P2MW.S_CerednikDrinfeld_FormalODModule_CritChart_isCritical_iff_le_ker_lieVarpi_of_isSpecial.solution
