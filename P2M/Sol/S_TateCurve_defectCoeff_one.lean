module
public import Definitions.Def_TateCurve_Defect
public import Mathlib
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_TateCurve_defectCoeff_one
open TateCurve
open scoped NNReal

