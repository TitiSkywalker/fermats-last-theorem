module
public import Definitions.Def_ModularCurve_SpecializeModuli
public import Theorems.Thm_AlgebraicCurve_Pic0_forall_isPrincipal_of_ringEquiv
public import Theorems.Thm_AlgebraicCurve_RationalFunctionField_isPrincipal_of_degree_eq_zero
public import P2M.Sol.S_ModularCurve_isPrincipal_of_degree_eq_zero_charLOne
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
open AlgebraicCurve ModularCurve
theorem ModularCurve.isPrincipal_of_degree_eq_zero_charLOne {k : Type*} [Field k] (D : Divisor k (modularFunctionFieldC k 1)) (hD : Divisor.degree D = 0) : D.IsPrincipal := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_isPrincipal_of_degree_eq_zero_charLOne.solution
