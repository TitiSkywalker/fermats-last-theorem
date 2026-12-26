module
public import Definitions.Def_ModularCurve_ArithmeticGalois
public import Definitions.Def_ModularCurve_AtkinLehner
public import Definitions.Def_AlgebraicCurve_Repartitions
public import Definitions.Def_AlgebraicCurve_AdelicIndex
public import Theorems.Thm_ModularCurve_ord_cuspInftyBar
public import Theorems.Thm_ModularCurve_arithmeticGalois_smul_cuspInftyBar
public import Theorems.Thm_ModularCurve_constantsAreBase_modularFunctionFieldBar
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_exists_adapted_family_modularFunctionFieldBar
attribute [-instance] ModularCurve.PhiGen.instNeZeroPhiGenCosetA AlgebraicCurve.Place.instIsPrimeCenter AlgebraicCurve.Place.instIsFractionRingIntegralClosureAt AlgebraicCurve.Place.instIsTorsionFreeSubtypeMemValuationSubringToValuationSubringIntegralClosureAt AlgebraicCurve.Place.instIsDedekindDomainIntegralClosureAt AlgebraicCurve.Place.instFiniteSubtypeMemValuationSubringToValuationSubringIntegralClosureAt AlgebraicCurve.instFundamentalIdentityOfSumRamificationInertia AlgebraicCurve.Place.instIsScalarTowerResidueFieldRestrictPushforward AlgebraicCurve.Place.instAlgebraResidueFieldRestrictPushforward AlgebraicCurve.Place.instIsLocalHomRestrictInclusion AlgebraicCurve.IsCurveOver.instNontrivialKaehler AlgebraicCurve.IsCurveOver.instFreeKaehler AlgebraicCurve.IsCurveOver.toHasPrincipalDivisors AlgebraicCurve.IsCurveOver.instFiniteResidue AlgebraicCurve.Place.instIsRankOneDiscreteWithZeroMultiplicativeIntAdicValuation AlgebraicCurve.Place.instIsTrivialOnWithZeroMultiplicativeIntAdicValuation instDecEqAlgebraicClosureRat WeierstrassCurve.Affine.Point.instDistribMulActionAlgEquiv WeierstrassCurve.Affine.Point.instModuleZModTorsionBy WeierstrassCurve.Affine.Point.instSMulTorsionBy WeierstrassCurve.Affine.Point.instDistribMulActionTorsionBy WeierstrassCurve.Affine.Point.instSMulAlgEquiv WeierstrassCurve.Affine.Point.instSMulCommClassAlgEquivZModTorsionBy
attribute [-simp] ModularCurve.jqNModC_one ModularCurve.evalAtJqN_X ModularCurve.qTwistFun_coeff ModularCurve.swapBivar_C_X ModularCurve.PhiGen.cosetA_succ ModularCurve.qTwist_coeff ModularCurve.PhiGen.cosetB_zero ModularCurve.PhiGen.cosetA_zero ModularCurve.qTwist_single ModularCurve.swapBivar_X ModularCurve.aeval_toRingHom_X ModularCurve.PhiGen.cosetB_succ AlgebraicCurve.Place.placeOfPrime_toValuationSubring AlgebraicCurve.Place.mem_fiberOver AlgebraicCurve.Place.fiberEquiv_symm_apply AlgebraicCurve.Place.fiberEquiv_apply AlgebraicCurve.Place.centerHeightOneSpectrum_asIdeal AlgebraicCurve.Divisor.mapRestrict_single AlgebraicCurve.Divisor.pushforward_single AlgebraicCurve.Place.coe_restrictInclusion AlgebraicCurve.Place.mem_fiber AlgebraicCurve.Place.restrict_toValuationSubring AlgebraicCurve.Divisor.degree_pushforward AlgebraicCurve.Place.restrictResidueMap_residue AlgebraicCurve.Pic0.coe_pushforwardDegZeroHom AlgebraicCurve.Pic0.coe_pullbackDegZeroHom AlgebraicCurve.IsFrobeniusEndo.frobNormRingHom_apply ModularCurve.frobeniusPushforwardGeomLevelPic0_mk ModularCurve.coe_frobeniusGeomLevelEquiv_apply ModularCurve.coe_frobeniusPushforwardGeomLevelDegZero ModularCurve.heckeFibreGeomLevelPic0OfIsCurveOver_mk ModularCurve.frobeniusGeomLevel_apply_coe ModularCurve.frobeniusPullbackGeomLevelPic0OfIsCurveOver_mk ModularCurve.coe_heckeFibreGeomLevelDegZero ModularCurve.coe_frobeniusPullbackGeomLevelDegZero ModularCurve.frobeniusPullbackGeomLevelPic0_mk ModularCurve.frobeniusPullbackGeomLevel_single ModularCurve.heckeFibreGeomLevelPic0_mk ModularCurve.frobeniusPushforwardGeomLevelPic0OfIsCurveOver_mk ModularCurve.frobeniusPushforwardGeomLevel_single
attribute [-simp] ModularCurve.qExpandAlgC_apply AlgebraicCurve.Place.congrEquiv_symm_apply AlgebraicCurve.RationalFunctionField.heightOneSpectrumOfIrreducible_asIdeal AlgebraicCurve.Place.congrRingEquiv_toValuationSubring AlgebraicCurve.Place.congrEquiv_apply AlgebraicCurve.Place.coe_comapSymmRingEquiv_apply AlgebraicCurve.RationalFunctionField.deg_placeOfPoint AlgebraicCurve.Divisor.degree_pushforwardAlong AlgebraicCurve.Pic0.coe_degZeroCorrespondence AlgebraicCurve.Place.mem_fiberAlong AlgebraicCurve.coe_frobeniusPushforwardDegZero AlgebraicCurve.IsFrobeniusEndo.coe_frobeniusPullbackDegZero ModularCurve.reduceModBivar_C_X ModularCurve.laurentMap_coeff ModularCurve.reduceModBivar_X ModularCurve.laurentMap_single ModularCurve.evalAtJInt_X ModularCurve.evalAtJMod_X ModularCurve.jqNMod_one ModularCurve.aeval_heckeGen ModularCurve.coe_mTorsionGaloisRep_apply ModularCurve.eisensteinSystem_of_dvd ModularCurve.eisensteinSystem_of_not_dvd FreyPackage.mk.sizeOf_spec FreyPackage.mk.injEq WeierstrassCurve.Affine.Point.galoisRepModuleEnd_apply ModularForm.val_heckeDiagMatrix ModularForm.heckeU_zero ModularForm.heckeU_zero_left ModularForm.heckeT_zero ModularForm.val_heckeMatrix ModularForm.heckeMatrix_zero ModularForm.heckeT_zero_left ModularForm.heckeDiagMatrix_zero ModularForm.val_upperTriangularGL ModularCurve.coe_towerInclBar ModularCurve.coe_towerSubstBar ModularCurve.coe_heckeBetaBarRingHom ModularCurve.coe_heckeBetaBar ModularCurve.coe_heckeAlphaBar
attribute [-simp] AlgebraicCurve.Divisor.evalFun_zero AlgebraicCurve.Place.evalAt_one

