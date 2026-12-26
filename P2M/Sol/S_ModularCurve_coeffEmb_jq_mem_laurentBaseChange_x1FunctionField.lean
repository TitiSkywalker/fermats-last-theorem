module
public import Mathlib
public import Definitions.Def_ModularCurve_X1
public import Definitions.Def_ModularCurve_JqCoeff
public import Theorems.Thm_ModularCurve_jqModC_mem_intFormRatiosC
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_coeffEmb_jq_mem_laurentBaseChange_x1FunctionField

set_option autoImplicit false

theorem solution
    (L : Type) [Field L] [CharZero L] (N : ℕ) [NeZero N] :
    ModularCurve.coeffEmb L ModularCurve.jq ∈ ModularCurve.laurentBaseChange L (ModularCurve.x1FunctionField N) := by
  apply ModularCurve.coeffEmb_mem_laurentBaseChange
  rw [← ModularCurve.jqModC_rat]
  show ModularCurve.jqModC ℚ ∈
    IntermediateField.adjoin ℚ (ModularCurve.intFormRatiosC ℚ (CongruenceSubgroup.Gamma1 N))
  exact IntermediateField.subset_adjoin ℚ _
    (ModularCurve.jqModC_mem_intFormRatiosC ℚ (CongruenceSubgroup.Gamma1 N))
