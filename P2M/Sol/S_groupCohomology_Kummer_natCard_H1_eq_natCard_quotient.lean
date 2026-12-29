module
public import Mathlib
public import Definitions.Def_GroupCohomology_Kummer
public import Theorems.Thm_groupCohomology_Kummer_ker_kummerHom
public import Theorems.Thm_groupCohomology_Kummer_kummerHom_surjective
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_groupCohomology_Kummer_natCard_H1_eq_natCard_quotient

set_option autoImplicit false

universe u v

open groupCohomology groupCohomology.Kummer

theorem solution
    {K L : Type} [Field K] [Field L] [Algebra K L] [FiniteDimensional K L] [IsGalois K L] (p : ℕ) :
    Nat.card (H1 (kummerRep K L p))
      = Nat.card (powerSubgroup K L p ⧸
          ((powMonoidHom p : Kˣ →* Kˣ).range).subgroupOf (powerSubgroup K L p)) := by

  let e : (powerSubgroup K L p ⧸
        ((powMonoidHom p : Kˣ →* Kˣ).range).subgroupOf (powerSubgroup K L p))
      ≃* Multiplicative (H1 (kummerRep K L p)) :=
    (QuotientGroup.quotientMulEquivOfEq (ker_kummerHom (K := K) (L := L) p).symm).trans
      (QuotientGroup.quotientKerEquivOfSurjective _ (kummerHom_surjective p))
  exact ((Nat.card_congr e.toEquiv).trans (Nat.card_congr Multiplicative.toAdd)).symm
