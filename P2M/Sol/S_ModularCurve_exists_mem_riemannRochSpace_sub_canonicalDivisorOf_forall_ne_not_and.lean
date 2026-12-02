import Definitions.Def_ModularCurve_JZeroHeightForm
import Definitions.Def_AlgebraicCurve_PlaceEvaluationAlgebra
import Definitions.Def_AlgebraicCurve_RiemannRochRows
import Definitions.Def_AlgebraicCurve_AdelicIndex
import Definitions.Def_AlgebraicCurve_CanonicalDivisor
import Definitions.Def_AlgebraicCurve_IsCurveOver
import Definitions.Def_ModularCurve_CanonicalDivisor
import Theorems.Thm_AlgebraicCurve_pointHt_mul_eq_add
import Theorems.Thm_AlgebraicCurve_finiteDimensional_lSpace
import Theorems.Thm_AlgebraicCurve_RationalFunctionField_finiteDimensional_lSpace_zero_of_constantsAreBase
import Theorems.Thm_ModularCurve_constantsAreBase_laurentBaseChange_modularFunctionFieldFull
import Theorems.Thm_ModularCurve_isCurveOver_modularFunctionFieldBar
import Theorems.Thm_ModularCurve_hasCanonicalDivisor_modularFunctionFieldBar
import Theorems.Thm_ModularCurve_essFiniteType_modularFunctionFieldBar
import Theorems.Thm_ModularCurve_functionFieldRiemannRoch_modularFunctionFieldBar
import Theorems.Thm_ModularCurve_degree_canonicalDivisorOf_modularFunctionFieldBar
import Theorems.Thm_ModularCurve_genus_eq_genusFF_modularFunctionFieldBar
import Theorems.Thm_AlgebraicCurve_lSpace_eq_bot_of_degree_neg
import Theorems.Thm_AlgebraicCurve_dCoordGenerates_of_isCurveOver
import Theorems.Thm_ModularCurve_deg_eq_one_modularFunctionFieldBar
import Theorems.Thm_AlgebraicCurve_Place_isRational_iff_deg_eq_one
import Theorems.Thm_ModularCurve_JZero_exists_abs_pointHt_sub_pointHt_le_of_forall_exists_ord_add_eq_zero
import Theorems.Thm_Height_inv_finrank_mul_logHeight_inclusion
import Theorems.Thm_ModularCurve_JZero_exists_abs_pointHt_sub_pointHt_le_mul_add_of_degree_eq
import Theorems.Thm_ModularCurve_hasPrincipalDivisors_modularFunctionFieldBar_unconditional
import P2M.Util
namespace P2MW.S_ModularCurve_exists_mem_riemannRochSpace_sub_canonicalDivisorOf_forall_ne_not_and
attribute [-instance] instDecEqAlgebraicClosureRat WeierstrassCurve.Affine.Point.instDistribMulActionAlgEquiv WeierstrassCurve.Affine.Point.instModuleZModTorsionBy WeierstrassCurve.Affine.Point.instSMulTorsionBy WeierstrassCurve.Affine.Point.instDistribMulActionTorsionBy WeierstrassCurve.Affine.Point.instSMulAlgEquiv WeierstrassCurve.Affine.Point.instSMulCommClassAlgEquivZModTorsionBy AlgebraicCurve.RationalFunctionField.instNontrivialSubtypeUnitsWithZeroMultiplicativeIntMemSubgroupValueGroupRatFuncValuationInftyValuation_definitions AlgebraicCurve.Place.instIsPrimeCenter AlgebraicCurve.Place.instIsFractionRingIntegralClosureAt AlgebraicCurve.Place.instIsTorsionFreeSubtypeMemValuationSubringToValuationSubringIntegralClosureAt AlgebraicCurve.Place.instIsDedekindDomainIntegralClosureAt AlgebraicCurve.Place.instFiniteSubtypeMemValuationSubringToValuationSubringIntegralClosureAt ModularCurve.PhiGen.instNeZeroPhiGenCosetA AlgebraicCurve.instHasLocalResidue_of_hasCanonicalLocalResidueK AlgebraicCurve.instHasCanonicalLocalResidueK_of_hasCanonicalLocalResidueKStar AlgebraicCurve.Place.kw_ffgc_finiteDimensional_adicCompletion instAlgebraSubtypeMemValuationSubring_definitions AlgebraicCurve.Place.kw_ffgc_isScalarTower_integersIntegersCompletion ModularCurve.KwF4gRRTate.instAlgebraKAdicCompletionIntegers AlgebraicCurve.Place.kw_ffgc_continuousSMul_adicCompletionComap AlgebraicCurve.Place.kw_ffgc_isScalarTower_integersCompletionCompletion IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsDiscreteValuationRingSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.adicCompletion.instDimensionLEOneSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.instLiesOverSubtypeAdicCompletionMemValuationSubringAdicCompletionIntegersCompletionIdealAsIdeal IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsPrincipalIdealRingSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsDiscreteValuationRingSubtypeMemSubringIntegerWithZeroMultiplicativeInt_definitions IsDedekindDomain.HeightOneSpectrum.instIsRankOneDiscreteWithZeroMultiplicativeIntAdicCompletionV_definitions AlgebraicCurve.instHasCanonicalLocalResidueK AlgebraicCurve.Place.instAlgebra_restrictResidueField AlgebraicCurve.Place.instIsScalarTower_restrictResidueField AlgebraicCurve.instHasLocalResidue AlgebraicCurve.HasSeparableResidue.of_perfectField_of_isCurveOver AlgebraicCurve.HasSeparableResidue.of_perfectField AlgebraicCurve.Place.instIsLocalHom_restrictSubringHom AlgebraicCurve.instHasCanonicalLocalResidueKStar ModularCurve.KwNo6Pin.isLocalRing_completion ModularCurve.instAlgebraJLineBar ModularCurve.instModuleJLineBar ModularCurve.instIsDomainTensorProduct
attribute [-instance] AlgebraicClosure.Rat.isGalois
attribute [-simp] AlgebraicCurve.IsFrobeniusEndo.frobNormRingHom_apply ModularCurve.frobeniusPushforwardGeomLevelPic0_mk ModularCurve.coe_frobeniusGeomLevelEquiv_apply ModularCurve.coe_frobeniusPushforwardGeomLevelDegZero ModularCurve.heckeFibreGeomLevelPic0OfIsCurveOver_mk ModularCurve.frobeniusGeomLevel_apply_coe ModularCurve.frobeniusPullbackGeomLevelPic0OfIsCurveOver_mk ModularCurve.coe_heckeFibreGeomLevelDegZero ModularCurve.coe_frobeniusPullbackGeomLevelDegZero ModularCurve.frobeniusPullbackGeomLevelPic0_mk ModularCurve.frobeniusPullbackGeomLevel_single ModularCurve.heckeFibreGeomLevelPic0_mk ModularCurve.frobeniusPushforwardGeomLevelPic0OfIsCurveOver_mk ModularCurve.frobeniusPushforwardGeomLevel_single ModularCurve.qExpandAlgC_apply AlgebraicCurve.Divisor.degree_pushforwardAlong AlgebraicCurve.Pic0.coe_degZeroCorrespondence AlgebraicCurve.Place.mem_fiberAlong AlgebraicCurve.coe_frobeniusPushforwardDegZero AlgebraicCurve.IsFrobeniusEndo.coe_frobeniusPullbackDegZero ModularCurve.jqNModC_one ModularCurve.reduceModBivar_C_X ModularCurve.laurentMap_coeff ModularCurve.reduceModBivar_X ModularCurve.laurentMap_single ModularCurve.evalAtJInt_X ModularCurve.evalAtJMod_X ModularCurve.jqNMod_one ModularCurve.aeval_heckeGen ModularCurve.coe_mTorsionGaloisRep_apply ModularCurve.eisensteinSystem_of_dvd ModularCurve.eisensteinSystem_of_not_dvd FreyPackage.mk.sizeOf_spec FreyPackage.mk.injEq WeierstrassCurve.Affine.Point.galoisRepModuleEnd_apply AlgebraicCurve.RationalFunctionField.placeEquivOption_placeInfty AlgebraicCurve.RationalFunctionField.placeEquivOption_symm_some AlgebraicCurve.RationalFunctionField.placeEquivOption_placeOfPoint AlgebraicCurve.RationalFunctionField.placeEquivOption_symm_none AlgebraicCurve.Place.placeOfPrime_toValuationSubring
attribute [-simp] AlgebraicCurve.Place.mem_fiberOver AlgebraicCurve.Place.fiberEquiv_symm_apply AlgebraicCurve.Place.fiberEquiv_apply AlgebraicCurve.Place.centerHeightOneSpectrum_asIdeal ModularCurve.evalAtJqN_X ModularCurve.qTwistFun_coeff ModularCurve.swapBivar_C_X ModularCurve.PhiGen.cosetA_succ ModularCurve.qTwist_coeff ModularCurve.PhiGen.cosetB_zero ModularCurve.PhiGen.cosetA_zero ModularCurve.qTwist_single ModularCurve.swapBivar_X ModularCurve.aeval_toRingHom_X ModularCurve.PhiGen.cosetB_succ ModularForm.val_heckeDiagMatrix ModularForm.heckeU_zero ModularForm.heckeU_zero_left ModularForm.heckeT_zero ModularForm.val_heckeMatrix ModularForm.heckeMatrix_zero ModularForm.heckeT_zero_left ModularForm.heckeDiagMatrix_zero ModularForm.val_upperTriangularGL ModularCurve.coe_towerInclBar ModularCurve.coe_towerSubstBar ModularCurve.coe_heckeBetaBarRingHom ModularCurve.coe_heckeBetaBar ModularCurve.coe_heckeAlphaBar HahnSeries.ramScale_apply AlgebraicCurve.Place.CanonicalLocalResidueDataK.mk.sizeOf_spec AlgebraicCurve.Place.CanonicalLocalResidueDataK.mk.injEq AlgebraicCurve.adeleSingle_coe AlgebraicCurve.kaehlerResidueTermKFam_apply AlgebraicCurve.Place.LocalResidueData.mk.injEq AlgebraicCurve.Place.LocalResidueData.mk.sizeOf_spec AlgebraicCurve.Place.kw_ffgc_adicCompletionComapIntegers_coe AlgebraicCurve.Place.CanonicalLocalResidueDataS.mk.sizeOf_spec AlgebraicCurve.Place.mem_simplePoleSubmodule AlgebraicCurve.Place.coe_uniformizerSubring
attribute [-simp] ModularCurve.Lg37.Lg37CompletionSection.mk.injEq AlgebraicCurve.Place.CoefficientFieldSection.mk.injEq AlgebraicCurve.Place.CanonicalLocalResidueDataS.mk.injEq ModularCurve.Lg37.Lg37CompletionSection.mk.sizeOf_spec AlgebraicCurve.Place.CoefficientFieldSection.mk.sizeOf_spec AlgebraicCurve.Place.poleSubmodule_one AlgebraicCurve.Place.mem_poleSubmodule ModularCurve.eisensteinNumerator_nineteen ModularCurve.eisensteinNumerator_seventeen ModularCurve.eisensteinNumerator_eleven ModularCurve.eisensteinNumerator_five ModularCurve.eisensteinNumerator_seven ModularCurve.eisensteinNumerator_twentythree ModularCurve.eisensteinNumerator_thirteen ModularCurve.constantCoeff_dedekindEtaUnitQ ModularCurve.coe_cuspidalDivisor₀ ModularCurve.coe_baseChangeEquiv_apply ModularCurve.baseChangeHom_tmul

