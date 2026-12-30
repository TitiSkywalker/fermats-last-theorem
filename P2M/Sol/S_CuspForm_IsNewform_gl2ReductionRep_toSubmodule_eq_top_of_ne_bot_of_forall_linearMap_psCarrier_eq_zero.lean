module
public import Mathlib
public import Definitions.Def_CuspForm_AdelicLift
public import Definitions.Def_CuspForm_Newforms
public import Definitions.Def_LocalNewvector_AdelicSpanCarrier
public import Definitions.Def_LocalNewvector_PrincipalSeriesCarrier
public import Definitions.Def_LocalNewvector_ReductionFunctor
public import Definitions.Def_CuspidalType_IsCuspidalOfType
public import Theorems.Thm_CuspForm_IsNewform_gl2ReductionRep_unipotent_fixed_eq_zero_of_forall_linearMap_psCarrier_eq_zero
public import Theorems.Thm_LocalGL2_iwasawa_decomposition_diag
public import Theorems.Thm_LocalNewvector_gl2CongruenceSubgroup_le_padicK1
public import Theorems.Thm_CuspidalType_exists_isCuspidalOfType_of_irreducible_of_cuspidal_of_central
public import Theorems.Thm_CuspForm_IsAdelicLiftOf_gl2ReductionRep_scalarElem_eq_id_of_linearMap_range_eq_span
public import Theorems.Thm_LocalNewvector_isCuspidalOfType_gl2ReductionRep_of_isIrreducibleGLRep_of_injective_of_isCuspidalOfType
public import Theorems.Thm_CuspidalType_IsCuspidalOfType_toSubmodule_eq_top_of_ne_bot
public import Theorems.Thm_CuspForm_IsNewform_isIrreducibleGLRep_of_linearMap_range_eq_span_padic_smul_self
public import Definitions.Def_CuspForm_IntegralStructure
public import Definitions.Def_FreyPackage_ModMCarrier_LatticeRed
public import Definitions.Def_FreyPackage_ModMCarrier_OldSublattice
public import Definitions.Def_LanglandsTunnell_ConverseData
public import Definitions.Def_LocalLanglands_IntegralSubgroupCompact
public import P2M.Sol.S_AutomorphicForm_CuspidalConstituent_exists_isFactorizableTestFn_isArchBiFinite_conj
public import P2M.Sol.S_ContinuousLinearMap_comp_eq_of_forall_apply_eq_integral_smul_apply_of_convolution
public import P2M.Sol.S_ContinuousLinearMap_eq_zero_of_forall_exists_mem_sub_real_smul_eq
public import P2M.Sol.S_ContinuousLinearMap_le_ker_or_finiteDimensional_of_forall_inf_highPart_orthogonal
public import P2M.Sol.S_ContinuousLinearMap_map_eigenspace_orthogonal_le_of_commute
public import P2M.Sol.S_ContinuousLinearMap_orthogonal_iSup_eigenspace_ne_zero_eq_ker
public import P2M.Sol.S_LinearMap_exists_forall_eq_zero_of_tendsto_apply_of_finiteDimensional
public import P2M.Sol.S_MeasureTheory_exists_continuous_convolution_self_eq_forall_integral_smul_isotypic
public import P2M.Sol.S_MeasureTheory_exists_finset_forall_exists_eLpNorm_sub_lt_of_equicontinuous_of_forall_ae_norm_le
public import P2M.Sol.S_MeasureTheory_lintegral_enorm_sub_integral_mul_sq_le_lintegral_mul_lintegral_enorm_sub_sq
public import P2M.Sol.S_Representation_pairing_eq_zero_of_invariant_of_isSimpleOrder_of_exists_ne_zero
public import P2M.Sol.S_Submodule_finiteDimensional_of_isCompactOperator_of_forall_apply_eq
public import Theorems.Thm_AutomorphicForm_CuspidalConstituent_continuous_and_isSmoothCuspAutomorphicFnAt_rightTranslate_of_mem_cuspKFiniteSubmodule
public import Theorems.Thm_AutomorphicForm_CuspidalConstituent_continuous_and_mem_archCutSubmodule_ofChar_of_eq_integral_rightTranslate_adelicArchGLIncl
public import Theorems.Thm_AutomorphicForm_CuspidalConstituent_cuspKFiniteSubmodule_le_cuspKFiniteSubmodule_of_le_of_exists_ne_zero
public import Theorems.Thm_AutomorphicForm_CuspidalConstituent_eq_of_isCuspConstituent_of_exists_mem_ne_zero
public import Theorems.Thm_AutomorphicForm_CuspidalConstituent_exists_inf_archCutSubmodule_le_iSup_isIrreducible_of_isCuspSubrep
public import Theorems.Thm_AutomorphicForm_CuspidalConstituent_exists_inf_invariants_le_iSup_isIrreducible_of_isCuspSubrep
public import Theorems.Thm_AutomorphicForm_CuspidalConstituent_exists_isFactorizableTestFn_isArchBiFinite_conj
public import Theorems.Thm_AutomorphicForm_CuspidalConstituent_exists_rightConv_injOn_of_finiteDimensional_of_forall_apply_mul_eq
public import Theorems.Thm_AutomorphicForm_CuspidalConstituent_iSup_inf_levelInvariantSubmodule_inf_archCutSubmodule_le
public import Theorems.Thm_AutomorphicForm_CuspidalConstituent_inf_iSup_archTypeSubmoduleAt_le_iSup_inf_of_continuous
public import Theorems.Thm_AutomorphicForm_CuspidalConstituent_isCuspConstituent_productionPinsOf_mono
public import Theorems.Thm_AutomorphicForm_CuspidalConstituent_isCuspSubrep_span_cyclic_and_mem_and_le
public import Theorems.Thm_AutomorphicForm_CuspidalConstituent_le_cuspKFiniteSubmodule_of_isCuspConstituent_of_exists_mem_levelInvariantSubmodule
public import Theorems.Thm_AutomorphicForm_CuspidalConstituent_rightConv_mem_isotypicCuspSubmodule_inf_archCutSubmodule
public import Theorems.Thm_AutomorphicForm_CuspidalSpectrum_apply_mem_cuspSubcarrier_of_isLift_rightConv
public import Theorems.Thm_AutomorphicForm_CuspidalSpectrum_eq_zero_of_toCarrier_eq_zero
public import Theorems.Thm_AutomorphicForm_CuspidalSpectrum_exists_commute_lift_rightConv_of_isArchBiFinite_of_isCompact
public import Theorems.Thm_AutomorphicForm_CuspidalSpectrum_exists_commute_lift_rightTranslate_rowIsometry_of_isCompact
public import Theorems.Thm_AutomorphicForm_CuspidalSpectrum_exists_hasModulus_of_isCuspConstituent
public import Theorems.Thm_AutomorphicForm_CuspidalSpectrum_exists_idempotent_levelAverage_of_isCompact
public import Theorems.Thm_AutomorphicForm_CuspidalSpectrum_exists_isArchBiFinite_flat
public import Theorems.Thm_AutomorphicForm_CuspidalSpectrum_exists_isCuspLift_rightConv_isCompactOperator
public import Theorems.Thm_AutomorphicForm_CuspidalSpectrum_exists_isLevelSphericalOfType_flat_norm_toCuspSubcarrier_sub_lt_of_forall_apply_mul_eq
public import Theorems.Thm_AutomorphicForm_CuspidalSpectrum_exists_isSlabFundamentalDomain
public import Theorems.Thm_AutomorphicForm_CuspidalSpectrum_exists_le_iSup_rightConv_eq_smul_of_finiteDimensional
public import Theorems.Thm_AutomorphicForm_CuspidalSpectrum_exists_ne_zero_mem_cuspKFiniteSubmodule_toCuspSubcarrier_mem_of_isClosedCuspSubrep_of_ne_bot
public import Theorems.Thm_AutomorphicForm_CuspidalSpectrum_exists_norm_toCarrier_sub_lt
public import Theorems.Thm_AutomorphicForm_CuspidalSpectrum_exists_orthogonal_isIrreducibleCuspSubrep_sum_eq_of_apply_eq_smul
public import Theorems.Thm_AutomorphicForm_CuspidalSpectrum_exists_rightConv_ne_zero_of_ne_bot
public import Theorems.Thm_AutomorphicForm_CuspidalSpectrum_integral_smul_apply_toCuspSubcarrier_eq_toCuspSubcarrier_integral_mul_apply_mul_of_isCompact
public import Theorems.Thm_AutomorphicForm_CuspidalSpectrum_isArchTestFactor_conj_inv_mul_ideleNorm_det_rpow
public import Theorems.Thm_AutomorphicForm_CuspidalSpectrum_isClosedCuspSubrep_topologicalClosure_map_toCuspSubcarrier_of_isCuspSubrep
public import Theorems.Thm_AutomorphicForm_CuspidalSpectrum_isCompactOperator_lift_rightConv_comp_cuspSubcarrier
public import Theorems.Thm_AutomorphicForm_CuspidalSpectrum_isCuspSubrep_cuspKFiniteSubmodule_fdPins_inf_map_subtype_comap_toCuspSubcarrier_of_isClosedCuspSubrep
public import Theorems.Thm_AutomorphicForm_CuspidalSpectrum_isFactorizableTestFn_flat
public import Theorems.Thm_AutomorphicForm_CuspidalSpectrum_isIsotypicCuspFormAt_of_mem_of_sub_mem_orthogonal
public import Theorems.Thm_AutomorphicForm_CuspidalSpectrum_map_cuspSubcarrier_le_cuspLevelSubcarrier_of_isLift_rightConv
public import Theorems.Thm_AutomorphicForm_CuspidalSpectrum_mem_cuspKFiniteSubmodule_of_mem_cuspMemberSubmodule_of_rightConv_eq_smul
public import Theorems.Thm_AutomorphicForm_IsIsotypicCuspFormAt_exists_smoothCuspRealizationAt_toFun_eq_of_ne_bot
public import Theorems.Thm_AutomorphicForm_IsIsotypicCuspFormAt_of_le_of_subset
public import Theorems.Thm_AutomorphicForm_IsKfSmooth_exists_isCompact_isOpen_eq_inf_forall_apply_mul_eq
public import Theorems.Thm_AutomorphicForm_SiegelCovering_centreCutSiegelSet_coversModCentre_rat
public import Theorems.Thm_AutomorphicForm_coversModCentre_of_le_of_lt_of_coversModCentre
public import Theorems.Thm_AutomorphicForm_eq_of_isCuspConstituent_of_cuspConstituentMeets_of_coversModCentre
public import Theorems.Thm_AutomorphicForm_eq_zero_of_isAutomorphicFnAt_of_continuous_of_nonpos_of_lt_of_coversModCentre
public import Theorems.Thm_AutomorphicForm_exists_continuous_forall_typeSubmodule_le_iSup_and_range_eq_span_translates
public import Theorems.Thm_AutomorphicForm_exists_coversModCentre_centreCutSiegelSetAmple
public import Theorems.Thm_AutomorphicForm_exists_iUnion_centreCutSiegelSet_mem_nhds
public import Theorems.Thm_AutomorphicForm_exists_integral_rightConv_eq_rightConv
public import Theorems.Thm_AutomorphicForm_exists_integral_rightTranslate_eq_inv_card_mul_sum
public import Theorems.Thm_AutomorphicForm_exists_isArchTestFactor_isArchFactorBiFinite_tendsto_integral_of_mem_archCutSubmodule
public import Theorems.Thm_AutomorphicForm_exists_isFactorizableTestFn_isArchBiFinite_rightConv_eq_smul_of_rightConv_eq_smul
public import Theorems.Thm_AutomorphicForm_exists_nhds_one_forall_norm_rightConv_mul_sub_rightConv_le_mul_eLpNorm_of_isLsXiFunction_of_isFundamentalDomain
public import Theorems.Thm_AutomorphicForm_exists_setLIntegral_sub_sum_translate_sq_lt_of_agreesAwayFromFinite_of_coversModCentre_ample
public import Theorems.Thm_AutomorphicForm_ext_of_invariant_of_forall_glFin_eq_one_rat
public import Theorems.Thm_AutomorphicForm_finiteDimensional_span_rightTranslate_of_mem_archCutSubmodule
public import Theorems.Thm_AutomorphicForm_finiteDimensional_span_rightTranslate_of_mem_archDualCutSubmodule
public import Theorems.Thm_AutomorphicForm_isCuspidalFn_isKfSmooth_levelInvariant_isHeckeCosetEigenfunctionAt_rightConv_of_isFactorizableTestFn_of_support_subset
public import Theorems.Thm_AutomorphicForm_isFactorizableTestFn_comp_inv_mul
public import Theorems.Thm_AutomorphicForm_isFactorizableTestFn_sum_mul_comp_mul_mul
public import Theorems.Thm_AutomorphicForm_isIsotypicCuspFormAt_of_mem_isotypicCuspSubmodule
public import Theorems.Thm_AutomorphicForm_isIsotypicCuspFormAt_rightConv_of_isFactorizableTestFn_of_support_subset_of_coversModCentre
public import Theorems.Thm_AutomorphicForm_isotypicCuspSubmodule_eq_bot_of_nonpos
public import Theorems.Thm_AutomorphicForm_isotypicCuspSubmodule_le_isotypicCuspSubmodule_of_le_of_ne_bot
public import Theorems.Thm_AutomorphicForm_le_iSup_typeSubmodule_dual_of_invariant_pairing
public import Theorems.Thm_AutomorphicForm_le_iSup_typeSubmodule_of_surjective_of_le_iSup_typeSubmodule
public import Theorems.Thm_AutomorphicForm_memLp_iUnion_centreCutSiegelSet_of_detWindow_le
public import Theorems.Thm_AutomorphicForm_mem_cuspKFiniteSubmodule_of_mem_isotypicCuspSubmodule_inf_archCutSubmodule_of_rightConv_eq_smul
public import Theorems.Thm_AutomorphicForm_rightConv_mem_archCutSubmodule_of_isArchBiFinite
public import Theorems.Thm_AutomorphicForm_rightConv_rightConv_eq_rightConv_rightConv_comp_inv
public import Theorems.Thm_AutomorphicForm_typeSubmodule_inf_typeSubmodule_eq_bot
public import Theorems.Thm_CuspForm_HasNebentypus_qCoeff_hecke_eq_of_isAdelicLiftOfGamma1_of_sum_apply_padicToAdelic_eq
public import Theorems.Thm_CuspForm_IsAdelicLiftOf_isBoundedGenuineFn_productionPinsGeneral_stdAddChar
public import Theorems.Thm_CuspForm_IsAdelicLiftOf_ne_zero
public import Theorems.Thm_CuspForm_IsNewform_eq_of_forall_qCoeff_eq
public import Theorems.Thm_CuspForm_IsNewform_exists_smul_add_smul_eq_zero_of_mem_span_of_mem_fixedSubmodule_padicK1_of_centralGL_smul_eq
public import Theorems.Thm_CuspForm_IsNewform_hasNewvectorConductor_adelicSpan_factorization_of_isAdelicLiftOf
public import Theorems.Thm_CuspForm_IsNewform_rescaleLin_sub_rescaleLin_notMem_span_sup_span
public import Theorems.Thm_CuspForm_IsNewform_sum_range_slash_heckeDiagMatrix_conj_eq_qCoeff_smul
public import Theorems.Thm_CuspForm_IsNormalizedEigenform_eq_of_forall_prime_qCoeff_eq
public import Theorems.Thm_CuspForm_IsNormalizedEigenform_qCoeff_eq_of_coprime_of_forall_prime_not_dvd_of_dvd
public import Theorems.Thm_CuspForm_IsNormalizedEigenform_sum_apply_padicToAdelic_eq_mul_of_mem_span_fnTwist
public import Theorems.Thm_CuspForm_heckeTLin_apply_eq_smul_iff
public import Theorems.Thm_CuspForm_norm_lt_of_heckeTLin_eq_smul
public import Theorems.Thm_CuspForm_qCoeff_eq_zero_of_isNewform_of_sq_dvd
public import Theorems.Thm_CuspForm_sq_eq_one_of_atkinLehnerLin_eq_smul
public import Theorems.Thm_CuspForm_sum_range_slash_heckeDiagMatrix_heckeDiagMatrix_conj_eq
public import Theorems.Thm_LanglandsTunnell_exists_rightConv_ne_zero_mem_isotypicCuspSubmodule_mem_archCutSubmodule
public import Theorems.Thm_LocalNewvector_AdelicSpan_exists_hasNewvectorConductor_le_factorization
public import Theorems.Thm_LocalNewvector_exists_iSup_range_eq_top_of_injective_linearMap_finsupp_of_isIrreducibleGLRep
public import Theorems.Thm_NumberField_TateGlobal_ideleNorm_eq_one_of_fst_eq_one_of_finitePartUnits_mem_unitIdeles
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CuspForm_IsNewform_gl2ReductionRep_toSubmodule_eq_top_of_ne_bot_of_forall_linearMap_psCarrier_eq_zero
attribute [-instance] FLT.SpectralSide.instCompactSpaceMatrix instCountableOfNumberField_definitions IsDedekindDomain.HeightOneSpectrum.Extension.instAlgebraSubtypeAdicCompletionMemValuationSubringAdicCompletionIntegersValEqUnder IsDedekindDomain.HeightOneSpectrum.Extension.instAlgebraSubtypeAdicCompletionMemValuationSubringAdicCompletionIntegersValEqUnder_1 IsDedekindDomain.HeightOneSpectrum.instMulActionHomClassAlgHomTensorProductAdicCompletionForallValEqUnder_definitions IsDedekindDomain.HeightOneSpectrum.Extension.instAlgebraAdicCompletionValEqUnder IsDedekindDomain.HeightOneSpectrum.adicCompletion.instFiniteForallValEqUnderOfFiniteDimensional_definitions IsDedekindDomain.HeightOneSpectrum.instIsBiscalarSubtypeAdicCompletionMemValuationSubringAdicCompletionIntegersTensorProductCoeAlgHomTensorAdicCompletionIntegersTo IsDedekindDomain.HeightOneSpectrum.Extension.instContinuousSMulAdicCompletionValEqUnder IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsModuleTopology IsDedekindDomain.HeightOneSpectrum.Extension.instFiniteSubtypeAdicCompletionMemValuationSubringAdicCompletionIntegersValEqUnderOfFiniteDimensional IsDedekindDomain.HeightOneSpectrum.adicCompletion.instFiniteValEqUnderOfFiniteDimensional_definitions instIsBiscalarTensorProductCoeAlgHomBaseChange_of_algebraMap IsDedekindDomain.HeightOneSpectrum.instIsScalarTowerSubtypeAdicCompletionMemValuationSubringAdicCompletionIntegersValEqUnder_definitions IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsModuleTopologyPi IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsDiscreteValuationRingSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.adicCompletion.instDimensionLEOneSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.instLiesOverSubtypeAdicCompletionMemValuationSubringAdicCompletionIntegersCompletionIdealAsIdeal IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsPrincipalIdealRingSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsDiscreteValuationRingSubtypeMemSubringIntegerWithZeroMultiplicativeInt_definitions IsDedekindDomain.HeightOneSpectrum.instIsRankOneDiscreteWithZeroMultiplicativeIntAdicCompletionV_definitions Submodule.instIsTopologicalModuleSubtypeMem Pi.instTopologicalModule IsTopologicalModule.toContinuousSMul IsTopologicalModule.toContinuousAdd instFunLike SemialgHomClass.toSemilinearMapClass instCoeTCSemialgHom SemialgHomClass.toRingHomClass SemialgHomClass.instSemialgHom FLT.InfiniteAdeleBaseChange.uniqueSelfExtension NumberField.InfinitePlace.RamifiedExtension.instCoeExtension NumberField.InfinitePlace.UnramifiedExtension.instCoeExtension instFiniteResidueFieldAdicCompletionRingOfIntegersWithZeroMultiplicativeInt_definitions NumberField.instCompactSpaceAdicCompletionIntegers Rat.adicCompletion.locallyCompactSpace NumberField.instFiniteResidueFieldAdicCompletionIntegers instWeaklyLocallyCompactSpaceAdicCompletionRingOfIntegers_definitions instLocallyCompactSpaceAdicCompletionRingOfIntegers_definitions RestrictedProduct.SecondCountableTopology_of_principal
attribute [-instance] instCountableElemSetSetsCofinite_definitions AutomorphicForm.compactSpace_maximalCompactAway AutomorphicForm.compactSpace_adelicMaximalCompact AutomorphicForm.isProbabilityMeasure_maximalCompactHaar AutomorphicForm.isHaarMeasure_maximalCompactHaar AutomorphicForm.compactSpace_maximalCompactAt AutomorphicForm.isProbabilityMeasure_maximalCompactAwayHaar AutomorphicForm.isHaarMeasure_maximalCompactAwayHaar AutomorphicForm.isProbabilityMeasure_maximalCompactAtHaar AutomorphicForm.isHaarMeasure_maximalCompactAtHaar FLT.HyperbolicMeasure.instSMulInvariantMeasureSpecialLinearGroupFinOfNatNatIntUpperHalfPlaneVolume_definitions FLT.HyperbolicMeasure.instIsOpenPosMeasureUpperHalfPlaneVolume_definitions FLT.Gamma0FundamentalSet.instContinuousConstSMulSpecialLinearGroupFinOfNatNatIntUpperHalfPlane_definitions FLT.L2ProductionInstance.isFiniteMeasure_gamma0 FLT.L2ProductionInstance.countable_SL2Z FLT.L2ProductionInstance.countable_quotient FLT.L2ProductionInstance.nontrivial_gamma0L2
attribute [-simp] LocalGL2.coe_localRepSome LocalGL2.coe_diagPi LocalGL2.coe_localRepInf LocalGL2.coe_localRepSome_inv LocalGL2.coe_unipotentInt LocalGL2.coe_weylInt LocalGL2.coe_diagPi_inv AutomorphicForm.CuspidalConstituent.rightRegular_apply AutomorphicForm.IsStableLinearOn.coe_toEnd_apply AutomorphicForm.ArchRepAt.mk.sizeOf_spec AutomorphicForm.IsIsotypicCuspFormAt.toRealization_toFun AutomorphicForm.ArchTypeFamily.mk.sizeOf_spec AutomorphicForm.charRep_apply AutomorphicForm.ArchRepAt.mk.injEq AutomorphicForm.ArchTypeFamily.mk.injEq AutomorphicForm.classSq_apply AutomorphicForm.classRepEmbedding_one AutomorphicForm.finIdeleExponentAt_one AutomorphicForm.classRepFinIdele_one AutomorphicForm.productionPinsGeneralOf_D AutomorphicForm.productionPinsGeneral_D AutomorphicForm.productionPinsGeneralOf_μ AutomorphicForm.productionPinsGeneralOf_U M4aHerbrand.IdeleGaloisDescent.mk.sizeOf_spec M4aHerbrand.IdeleGaloisDescent.mk.injEq ModularForm.coe_heckeTLin_apply CuspForm.coe_heckeULin_apply CuspForm.coe_heckeTLin_apply ModularForm.coe_heckeULin_apply ModularForm.val_heckeDiagMatrix ModularForm.heckeU_zero ModularForm.heckeU_zero_left ModularForm.heckeT_zero ModularForm.val_heckeMatrix ModularForm.heckeMatrix_zero ModularForm.heckeT_zero_left ModularForm.heckeDiagMatrix_zero ModularForm.val_upperTriangularGL AutomorphicForm.whittakerCoefficient_zero NumberField.StandardAddChar.ratArchLine_apply
attribute [-simp] NumberField.StandardAddChar.AdelicTraceData.mk.sizeOf_spec NumberField.StandardAddChar.AdelicTraceData.mk.injEq NumberField.AdelicTrace.traceDiag_apply NumberField.AdelicTrace.diag_apply AutomorphicForm.mem_borelSubgroup_iff AutomorphicForm.borelDiagFst_apply_val AutomorphicForm.borelDiagSnd_apply_val SemialgHom.baseChange_of_algebraMap_tmul_left SemialgHom.baseChangeRightOfAlgebraMap_apply Pi.semialgHomPi_apply Pi.semialgHom_apply Module.Basis.rightBaseChange_apply LinearEquiv.coe_mulLeft LinearEquiv.coe_mulRight WithVal.semialgebraMap_toFun_ofVal Module.Basis.rightBaseChange_repr IsDedekindDomain.HeightOneSpectrum.adicCompletionIntegers.tensorCoe_tmul IsDedekindDomain.HeightOneSpectrum.tensorAdicCompletionIntegersTo_tmul SemialgHom.baseChangeRightOfAlgebraMap_coe IsDedekindDomain.HeightOneSpectrum.adicCompletion.integerBaseChangeLinearEquiv_tmul_apply SemialgHom.baseChange_of_algebraMap_tmul_right IsLocalization.map_moduleTensorEquiv_symm_tmul IsLocalization.leftModuleTensorEquiv_apply IsLocalization.moduleLid_symm_apply IsLocalization.leftModuleTensorEquiv_symm_apply IsLocalization.map_moduleTensorEquiv_tmul IsModuleTopology.continuousLinearEquiv_apply AlgEquiv.extendScalars_symm_apply IsModuleTopology.Module.Basis.equivFun_homeo_symm_apply IsModuleTopology.Module.Basis.equivFun_homeo_apply IsModuleTopology.continuousAlgEquivOfIsBiscalar_apply AlgEquiv.extendScalars_apply IsModuleTopology.continuousLinearEquiv_symm_apply SemialgHom.restrictScalars_toFun SemialgHom.mk.sizeOf_spec SemialgHom.mk.injEq SemialgHom.coe_coe coe_mk TensorProduct.RightActions.smul_def TensorProduct.RightActions.Module.TensorProduct.comm_symm_apply_tmul
attribute [-simp] TensorProduct.RightActions.LinearMap.baseChange_id TensorProduct.RightActions.algebraMap_eval TensorProduct.RightActions.Module.TensorProduct.comm_apply_tmul TensorProduct.RightActions.Algebra.TensorProduct.comm_symm_apply_tmul TensorProduct.RightActions.Algebra.TensorProduct.comm_apply_tmul AutomorphicForm.mem_sigmaCentralizer_iff M4aHerbrand.ArchSemilocal.psiFactor_tmul M4aHerbrand.ArchSemilocal.psi_apply FLT.InfiniteAdeleBaseChange.evalAlgHom_apply FLT.InfiniteAdeleBaseChange.BaseChangeData.mk.sizeOf_spec FLT.InfiniteAdeleBaseChange.tensorPiAlgHom_tmul_apply FLT.InfiniteAdeleBaseChange.collapsePlaces_apply FLT.InfiniteAdeleBaseChange.tensorPiAlgEquiv_tmul_apply FLT.InfiniteAdeleBaseChange.InfinitePlaceData.mk.sizeOf_spec FLT.InfiniteAdeleBaseChange.InfinitePlaceData.mk.injEq FLT.InfiniteAdeleBaseChange.BaseChangeData.mk.injEq AutomorphicForm.CuspidalSpectrum.fdPins_μ AutomorphicForm.CuspidalSpectrum.fdPins_nS AutomorphicForm.CuspidalSpectrum.fdPins_ν AutomorphicForm.CuspidalSpectrum.fdPins_gen AutomorphicForm.CuspidalSpectrum.fdPins_U AutomorphicForm.CuspidalSpectrum.fdPins_D AutomorphicForm.CuspidalSpectrum.fdPins_Z AutomorphicForm.CuspidalSpectrum.mem_detNormSlab AutomorphicForm.CuspidalSpectrum.fdPins_eq AutomorphicForm.CuspidalSpectrum.fdPins_mS AutomorphicForm.iotaZsqrtdNegTwo_apply AutomorphicForm.fnTwist_zero AutomorphicForm.fnTwist_apply ContinuousAddEquiv.restrictedProductPi_apply RestrictedProduct.flatten_homeomorph_apply RestrictedProduct.flatten_homeomorph'_symm_apply ContinuousMulEquiv.restrictedProductPi_symm_apply RestrictedProduct.flatten_homeomorph'_apply RestrictedProduct.flatten_homeomorph_symm_apply ContinuousMulEquiv.restrictedProductPi_apply ContinuousAddEquiv.restrictedProductPi_symm_apply RingEquiv.restrictedProductCongr_symm_apply RingEquiv.restrictedProductCongrRight_apply MulEquiv.restrictedProductCongrRight_apply
attribute [-simp] Equiv.restrictedProductProd_symm_apply_coe Equiv.restrictedProductCongrRight_apply AddEquiv.restrictedProductCongr_apply Equiv.restrictedProductCongrLeft'_symm_apply_apply Equiv.restrictedProductCongr_apply_apply Equiv.restrictedProductCongrLeft_apply_apply RestrictedProduct.flatten_equiv'_apply AddEquiv.restrictedProductCongrRight_apply Equiv.restrictedProductCongr_symm_apply Equiv.restrictedProductCongrRight_symm_apply RestrictedProduct.flatten_equiv'_symm_apply AddEquiv.restrictedProductCongrLeft'_apply Equiv.restrictedProductCongrLeft'_apply RestrictedProduct.flatten_apply RingEquiv.restrictedProductCongr_apply_apply RingEquiv.restrictedProductCongrLeft'_apply Equiv.restrictedProductProd_apply RestrictedProduct.flatten_equiv_apply RestrictedProduct.flatten_equiv_symm_apply LinearEquiv.restrictedProductCongrLeft'_apply RestrictedProduct.not_mem_support RestrictedProduct.mem_structureSubring_iff RestrictedProduct.not_mem_mulSupport RestrictedProduct.support_neg RestrictedProduct.mem_indexSupport_iff RestrictedProduct.mulSupport_inv RestrictedProduct.mapAlongLinearMap_apply LanglandsTunnell.TateLocal.charExt_coe_units LanglandsTunnell.TateLocal.modulus_one LanglandsTunnell.TateLocal.modulus_zero LanglandsTunnell.TateLocal.modulus_coe_units LanglandsTunnell.TateLocal.charExt_zero AutomorphicForm.ArchDir.E.sizeOf_spec AutomorphicForm.ArchDir.H.sizeOf_spec AutomorphicForm.ArchDir.Fm.sizeOf_spec LanglandsTunnell.signShift_zero LanglandsTunnell.RealArchParam.twist_zero LanglandsTunnell.RealArchParam.discrete.sizeOf_spec LanglandsTunnell.RealArchParam.principal.injEq LanglandsTunnell.ComplexArchParam.dual_dual
attribute [-simp] LanglandsTunnell.ComplexArchParam.mk.sizeOf_spec LanglandsTunnell.RealArchParam.dual_dual LanglandsTunnell.RealArchParam.discrete.injEq LanglandsTunnell.ComplexArchParam.twist_zero LanglandsTunnell.RealArchParam.principal.sizeOf_spec LanglandsTunnell.signShift_one LanglandsTunnell.ComplexArchParam.mk.injEq LanglandsTunnell.TateLocal.conductorExponentAt_one NumberField.AdeleRing.val_finiteUnitsComponent IsDedekindDomain.FiniteAdeleRing.val_unitsComponent NumberField.AdeleRing.val_finitePartUnits NumberField.AdeleRing.val_infiniteUnitsComponent LanglandsTunnell.signEpsilon_one LanglandsTunnell.RealArchParam.epsilonFactor_principal LanglandsTunnell.RealArchParam.epsilonFactor_discrete LanglandsTunnell.signEpsilon_zero LanglandsTunnell.LDatum.mk.sizeOf_spec LanglandsTunnell.LDatum.badFactor_zero LanglandsTunnell.LDatum.mk.injEq AutomorphicForm.rightTranslationEmbed_smul_apply FreyPackage.ModMCarrier.coe_rescaleLin_apply ModularForm.AtkinLehnerDatum.mk.injEq ModularForm.AtkinLehnerDatum.alGL_coe ModularForm.AtkinLehnerDatum.mk.sizeOf_spec ModularForm.AtkinLehnerDatum.sqUnitSL_coe ModularForm.AtkinLehnerDatum.det_sqUnit ModularForm.AtkinLehnerDatum.det_mat FLT.TruncatedDomainPartition.unipotentDiagonalSum_zero CuspForm.coe_traceLin_apply ModularForm.coe_atkinLehnerLin_apply CuspForm.coe_atkinLehnerLin_apply FreyPackage.ModMCarrier.coe_levelInclusionLin FreyPackage.ModMCarrier.atkinLehnerDatumOfPrimeNotDvd_R FreyPackage.ModMCarrier.latticeRed.mk_eq_tmul CuspForm.coe_heckeULowerLin_apply

