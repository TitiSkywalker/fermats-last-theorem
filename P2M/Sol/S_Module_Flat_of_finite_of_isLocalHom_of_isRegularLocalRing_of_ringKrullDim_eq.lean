module

public import Mathlib
public import Definitions.Def_Patching_SystemTypes
public import Theorems.Thm_Module_free_of_depth_eq_ringKrullDim_of_isRegularLocalRing
public import Theorems.Thm_Module_depth_eq_depth_of_finite_of_isLocalHom
public import Theorems.Thm_IsRegularLocalRing_depth_self_eq_ringKrullDim
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Module_Flat_of_finite_of_isLocalHom_of_isRegularLocalRing_of_ringKrullDim_eq

set_option autoImplicit false

open IsLocalRing RingTheory

theorem solution
    (R S : Type*) [CommRing R] [CommRing S] [IsNoetherianRing R]
    [IsRegularLocalRing R] [IsRegularLocalRing S] [Algebra R S]
    [IsLocalHom (algebraMap R S)] [Module.Finite R S]
    (hdim : ringKrullDim S = ringKrullDim R) :
    Module.Flat R S := by
  haveI : IsNoetherianRing S :=
    isNoetherian_of_tower R (isNoetherian_of_isNoetherianRing_of_finite R S)
  have hdepth : Module.depth R S = Module.depth S S :=
    Module.depth_eq_depth_of_finite_of_isLocalHom R S S
  have hCM : (Module.depth S S : WithBot ℕ∞) = ringKrullDim S :=
    IsRegularLocalRing.depth_self_eq_ringKrullDim S
  have hkey : (Module.depth R S : WithBot ℕ∞) = ringKrullDim R := by
    rw [hdepth, hCM, hdim]
  haveI := Module.free_of_depth_eq_ringKrullDim_of_isRegularLocalRing R S hkey
  infer_instance

end S_Module_Flat_of_finite_of_isLocalHom_of_isRegularLocalRing_of_ringKrullDim_eq
end P2MW
end

-- merged from Theorems/Thm_Module_Flat_of_finite_of_isLocalHom_of_isRegularLocalRing_of_ringKrullDim_eq.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open IsLocalRing RingTheory

theorem Module.Flat.of_finite_of_isLocalHom_of_isRegularLocalRing_of_ringKrullDim_eq
    (R S : Type*) [CommRing R] [CommRing S] [IsNoetherianRing R]
    [IsRegularLocalRing R] [IsRegularLocalRing S] [Algebra R S]
    [IsLocalHom (algebraMap R S)] [Module.Finite R S]
    (hdim : ringKrullDim S = ringKrullDim R) :
    Module.Flat R S := by p2m_exact_reverting @_root_.P2MW.S_Module_Flat_of_finite_of_isLocalHom_of_isRegularLocalRing_of_ringKrullDim_eq.solution

end
