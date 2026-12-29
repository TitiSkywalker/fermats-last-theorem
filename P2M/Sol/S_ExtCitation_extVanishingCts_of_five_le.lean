module
public import Definitions.Def_ExtCitation_AdmissibleExtension_v2
public import Definitions.Def_ExtCitation_CyclotomicUnits
public import Theorems.Thm_ExtCitation_extVanishingCts_of_e2ClassGroup_and_e2Units
public import Theorems.Thm_ExtCitation_Cyclotomic_clGalAction_omegaEigenspace_two_eq_bot
public import Theorems.Thm_ExtCitation_Cyclotomic_unitsOmegaEigenvector_two_eq_zero_of_local_pow
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ExtCitation_extVanishingCts_of_five_le

set_option autoImplicit false

open NumberField IsDedekindDomain JacobiSumStickelberger Stickelberger
open ExtCitation ExtCitation.Cyclotomic

theorem solution (p : ℕ) [Fact p.Prime] (hp5 : 5 ≤ p) :
    ExtCitation.ExtVanishingCts p := by
  haveI : NeZero p := ⟨(Fact.out : p.Prime).ne_zero⟩
  exact extVanishingCts_of_e2ClassGroup_and_e2Units p hp5
    (unitsGalAction p)
    (fun d u => unitsEnd_proj p (clRingAction p (CyclotomicField p ℚ) d) u)
    (clGalAction_omegaEigenspace_two_eq_bot p hp5)
    (fun u heig hloc =>
      unitsOmegaEigenvector_two_eq_zero_of_local_pow p hp5 u heig hloc)