set_option autoImplicit false
p2m_open "ModularCurve P2MW.S_ModularCurve_exists_adapted_family_modularFunctionFieldBar.ModularCurve AlgebraicCurve P2MW.S_ModularCurve_exists_adapted_family_modularFunctionFieldBar.AlgebraicCurve"

noncomputable section

namespace AlgebraicCurve
p2m_export "AlgebraicCurve" "SemilinearAut SemilinearAut.smul_single Place Place.ord_one Divisor riemannRochSpace mem_riemannRochSpace_iff LSpace ConstantsAreBase"
namespace SemilinearAut
p2m_export "AlgebraicCurve.SemilinearAut" "smul_def ord_smul smul_single divisor_smul_apply"
p2m_open "AlgebraicCurve.SemilinearAut AlgebraicCurve"

end AlgebraicCurve.SemilinearAut

namespace ModularCurve
p2m_export "ModularCurve" "arithmeticGalois coe_arithmeticGalois_smul modularFunctionFieldBar modularFunctionFieldFull coeffMap_coeff algebraMap_laurentSeries_eq_single cuspInftyBar ord_cuspInftyBar arithmeticGalois_smul_cuspInftyBar constantsAreBase_modularFunctionFieldBar"
namespace AdaptedFamilyAux
p2m_open "ModularCurve"

variable (N : ℕ) [NeZero N]

abbrev W (k : ℕ) : Submodule (AlgebraicClosure ℚ) (modularFunctionFieldBar N) :=
  riemannRochSpace ((k : ℤ) • Finsupp.single (cuspInftyBar N) (1 : ℤ))

def qcoeff (n : ℤ) : modularFunctionFieldBar N →ₗ[AlgebraicClosure ℚ] AlgebraicClosure ℚ where
  toFun f := (f : LaurentSeries (AlgebraicClosure ℚ)).coeff n
  map_add' f g := by
    show ((f + g : modularFunctionFieldBar N) : LaurentSeries (AlgebraicClosure ℚ)).coeff n = _
    rw [IntermediateField.coe_add]; rfl
  map_smul' a f := by
    show ((a • f : modularFunctionFieldBar N) : LaurentSeries (AlgebraicClosure ℚ)).coeff n = _
    rw [IntermediateField.coe_smul, RingHom.id_apply, Algebra.smul_def, algebraMap_laurentSeries_eq_single,
      HahnSeries.coeff_single_zero_mul, smul_eq_mul]

structure Stage (k : ℕ) (T : Finset ℕ) (g : ℕ → modularFunctionFieldBar N) : Prop where
  zero_mem : 0 ∈ T
  g_zero : g 0 = 1
  le_of_mem : ∀ o ∈ T, o ≤ k
  mem_W : ∀ o ∈ T, g o ∈ W N o
  delta : ∀ o ∈ T, ∀ o' ∈ T, qcoeff N (-(o' : ℤ)) (g o) = if o = o' then 1 else 0
  span_eq : ∀ j ≤ k,
    Submodule.span (AlgebraicClosure ℚ) (g '' (↑(T.filter (· ≤ j)) : Set ℕ)) = W N j

end ModularCurve.AdaptedFamilyAux

