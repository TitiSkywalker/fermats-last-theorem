module
public import Mathlib.RingTheory.PrincipalIdealDomain
public import Mathlib.RingTheory.Int.Basic
public import Mathlib.LinearAlgebra.Span.Basic
public import Mathlib.Algebra.Module.Submodule.Ker
public import Mathlib.Algebra.Module.Rat
public import Definitions.Def_GaloisRep_Flat
public import P2M.Util
public import P2M.Sol.S_Submodule_mem_span_ratLocalizedAt_iff
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem Submodule.mem_span_ratLocalizedAt_iff
    {V : Type*} [AddCommGroup V] [Module ℚ V] (M : Submodule ℤ V) (ℓ : ℕ) (hℓ : ℓ.Prime) (x : V) :
    x ∈ Submodule.span (GaloisRep.ratLocalizedAt ℓ) (M : Set V) ↔
      ∃ s : ℤ, ¬ (ℓ : ℤ) ∣ s ∧ s • x ∈ M := by p2m_exact_reverting @_root_.P2MW.S_Submodule_mem_span_ratLocalizedAt_iff.solution
