module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_IsConstructible_isClosed_of_forall_specializes_mem_of_jacobsonSpace
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

open Topology

theorem IsConstructible.isClosed_of_forall_specializes_mem_of_jacobsonSpace
    {X : Type u} [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] [QuasiSober X] [JacobsonSpace X]
    {C : Set X} (hC : IsConstructible C)
    (h : ∀ x ∈ C, ∀ y : X, x ⤳ y → IsClosed ({y} : Set X) → y ∈ C) :
    IsClosed C := by p2m_exact_reverting @_root_.P2MW.S_IsConstructible_isClosed_of_forall_specializes_mem_of_jacobsonSpace.solution
