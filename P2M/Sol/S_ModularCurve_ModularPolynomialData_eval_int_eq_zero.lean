module
public import Definitions.Def_ModularCurve_KroneckerTransport
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_ModularPolynomialData_eval_int_eq_zero

open PowerSeries HahnSeries IntermediateField ModularCurve

