module
public import Mathlib
public import Definitions.Def_LanglandsTunnell_OctahedralDatum
public import Definitions.Def_LanglandsTunnell_IsGaloisAttachmentOf
public import Definitions.Def_GaloisRep_ModThreeCyclotomic
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open AutomorphicForm WeierstrassCurve
open FLT.TunnellOctahedralGlobalCarrier FLT.Qepw139bOctahedralDatumLinkedRecarve
open scoped MatrixGroups

noncomputable section

namespace LanglandsTunnell

local notation "Γℚ" => (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)

end LanglandsTunnell

end
