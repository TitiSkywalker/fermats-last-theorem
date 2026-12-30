module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_IsLocalRing_isUnit_natCast_guardPrime_sub_one_of_charP_three

set_option autoImplicit false

theorem solution
    (R : Type*) [CommRing R] [IsLocalRing R] [CharP (IsLocalRing.ResidueField R) 3]
    (ℓg : ℕ) (hℓg : ℓg.Prime) (hℓg12 : ℓg % 12 = 11) :
    IsUnit ((ℓg - 1 : ℕ) : R) := by
  rw [← IsLocalRing.residue_ne_zero_iff_isUnit, map_natCast]
  intro h
  have hd := (CharP.cast_eq_zero_iff (IsLocalRing.ResidueField R) 3 _).mp h
  omega

end S_IsLocalRing_isUnit_natCast_guardPrime_sub_one_of_charP_three
end P2MW
end

-- merged from Theorems/Thm_IsLocalRing_isUnit_natCast_guardPrime_sub_one_of_charP_three.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem IsLocalRing.isUnit_natCast_guardPrime_sub_one_of_charP_three
    (R : Type*) [CommRing R] [IsLocalRing R] [CharP (IsLocalRing.ResidueField R) 3]
    (ℓg : ℕ) (hℓg : ℓg.Prime) (hℓg12 : ℓg % 12 = 11) :
    IsUnit ((ℓg - 1 : ℕ) : R) := by p2m_exact_reverting @_root_.P2MW.S_IsLocalRing_isUnit_natCast_guardPrime_sub_one_of_charP_three.solution

end
