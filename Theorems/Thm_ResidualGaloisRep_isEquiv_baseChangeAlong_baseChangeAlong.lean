module
public import Mathlib
public import Definitions.Def_GaloisRep_Residual
public import Definitions.Def_GaloisRep_ResidualEquiv
public import P2M.Util
public import P2M.Sol.S_ResidualGaloisRep_isEquiv_baseChangeAlong_baseChangeAlong
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
theorem ResidualGaloisRep.isEquiv_baseChangeAlong_baseChangeAlong
    {k k' k'' : Type} [Field k] [Field k'] [Field k''] (ψ : k →+* k') (ψ' : k' →+* k'') (ρ : ResidualGaloisRep k) :
    ((ρ.baseChangeAlong ψ).baseChangeAlong ψ').IsEquiv (ρ.baseChangeAlong (ψ'.comp ψ)) := by p2m_exact_reverting @_root_.P2MW.S_ResidualGaloisRep_isEquiv_baseChangeAlong_baseChangeAlong.solution