set_option autoImplicit false

namespace Ws37
namespace S3

open CuspidalType

theorem exists_irreducible_subrepresentation {k G V : Type*} [Field k] [Monoid G] [AddCommGroup V] [Module k V]
    [FiniteDimensional k V] [Nontrivial V] (ρ : Representation k G V) :
    ∃ W : Subrepresentation ρ, W.toSubmodule ≠ ⊥ ∧
      ∀ W' : Subrepresentation W.toRepresentation, W'.toSubmodule ≠ ⊥ → W'.toSubmodule = ⊤ := by
  classical
  have hne : ∃ n, ∃ W : Subrepresentation ρ, W.toSubmodule ≠ ⊥ ∧ Module.finrank k W.toSubmodule = n :=
    ⟨_, ⊤, by
      have h__ := (Submodule.ne_bot_iff (⊤ : Submodule k V)).2 (by
        obtain ⟨v, hv⟩ := exists_ne (0 : V); exact ⟨v, Submodule.mem_top, hv⟩)
      first | exact h__ | (simp at h__; exact h__) | exact h__, rfl⟩
  obtain ⟨W, hW, hWn⟩ := Nat.find_spec hne
  refine ⟨W, hW, fun W' hW' => ?_⟩

  let W'' : Subrepresentation ρ :=
    ⟨W'.toSubmodule.map W.toSubmodule.subtype, by
      rintro g v ⟨w, hw, rfl⟩
      exact ⟨W.toRepresentation g w, W'.apply_mem_toSubmodule g hw, rfl⟩⟩
  have hW''ne : W''.toSubmodule ≠ ⊥ := by
    intro h
    apply hW'
    rw [eq_bot_iff]
    intro w hw
    have hmem : (w : V) ∈ W''.toSubmodule := ⟨w, hw, rfl⟩
    rw [h, Submodule.mem_bot, ZeroMemClass.coe_eq_zero] at hmem
    rw [Submodule.mem_bot, hmem]
  have hmin : Nat.find hne ≤ Module.finrank k W''.toSubmodule := Nat.find_min' hne ⟨W'', hW''ne, rfl⟩
  have heq : Module.finrank k W''.toSubmodule = Module.finrank k W'.toSubmodule :=
    LinearEquiv.finrank_eq (Submodule.equivMapOfInjective _ W.toSubmodule.injective_subtype _).symm
  apply Submodule.eq_top_of_finrank_eq
  have hle : Module.finrank k W'.toSubmodule ≤ Module.finrank k W.toSubmodule := Submodule.finrank_le _
  omega

