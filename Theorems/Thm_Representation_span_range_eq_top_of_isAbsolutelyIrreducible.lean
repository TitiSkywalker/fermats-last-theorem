module
public import Mathlib
public import Definitions.Def_Representation_AbsolutelyIrreducible
public import P2M.Util
public import P2M.Sol.S_Representation_span_range_eq_top_of_isAbsolutelyIrreducible
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open CategoryTheory IsLocalRing

universe u v
theorem Representation.span_range_eq_top_of_isAbsolutelyIrreducible {k G V : Type u} [Field k] [Group G] [AddCommGroup V]
  [Module k V] [FiniteDimensional k V] (ρ : Representation k G V) [Representation.IsAbsolutelyIrreducible.{u} ρ] :
  Submodule.span k (Set.range ρ) = ⊤ := by p2m_exact_reverting @_root_.P2MW.S_Representation_span_range_eq_top_of_isAbsolutelyIrreducible.solution
