module
public import Definitions.Def_ModularCurve_EtaQuotient
public import P2M.Util
public import P2M.Sol.S_ModularCurve_hasSum_sharpUnitSeries_qParam
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-simp] ModularCurve.coeffEmb_coeff ModularCurve.coeffMap_coeff ModularCurve.coeffMap_id ModularCurve.coeffMap_single

theorem ModularCurve.hasSum_sharpUnitSeries_qParam (ℓ : ℕ) [NeZero ℓ] (τ : UpperHalfPlane) : HasSum (fun m : ℤ => (((ModularCurve.sharpUnitSeries ℓ).coeff m : ℚ) : ℂ) * Function.Periodic.qParam 1 (τ : ℂ) ^ m) (ModularCurve.sharpUnitFun ℓ τ) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_hasSum_sharpUnitSeries_qParam.solution
