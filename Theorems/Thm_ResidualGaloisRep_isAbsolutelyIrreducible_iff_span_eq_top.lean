module
public import Definitions.Def_GaloisRep_ResidualEquiv
public import P2M.Util
public import P2M.Sol.S_ResidualGaloisRep_isAbsolutelyIrreducible_iff_span_eq_top
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open Module LinearMap
theorem ResidualGaloisRep.isAbsolutelyIrreducible_iff_span_eq_top
    {k : Type} [Field k] (ρ : ResidualGaloisRep k) :
    ρ.IsAbsolutelyIrreducible ↔ Submodule.span k (Set.range ⇑ρ.ρ) = ⊤ := by p2m_exact_reverting @_root_.P2MW.S_ResidualGaloisRep_isAbsolutelyIrreducible_iff_span_eq_top.solution
