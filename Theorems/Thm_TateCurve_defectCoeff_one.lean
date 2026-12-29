module
public import Definitions.Def_TateCurve_Defect
public import P2M.Util
public import P2M.Sol.S_TateCurve_defectCoeff_one
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open TateCurve
open scoped NNReal
