module
public import Definitions.Def_ModularCurve_EtaQuotient
public import Definitions.Def_ModularCurve_AtkinLehner
public import Theorems.Thm_ModularCurve_mem_modularFunctionField_of_hasSum_of_gamma0_invariant
public import Theorems.Thm_ModularCurve_isIntegral_adjoin_jq_of_hasSum_of_gamma0_invariant
public import Theorems.Thm_ModularCurve_coe_frickeInvolutionFull_eq_of_hasSum_of_gamma0_invariant
public import Theorems.Thm_ModularCurve_hasSum_sharpUnitSeries_qParam
public import Theorems.Thm_ModularCurve_hasSum_smul_sharpUnitSeries_inv_qParam
public import Theorems.Thm_ModularCurve_hasSum_sharpUnitSeries_inv_qParam
public import Theorems.Thm_ModularCurve_hasSum_smul_sharpUnitSeries_qParam
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_sharpUnitSeries_mem_modularFunctionField
attribute [-instance] ModularCurve.PhiGen.instNeZeroPhiGenCosetA
attribute [-simp] ModularCurve.evalAtJqN_X ModularCurve.qTwistFun_coeff ModularCurve.swapBivar_C_X ModularCurve.PhiGen.cosetA_succ ModularCurve.qTwist_coeff ModularCurve.PhiGen.cosetB_zero ModularCurve.PhiGen.cosetA_zero ModularCurve.qTwist_single ModularCurve.swapBivar_X ModularCurve.aeval_toRingHom_X ModularCurve.PhiGen.cosetB_succ

set_option autoImplicit false

namespace ModularCurve
p2m_export "ModularCurve" "sharpExp sharpUnitFun sharpUnitSeries SharpUnitInvariant jq modularFunctionField modularFunctionFieldFull frickeInvolutionFull mem_modularFunctionField_of_hasSum_of_gamma0_invariant isIntegral_adjoin_jq_of_hasSum_of_gamma0_invariant coe_frickeInvolutionFull_eq_of_hasSum_of_gamma0_invariant hasSum_sharpUnitSeries_qParam hasSum_smul_sharpUnitSeries_inv_qParam hasSum_sharpUnitSeries_inv_qParam hasSum_smul_sharpUnitSeries_qParam"
p2m_open "ModularCurve"

namespace EIT

variable (ℓ : ℕ) [Fact (Nat.Prime ℓ)]

theorem sharpUnitSeries_mem_modularFunctionField (hW : SharpUnitInvariant ℓ) :
    sharpUnitSeries ℓ ∈ modularFunctionField ℓ :=
  mem_modularFunctionField_of_hasSum_of_gamma0_invariant ℓ (sharpUnitSeries ℓ)
    ((ℓ : ℚ) ^ (sharpExp ℓ / 2) • (sharpUnitSeries ℓ)⁻¹) (sharpUnitFun ℓ)
    (hasSum_sharpUnitSeries_qParam ℓ) (hasSum_smul_sharpUnitSeries_inv_qParam ℓ) hW

end EIT

end ModularCurve

theorem solution (ℓ : ℕ) [Fact (Nat.Prime ℓ)] (hW : ModularCurve.SharpUnitInvariant ℓ) : ModularCurve.sharpUnitSeries ℓ ∈ ModularCurve.modularFunctionField ℓ :=
  ModularCurve.EIT.sharpUnitSeries_mem_modularFunctionField ℓ hW
