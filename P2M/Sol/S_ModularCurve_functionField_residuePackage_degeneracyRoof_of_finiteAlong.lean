module
public import Mathlib
public import Theorems.Thm_AlgebraicCurve_isCurveOver_of_isIntegral_of_smoothOfRelativeDimension_one
public import P2M.Sol.S_AlgebraicCurve_kaehlerRankOne_of_transcendental
public import Theorems.Thm_AlgebraicCurve_Divisor_degree_eq_sum
public import Theorems.Thm_AlgebraicCurve_Place_finite_residueField_of_finiteDimensional
public import Theorems.Thm_AlgebraicCurve_essFiniteType_functionField
public import Theorems.Thm_AlgebraicCurve_dCoordGenerates_of_isCurveOver
public import Theorems.Thm_AlgebraicCurve_hasCanonicalDivisor_of_isCurveOver
public import Theorems.Thm_AlgebraicCurve_residueTheorem_functionField_of_smoothOfRelativeDimension_one
public import Theorems.Thm_AlgebraicCurve_RationalFunctionField_trace_localResidue_finitePlace_add_trace_localResidue_placeInfty_eq_zero
public import Theorems.Thm_AlgebraicCurve_RationalFunctionField_trace_localResidue_placeInfty_X_pow_eq_zero
public import Theorems.Thm_AlgebraicCurve_instHasCanonicalDivisorRatFuncPerfectField
public import Theorems.Thm_AlgebraicCurve_isCurveOver_ratFunc
public import Theorems.Thm_AlgebraicCurve_residueTheorem_of_residueTheorem_ratFunc_of_residueTraceCompletionCommute
public import Theorems.Thm_AlgebraicCurve_traceIntegralAlong_of_separableAlong
public import Theorems.Thm_AlgebraicCurve_fibreResidueIdentityAlong_of_separableAlong_of_dCoordGenerates
public import Definitions.Def_JacJ1Iface
public import Definitions.Def_AlgebraicGeometry_NeronModelEndomorphismExtension
public import Definitions.Def_ModularCurve_ArithmeticGalois
public import Definitions.Def_ModularCurve_HeckeModule
public import Definitions.Def_GaloisRep_Flat
public import Definitions.Def_AlgebraicGeometry_RelativePicardFunctor
public import Definitions.Def_AlgebraicGeometry_RepresentsRelSubPic
public import Definitions.Def_AlgebraicGeometry_RelPicardAlgEquivZeroCut
public import Definitions.Def_AlgebraicGeometry_RelPicardAlgEquivZeroGroupCut
public import Theorems.Thm_AlgebraicGeometry_Scheme_Modules_IsInvertible_exists_tensor_inverse
public import Definitions.Def_AlgebraicGeometry_IdealSheafModule
public import Definitions.Def_AlgebraicGeometry_RelEffCartierDivOfPoint
public import Definitions.Def_ModularCurve_GeometricBaseChange
public import Definitions.Def_FieldTheory_RatAlgClosureGalois
public import Definitions.Def_AlgebraicGeometry_SmoothProperCurveBase
public import Definitions.Def_AlgebraicGeometry_RelSubPicBaseChange
public import Definitions.Def_AlgebraicGeometry_RelativePic0DesignationBaseChange
public import Definitions.Def_AlgebraicGeometry_RelPicardPullback
public import Definitions.Def_AlgebraicGeometry_RigidifiedLineBundleOfInvertible
public import Theorems.Thm_AlgebraicGeometry_Scheme_Modules_IsInvertible_pullback_dual
public import Definitions.Def_AlgebraicGeometry_ModulesNormModule
public import Definitions.Def_CuspForm_IntegralStructure
public import Definitions.Def_CuspForm_HeckeLocal
public import Definitions.Def_ModularCurve_HeckeProj
public import Definitions.Def_ModularCurve_HeckeDifferential
public import Definitions.Def_AlgebraicGeometry_TwoAffineOpenCoverKaehler
public import Definitions.Def_AlgebraicGeometry_RigKerDualNumber
public import Definitions.Def_AlgebraicGeometry_PicDualNumberDeformationClassSpec
public import Definitions.Def_AlgebraicGeometry_ModulesTensorPow
public import Definitions.Def_AlgebraicGeometry_TwoChartCechSerrePairingInt
public import Definitions.Def_GoodReductionJacobian_RelativeGroupLawKernel
public import Definitions.Def_AlgebraicCurve_PlacesOf
public import Definitions.Def_AlgebraicCurve_KaehlerToFunctionField
public import Definitions.Def_AlgebraicCurve_SerrePairing
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_functionField_residuePackage_degeneracyRoof_of_finiteAlong
attribute [-instance] AlgebraicCurve.Place.instIsPrimeCenter AlgebraicCurve.Place.instIsFractionRingIntegralClosureAt AlgebraicCurve.Place.instIsTorsionFreeSubtypeMemValuationSubringToValuationSubringIntegralClosureAt AlgebraicCurve.Place.instIsDedekindDomainIntegralClosureAt AlgebraicCurve.Place.instFiniteSubtypeMemValuationSubringToValuationSubringIntegralClosureAt AlgebraicCurve.Place.instIsRankOneDiscreteWithZeroMultiplicativeIntAdicValuation AlgebraicCurve.Place.instIsTrivialOnWithZeroMultiplicativeIntAdicValuation AlgebraicCurve.RationalFunctionField.instNontrivialSubtypeUnitsWithZeroMultiplicativeIntMemSubgroupValueGroupRatFuncValuationInftyValuation_definitions
attribute [-simp] AlgebraicCurve.Place.placeOfPrime_toValuationSubring AlgebraicCurve.Place.mem_fiberOver AlgebraicCurve.Place.fiberEquiv_symm_apply AlgebraicCurve.Place.fiberEquiv_apply AlgebraicCurve.Place.centerHeightOneSpectrum_asIdeal AlgebraicCurve.IsFrobeniusEndo.frobNormRingHom_apply ModularCurve.frobeniusPushforwardGeomLevelPic0_mk ModularCurve.coe_frobeniusGeomLevelEquiv_apply ModularCurve.coe_frobeniusPushforwardGeomLevelDegZero ModularCurve.heckeFibreGeomLevelPic0OfIsCurveOver_mk ModularCurve.frobeniusGeomLevel_apply_coe ModularCurve.frobeniusPullbackGeomLevelPic0OfIsCurveOver_mk ModularCurve.coe_heckeFibreGeomLevelDegZero ModularCurve.coe_frobeniusPullbackGeomLevelDegZero ModularCurve.frobeniusPullbackGeomLevelPic0_mk ModularCurve.frobeniusPullbackGeomLevel_single ModularCurve.heckeFibreGeomLevelPic0_mk ModularCurve.frobeniusPushforwardGeomLevelPic0OfIsCurveOver_mk ModularCurve.frobeniusPushforwardGeomLevel_single ModularCurve.qExpandAlgC_apply AlgebraicCurve.Place.congrEquiv_symm_apply AlgebraicCurve.RationalFunctionField.heightOneSpectrumOfIrreducible_asIdeal AlgebraicCurve.Place.congrRingEquiv_toValuationSubring AlgebraicCurve.Place.congrEquiv_apply AlgebraicCurve.Place.coe_comapSymmRingEquiv_apply AlgebraicCurve.RationalFunctionField.deg_placeOfPoint AlgebraicCurve.coe_frobeniusPushforwardDegZero AlgebraicCurve.IsFrobeniusEndo.coe_frobeniusPullbackDegZero ModularCurve.jqNModC_one ModularCurve.reduceModBivar_C_X ModularCurve.laurentMap_coeff ModularCurve.reduceModBivar_X ModularCurve.laurentMap_single ModularCurve.evalAtJInt_X ModularCurve.evalAtJMod_X ModularCurve.jqNMod_one AlgebraicCurve.RationalFunctionField.placeInfty_toValuationSubring AlgebraicCurve.RationalFunctionField.placeEquivOption_placeInfty AlgebraicCurve.RationalFunctionField.placeEquivOption_symm_some AlgebraicCurve.RationalFunctionField.placeEquivOption_placeOfPoint
attribute [-simp] AlgebraicCurve.RationalFunctionField.placeEquivOption_symm_none AlgebraicCurve.Divisor.evalFun_zero AlgebraicCurve.Place.evalAt_one AlgebraicCurve.TranscendenceTower.mk.sizeOf_spec AlgebraicCurve.IntegralBasisInLSpace.mk.injEq AlgebraicCurve.TranscendenceTower.mk.injEq AlgebraicCurve.PoleDivisorPackage.mk.sizeOf_spec AlgebraicCurve.IntegralBasisInLSpace.mk.sizeOf_spec AlgebraicCurve.PoleDivisorPackage.mk.injEq
set_option autoImplicit false
universe u
p2m_open "CategoryTheory CategoryTheory.Limits CategoryTheory.MonoidalCategory AlgebraicGeometry AlgebraicGeometry.RelPicard NeronModelInfra GoodReductionJacobian ModularCurve AlgebraicCurve IsLocalRing CuspForm AlgebraicGeometry.Scheme.TwoAffineOpenCover KaehlerDifferential"

