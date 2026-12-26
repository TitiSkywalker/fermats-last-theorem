module
public import Mathlib
public import Definitions.Def_WeierstrassCurve_FunctionFieldQuadratic
public import Theorems.Thm_WeierstrassCurve_Affine_adjoin_yCoord_eq_top
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_WeierstrassCurve_Affine_finiteDimensional_ratFunc_functionField

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 800000

open WeierstrassCurve.Affine in
theorem solution {F : Type*} [Field F] (W : WeierstrassCurve.Affine F) :
    FiniteDimensional (RatFunc F) W.FunctionField := by
  have h1 : FiniteDimensional (RatFunc F)
      (IntermediateField.adjoin (RatFunc F) {yCoord W}) :=
    IntermediateField.adjoin.finiteDimensional isIntegral_yCoord
  rw [WeierstrassCurve.Affine.adjoin_yCoord_eq_top] at h1
  exact (IntermediateField.topEquiv
    (F := RatFunc F) (E := W.FunctionField)).toLinearEquiv.finiteDimensional
