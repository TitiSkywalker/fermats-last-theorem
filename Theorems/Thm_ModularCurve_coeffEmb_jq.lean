module
public import Definitions.Def_ModularCurve_JqCoeff
public import Definitions.Def_ModularCurve_LaurentCoeff
public import P2M.Util
public import P2M.Sol.S_ModularCurve_coeffEmb_jq
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open ModularCurve
theorem ModularCurve.coeffEmb_jq (L : Type*) [Field L] [Algebra ℚ L] :
    coeffEmb L jq = jqModC L := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_coeffEmb_jq.solution