theorem Subrepresentation.toRepresentation_apply_coe {k G V : Type*} [CommSemiring k] [Monoid G] [AddCommMonoid V]
    [Module k V] {ρ : Representation k G V} (W : Subrepresentation ρ) (g : G) (w : W.toSubmodule) :
    ((W.toRepresentation g w : W.toSubmodule) : V) = ρ g w := rfl

theorem cuspidal_toRepresentation {q : ℕ} [Fact q.Prime] {k V : Type*} [Field k] [AddCommGroup V] [Module k V]
    (ρ : Representation k (GL2 q) V)
    (hcusp : ∀ v : V, (∀ t : ZMod q, ρ (unipotent q t) v = v) → v = 0) (W : Subrepresentation ρ) :
    ∀ w : W.toSubmodule, (∀ t : ZMod q, W.toRepresentation (unipotent q t) w = w) → w = 0 := by
  intro w hw
  apply Subtype.ext
  exact hcusp w fun t => by rw [← Subrepresentation.toRepresentation_apply_coe W, hw t]

theorem central_toRepresentation {q : ℕ} [Fact q.Prime] {k V : Type*} [Field k] [AddCommGroup V] [Module k V]
    (ρ : Representation k (GL2 q) V)
    (hcent : ∀ c : (ZMod q)ˣ, ρ (scalarElem q c) = LinearMap.id) (W : Subrepresentation ρ) :
    ∀ c : (ZMod q)ˣ, W.toRepresentation (scalarElem q c) = LinearMap.id := by
  intro c
  ext w
  rw [Subrepresentation.toRepresentation_apply_coe, hcent c, LinearMap.id_apply, LinearMap.id_apply]

