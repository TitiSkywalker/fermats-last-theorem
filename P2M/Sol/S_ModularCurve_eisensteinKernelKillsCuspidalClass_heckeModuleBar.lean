module
public import Definitions.Def_ModularCurve_HeckeModule
public import Definitions.Def_ModularCurve_Eisenstein
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_eisensteinKernelKillsCuspidalClass_heckeModuleBar

set_option autoImplicit false

open ModularCurve AlgebraicCurve

