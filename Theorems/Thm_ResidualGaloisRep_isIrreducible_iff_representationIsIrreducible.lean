module
public import Definitions.Def_GaloisRep_Residual
public import Mathlib.RepresentationTheory.Irreducible
public import P2M.Util
public import P2M.Sol.S_ResidualGaloisRep_isIrreducible_iff_representationIsIrreducible
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem ResidualGaloisRep.isIrreducible_iff_representationIsIrreducible {k : Type} [Field k]
    (ρ : ResidualGaloisRep k) :
    ρ.IsIrreducible ↔ Representation.IsIrreducible ρ.ρ := by p2m_exact_reverting @_root_.P2MW.S_ResidualGaloisRep_isIrreducible_iff_representationIsIrreducible.solution
