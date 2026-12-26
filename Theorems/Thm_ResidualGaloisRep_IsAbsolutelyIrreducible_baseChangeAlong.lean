module
public import Definitions.Def_GaloisRep_ResidualEquiv
public import P2M.Util
public import P2M.Sol.S_ResidualGaloisRep_IsAbsolutelyIrreducible_baseChangeAlong
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open Module LinearMap
theorem ResidualGaloisRep.IsAbsolutelyIrreducible.baseChangeAlong
    {k k' : Type} [Field k] [Field k'] {ρ : ResidualGaloisRep k}
    (hρ : ρ.IsAbsolutelyIrreducible) (φ : k →+* k') :
    (ρ.baseChangeAlong φ).IsAbsolutelyIrreducible := by p2m_exact_reverting @_root_.P2MW.S_ResidualGaloisRep_IsAbsolutelyIrreducible_baseChangeAlong.solution
