module
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.Data.ZMod.Units
public import Mathlib.GroupTheory.OrderOfElement
public import P2M.Util
public import P2M.Sol.S_Submodule_finrank_comap_eq_finrank_ker_add_finrank_range_inf
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open Module
theorem Submodule.finrank_comap_eq_finrank_ker_add_finrank_range_inf
    {k : Type*} [Field k] {V W : Type*} [AddCommGroup V] [Module k V] [AddCommGroup W] [Module k W]
    (f : V →ₗ[k] W) (N : Submodule k W) [FiniteDimensional k (N.comap f)] :
    finrank k (N.comap f)
      = finrank k (LinearMap.ker f) + finrank k (LinearMap.range f ⊓ N : Submodule k W) := by p2m_exact_reverting @_root_.P2MW.S_Submodule_finrank_comap_eq_finrank_ker_add_finrank_range_inf.solution
