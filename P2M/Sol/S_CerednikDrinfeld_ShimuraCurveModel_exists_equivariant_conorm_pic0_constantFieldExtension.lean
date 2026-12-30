module
public import Definitions.Def_CerednikDrinfeld_ShimuraCurve
public import Definitions.Def_ValuationSubring_CompletionDecompositionAction
public import Definitions.Def_Valuation_CompletionAlgebra
public import Theorems.Thm_AlgebraicCurve_Pic0_exists_injective_conorm_map_torsion_eq_of_isAlgClosed
public import P2M.Sol.S_AlgebraicCurve_Pic0_exists_injective_conorm_of_constantFieldExtension_of_isAlgClosed
public import P2M.Sol.S_AlgebraicCurve_Pic0_natCard_torsion_eq_of_constantFieldExtension
public import P2M.Sol.S_Complex_circleIntegral_mul_deriv_div_sub_eq_sum_analyticOrderNatAt
public import P2M.Sol.S_Complex_hasDerivAt_circleIntegral_mul_deriv_div_sub
public import P2M.Sol.S_Submodule_finite_torsionBy_pow_of_finite_torsionBy
public import P2M.Sol.S_Submodule_natCard_torsionBy_quotient_eq_pow_finrank
public import P2M.Sol.S_ValuationSubring_isPrincipalIdealRing_of_finiteDimensional_adjoin
public import Theorems.Thm_AlgebraicCurve_Divisor_exists_torsion_descent_of_constantFieldExtension
public import Theorems.Thm_AlgebraicCurve_Divisor_isPrincipal_of_constantFieldExtension
public import Theorems.Thm_AlgebraicCurve_Pic0_exists_injective_conorm_of_constantFieldExtension_of_isAlgClosed
public import Theorems.Thm_AlgebraicCurve_Pic0_finite_torsion_of_forall_primePow
public import Theorems.Thm_AlgebraicCurve_Pic0_natCard_torsion_eq_of_constantFieldExtension
public import Theorems.Thm_AlgebraicCurve_Place_deg_eq_one_iff_surjective_algebraMap_residueField
public import Theorems.Thm_AlgebraicCurve_Place_exists_chartedSpace_meromorphicOrderAt_evalAt_eq_ord_complex
public import Theorems.Thm_AlgebraicCurve_Place_exists_finset_forall_exists_localParam_eq_complex
public import Theorems.Thm_AlgebraicCurve_Place_exists_forall_ord_eq
public import Theorems.Thm_AlgebraicCurve_Place_exists_localParam_meromorphicOrderAt_evalAt_eq_ord_complex
public import Theorems.Thm_AlgebraicCurve_Place_exists_of_valuationSubring
public import Theorems.Thm_AlgebraicCurve_Place_exists_ord_eq_one
public import Theorems.Thm_AlgebraicCurve_Place_localParam_eventually_eq_comp_evalAt_complex
public import Theorems.Thm_AlgebraicCurve_Place_min_ord_le_ord_add
public import Theorems.Thm_AlgebraicCurve_Place_mk_mem_maximalIdeal_iff
public import Theorems.Thm_AlgebraicCurve_Place_ord_smul_of_ne_zero
public import Theorems.Thm_AlgebraicCurve_RationalFunctionField_eq_placeOfPoint_or_eq_placeInfty
public import Theorems.Thm_AlgebraicCurve_RationalFunctionField_finiteDimensional_lSpace_zero_of_constantsAreBase
public import Theorems.Thm_AlgebraicCurve_RationalFunctionField_ord_placeOfPoint_algebraMap
public import Theorems.Thm_AlgebraicCurve_abelJacobiDiv_mem_pathPeriodLattice_of_isPrincipal
public import Theorems.Thm_AlgebraicCurve_ell_le_ell_sub_single_add_deg
public import Theorems.Thm_AlgebraicCurve_exists_abelJacobiDiv_sub_mem_pathPeriodLattice_and_image_mem_nhds
public import Theorems.Thm_AlgebraicCurve_exists_constantFieldDescent
public import Theorems.Thm_AlgebraicCurve_exists_constantFieldExtension
public import Theorems.Thm_AlgebraicCurve_exists_degree_eq_zero_and_abelJacobiDiv_sub_mem_pathPeriodLattice
public import Theorems.Thm_AlgebraicCurve_exists_isUnit_det_evalAt_differentialCoeff
public import Theorems.Thm_AlgebraicCurve_exists_ordDifferential_eq_neg_one_of_ne
public import Theorems.Thm_AlgebraicCurve_exists_ordDifferential_ge_neg_one_and_evalAt_eq_of_degree_eq_zero
public import Theorems.Thm_AlgebraicCurve_exists_path_forall_pathIntegral_eq_sum_mul
public import Theorems.Thm_AlgebraicCurve_lSpace_eq_bot_of_degree_neg
public import Theorems.Thm_AlgebraicCurve_lSpace_mapDomain_subset_span_image_lSpace_of_constantFieldExtension_of_isAlgClosed
public import Theorems.Thm_AlgebraicCurve_mem_span_range_algebraMap_of_constantFieldExtension_of_isAlgClosed
public import Theorems.Thm_AlgebraicCurve_Pic0_conorm_smul_eq_smul_conorm_of_semilinearAut_compatible
public import Theorems.Thm_ValuationSubring_isAlgClosed_completion_of_liesOverPrime
public import Theorems.Thm_AlgebraicCurve_Divisor_degZero_existsUnique_conorm_of_constantFieldExtension_of_isAlgClosed
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CerednikDrinfeld_ShimuraCurveModel_exists_equivariant_conorm_pic0_constantFieldExtension
attribute [-instance] AlgebraicCurve.Place.instIsRankOneDiscreteWithZeroMultiplicativeIntAdicValuation AlgebraicCurve.Place.instIsTrivialOnWithZeroMultiplicativeIntAdicValuation AlgebraicCurve.instFundamentalIdentityOfSumRamificationInertia AlgebraicCurve.Place.instIsScalarTowerResidueFieldRestrictPushforward AlgebraicCurve.Place.instAlgebraResidueFieldRestrictPushforward AlgebraicCurve.Place.instIsLocalHomRestrictInclusion AlgebraicCurve.RationalFunctionField.instNontrivialSubtypeUnitsWithZeroMultiplicativeIntMemSubgroupValueGroupRatFuncValuationInftyValuation_definitions AlgebraicCurve.Place.instIsPrimeCenter AlgebraicCurve.Place.instIsFractionRingIntegralClosureAt AlgebraicCurve.Place.instIsTorsionFreeSubtypeMemValuationSubringToValuationSubringIntegralClosureAt AlgebraicCurve.Place.instIsDedekindDomainIntegralClosureAt AlgebraicCurve.Place.instFiniteSubtypeMemValuationSubringToValuationSubringIntegralClosureAt AlgebraicCurve.instHasLocalResidue_of_hasCanonicalLocalResidueK AlgebraicCurve.instHasCanonicalLocalResidueK_of_hasCanonicalLocalResidueKStar AlgebraicCurve.Place.kw_ffgc_finiteDimensional_adicCompletion instAlgebraSubtypeMemValuationSubring_definitions AlgebraicCurve.Place.kw_ffgc_isScalarTower_integersIntegersCompletion ModularCurve.KwF4gRRTate.instAlgebraKAdicCompletionIntegers AlgebraicCurve.Place.kw_ffgc_continuousSMul_adicCompletionComap AlgebraicCurve.Place.kw_ffgc_isScalarTower_integersCompletionCompletion IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsDiscreteValuationRingSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.adicCompletion.instDimensionLEOneSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.instLiesOverSubtypeAdicCompletionMemValuationSubringAdicCompletionIntegersCompletionIdealAsIdeal IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsPrincipalIdealRingSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsDiscreteValuationRingSubtypeMemSubringIntegerWithZeroMultiplicativeInt_definitions IsDedekindDomain.HeightOneSpectrum.instIsRankOneDiscreteWithZeroMultiplicativeIntAdicCompletionV_definitions AlgebraicCurve.instHasCanonicalLocalResidueK AlgebraicCurve.Place.instAlgebra_restrictResidueField AlgebraicCurve.Place.instIsScalarTower_restrictResidueField AlgebraicCurve.instHasLocalResidue AlgebraicCurve.HasSeparableResidue.of_perfectField_of_isCurveOver AlgebraicCurve.HasSeparableResidue.of_perfectField AlgebraicCurve.Place.instIsLocalHom_restrictSubringHom AlgebraicCurve.instHasCanonicalLocalResidueKStar ModularCurve.KwNo6Pin.isLocalRing_completion AlgebraicCurve.CellDissection.fintypeV AlgebraicCurve.CellDissection.fintypeC AlgebraicCurve.CellDissection.fintypeE AlgebraicCurve.CellDissection.decEqV AlgebraicCurve.CellDissection.decEqC
attribute [-instance] AlgebraicCurve.CellDissection.decEqE
attribute [-simp] AlgebraicCurve.mulAdele_apply AlgebraicCurve.residuePairing_apply_coe AlgebraicCurve.mem_adeleBdd AlgebraicCurve.weilSmul_one AlgebraicCurve.diagonalHom_apply AlgebraicCurve.weilSmul_apply AlgebraicCurve.adeleSpaceMul_coe AlgebraicCurve.mulAdele_one AlgebraicCurve.Place.congrEquiv_symm_apply AlgebraicCurve.RationalFunctionField.heightOneSpectrumOfIrreducible_asIdeal AlgebraicCurve.Place.congrRingEquiv_toValuationSubring AlgebraicCurve.Place.congrEquiv_apply AlgebraicCurve.Place.coe_comapSymmRingEquiv_apply AlgebraicCurve.RationalFunctionField.deg_placeOfPoint AlgebraicCurve.IsFrobeniusEndo.frobNormRingHom_apply ModularCurve.frobeniusPushforwardGeomLevelPic0_mk ModularCurve.coe_frobeniusGeomLevelEquiv_apply ModularCurve.coe_frobeniusPushforwardGeomLevelDegZero ModularCurve.heckeFibreGeomLevelPic0OfIsCurveOver_mk ModularCurve.frobeniusGeomLevel_apply_coe ModularCurve.frobeniusPullbackGeomLevelPic0OfIsCurveOver_mk ModularCurve.coe_heckeFibreGeomLevelDegZero ModularCurve.coe_frobeniusPullbackGeomLevelDegZero ModularCurve.frobeniusPullbackGeomLevelPic0_mk ModularCurve.frobeniusPullbackGeomLevel_single ModularCurve.heckeFibreGeomLevelPic0_mk ModularCurve.frobeniusPushforwardGeomLevelPic0OfIsCurveOver_mk ModularCurve.frobeniusPushforwardGeomLevel_single ModularCurve.qExpandAlgC_apply AlgebraicCurve.Divisor.mapRestrict_single AlgebraicCurve.Divisor.pushforward_single AlgebraicCurve.Place.coe_restrictInclusion AlgebraicCurve.Place.mem_fiber AlgebraicCurve.Place.restrict_toValuationSubring AlgebraicCurve.Divisor.degree_pushforward AlgebraicCurve.Place.restrictResidueMap_residue AlgebraicCurve.Pic0.coe_pushforwardDegZeroHom AlgebraicCurve.Pic0.coe_pullbackDegZeroHom AlgebraicCurve.Divisor.degree_pushforwardAlong AlgebraicCurve.Pic0.coe_degZeroCorrespondence
attribute [-simp] AlgebraicCurve.Place.mem_fiberAlong AlgebraicCurve.coe_frobeniusPushforwardDegZero AlgebraicCurve.IsFrobeniusEndo.coe_frobeniusPullbackDegZero ModularCurve.jqNModC_one ModularCurve.reduceModBivar_C_X ModularCurve.laurentMap_coeff ModularCurve.reduceModBivar_X ModularCurve.laurentMap_single ModularCurve.evalAtJInt_X ModularCurve.evalAtJMod_X ModularCurve.jqNMod_one AlgebraicCurve.Divisor.evalFun_zero AlgebraicCurve.Place.evalAt_one AlgebraicCurve.RationalFunctionField.placeInfty_toValuationSubring AlgebraicCurve.RationalFunctionField.placeEquivOption_placeInfty AlgebraicCurve.RationalFunctionField.placeEquivOption_symm_some AlgebraicCurve.RationalFunctionField.placeEquivOption_placeOfPoint AlgebraicCurve.RationalFunctionField.placeEquivOption_symm_none AlgebraicCurve.Place.differentialCoeff_zero AlgebraicCurve.Place.differentialCoeff_dCoord AlgebraicCurve.TranscendenceTower.mk.sizeOf_spec AlgebraicCurve.IntegralBasisInLSpace.mk.injEq AlgebraicCurve.TranscendenceTower.mk.injEq AlgebraicCurve.PoleDivisorPackage.mk.sizeOf_spec AlgebraicCurve.IntegralBasisInLSpace.mk.sizeOf_spec AlgebraicCurve.PoleDivisorPackage.mk.injEq AlgebraicCurve.Place.placeOfPrime_toValuationSubring AlgebraicCurve.Place.mem_fiberOver AlgebraicCurve.Place.fiberEquiv_symm_apply AlgebraicCurve.Place.fiberEquiv_apply AlgebraicCurve.Place.centerHeightOneSpectrum_asIdeal AlgebraicCurve.Place.CanonicalLocalResidueDataK.mk.sizeOf_spec AlgebraicCurve.Place.CanonicalLocalResidueDataK.mk.injEq AlgebraicCurve.adeleSingle_coe AlgebraicCurve.kaehlerResidueTermKFam_apply AlgebraicCurve.Place.LocalResidueData.mk.injEq AlgebraicCurve.Place.LocalResidueData.mk.sizeOf_spec AlgebraicCurve.Place.kw_ffgc_adicCompletionComapIntegers_coe AlgebraicCurve.Place.CanonicalLocalResidueDataS.mk.sizeOf_spec AlgebraicCurve.Place.mem_simplePoleSubmodule
attribute [-simp] AlgebraicCurve.Place.coe_uniformizerSubring ModularCurve.Lg37.Lg37CompletionSection.mk.injEq AlgebraicCurve.Place.CoefficientFieldSection.mk.injEq AlgebraicCurve.Place.CanonicalLocalResidueDataS.mk.injEq ModularCurve.Lg37.Lg37CompletionSection.mk.sizeOf_spec AlgebraicCurve.Place.CoefficientFieldSection.mk.sizeOf_spec AlgebraicCurve.Place.poleSubmodule_one AlgebraicCurve.Place.mem_poleSubmodule AlgebraicCurve.abelJacobiDiv_single AlgebraicCurve.AnalyticCoord.mk.injEq AlgebraicCurve.Cell.mk.sizeOf_spec AlgebraicCurve.RadialRegion.mk.sizeOf_spec AlgebraicCurve.RadialRegion.mk.injEq AlgebraicCurve.CellDissection.mk.sizeOf_spec AlgebraicCurve.Cell.mk.injEq AlgebraicCurve.CellDissection.mk.injEq AlgebraicCurve.AnalyticCoord.mk.sizeOf_spec

