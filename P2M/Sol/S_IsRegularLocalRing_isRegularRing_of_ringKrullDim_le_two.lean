module

public import Mathlib
public import P2M.Sol.S_IsRegularLocalRing_isDomain
public import P2M.Sol.S_IsRegularLocalRing_uniqueFactorizationMonoid_of_ringKrullDim_le_two
public import P2M.Sol.S_IsIntegrallyClosed_isRegularLocalRing_localization_of_ne_maximalIdeal_of_ringKrullDim_le_two
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_IsRegularLocalRing_isRegularRing_of_ringKrullDim_le_two

set_option autoImplicit false

theorem solution
    (R : Type) [CommRing R] [IsRegularLocalRing R] (hdim : ringKrullDim R ≤ 2) :
    IsRegularRing R := by
  haveI : IsDomain R := IsRegularLocalRing.isDomain R
  haveI : UniqueFactorizationMonoid R := IsRegularLocalRing.uniqueFactorizationMonoid_of_ringKrullDim_le_two R hdim
  haveI : IsIntegrallyClosed R := inferInstance
  rw [isRegularRing_iff]
  intro p hp
  by_cases h : p = IsLocalRing.maximalIdeal R
  · subst h
    exact IsRegularLocalRing.of_ringEquiv
      (IsLocalization.atUnits R (IsLocalRing.maximalIdeal R).primeCompl (fun x ↦ by simp; exact fun a ↦ a)).toRingEquiv
  · exact IsIntegrallyClosed.isRegularLocalRing_localization_of_ne_maximalIdeal_of_ringKrullDim_le_two hdim p h

end S_IsRegularLocalRing_isRegularRing_of_ringKrullDim_le_two
end P2MW
end

-- merged from Theorems/Thm_IsRegularLocalRing_isRegularRing_of_ringKrullDim_le_two.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem IsRegularLocalRing.isRegularRing_of_ringKrullDim_le_two
    (R : Type) [CommRing R] [IsRegularLocalRing R] (hdim : ringKrullDim R ≤ 2) :
    IsRegularRing R := by p2m_exact_reverting @_root_.P2MW.S_IsRegularLocalRing_isRegularRing_of_ringKrullDim_le_two.solution

end
