module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_LinearMap_finrank_ker_dualMap_eq_finrank_ker

set_option autoImplicit false
open Module

theorem solution
    {K V : Type*} [Field K] [AddCommGroup V] [Module K V] [FiniteDimensional K V]
    (f : V →ₗ[K] V) :
    finrank K (LinearMap.ker f.dualMap) = finrank K (LinearMap.ker f) := by
  have h1 := Subspace.finrank_add_finrank_dualAnnihilator_eq (LinearMap.range f)
  have h2 := f.finrank_range_add_finrank_ker
  rw [LinearMap.ker_dualMap_eq_dualAnnihilator_range]
  omega

end S_LinearMap_finrank_ker_dualMap_eq_finrank_ker
end P2MW
end

-- merged from Theorems/Thm_LinearMap_finrank_ker_dualMap_eq_finrank_ker.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
open Module
theorem LinearMap.finrank_ker_dualMap_eq_finrank_ker
    {K V : Type*} [Field K] [AddCommGroup V] [Module K V] [FiniteDimensional K V]
    (f : V →ₗ[K] V) :
    finrank K (LinearMap.ker f.dualMap) = finrank K (LinearMap.ker f) := by p2m_exact_reverting @_root_.P2MW.S_LinearMap_finrank_ker_dualMap_eq_finrank_ker.solution

end
