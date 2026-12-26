module
public import Mathlib
public import Definitions.Def_GroupCohomology_LevelSubgroup
public import Definitions.Def_GroupCohomology_ContinuousUnramified
public import Definitions.Def_GroupCohomology_ContinuousUnramifiedLevel
public import Definitions.Def_GroupCohomology_ContinuousUnramifiedLevelInflation
public import Definitions.Def_NumberField_SUnitsMax
public import Definitions.Def_NumberField_LevelArithmeticModP
public import Definitions.Def_M4aHerbrand_SIdeleClassGroup
public import Definitions.Def_ExtCitation_LocalLevel_FundamentalClass
public import Theorems.Thm_NumberField_LevelArith_levelGal_surjective_and_ker
public import Theorems.Thm_NumberField_LevelArith_exists_addEquiv_quotientToInvariants_sUnitsMaxRep_sUnitsRep
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_NumberField_LevelArith_exists_monoidHom_levelGal_exists_hom_res_quotientToInvariants_sUnitsRep_bijective
attribute [-instance] AlgebraicClosure.Rat.isGalois NumberField.LevelArith.instCommGroupUnitsModPow
attribute [-simp] groupCohomology.coe_continuousH1SrMap_apply groupCohomology.continuousH2SrMap_continuousH2Srπ groupCohomology.coe_levelCocyclesSr₂Map NumberField.LevelArith.smul_mk NumberField.LevelArith.selmerRepInt_ρ_apply NumberField.LevelArith.selmerRepField_ρ_apply NumberField.LevelArith.unitsModPowMap_mk

set_option autoImplicit false
set_option maxHeartbeats 800000
set_option synthInstance.maxHeartbeats 1600000
open CategoryTheory groupCohomology ExtCitation NumberField IsDedekindDomain M4aHerbrand NumberField.LevelArith
open scoped NumberField.LevelArith NumberField.PlaceDecomp

theorem solution
    (S : Finset Nat.Primes) (L F : IntermediateField ℚ (AlgebraicClosure ℚ)) (hLF : L ≤ F)
    [FiniteDimensional ℚ ↥L] [FiniteDimensional ℚ ↥F] [Normal ℚ ↥F] [IsGalois ↥L ↥(levelField L F hLF)] (hF : F.IsUnramifiedOutside S) :
    ∃ (ι : (↥(levelField L F hLF) ≃ₐ[↥L] ↥(levelField L F hLF)) →* (↥L.fixingSubgroup ⧸ F.fixingSubgroup.comap L.fixingSubgroup.subtype))
      (_ : ∀ g : ↥L.fixingSubgroup, ι (levelGal L F hLF g) = (g : (↥L.fixingSubgroup ⧸ F.fixingSubgroup.comap L.fixingSubgroup.subtype)))
      (φ : Rep.res ι ((sUnitsMaxRep S L).quotientToInvariants (F.fixingSubgroup.comap L.fixingSubgroup.subtype)) ⟶
        NumberField.SUnits.sUnitsRep ↥L ↥(levelField L F hLF) (placesOverPrimesFinset ↥L S)),
      Function.Bijective φ.hom ∧
      ∀ x, ((NumberField.SUnits.val ↥L ↥(levelField L F hLF) (placesOverPrimesFinset ↥L S) (φ.hom x) : ↥(levelField L F hLF)) : AlgebraicClosure ℚ)
        = ((sUnitsMaxRep.val S L (x.1 : sUnitsMaxRep S L) : (AlgebraicClosure ℚ)ˣ) : AlgebraicClosure ℚ) := by
  haveI : Normal ↥L ↥(levelField L F hLF) := IsGalois.to_normal
  obtain ⟨hsurj, hker⟩ := NumberField.LevelArith.levelGal_surjective_and_ker L F hLF
  obtain ⟨e, hval, hequiv⟩ :=
    NumberField.LevelArith.exists_addEquiv_quotientToInvariants_sUnitsMaxRep_sUnitsRep S L F hLF hF

  let ι : LevelGal L F hLF →* (↥L.fixingSubgroup ⧸ F.fixingSubgroup.comap L.fixingSubgroup.subtype) :=
    (QuotientGroup.quotientMulEquivOfEq hker).toMonoidHom.comp
      (QuotientGroup.quotientKerEquivOfSurjective (levelGal L F hLF) hsurj).symm.toMonoidHom
  have hι : ∀ g : ↥L.fixingSubgroup, ι (levelGal L F hLF g) =
      (g : ↥L.fixingSubgroup ⧸ F.fixingSubgroup.comap L.fixingSubgroup.subtype) := fun g => by
    have h1 : (QuotientGroup.quotientKerEquivOfSurjective (levelGal L F hLF) hsurj).symm (levelGal L F hLF g) =
        (g : ↥L.fixingSubgroup ⧸ (levelGal L F hLF).ker) := by
      rw [MulEquiv.symm_apply_eq]
      rfl
    show QuotientGroup.quotientMulEquivOfEq hker
      ((QuotientGroup.quotientKerEquivOfSurjective (levelGal L F hLF) hsurj).symm (levelGal L F hLF g)) = _
    rw [h1, QuotientGroup.quotientMulEquivOfEq_mk]

  have hequiv' : ∀ (q : LevelGal L F hLF) (x),
      e ((((sUnitsMaxRep S L).quotientToInvariants (F.fixingSubgroup.comap L.fixingSubgroup.subtype)).ρ (ι q)) x) =
        (NumberField.SUnits.sUnitsRep ↥L ↥(levelField L F hLF) (placesOverPrimesFinset ↥L S)).ρ q (e x) := by
    intro q x
    obtain ⟨g, rfl⟩ := hsurj q
    rw [hι]
    exact hequiv g x

  let φ : Rep.res ι ((sUnitsMaxRep S L).quotientToInvariants (F.fixingSubgroup.comap L.fixingSubgroup.subtype)) ⟶
      NumberField.SUnits.sUnitsRep ↥L ↥(levelField L F hLF) (placesOverPrimesFinset ↥L S) :=
    Rep.ofHom ⟨e.toAddMonoidHom.toIntLinearMap, fun q => LinearMap.ext fun x => hequiv' q x⟩
  refine ⟨ι, hι, φ, e.bijective, fun x => hval x⟩
