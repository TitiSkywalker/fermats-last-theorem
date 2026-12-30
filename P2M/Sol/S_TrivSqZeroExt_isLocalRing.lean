module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_TrivSqZeroExt_isLocalRing

set_option autoImplicit false

open TrivSqZeroExt DualNumber

theorem solution {R : Type*} {M : Type*} [CommRing R] [AddCommGroup M] [Module R M]
    [Module Rᵐᵒᵖ M] [IsCentralScalar R M] [IsLocalRing R] : IsLocalRing (TrivSqZeroExt R M) := by
  haveI : Nontrivial (TrivSqZeroExt R M) := (TrivSqZeroExt.inl_injective (R := R) (M := M)).nontrivial
  refine IsLocalRing.of_isUnit_or_isUnit_one_sub_self fun x => ?_
  rcases IsLocalRing.isUnit_or_isUnit_one_sub_self x.fst with h | h
  · exact Or.inl (isUnit_iff_isUnit_fst.2 h)
  · refine Or.inr (isUnit_iff_isUnit_fst.2 ?_)
    rwa [fst_sub, fst_one]

end S_TrivSqZeroExt_isLocalRing
end P2MW
end

-- merged from Theorems/Thm_TrivSqZeroExt_isLocalRing.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem TrivSqZeroExt.isLocalRing {R : Type*} {M : Type*} [CommRing R] [AddCommGroup M] [Module R M]
    [Module Rᵐᵒᵖ M] [IsCentralScalar R M] [IsLocalRing R] : IsLocalRing (TrivSqZeroExt R M) := by p2m_exact_reverting @_root_.P2MW.S_TrivSqZeroExt_isLocalRing.solution

end
