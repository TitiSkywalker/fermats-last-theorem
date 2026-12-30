module

public import Mathlib
public import P2M.Util
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.Data.ZMod.Units
public import Mathlib.GroupTheory.OrderOfElement

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Submodule_finrank_comap_eq_finrank_ker_add_finrank_range_inf

open Module

theorem solution
    {k : Type*} [Field k] {V W : Type*} [AddCommGroup V] [Module k V] [AddCommGroup W] [Module k W]
    (f : V →ₗ[k] W) (N : Submodule k W) [FiniteDimensional k (N.comap f)] :
    finrank k (N.comap f)
      = finrank k (LinearMap.ker f) + finrank k (LinearMap.range f ⊓ N : Submodule k W) := by
  have hker : LinearMap.ker f ≤ N.comap f := fun x hx => by
    simp only [Submodule.mem_comap, LinearMap.mem_ker.mp hx, Submodule.zero_mem]
  have h := LinearMap.finrank_range_add_finrank_ker (f ∘ₗ (N.comap f).subtype)
  rw [LinearMap.range_comp, Submodule.range_subtype, Submodule.map_comap_eq,
    LinearMap.ker_comp, (Submodule.comapSubtypeEquivOfLe hker).finrank_eq] at h
  omega

end S_Submodule_finrank_comap_eq_finrank_ker_add_finrank_range_inf
end P2MW
end

-- merged from Theorems/Thm_Submodule_finrank_comap_eq_finrank_ker_add_finrank_range_inf.lean
section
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

end
