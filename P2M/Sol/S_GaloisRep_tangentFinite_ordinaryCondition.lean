module
public import Definitions.Def_GaloisRep_DeformationCondition
public import Definitions.Def_GaloisRep_LocalConditions
public import Definitions.Def_GaloisRep_Flat
public import Theorems.Thm_GaloisRep_tangentFinite_unramifiedOutside
public import Theorems.Thm_GaloisRep_tangentFinite_of_imp
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_GaloisRep_tangentFinite_ordinaryCondition

open IsLocalRing GaloisRep

theorem solution (𝒪 : Type) [CommRing 𝒪] [IsLocalRing 𝒪]
    [Finite (ResidueField 𝒪)] (ρbar : ResidualGaloisRep (ResidueField 𝒪)) (p : ℕ) (S : Finset ℕ) :
    TangentFinite 𝒪 ρbar (ordinaryCondition 𝒪 p S) :=
  tangentFinite_of_imp 𝒪 ρbar _ _ (fun _ _ _ _ _ hρ => hρ.2.2) (tangentFinite_unramifiedOutside 𝒪 ρbar S)