theorem nontrivial_of_ne_bot {k V : Type*} [Semiring k] [AddCommGroup V] [Module k V] {S : Submodule k V} (h : S ≠ ⊥) :
    Nontrivial S := Submodule.nontrivial_iff_ne_bot.2 h

theorem exists_subrepresentation_isCuspidalOfType {q : ℕ} [Fact q.Prime] {V : Type*} [AddCommGroup V] [Module ℂ V]
    [FiniteDimensional ℂ V] [Nontrivial V] (ρ : Representation ℂ (GL2 q) V)
    (hcusp : ∀ v : V, (∀ t : ZMod q, ρ (unipotent q t) v = v) → v = 0)
    (hcent : ∀ c : (ZMod q)ˣ, ρ (scalarElem q c) = LinearMap.id) :
    ∃ (W : Subrepresentation ρ) (θ : (GaloisField q 2)ˣ →* ℂˣ), IsCuspidalOfType θ W.toRepresentation := by
  obtain ⟨W, hWne, hirrW⟩ := exists_irreducible_subrepresentation ρ
  haveI : Nontrivial ↥W.toSubmodule := nontrivial_of_ne_bot hWne
  obtain ⟨θ, hθ⟩ := CuspidalType.exists_isCuspidalOfType_of_irreducible_of_cuspidal_of_central
    W.toRepresentation hirrW (cuspidal_toRepresentation ρ hcusp W) (central_toRepresentation ρ hcent W)
  exact ⟨W, θ, hθ⟩