set_option synthInstance.maxHeartbeats 1600000
set_option maxHeartbeats 6400000

namespace RiiPkg

open AlgebraicCurve

theorem package {X : Scheme.{0}} (c : X ⟶ Spec (CommRingCat.of ℚ)) [IsIntegral X] [SmoothOfRelativeDimension 1 c] :
    letI := (AlgebraicCurve.baseToFunctionField c).toAlgebra
    ∃ (_ : AlgebraicCurve.IsCurveOver ℚ X.functionField)
      (_ : ∀ v : AlgebraicCurve.Place ℚ X.functionField, v.DCoordGenerates)
      (_ : Nontrivial Ω[X.functionField⁄ℚ])
      (_ : AlgebraicCurve.HasCanonicalDivisor (K := ℚ) (F := X.functionField)),
      AlgebraicCurve.ResidueTheorem ℚ X.functionField := by
  letI := (AlgebraicCurve.baseToFunctionField c).toAlgebra
  haveI hCO : AlgebraicCurve.IsCurveOver ℚ X.functionField :=
    AlgebraicCurve.isCurveOver_of_isIntegral_of_smoothOfRelativeDimension_one c (RingEquiv.refl _) (fun _ => rfl)
  haveI : Algebra.EssFiniteType ℚ X.functionField := AlgebraicCurve.essFiniteType_functionField c
  have hDC : ∀ v : AlgebraicCurve.Place ℚ X.functionField, v.DCoordGenerates :=
    AlgebraicCurve.dCoordGenerates_of_isCurveOver
  haveI : ∀ v : AlgebraicCurve.Place ℚ X.functionField, v.DCoordGenerates := hDC
  haveI hCD : AlgebraicCurve.HasCanonicalDivisor (K := ℚ) (F := X.functionField) :=
    AlgebraicCurve.hasCanonicalDivisor_of_isCurveOver
  exact ⟨hCO, hDC, inferInstance, hCD,
    AlgebraicCurve.residueTheorem_functionField_of_smoothOfRelativeDimension_one c⟩

