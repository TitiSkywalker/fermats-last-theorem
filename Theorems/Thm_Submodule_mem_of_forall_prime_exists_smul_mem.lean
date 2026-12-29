module
public import Mathlib.RingTheory.PrincipalIdealDomain
public import Mathlib.RingTheory.Int.Basic
public import Mathlib.LinearAlgebra.Span.Basic
public import Mathlib.Algebra.Module.Submodule.Ker
public import P2M.Util
public import P2M.Sol.S_Submodule_mem_of_forall_prime_exists_smul_mem
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem Submodule.mem_of_forall_prime_exists_smul_mem
    {V : Type*} [AddCommGroup V] (M : Submodule ℤ V) (x : V)
    (h : ∀ ℓ : ℕ, ℓ.Prime → ∃ s : ℤ, ¬ (ℓ : ℤ) ∣ s ∧ s • x ∈ M) : x ∈ M := by p2m_exact_reverting @_root_.P2MW.S_Submodule_mem_of_forall_prime_exists_smul_mem.solution
