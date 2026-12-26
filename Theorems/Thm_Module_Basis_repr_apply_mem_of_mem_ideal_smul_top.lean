module
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.RingTheory.Ideal.Operations
public import P2M.Util
public import P2M.Sol.S_Module_Basis_repr_apply_mem_of_mem_ideal_smul_top
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem Module.Basis.repr_apply_mem_of_mem_ideal_smul_top {R : Type*} [CommRing R] {N : Type*} [AddCommGroup N] [Module R N] {κ : Type*} (b : Module.Basis κ R N) (I : Ideal R) {x : N} (hx : x ∈ (I • ⊤ : Submodule R N)) (k : κ) :
    b.repr x k ∈ I := by p2m_exact_reverting @_root_.P2MW.S_Module_Basis_repr_apply_mem_of_mem_ideal_smul_top.solution
