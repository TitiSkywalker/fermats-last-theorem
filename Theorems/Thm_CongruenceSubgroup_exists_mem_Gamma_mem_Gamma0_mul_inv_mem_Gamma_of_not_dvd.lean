module
public import Mathlib
public import Definitions.Def_AlgebraicCurve_TwoChartIntegralModel
public import Definitions.Def_ModularCurve_X1
public import Definitions.Def_ModularCurve_SupersingularModuli
public import Definitions.Def_ModularCurve_FullLevelJacobian
public import Definitions.Def_DrinfeldCurve_CoordRing
public import Definitions.Def_DrinfeldCurve_LocalChart
public import Definitions.Def_ModularCurve_FullLevelLevelAutAt
public import Definitions.Def_ModularCurve_UVCrossingModel
public import Definitions.Def_AlgebraicCurve_ConstantReduction
public import Definitions.Def_ModularCurve_JqCoeff
public import P2M.Util
public import P2M.Sol.S_CongruenceSubgroup_exists_mem_Gamma_mem_Gamma0_mul_inv_mem_Gamma_of_not_dvd
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
set_option maxHeartbeats 1600000
set_option synthInstance.maxHeartbeats 400000

open CategoryTheory AlgebraicGeometry IsLocalRing AlgebraicCurve.TwoChartIntegralModel

open scoped MatrixGroups

theorem CongruenceSubgroup.exists_mem_Gamma_mem_Gamma0_mul_inv_mem_Gamma_of_not_dvd
    (q : ℕ) [Fact q.Prime] (M' : ℕ) [NeZero M'] (hqM' : ¬ q ∣ M')
    (ℓ : ℕ) [Fact ℓ.Prime] (hℓq : ℓ ≠ q)
    (γ : SL(2, ℤ)) :
    ∃ δ : SL(2, ℤ), δ ∈ CongruenceSubgroup.Gamma ℓ ∧ δ ∈ CongruenceSubgroup.Gamma0 M' ∧
      γ * δ⁻¹ ∈ CongruenceSubgroup.Gamma q ∧ δ⁻¹ * γ ∈ CongruenceSubgroup.Gamma q := by p2m_exact_reverting @_root_.P2MW.S_CongruenceSubgroup_exists_mem_Gamma_mem_Gamma0_mul_inv_mem_Gamma_of_not_dvd.solution