theorem isIntegral_and_separableAlong {F F' : Type*} [Field F] [Field F'] [Algebra ℚ F] [Algebra ℚ F']
    (φ : F →ₐ[ℚ] F') (hfin : AlgebraicCurve.FiniteAlong ℚ φ) :
    φ.toRingHom.IsIntegral ∧ AlgebraicCurve.SeparableAlong ℚ φ := by
  letI := AlgebraicCurve.algebraAlong φ
  haveI : Module.Finite F F' := hfin
  haveI : CharZero F := charZero_of_injective_algebraMap (algebraMap ℚ F).injective
  haveI : PerfectField F := PerfectField.ofCharZero
  haveI : Algebra.IsIntegral F F' := Algebra.IsIntegral.of_finite F F'
  refine ⟨?_, ?_⟩
  · intro x
    exact Algebra.IsIntegral.isIntegral x
  · show Algebra.IsSeparable F F'
    infer_instance

end RiiPkg

theorem solution
    (p : ℕ) [NeZero p] (ℓ : ℕ) [Fact ℓ.Prime] (hℓp : ¬ ℓ ∣ p)
    {X : Scheme.{0}} (c : X ⟶ Spec (CommRingCat.of ↥(GaloisRep.ratLocalizedAt ℓ))) [IsProper c]
    [SmoothOfRelativeDimension 1 c] [GeometricallyIntegral c]

    (M₀ : CurveModel ℚ ↥(modularFunctionFieldFull p))
    (e₀ : M₀.C ⟶ pullback c (Spec.map (CommRingCat.ofHom (algebraMap ↥(GaloisRep.ratLocalizedAt ℓ) ℚ)))) [IsIso e₀]
    (he₀ : e₀ ≫ pullback.snd c _ = M₀.toBase)

    (q : Nat.Primes) [NeZero (q : ℕ)] [NeZero (p * (q : ℕ))]

    (M' : CurveModel ℚ ↥(modularFunctionFieldFull (p * (q : ℕ)))) :
    letI Rℓ := ↥(GaloisRep.ratLocalizedAt ℓ)
    letI Xq := Limits.pullback c (specMap ↥(GaloisRep.ratLocalizedAt ℓ) ℚ)
    letI cq : Xq ⟶ Spec (.of ℚ) := pullback.snd c (specMap ↥(GaloisRep.ratLocalizedAt ℓ) ℚ)
    letI := (AlgebraicCurve.baseToFunctionField cq).toAlgebra
    letI := (AlgebraicCurve.baseToFunctionField M'.toBase).toAlgebra
    ∀ [IsIntegral Xq] [SmoothOfRelativeDimension 1 cq]
      (φα' φβ' : Xq.functionField →ₐ[ℚ] M'.C.functionField)
      (hfinα : AlgebraicCurve.FiniteAlong ℚ φα') (hfinβ : AlgebraicCurve.FiniteAlong ℚ φβ'),
    ∃ (_ : AlgebraicCurve.IsCurveOver ℚ Xq.functionField)
      (_ : ∀ v : AlgebraicCurve.Place ℚ Xq.functionField, v.DCoordGenerates)
      (_ : Nontrivial Ω[Xq.functionField⁄ℚ])
      (_ : AlgebraicCurve.HasCanonicalDivisor (K := ℚ) (F := Xq.functionField))
      (_ : AlgebraicCurve.ResidueTheorem ℚ Xq.functionField)
      (_ : AlgebraicCurve.IsCurveOver ℚ M'.C.functionField)
      (_ : ∀ w : AlgebraicCurve.Place ℚ M'.C.functionField, w.DCoordGenerates)
      (_ : Nontrivial Ω[M'.C.functionField⁄ℚ])
      (_ : AlgebraicCurve.HasCanonicalDivisor (K := ℚ) (F := M'.C.functionField))
      (_ : AlgebraicCurve.HasPrincipalDivisors ℚ M'.C.functionField)
      (_ : AlgebraicCurve.ResidueTheorem ℚ M'.C.functionField)
      (hφα : φα'.toRingHom.IsIntegral) (hφβ : φβ'.toRingHom.IsIntegral)
      (_ : AlgebraicCurve.TraceIntegralAlong φα' hφα)
      (_ : AlgebraicCurve.SeparableAlong ℚ φα') (_ : AlgebraicCurve.SeparableAlong ℚ φβ')
      (_ : AlgebraicCurve.FibreResidueIdentityAlong φα' hφα),
      AlgebraicCurve.FibreResidueIdentityAlong φβ' hφβ := by
  intro _hInt _hSm φα' φβ' hfinα hfinβ
  letI := (AlgebraicCurve.baseToFunctionField (pullback.snd c (specMap ↥(GaloisRep.ratLocalizedAt ℓ) ℚ))).toAlgebra
  letI := (AlgebraicCurve.baseToFunctionField M'.toBase).toAlgebra
  obtain ⟨hCO, hDC, hNt, hCD, hRT⟩ := RiiPkg.package (pullback.snd c (specMap ↥(GaloisRep.ratLocalizedAt ℓ) ℚ))
  obtain ⟨hCO', hDC', hNt', hCD', hRT'⟩ := RiiPkg.package M'.toBase
  obtain ⟨hφα, hsepα⟩ := RiiPkg.isIntegral_and_separableAlong φα' hfinα
  obtain ⟨hφβ, hsepβ⟩ := RiiPkg.isIntegral_and_separableAlong φβ' hfinβ
  haveI := hCO; haveI := hCO'
  haveI : ∀ v, AlgebraicCurve.Place.DCoordGenerates v := hDC
  haveI : ∀ w, AlgebraicCurve.Place.DCoordGenerates w := hDC'
  exact ⟨hCO, hDC, hNt, hCD, hRT, hCO', hDC', hNt', hCD', hCO'.hasPrincipalDivisors, hRT', hφα, hφβ,
    AlgebraicCurve.traceIntegralAlong_of_separableAlong φα' hφα hfinα hsepα, hsepα, hsepβ,
    AlgebraicCurve.fibreResidueIdentityAlong_of_separableAlong_of_dCoordGenerates φα' hφα hfinα hsepα,
    AlgebraicCurve.fibreResidueIdentityAlong_of_separableAlong_of_dCoordGenerates φβ' hφβ hfinβ hsepβ⟩
