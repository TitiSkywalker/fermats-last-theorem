module
public import Mathlib
public import Definitions.Def_FLTPrelim_FreyPackage
public import Definitions.Def_ModularCurve_HeckeModule
public import Definitions.Def_ModularCurve_AttachmentConcrete
public import Definitions.Def_ModularCurve_HeckeInputsAll
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

noncomputable section

namespace ModularCurve

end ModularCurve

namespace FreyPackage

open ModularCurve

end FreyPackage

end