end Ws37.S3

theorem solution
    {M : ℕ} [NeZero M] {g : CuspForm (CongruenceSubgroup.Gamma0 M) 2} (hg : g.IsNewform)
    (q : ℕ) [Fact q.Prime]
    (Φ : AutomorphicForm.AdelicGL2 (NumberField.RingOfIntegers ℚ) ℚ → ℂ) (hΦg : g.IsAdelicLiftOf Φ)
    (hps : ∀ (μ₁ μ₂ : ℚ_[q]ˣ →* ℂˣ)
      (f : LocalNewvector.AdelicSpan Φ →ₗ[ℂ] LocalNewvector.PSCarrier q μ₁ μ₂),
      (∀ (x : GL (Fin 2) ℚ_[q]) (v : LocalNewvector.AdelicSpan Φ), f (x • v) = x • f v) → f = 0)
    (V : Type) [AddCommGroup V] [Module ℂ V] [DistribMulAction (GL (Fin 2) ℚ_[q]) V]
    [SMulCommClass (GL (Fin 2) ℚ_[q]) ℂ V]
    [FiniteDimensional ℂ
      ↥(LocalNewvector.fixedSubmodule (FLT.SmoothVectors.gl2CongruenceSubgroup q 1) V)]
    (f : V →ₗ[ℂ] LocalNewvector.AdelicSpan Φ)
    (hf : ∀ (x : GL (Fin 2) ℚ_[q]) (v : V), f (x • v) = x • f v) (hfinj : Function.Injective f)
    (hfrange : LinearMap.range f =
      Submodule.span ℂ (Set.range fun x : GL (Fin 2) ℚ_[q] => x • LocalNewvector.AdelicSpan.self Φ)) :
    ∀ W : Subrepresentation (LocalNewvector.gl2ReductionRep q V), W.toSubmodule ≠ ⊥ → W.toSubmodule = ⊤ := by
  intro W hW
  classical
  have hq0 : (q : ℂ) ≠ 0 := Nat.cast_ne_zero.2 (Fact.out : q.Prime).ne_zero
  have hq1 : (q : ℂ) - 1 ≠ 0 := by
    rw [sub_ne_zero]; exact_mod_cast (Fact.out : q.Prime).one_lt.ne'

  have hcusp : ∀ v : ↥(LocalNewvector.fixedSubmodule (FLT.SmoothVectors.gl2CongruenceSubgroup q 1) V),
      (∀ t : ZMod q, LocalNewvector.gl2ReductionRep q V (CuspidalType.unipotent q t) v = v) → v = 0 := fun v hv =>
    CuspForm.IsNewform.gl2ReductionRep_unipotent_fixed_eq_zero_of_forall_linearMap_psCarrier_eq_zero
      g hg q Φ hΦg hps V f hf hfinj hfrange v hv
  have hcent : ∀ c : (ZMod q)ˣ, LocalNewvector.gl2ReductionRep q V (CuspidalType.scalarElem q c) = LinearMap.id :=
    fun c => CuspForm.IsAdelicLiftOf.gl2ReductionRep_scalarElem_eq_id_of_linearMap_range_eq_span g q Φ hΦg
      V f hf hfinj hfrange c

  haveI : Nontrivial ↥(LocalNewvector.fixedSubmodule (FLT.SmoothVectors.gl2CongruenceSubgroup q 1) V) := by
    obtain ⟨w, hw, hw0⟩ := (Submodule.ne_bot_iff _).1 hW
    exact ⟨⟨w, 0, fun h => hw0 h⟩⟩

  obtain ⟨W₁, θ, hθ⟩ := Ws37.S3.exists_subrepresentation_isCuspidalOfType (LocalNewvector.gl2ReductionRep q V) hcusp hcent

  have hV : LocalNewvector.IsIrreducibleGLRep q V :=
    CuspForm.IsNewform.isIrreducibleGLRep_of_linearMap_range_eq_span_padic_smul_self hg q Φ hΦg hps V f hf hfinj hfrange
  have hall : CuspidalType.IsCuspidalOfType θ (LocalNewvector.gl2ReductionRep q V) :=
    LocalNewvector.isCuspidalOfType_gl2ReductionRep_of_isIrreducibleGLRep_of_injective_of_isCuspidalOfType q V hV θ hθ
      W₁.toSubmodule.subtype (fun _ _ => rfl) W₁.toSubmodule.injective_subtype

  exact hall.toSubmodule_eq_top_of_ne_bot hq0 hq1 W hW
