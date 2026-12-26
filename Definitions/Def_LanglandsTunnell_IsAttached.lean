module
public import Definitions.Def_AutomorphicForm_HeckeEigensystem
public import Definitions.Def_LanglandsTunnell_ExplicitLift
public import Definitions.Def_ModularForm_EisensteinChiNegThree
public import Definitions.Def_FLTPrelim_Ramification
public import Definitions.Def_EllipticCurve_FrobeniusTrace
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

namespace LanglandsTunnell

open NumberField AutomorphicForm IsDedekindDomain EisensteinWeightOne FLT.ExplicitLift

local notation "Γℚ" => (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)

end LanglandsTunnell
