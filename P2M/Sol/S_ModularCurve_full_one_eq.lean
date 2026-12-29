module
public import Definitions.Def_ModularCurve_X0
public import Theorems.Thm_ModularCurve_functionFieldGeneration_iff_full_eq
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_full_one_eq

open ModularCurve IntermediateField

noncomputable section

theorem solution : modularFunctionFieldFull 1 = modularFunctionField 1 :=
  (ModularCurve.functionFieldGeneration_iff_full_eq 1).mp functionFieldGeneration_one

end
