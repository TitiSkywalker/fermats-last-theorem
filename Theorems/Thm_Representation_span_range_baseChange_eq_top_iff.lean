module
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.LinearAlgebra.TensorProduct.Tower
public import P2M.Util
public import P2M.Sol.S_Representation_span_range_baseChange_eq_top_iff
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open Module LinearMap
theorem Representation.span_range_baseChange_eq_top_iff
    {k K G V : Type*} [Field k] [Field K] [Algebra k K] [Monoid G] [AddCommGroup V] [Module k V]
    [FiniteDimensional k V] (ρ : Representation k G V) :
    Submodule.span K (Set.range fun g => (ρ g).baseChange K) = ⊤ ↔
      Submodule.span k (Set.range ⇑ρ) = ⊤ := by p2m_exact_reverting @_root_.P2MW.S_Representation_span_range_baseChange_eq_top_iff.solution
