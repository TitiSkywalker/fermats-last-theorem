module
public import Mathlib
public import Theorems.Thm_IsDiscreteValuationRing_of_isIntegrallyClosed_of_ringKrullDim_eq_one
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_IsRegularLocalRing_of_isIntegrallyClosed_of_ringKrullDim_eq_one

theorem solution
    (R : Type*) [CommRing R] [IsDomain R] [IsNoetherianRing R] [IsLocalRing R] [IsIntegrallyClosed R]
    (h : ringKrullDim R = 1) : IsRegularLocalRing R := by
  haveI := IsDiscreteValuationRing.of_isIntegrallyClosed_of_ringKrullDim_eq_one R h
  infer_instance
