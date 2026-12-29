module
public import Mathlib
public import Definitions.Def_ModularCurve_X0MqResolvedTable
public import Definitions.Def_ModularCurve_DRResolvedModelPackageV4
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_intersectionAlpha_x0MqResolvedTable_inl

set_option autoImplicit false

p2m_open "MazurRapoportAppendix ModularCurve P2MW.S_ModularCurve_intersectionAlpha_x0MqResolvedTable_inl.ModularCurve"

namespace ModularCurve
p2m_export "ModularCurve" "X0MqComponents x0MqAdj x0MqAdj_symm x0MqResolvedTable DRResolvedModelPackage.chainPos DRResolvedModelPackage"
p2m_open "ModularCurve"

variable {node : Type} [Fintype node] [DecidableEq node] (width : node → ℕ)

end ModularCurve

