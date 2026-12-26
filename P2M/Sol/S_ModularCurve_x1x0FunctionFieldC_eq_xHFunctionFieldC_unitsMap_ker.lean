module
public import Mathlib
public import Definitions.Def_ModularCurve_X1
public import Definitions.Def_ModularCurve_XH
public import Theorems.Thm_CongruenceSubgroup_gamma1_inf_gamma0_mul_eq_gammaH_ker
public import Theorems.Thm_CongruenceSubgroup_gamma1_inf_gamma0_eq_gamma1_inf_gamma0_mul_of_coprime
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_x1x0FunctionFieldC_eq_xHFunctionFieldC_unitsMap_ker

set_option autoImplicit false

open scoped MatrixGroups

theorem solution (K : Type*) [Field K] (M₀ q : ℕ)
    [NeZero M₀] [NeZero q] (h : Nat.Coprime M₀ q) :
    ModularCurve.x1x0FunctionFieldC K M₀ q =
      ModularCurve.xHFunctionFieldC K (M₀ * q) (ZMod.unitsMap (dvd_mul_right M₀ q)).ker := by
  rw [ModularCurve.x1x0FunctionFieldC, ModularCurve.xHFunctionFieldC,
    CongruenceSubgroup.gamma1_inf_gamma0_eq_gamma1_inf_gamma0_mul_of_coprime M₀ q h,
    CongruenceSubgroup.gamma1_inf_gamma0_mul_eq_gammaH_ker]

namespace ModularCurve p2m_export "ModularCurve" "x1x0FunctionFieldC laurentBaseChange xHFunctionFieldC xHFunctionFieldBar" end ModularCurve
