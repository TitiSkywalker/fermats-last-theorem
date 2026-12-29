module
public import Mathlib.RingTheory.PrincipalIdealDomain
public import Mathlib.RingTheory.Int.Basic
public import Mathlib.LinearAlgebra.Span.Basic
public import Mathlib.Algebra.Module.Submodule.Ker
public import Mathlib.Algebra.Module.Rat
public import Definitions.Def_GaloisRep_Flat
public import P2M.Util
public import P2M.Sol.S_Submodule_eq_of_forall_prime_span_ratLocalizedAt_eq
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem Submodule.eq_of_forall_prime_span_ratLocalizedAt_eq
    {V : Type*} [AddCommGroup V] [Module ℚ V] (M N : Submodule ℤ V)
    (h : ∀ ℓ : ℕ, ℓ.Prime →
      Submodule.span (GaloisRep.ratLocalizedAt ℓ) (M : Set V) =
        Submodule.span (GaloisRep.ratLocalizedAt ℓ) (N : Set V)) : M = N := by p2m_exact_reverting @_root_.P2MW.S_Submodule_eq_of_forall_prime_span_ratLocalizedAt_eq.solution
