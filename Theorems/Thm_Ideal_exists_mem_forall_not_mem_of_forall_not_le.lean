module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_Ideal_exists_mem_forall_not_mem_of_forall_not_le
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem Ideal.exists_mem_forall_not_mem_of_forall_not_le
    {R : Type*} [CommRing R] (J : Ideal R) (S : Finset (Ideal R))
    (hS : ∀ P ∈ S, P.IsPrime) (h : ∀ P ∈ S, ¬ J ≤ P) :
    ∃ i ∈ J, ∀ P ∈ S, i ∉ P := by p2m_exact_reverting @_root_.P2MW.S_Ideal_exists_mem_forall_not_mem_of_forall_not_le.solution