set_option autoImplicit false

open scoped TensorProduct Quaternion
p2m_open "AlgebraicCurve CerednikDrinfeld P2MW.S_CerednikDrinfeld_ShimuraCurveModel_exists_equivariant_conorm_pic0_constantFieldExtension.CerednikDrinfeld"

namespace CerednikDrinfeld
p2m_export "CerednikDrinfeld" "ShimuraCurveModel ShimuraCurveModel.galJ_apply"
p2m_open "CerednikDrinfeld"
namespace S4

section Generic

variable (K F K' F' : Type*)
  [Field K] [Field F] [Field K'] [Field F'] [Algebra K F] [Algebra K' F']
  [Algebra K K'] [Algebra F F'] [Algebra K F'] [IsScalarTower K K' F'] [IsScalarTower K F F']

private theorem exists_degZero_conorm [IsAlgClosed K] [CharZero K] [IsAlgClosed K']
    (hfg : ∃ x : F, Transcendental K x ∧ FiniteDimensional (IntermediateField.adjoin K ({x} : Set F)) F)
    (hfg' : ∃ x : F', Transcendental K' x ∧
      FiniteDimensional (IntermediateField.adjoin K' ({x} : Set F')) F')
    [IsCurveOver K F] [IsCurveOver K' F']
    (hgen : IntermediateField.adjoin K' (Set.range (algebraMap F F')) = ⊤)
    (D : Divisor.degZero (K := K) (F := F)) :
    ∃ D' : Divisor.degZero (K := K') (F := F'),
      (∀ (v' : Place K' F') (v : Place K F),
        v'.toValuationSubring.comap (algebraMap F F') = v.toValuationSubring →
          (D' : Divisor K' F') v' = (D : Divisor K F) v) ∧
      (∀ v' : Place K' F',
        (∀ v : Place K F, v'.toValuationSubring.comap (algebraMap F F') ≠ v.toValuationSubring) →
          (D' : Divisor K' F') v' = 0) :=
  (AlgebraicCurve.Divisor.degZero.existsUnique_conorm_of_constantFieldExtension_of_isAlgClosed K F K' F' hfg hfg'
    hgen D).exists

variable {K F K' F'} in
omit [Algebra K K'] [Algebra F F'] [Algebra K F'] [IsScalarTower K K' F'] [IsScalarTower K F F'] in

private theorem mem_range_of_isOfFinAddOrder (ι : Pic0 K F →+ Pic0 K' F')
    (htor : ∀ n : ℕ, n ≠ 0 → (Pic0.torsion K F n).map ι = Pic0.torsion K' F' n)
    (t : Pic0 K' F') (ht : IsOfFinAddOrder t) : t ∈ ι.range := by
  obtain ⟨n, hn, hnt⟩ := isOfFinAddOrder_iff_nsmul_eq_zero.mp ht
  have hmem : t ∈ Pic0.torsion K' F' n := Pic0.mem_torsion.mpr (by rw [natCast_zsmul]; exact hnt)
  rw [← htor n hn.ne'] at hmem
  obtain ⟨s, -, rfl⟩ := AddSubgroup.mem_map.mp hmem
  exact ⟨s, rfl⟩

end Generic

section Model

variable {a b : ℚ} {R : Submodule ℤ ℍ[ℚ, a, b]} {ιR : ℍ[ℚ, a, b] →ₐ[ℚ] Matrix (Fin 2) (Fin 2) ℝ}
  {𝒮 : ℕ → Set (ℍ[ℚ, a, b] ⊗[ℚ] IsDedekindDomain.FiniteAdeleRing (NumberField.RingOfIntegers ℚ) ℚ)ˣ}
  (M : ShimuraCurveModel R ιR 𝒮)
  (hfg : ∃ x : M.Fbar, Transcendental (AlgebraicClosure ℚ) x ∧
    FiniteDimensional (IntermediateField.adjoin (AlgebraicClosure ℚ) ({x} : Set M.Fbar)) M.Fbar)
  (A : ValuationSubring (AlgebraicClosure ℚ))
  (FC : Type) [Field FC] [Algebra A.valuation.Completion FC] [Algebra M.Fbar FC]
  [Algebra (AlgebraicClosure ℚ) FC] [IsScalarTower (AlgebraicClosure ℚ) A.valuation.Completion FC]
  [IsScalarTower (AlgebraicClosure ℚ) M.Fbar FC]
  (hfg' : ∃ x : FC, Transcendental A.valuation.Completion x ∧
    FiniteDimensional (IntermediateField.adjoin A.valuation.Completion ({x} : Set FC)) FC)
  (hgen : IntermediateField.adjoin A.valuation.Completion (Set.range (algebraMap M.Fbar FC)) = ⊤)

include hfg hfg' hgen in

private theorem conorm_galJ [IsAlgClosed A.valuation.Completion] [IsCurveOver A.valuation.Completion FC]
    (galFC : ↥(A.decompositionSubgroup ℚ) →* SemilinearAut A.valuation.Completion FC)
    (hext : ∀ (σ : ↥(A.decompositionSubgroup ℚ)) (f : M.Fbar),
      galFC σ • algebraMap M.Fbar FC f =
        algebraMap M.Fbar FC (M.gal (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) • f))
    (ιT : M.J →+ Pic0 A.valuation.Completion FC)
    (hpin : ∀ (D : Divisor.degZero (K := AlgebraicClosure ℚ) (F := M.Fbar))
        (D' : Divisor.degZero (K := A.valuation.Completion) (F := FC)),
      (∀ (v' : Place A.valuation.Completion FC) (v : Place (AlgebraicClosure ℚ) M.Fbar),
        v'.toValuationSubring.comap (algebraMap M.Fbar FC) = v.toValuationSubring →
          (D' : Divisor A.valuation.Completion FC) v' = (D : Divisor (AlgebraicClosure ℚ) M.Fbar) v) →
      (∀ v' : Place A.valuation.Completion FC,
        (∀ v : Place (AlgebraicClosure ℚ) M.Fbar,
          v'.toValuationSubring.comap (algebraMap M.Fbar FC) ≠ v.toValuationSubring) →
          (D' : Divisor A.valuation.Completion FC) v' = 0) →
      ιT (Pic0.mk D) = Pic0.mk D') :
    ∀ (σ : ↥(A.decompositionSubgroup ℚ)) (c : M.J),
      ιT (M.galJ (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) c) = galFC σ • ιT c := by
  intro σ c
  rw [ShimuraCurveModel.galJ_apply]
  exact AlgebraicCurve.Pic0.conorm_smul_eq_smul_conorm_of_semilinearAut_compatible ιT hpin
    (fun D => exists_degZero_conorm (AlgebraicClosure ℚ) M.Fbar A.valuation.Completion FC hfg hfg' hgen D)
    (M.gal (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)) (galFC σ) (fun f => hext σ f) c

end Model

end S4
end CerednikDrinfeld

theorem solution
    {a b : ℚ} {R : Submodule ℤ ℍ[ℚ, a, b]} {ιR : ℍ[ℚ, a, b] →ₐ[ℚ] Matrix (Fin 2) (Fin 2) ℝ}
    {𝒮 : ℕ → Set (ℍ[ℚ, a, b] ⊗[ℚ] IsDedekindDomain.FiniteAdeleRing (NumberField.RingOfIntegers ℚ) ℚ)ˣ}
    (M : ShimuraCurveModel R ιR 𝒮)
    (hfg : ∃ x : M.Fbar, Transcendental (AlgebraicClosure ℚ) x ∧
      FiniteDimensional (IntermediateField.adjoin (AlgebraicClosure ℚ) ({x} : Set M.Fbar)) M.Fbar)
    {r : ℕ} [Fact r.Prime] (A : ValuationSubring (AlgebraicClosure ℚ)) (hA : A.LiesOverPrime r)
    (FC : Type) [Field FC] [Algebra A.valuation.Completion FC] [Algebra M.Fbar FC]
    [Algebra (AlgebraicClosure ℚ) FC] [IsScalarTower (AlgebraicClosure ℚ) A.valuation.Completion FC]
    [IsScalarTower (AlgebraicClosure ℚ) M.Fbar FC] [IsCurveOver A.valuation.Completion FC]
    (hfg' : ∃ x : FC, Transcendental A.valuation.Completion x ∧
      FiniteDimensional (IntermediateField.adjoin A.valuation.Completion ({x} : Set FC)) FC)
    (hgen : IntermediateField.adjoin A.valuation.Completion (Set.range (algebraMap M.Fbar FC)) = ⊤)
    (galFC : ↥(A.decompositionSubgroup ℚ) →* SemilinearAut A.valuation.Completion FC)
    (hgalFC_ext : ∀ (σ : ↥(A.decompositionSubgroup ℚ)) (f : M.Fbar),
      galFC σ • algebraMap M.Fbar FC f =
        algebraMap M.Fbar FC (M.gal (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) • f)) :
    ∃ ιT : M.J →+ Pic0 A.valuation.Completion FC,

      (∀ (D : Divisor.degZero (K := AlgebraicClosure ℚ) (F := M.Fbar))
          (D' : Divisor.degZero (K := A.valuation.Completion) (F := FC)),
        (∀ (v' : Place A.valuation.Completion FC) (v : Place (AlgebraicClosure ℚ) M.Fbar),
          v'.toValuationSubring.comap (algebraMap M.Fbar FC) = v.toValuationSubring →
            (D' : Divisor A.valuation.Completion FC) v' = (D : Divisor (AlgebraicClosure ℚ) M.Fbar) v) →
        (∀ v' : Place A.valuation.Completion FC,
          (∀ v : Place (AlgebraicClosure ℚ) M.Fbar,
            v'.toValuationSubring.comap (algebraMap M.Fbar FC) ≠ v.toValuationSubring) →
            (D' : Divisor A.valuation.Completion FC) v' = 0) →
        ιT (Pic0.mk D) = Pic0.mk D') ∧

      Function.Injective ιT ∧

      (∀ t : Pic0 A.valuation.Completion FC, IsOfFinAddOrder t → t ∈ ιT.range) ∧

      (∀ (σ : ↥(A.decompositionSubgroup ℚ)) (c : M.J),
        ιT (M.galJ (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) c) =
          ((DistribMulAction.toAddAut' (SemilinearAut A.valuation.Completion FC)
            (Pic0 A.valuation.Completion FC)).comp galFC) σ (ιT c)) := by
  haveI : IsAlgClosed A.valuation.Completion :=
    ValuationSubring.isAlgClosed_completion_of_liesOverPrime r Fact.out A hA
  obtain ⟨ιT, hinj, hpin, htor⟩ :=
    AlgebraicCurve.Pic0.exists_injective_conorm_map_torsion_eq_of_isAlgClosed
      (AlgebraicClosure ℚ) M.Fbar A.valuation.Completion FC hfg hfg' hgen
  refine ⟨ιT, hpin, hinj, fun t ht => CerednikDrinfeld.S4.mem_range_of_isOfFinAddOrder ιT htor t ht, fun σ c => ?_⟩
  rw [MonoidHom.comp_apply, DistribMulAction.toAddAut'_apply]
  exact CerednikDrinfeld.S4.conorm_galJ M hfg A FC hfg' hgen galFC hgalFC_ext ιT hpin σ c