set_option autoImplicit false
set_option maxHeartbeats 6400000
set_option synthInstance.maxHeartbeats 1600000

section P2MPiece0

open AlgebraicCurve ModularCurve

noncomputable section

namespace P2MS4

section Pivot

variable {F : Type} [Field F] [Algebra (AlgebraicClosure ℚ) F] {r : ℕ}

end Pivot

section AbsHeight

end AbsHeight

section Eval

variable {F : Type} [Field F] [Algebra (AlgebraicClosure ℚ) F]

end Eval

section Linear

end Linear

section Orders

variable {F : Type} [Field F] [Algebra (AlgebraicClosure ℚ) F]

end Orders

section EasyLin

variable {F : Type} [Field F] [Algebra (AlgebraicClosure ℚ) F] {a b : ℕ}

end EasyLin

section RRGeneric

variable {K F : Type*} [Field K] [Field F] [Algebra K F]

theorem exists_mem_notMem_of_finrank_ne (D : Divisor K F) (w : Place K F)
    (h : Module.finrank K (riemannRochSpace D) ≠
      Module.finrank K (riemannRochSpace (D - Finsupp.single w 1))) :
    ∃ f ∈ riemannRochSpace D, f ∉ riemannRochSpace (D - Finsupp.single w 1) := by
  classical
  have hle : riemannRochSpace (D - Finsupp.single w 1) ≤ riemannRochSpace D := by
    refine lSpace_mono (Finsupp.le_def.mpr fun v => ?_)
    rw [Finsupp.sub_apply, Finsupp.single_apply]
    split_ifs <;> omega
  have hne : riemannRochSpace (D - Finsupp.single w 1) ≠ riemannRochSpace D := by
    intro heq; exact h (by rw [heq])
  obtain ⟨f, hf, hnf⟩ := SetLike.exists_of_lt (lt_of_le_of_ne hle hne)
  exact ⟨f, hf, hnf⟩

