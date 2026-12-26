module
public import Definitions.Def_GaloisRep_Residual
public import P2M.Util
public import P2M.Sol.S_ResidualGaloisRep_IsAbsolutelyIrreducible_isIrreducible
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-simp] ResidualGaloisRep.Equiv.mk.sizeOf_spec ResidualGaloisRep.Equiv.mk.injEq

set_option autoImplicit false

theorem ResidualGaloisRep.IsAbsolutelyIrreducible.isIrreducible {k : Type} [Field k] {ρ : ResidualGaloisRep k}
    (h : ρ.IsAbsolutelyIrreducible) : ρ.IsIrreducible := by p2m_exact_reverting @_root_.P2MW.S_ResidualGaloisRep_IsAbsolutelyIrreducible_isIrreducible.solution
