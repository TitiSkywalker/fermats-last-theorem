module
public import Definitions.Def_ModularCurve_CharLSpecialFibrePic0ForallMBridge
public import Definitions.Def_ModularCurve_SpecializationWitness
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 400000
set_option maxHeartbeats 1200000

noncomputable section
open AlgebraicCurve

namespace ModularCurve

variable (K : Type*) [Field K] (N : ℕ) [NeZero N]
variable [IsAlgClosed K] [IsCurveOver K (modularFunctionFieldC K N)]
variable {ℓ : ℕ} [hℓ : Fact ℓ.Prime] [CharP K ℓ]
variable (data : ModularPolynomialData ℓ) (hKr : KroneckerCongruence ℓ data)

def Pic0SpecialFibreCommutingFamilyMatch
    (fam : CommutingHeckeFamily (Pic0 K (modularFunctionFieldC K N))) : Prop :=
  fam.T ⟨ℓ, hℓ.out⟩
    = (heckeFibreGeomLevelPic0OfIsCurveOver K N data hKr).toIntLinearMap

theorem specialFibreHeckeModuleMatch_of_commutingFamily
    (fam : CommutingHeckeFamily (Pic0 K (modularFunctionFieldC K N)))
    (hfam : Pic0SpecialFibreCommutingFamilyMatch K N data hKr fam) :
    SpecialFibreHeckeModuleMatch K N data hKr fam.module := by
  intro x
  rw [fam.module_heckeGen_smul ⟨ℓ, hℓ.out⟩ x, hfam]
  rfl

theorem specialFibreRelation_pic0_level_of_commutingFamily
    (fam : CommutingHeckeFamily (Pic0 K (modularFunctionFieldC K N)))
    (hfam : Pic0SpecialFibreCommutingFamilyMatch K N data hKr fam) :
    letI := fam.module
    SpecialFibreRelation (Pic0 K (modularFunctionFieldC K N)) ℓ hℓ.out
      (frobeniusPushforwardGeomLevelPic0OfIsCurveOver K N data hKr) :=
  specialFibreRelation_pic0_level_of_isCurveOver_of_match K N data hKr fam.module
    (specialFibreHeckeModuleMatch_of_commutingFamily K N data hKr fam hfam)

variable (hcofam : IsCurveOverModularFunctionFieldCFamily K)

end ModularCurve