end RRGeneric

section Families

variable {F : Type} [Field F] [Algebra (AlgebraicClosure ℚ) F]

end Families

section Bar

variable (N : ℕ) [NeZero N]

theorem ell_eq_bar (D : Divisor (AlgebraicClosure ℚ) (modularFunctionFieldBar N))
    (hD : 2 * (genusFF (AlgebraicClosure ℚ) (modularFunctionFieldBar N) : ℤ) - 1 ≤ Divisor.degree D) :
    (ell D : ℤ) = Divisor.degree D + 1 - (genusFF (AlgebraicClosure ℚ) (modularFunctionFieldBar N) : ℤ) := by
  classical
  haveI hCO : IsCurveOver (AlgebraicClosure ℚ) (modularFunctionFieldBar N) := isCurveOver_modularFunctionFieldBar N
  haveI hCD : HasCanonicalDivisor (K := AlgebraicClosure ℚ) (F := modularFunctionFieldBar N) :=
    hasCanonicalDivisor_modularFunctionFieldBar N
  haveI : Algebra.EssFiniteType (AlgebraicClosure ℚ) (modularFunctionFieldBar N) := essFiniteType_modularFunctionFieldBar N
  haveI : PerfectField (AlgebraicClosure ℚ) := PerfectField.ofCharZero
  haveI hDCG : ∀ w : Place (AlgebraicClosure ℚ) (modularFunctionFieldBar N), w.DCoordGenerates :=
    AlgebraicCurve.dCoordGenerates_of_isCurveOver
  have hRR : FunctionFieldRiemannRoch (AlgebraicClosure ℚ) (modularFunctionFieldBar N) :=
    functionFieldRiemannRoch_modularFunctionFieldBar N
  obtain ⟨ω, hω⟩ := exists_ne (0 : Ω[(modularFunctionFieldBar N)⁄(AlgebraicClosure ℚ)])
  have hdegK := degree_canonicalDivisorOf_modularFunctionFieldBar N hω
  have hgen := genus_eq_genusFF_modularFunctionFieldBar N
  have h1 := hRR hω D
  have hneg : Divisor.degree (canonicalDivisorOf hω - D) < 0 := by
    rw [map_sub, hdegK, hgen]; linarith
  have hell : ell (canonicalDivisorOf hω - D) = 0 := by
    show Module.finrank _ (LSpace _) = 0
    rw [AlgebraicCurve.lSpace_eq_bot_of_degree_neg hneg, finrank_bot]
  rw [hell, hgen] at h1
  push_cast at h1
  linarith

