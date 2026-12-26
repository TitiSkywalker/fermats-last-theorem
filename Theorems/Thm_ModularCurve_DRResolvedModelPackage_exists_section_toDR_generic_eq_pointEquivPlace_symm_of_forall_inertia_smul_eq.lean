module
public import Mathlib
public import Definitions.Def_ModularCurve_DRModelPackage
public import Definitions.Def_ModularCurve_DRModelLegTwoInput
public import Definitions.Def_AlgebraicGeometry_RelPicardAlgEquivZeroGroupCut
public import Definitions.Def_AlgebraicCurve_IsCurveOver
public import Definitions.Def_AlgebraicGeometry_IdealSheafModule
public import Definitions.Def_AlgebraicGeometry_RelEffCartierDivOfPoint
public import Definitions.Def_AlgebraicGeometry_RelSubPicBaseChange
public import Definitions.Def_AlgebraicGeometry_RelativePic0DesignationBaseChange
public import Definitions.Def_ModularCurve_NodeDepth
public import Definitions.Def_ModularCurve_LevelOneGlueData
public import Definitions.Def_ModularCurve_JWidth
public import Definitions.Def_ModularCurve_ModularUnit
public import Definitions.Def_ModularCurve_DRResolvedModelPackageV4
public import Definitions.Def_AlgebraicGeometry_RelPicardThetaBundle
public import P2M.Sol.S_ModularCurve_DRResolvedModelPackage_exists_section_toDR_generic_eq_pointEquivPlace_symm_of_forall_inertia_smul_eq
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits MonoidalCategory AlgebraicGeometry NeronModelInfra GoodReductionJacobian
  ModularCurve AlgebraicGeometry.RelPicard AlgebraicGeometry.SmoothProperCurve AlgebraicCurve
open IsLocalRing ModularCurve.PlaceSpecialization

set_option maxHeartbeats 800000 in
set_option synthInstance.maxHeartbeats 400000 in

theorem ModularCurve.DRResolvedModelPackage.exists_section_toDR_generic_eq_pointEquivPlace_symm_of_forall_inertia_smul_eq
    (p : ℕ) [Fact p.Prime] (𝔛 : DRModelPackage p)
    {A : ValuationSubring (AlgebraicClosure ℚ)} (hA : A.LiesOverPrime p)
    (O : Type) [CommRing O] [IsDomain O] [IsDiscreteValuationRing O]
    (eO : O ≃+* ↥(A.comap (algebraMap ↥(IntermediateField.fixedField (A.inertiaSubgroupIn ℚ)) (AlgebraicClosure ℚ))))
    (κ : Type) [Field κ] [CharP κ p] [IsAlgClosed κ] (toκ : O →+* κ)
    (𝔛reg : DRResolvedModelPackage p 𝔛 O κ toκ)
    (ePl : Place (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * p)) ≃ Place (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar p))
    (hePl_gal : ∀ (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) (V : Place (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * p))),
      ePl (arithmeticGalois (modularFunctionFieldFull (1 * p)) σ • V) = arithmeticGalois (modularFunctionFieldFull p) σ • ePl V)
    (V : Place (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * p)))
    (hV : ∀ σ ∈ A.inertiaSubgroupIn ℚ, arithmeticGalois (modularFunctionFieldFull (1 * p)) σ • V = V) :
    ∃ t : SchemeHomOver (𝟙 (Spec (CommRingCat.of O))) 𝔛reg.toBase,
      Spec.map (CommRingCat.ofHom ((algebraMap ↥(IntermediateField.fixedField (A.inertiaSubgroupIn ℚ)) (AlgebraicClosure ℚ)).comp
            (((A.comap (algebraMap ↥(IntermediateField.fixedField (A.inertiaSubgroupIn ℚ)) (AlgebraicClosure ℚ))).subtype.comp eO.toRingHom)))) ≫ t.1 ≫ 𝔛reg.toDR ≫
          pullback.fst (DRModel.toBase p) (Spec.map (CommRingCat.ofHom (algebraMap ℤ O))) =
        ((𝔛.Mη.pointEquivPlace).symm (ePl V)).1 ≫ 𝔛.eη ≫ pullback.fst (DRModel.toBase p) _ := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_DRResolvedModelPackage_exists_section_toDR_generic_eq_pointEquivPlace_symm_of_forall_inertia_smul_eq.solution
