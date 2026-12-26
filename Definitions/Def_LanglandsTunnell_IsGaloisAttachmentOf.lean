module
public import Mathlib
public import Definitions.Def_LanglandsTunnell_OctahedralDatum
public import Definitions.Def_LanglandsTunnell_RealizationDictionary
public import Definitions.Def_EllipticCurve_FrobeniusTrace
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open AutomorphicForm FLT.TunnellOctahedralGlobalCarrier FLT.ExplicitLift
open scoped MatrixGroups

namespace FLT.TunnellOctahedralGlobalCarrier

local notation "Γℚ" => (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)

end FLT.TunnellOctahedralGlobalCarrier