scoped instance finiteDimensional_lSpace_bar (D : Divisor (AlgebraicClosure ℚ) (modularFunctionFieldBar N)) :
    FiniteDimensional (AlgebraicClosure ℚ) (riemannRochSpace D) := by
  haveI : IsCurveOver (AlgebraicClosure ℚ) (modularFunctionFieldBar N) := isCurveOver_modularFunctionFieldBar N
  haveI : FiniteDimensional (AlgebraicClosure ℚ) (LSpace (0 : Divisor (AlgebraicClosure ℚ) (modularFunctionFieldBar N))) :=
    RationalFunctionField.finiteDimensional_lSpace_zero_of_constantsAreBase _ _
      (constantsAreBase_laurentBaseChange_modularFunctionFieldFull (AlgebraicClosure ℚ) N)
  exact finiteDimensional_lSpace D

theorem exists_mem_notMem_bar (D : Divisor (AlgebraicClosure ℚ) (modularFunctionFieldBar N))
    (hD : 2 * (genusFF (AlgebraicClosure ℚ) (modularFunctionFieldBar N) : ℤ) ≤ Divisor.degree D)
    (w : Place (AlgebraicClosure ℚ) (modularFunctionFieldBar N)) :
    ∃ f ∈ riemannRochSpace D, f ∉ riemannRochSpace (D - Finsupp.single w 1) := by
  apply exists_mem_notMem_of_finrank_ne
  have e1 := ell_eq_bar N D (by omega)
  have hdeg' : Divisor.degree (D - Finsupp.single w 1) = Divisor.degree D - 1 := by
    rw [map_sub, Divisor.degree_single, deg_eq_one_modularFunctionFieldBar N w]; push_cast; ring
  have e2 := ell_eq_bar N (D - Finsupp.single w 1) (by rw [hdeg']; omega)
  rw [hdeg'] at e2
  intro heq
  have : (ell D : ℤ) = (ell (D - Finsupp.single w 1) : ℤ) := by
    unfold ell LSpace; exact_mod_cast heq
  omega

end Bar

end P2MS4
p2m_reactivate "P2MW.S_ModularCurve_exists_mem_riemannRochSpace_sub_canonicalDivisorOf_forall_ne_not_and.P2MS4"

namespace P2MS4

section Chord

variable {N : ℕ} [NeZero N]

theorem degree_embDivisor : (embDivisor N).degree = (embDegree N : ℤ) := by
  rw [ModularCurve.embDivisor, map_zsmul, Divisor.degree_single, deg_eq_one_modularFunctionFieldBar N]
  simp

variable {r : ℕ}

end Chord
p2m_reactivate "P2MW.S_ModularCurve_exists_mem_riemannRochSpace_sub_canonicalDivisorOf_forall_ne_not_and.P2MS4"

end P2MS4
p2m_reactivate "P2MW.S_ModularCurve_exists_mem_riemannRochSpace_sub_canonicalDivisorOf_forall_ne_not_and.P2MS4"

end
p2m_reactivate "P2MW.S_ModularCurve_exists_mem_riemannRochSpace_sub_canonicalDivisorOf_forall_ne_not_and.P2MS4"

end P2MPiece0
p2m_reactivate "P2MW.S_ModularCurve_exists_mem_riemannRochSpace_sub_canonicalDivisorOf_forall_ne_not_and.P2MS4"

section P2MPiece1

open AlgebraicCurve ModularCurve KaehlerDifferential

namespace P2MH

open P2MS4

variable {N : ℕ} [NeZero N]

local notation "FF" => modularFunctionFieldBar N
local notation "QQ" => AlgebraicClosure ℚ
local notation "gN" => genusFF (AlgebraicClosure ℚ) (modularFunctionFieldBar N)

theorem not_pos_of_notMem {G : Divisor QQ FF} {h : FF} (hh : h ∈ riemannRochSpace G) (hh0 : h ≠ 0)
    {w : Place QQ FF} (hw : h ∉ riemannRochSpace (G - Finsupp.single w 1)) : ¬ 0 < w.ord h + G w := by
  intro hpos
  apply hw
  rw [mem_riemannRochSpace_iff]
  intro v
  right
  rw [Finsupp.sub_apply]
  by_cases hvw : w = v
  · subst hvw
    rw [Finsupp.single_eq_same]
    omega
  · rw [Finsupp.single_eq_of_ne (Ne.symm hvw)]
    have := (mem_riemannRochSpace_iff.mp hh v).resolve_left hh0
    omega

theorem exists_avoid (G : Divisor QQ FF) (hG : 2 * (gN : ℤ) ≤ Divisor.degree G) (S : Finset (Place QQ FF)) :
    ∃ h ∈ riemannRochSpace G, h ≠ 0 ∧ ∀ w ∈ S, h ∉ riemannRochSpace (G - Finsupp.single w 1) := by
  classical
  set V : Submodule QQ FF := riemannRochSpace G with hV
  let q : Place QQ FF → Submodule QQ V := fun w => (riemannRochSpace (G - Finsupp.single w 1)).comap V.subtype
  have hq : ∀ w, q w ≠ ⊤ := by
    intro w htop
    obtain ⟨f, hf, hf'⟩ := exists_mem_notMem_bar N G hG w
    have : (⟨f, hf⟩ : V) ∈ q w := by rw [htop]; exact Submodule.mem_top
    exact hf' (Submodule.mem_comap.mp this)
  set S' : Finset (Submodule QQ V) := (insert (cuspInftyBar N) S).image q with hS'
  have htop : (⊤ : Submodule QQ V) ∉ S' := by
    intro h
    obtain ⟨w, -, hw⟩ := Finset.mem_image.mp h
    exact hq w hw
  have hne := Subspace.biUnion_ne_univ_of_top_notMem htop
  obtain ⟨v, hv⟩ : ∃ v : V, v ∉ ⋃ p ∈ S', (p : Set V) := by
    by_contra hall
    push Not at hall
    exact hne (Set.eq_univ_of_forall hall)
  have hvq : ∀ w ∈ insert (cuspInftyBar N) S, v ∉ q w := by
    intro w hw hmem
    apply hv
    exact Set.mem_biUnion (Finset.mem_coe.mpr (Finset.mem_image_of_mem q hw)) hmem
  refine ⟨v, v.2, ?_, ?_⟩
  · intro h0
    have hv0 : v = 0 := Subtype.ext h0
    exact hvq _ (Finset.mem_insert_self _ _) (hv0 ▸ zero_mem _)
  · intro w hw hmem
    exact hvq w (Finset.mem_insert_of_mem hw) (Submodule.mem_comap.mpr hmem)

theorem two_g_le_degree_G [HasCanonicalDivisor (K := QQ) (F := FF)] {ω : Ω[FF⁄QQ]} (hω : ω ≠ 0) :
    2 * (gN : ℤ) ≤ Divisor.degree ((2 : ℤ) • embDivisor N - canonicalDivisorOf hω) := by
  rw [map_sub, map_zsmul, degree_embDivisor (N := N), degree_canonicalDivisorOf_modularFunctionFieldBar N hω,
    genus_eq_genusFF_modularFunctionFieldBar N, embDegree, smul_eq_mul]
  push_cast
  omega

theorem main [HasCanonicalDivisor (K := QQ) (F := FF)] {ω : Ω[FF⁄QQ]} (hω : ω ≠ 0) (n : ℕ) :
    ∃ h : Fin n → FF, (∀ a, h a ≠ 0) ∧
      (∀ a, h a ∈ riemannRochSpace ((2 : ℤ) • embDivisor N - canonicalDivisorOf hω)) ∧
      ∀ a a', a ≠ a' → ∀ w : Place QQ FF,
        ¬ (0 < w.ord (h a) + ((2 : ℤ) • embDivisor N - canonicalDivisorOf hω) w ∧
           0 < w.ord (h a') + ((2 : ℤ) • embDivisor N - canonicalDivisorOf hω) w) := by
  classical
  set G : Divisor QQ FF := (2 : ℤ) • embDivisor N - canonicalDivisorOf hω with hGdef
  have hG := two_g_le_degree_G (N := N) hω
  induction n with
  | zero => exact ⟨Fin.elim0, fun a => a.elim0, fun a => a.elim0, fun a => a.elim0⟩
  | succ n ih =>
    obtain ⟨h, h0, hmem, hsep⟩ := ih

    have hdiv : ∀ a : Fin n, ∃ D : Divisor QQ FF, ∀ v, D v = v.ord (h a) := fun a => by
      obtain ⟨D, hD, -⟩ := (hasPrincipalDivisors_modularFunctionFieldBar_unconditional N).exists_divisor (h a) (h0 a)
      exact ⟨D, hD⟩
    choose D hD using hdiv
    set S : Finset (Place QQ FF) := Finset.univ.biUnion fun a => (D a + G).support with hS
    obtain ⟨hnew, hnewmem, hnew0, hnewavoid⟩ := exists_avoid G hG S

    have hold : ∀ a : Fin n, ∀ w, w ∉ S → ¬ 0 < w.ord (h a) + G w := by
      intro a w hw hpos
      apply hw
      rw [hS, Finset.mem_biUnion]
      refine ⟨a, Finset.mem_univ _, Finsupp.mem_support_iff.mpr ?_⟩
      rw [Finsupp.add_apply, hD]
      omega
    have hnewS : ∀ w ∈ S, ¬ 0 < w.ord hnew + G w := fun w hw =>
      not_pos_of_notMem hnewmem hnew0 (hnewavoid w hw)
    refine ⟨Fin.snoc h hnew, ?_, ?_, ?_⟩
    · intro a
      rcases Fin.eq_castSucc_or_eq_last a with ⟨j, rfl⟩ | rfl
      · rw [Fin.snoc_castSucc]; exact h0 j
      · rw [Fin.snoc_last]; exact hnew0
    · intro a
      rcases Fin.eq_castSucc_or_eq_last a with ⟨j, rfl⟩ | rfl
      · rw [Fin.snoc_castSucc]; exact hmem j
      · rw [Fin.snoc_last]; exact hnewmem
    · intro a a' hne w
      rcases Fin.eq_castSucc_or_eq_last a with ⟨j, rfl⟩ | rfl <;>
        rcases Fin.eq_castSucc_or_eq_last a' with ⟨j', rfl⟩ | rfl
      · rw [Fin.snoc_castSucc, Fin.snoc_castSucc]
        exact hsep j j' (fun hjj => hne (by rw [hjj])) w
      · rw [Fin.snoc_castSucc, Fin.snoc_last]
        rintro ⟨h1, h2⟩
        by_cases hw : w ∈ S
        · exact hnewS w hw h2
        · exact hold j w hw h1
      · rw [Fin.snoc_last, Fin.snoc_castSucc]
        rintro ⟨h1, h2⟩
        by_cases hw : w ∈ S
        · exact hnewS w hw h1
        · exact hold j' w hw h2
      · exact absurd rfl hne

end P2MH
p2m_reactivate "P2MW.S_ModularCurve_exists_mem_riemannRochSpace_sub_canonicalDivisorOf_forall_ne_not_and.P2MS4"

open AlgebraicCurve ModularCurve KaehlerDifferential in
theorem solution (N : ℕ) [NeZero N]
    [HasCanonicalDivisor (K := AlgebraicClosure ℚ) (F := ↥(modularFunctionFieldBar N))]
    {ω : Ω[↥(modularFunctionFieldBar N)⁄(AlgebraicClosure ℚ)]} (hω : ω ≠ 0) (n : ℕ) :
    ∃ h : Fin n → modularFunctionFieldBar N, (∀ a, h a ≠ 0) ∧
      (∀ a, h a ∈ riemannRochSpace ((2 : ℤ) • embDivisor N - canonicalDivisorOf hω)) ∧
      ∀ a a', a ≠ a' → ∀ w : Place (AlgebraicClosure ℚ) (modularFunctionFieldBar N), w ≠ cuspInftyBar N →
        ¬ (0 < w.ord (h a) + ((2 : ℤ) • embDivisor N - canonicalDivisorOf hω) w ∧
           0 < w.ord (h a') + ((2 : ℤ) • embDivisor N - canonicalDivisorOf hω) w) := by
  obtain ⟨h, h0, hmem, hsep⟩ := P2MH.main (N := N) hω n
  exact ⟨h, h0, hmem, fun a a' hne w _ => hsep a a' hne w⟩

end P2MPiece1
p2m_reactivate "P2MW.S_ModularCurve_exists_mem_riemannRochSpace_sub_canonicalDivisorOf_forall_ne_not_and.P2MS4"
