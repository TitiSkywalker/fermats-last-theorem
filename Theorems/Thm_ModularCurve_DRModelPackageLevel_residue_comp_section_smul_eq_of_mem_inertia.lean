module
public import Mathlib
public import Definitions.Def_ModularCurve_DRModelPackageLevel
public import Definitions.Def_ModularCurve_JZeroNeronObjectAtP
public import Definitions.Def_AlgebraicGeometry_RelativePicardFunctor
public import Definitions.Def_AlgebraicGeometry_RepresentsRelSubPic
public import Definitions.Def_AlgebraicGeometry_RelPicardAlgEquivZeroCut
public import Definitions.Def_AlgebraicGeometry_RelPicardAlgEquivZeroGroupCut
public import Definitions.Def_AlgebraicGeometry_ModulesRigidify
public import Definitions.Def_AlgebraicGeometry_IdealSheafModule
public import Definitions.Def_AlgebraicGeometry_RelEffCartierDivOfPoint
public import Definitions.Def_AlgebraicGeometry_SmoothProperCurveBase
public import Definitions.Def_AlgebraicGeometry_RelSubPicBaseChange
public import Definitions.Def_AlgebraicGeometry_RelativePic0DesignationBaseChange
public import Definitions.Def_ValuationSubring_ReduceAt
public import Definitions.Def_ModularCurve_PlaceSpecialization
public import Definitions.Def_ModularCurve_GlueData
public import Definitions.Def_ModularCurve_ProlongationTuple
public import P2M.Sol.S_ModularCurve_DRModelPackageLevel_residue_comp_section_smul_eq_of_mem_inertia
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits MonoidalCategory AlgebraicGeometry NeronModelInfra GoodReductionJacobian
  AlgebraicGeometry.RelPicard AlgebraicGeometry.SmoothProperCurve AlgebraicCurve IsLocalRing ModularCurve ModularCurve.DRLevel ModularCurve.JZeroNeronObjectAtP

attribute [local instance] ModularCurve.DRModelPackageLevel.neZero_mul

theorem ModularCurve.DRModelPackageLevel.residue_comp_section_smul_eq_of_mem_inertia
    (N₀ p : ℕ) [NeZero N₀] [Fact p.Prime] (hpN₀ : ¬ p ∣ N₀) (𝔓 : DRModelPackageLevel N₀ p hpN₀)
    [IsProper (toBase N₀ p)]
    (A : ValuationSubring (AlgebraicClosure ℚ))
    (ρ : R p →+* ↥A) (hρ : A.subtype.comp ρ = algebraMap (R p) (AlgebraicClosure ℚ)) :
    ∀ σ ∈ A.inertiaSubgroupIn ℚ,
      ∀ (V : Place (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (N₀ * p)))
        (s : SchemeHomOver (Spec.map (CommRingCat.ofHom ρ)) (toBase N₀ p))
        (_hs : Spec.map (CommRingCat.ofHom A.subtype) ≫ s.1 =
          ((𝔓.Meta.pointEquivPlace).symm V).1 ≫ 𝔓.eeta ≫
            pullback.fst (toBase N₀ p) (Spec.map (CommRingCat.ofHom (algebraMap (DRLevel.R p) (AlgebraicClosure ℚ)))))
        (s' : SchemeHomOver (Spec.map (CommRingCat.ofHom ρ)) (toBase N₀ p))
        (_hs' : Spec.map (CommRingCat.ofHom A.subtype) ≫ s'.1 =
          ((𝔓.Meta.pointEquivPlace).symm (arithmeticGalois (modularFunctionFieldFull (N₀ * p)) σ • V)).1 ≫ 𝔓.eeta ≫
            pullback.fst (toBase N₀ p) (Spec.map (CommRingCat.ofHom (algebraMap (DRLevel.R p) (AlgebraicClosure ℚ))))),
        Spec.map (CommRingCat.ofHom (IsLocalRing.residue ↥A)) ≫ s'.1 =
          Spec.map (CommRingCat.ofHom (IsLocalRing.residue ↥A)) ≫ s.1 := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_DRModelPackageLevel_residue_comp_section_smul_eq_of_mem_inertia.solution
