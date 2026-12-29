module
public import Mathlib
public import Definitions.Def_ModularCurve_IgusaScheme
public import P2M.Util
public import P2M.Sol.S_ModularCurve_IgusaScheme_isIntegrallyClosed_sections_of_isAffineOpen
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-instance] AlgebraicCurve.TwoChartIntegralModel.isOpenImmersion_ιInf AlgebraicCurve.TwoChartIntegralModel.isOpenImmersion_fInf AlgebraicCurve.TwoChartIntegralModel.isOpenImmersion_ιFin AlgebraicCurve.TwoChartIntegralModel.isOpenImmersion_fFin
attribute [-simp] AlgebraicCurve.TwoChartIntegralModel.ιInf_toBase AlgebraicCurve.TwoChartIntegralModel.polynomialToChartFin_X AlgebraicCurve.TwoChartIntegralModel.coe_chartBaseChange AlgebraicCurve.TwoChartIntegralModel.polynomialToChartInf_X AlgebraicCurve.TwoChartIntegralModel.ιFin_toBase AlgebraicCurve.TwoChartIntegralModel.ιFin_toBase_assoc AlgebraicCurve.TwoChartIntegralModel.coe_jChartFin AlgebraicCurve.TwoChartIntegralModel.ιInf_toBase_assoc AlgebraicCurve.TwoChartIntegralModel.coe_jInvChartInf

set_option autoImplicit false
set_option maxHeartbeats 800000
set_option synthInstance.maxHeartbeats 400000

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry ModularCurve ModularCurve.IgusaScheme

theorem ModularCurve.IgusaScheme.isIntegrallyClosed_sections_of_isAffineOpen (N : ℕ) [NeZero N] (ℓ : ℕ) [Fact ℓ.Prime]
    (U : (ModularCurve.IgusaScheme N ℓ).Opens) (hU : IsAffineOpen U) :
    IsIntegrallyClosed ↑Γ(ModularCurve.IgusaScheme N ℓ, U) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_IgusaScheme_isIntegrallyClosed_sections_of_isAffineOpen.solution
