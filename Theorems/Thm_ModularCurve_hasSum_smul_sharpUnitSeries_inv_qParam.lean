module
public import Definitions.Def_ModularCurve_EtaQuotient
public import P2M.Util
public import P2M.Sol.S_ModularCurve_hasSum_smul_sharpUnitSeries_inv_qParam
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-simp] ModularCurve.coeffEmb_coeff ModularCurve.coeffMap_coeff ModularCurve.coeffMap_id ModularCurve.coeffMap_single

theorem ModularCurve.hasSum_smul_sharpUnitSeries_inv_qParam (ℓ : ℕ) [NeZero ℓ] (τ : UpperHalfPlane) : HasSum (fun m : ℤ => ((((ℓ : ℚ) ^ (ModularCurve.sharpExp ℓ / 2) • (ModularCurve.sharpUnitSeries ℓ)⁻¹).coeff m : ℚ) : ℂ) * Function.Periodic.qParam ℓ (τ : ℂ) ^ m) (ModularCurve.sharpUnitFun ℓ (ModularGroup.S • τ)) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_hasSum_smul_sharpUnitSeries_inv_qParam.solution
