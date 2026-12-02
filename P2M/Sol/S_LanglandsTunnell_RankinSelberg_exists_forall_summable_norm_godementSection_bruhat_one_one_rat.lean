import Mathlib
import Definitions.Def_LanglandsTunnell_RS22GlobalIntegral
import Definitions.Def_AutomorphicForm_WhittakerCoefficient
import Definitions.Def_NumberField_AdelicBox
import Definitions.Def_NumberField_NormPowChar
import Definitions.Def_AutomorphicForm_InducedSection
import Theorems.Thm_NumberField_TateGlobal_exists_setIntegral_eq_entirePart_add_polarPart_and_fe_of_thetaInversion
import Theorems.Thm_NumberField_TateGlobal_exists_setIntegral_comp_ideleNorm_eq_mul_integral_Ioi_and_setIntegral_ideleNorm_cpow_eq_div
import Theorems.Thm_AutomorphicForm_summable_godementSection_and_bruhatSeries_eq_mul_setIntegral_tsum_of_lintegral_tsum_enorm_lt_top
import Theorems.Thm_MeasureTheory_differentiable_and_continuous_integral_mul_cpow_of_eventually_norm_mul_rpow_add_rpow_neg_le
import Theorems.Thm_AutomorphicForm_isInducedSection_godementSection_of_forall_coe_eq_ideleNorm
import Theorems.Thm_NumberField_AdelicFourier_tsum_apply_smul_vecMul_add_eq_ideleNorm_cpow_neg_two_mul_tsum_reflectPair_of_mem_schwartzBruhat2
import Theorems.Thm_NumberField_AdelicFourier_exists_forall_tsum_norm_apply_smul_vecMul_le_and_continuous_tsum_of_mem_schwartzBruhat2
import Theorems.Thm_NumberField_AdelicFourier_exists_forall_setIntegral_tsum_norm_apply_smul_vecMul_mul_rpow_le_mul_archHeight_pow_of_mem_integralWindowedSiegelSet
import Theorems.Thm_NumberField_AdelicFourier_fourierTransform2_mem_schwartzBruhat2_and_reflectPair_mem_schwartzBruhat2
import Theorems.Thm_NumberField_AdelicFourier_continuous_integrable_comp_vecMul_mem_and_bottomRowVec_mem_schwartzBruhat_of_mem_schwartzBruhat2
import Theorems.Thm_NumberField_TateGlobal_exists_measurableSet_forall_isFundamentalDomain_range_unitsMap_algebraMap
import Theorems.Thm_NumberField_TateGlobal_exists_continuous_monoidHom_ideleNorm_apply_eq
import Theorems.Thm_NumberField_TateGlobal_continuous_ideleNorm
import Theorems.Thm_NumberField_TateGlobal_continuous_ideleNorm_det
import Theorems.Thm_NumberField_AdeleRing_distribHaarChar_algebraMap
import Theorems.Thm_NumberField_AdeleRing_secondCountableTopology_generalLinearGroup_finTwo
import Definitions.Def_AutomorphicForm_ProductionPinsGeneral
import Definitions.Def_LanglandsTunnell_RankinSelbergEuler
import Definitions.Def_AutomorphicForm_GodementSection
import Definitions.Def_LanglandsTunnell_RSCarrier
import Definitions.Def_LanglandsTunnell_RSCarrierSplit
import Definitions.Def_LanglandsTunnell_DeltaLift
import Definitions.Def_AutomorphicForm_SiegelCoordinates
import Definitions.Def_AutomorphicForm_RowIsometryInvariance
import Definitions.Def_NumberField_StandardGlobalAddCharRat
import Definitions.Def_UnramifiedWhittaker_HeckeRecursion
import Definitions.Def_AdelicDock_LocalEmbedding
import Definitions.Def_AutomorphicForm_LocalOrbitalBase
import Definitions.Def_AutomorphicForm_UnipotentQuotient
import Definitions.Def_NumberField_IdeleProductMeasure
import Mathlib.MeasureTheory.Group.FundamentalDomain
import P2M.Util
namespace P2MW.S_LanglandsTunnell_RankinSelberg_exists_forall_summable_norm_godementSection_bruhat_one_one_rat
attribute [-instance] instFiniteResidueFieldAdicCompletionRingOfIntegersWithZeroMultiplicativeInt_definitions NumberField.instCompactSpaceAdicCompletionIntegers Rat.adicCompletion.locallyCompactSpace NumberField.instFiniteResidueFieldAdicCompletionIntegers instWeaklyLocallyCompactSpaceAdicCompletionRingOfIntegers_definitions instLocallyCompactSpaceAdicCompletionRingOfIntegers_definitions IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsDiscreteValuationRingSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.adicCompletion.instDimensionLEOneSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.instLiesOverSubtypeAdicCompletionMemValuationSubringAdicCompletionIntegersCompletionIdealAsIdeal IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsPrincipalIdealRingSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsDiscreteValuationRingSubtypeMemSubringIntegerWithZeroMultiplicativeInt_definitions IsDedekindDomain.HeightOneSpectrum.instIsRankOneDiscreteWithZeroMultiplicativeIntAdicCompletionV_definitions instCountableOfNumberField_definitions RestrictedProduct.SecondCountableTopology_of_principal instCountableElemSetSetsCofinite_definitions Submodule.instIsTopologicalModuleSubtypeMem Pi.instTopologicalModule IsTopologicalModule.toContinuousSMul IsTopologicalModule.toContinuousAdd instMeasurableSpaceRestrictedProduct_definitions instBorelSpaceRestrictedProduct_definitions MeasureTheory.instMeasurableNegSubtypeMemAddSubgroup_definitions MeasureTheory.instMeasurableMulSubtypeMemSubgroup_definitions MeasureTheory.instMeasurableMul₂SubtypeMemSubgroup_definitions MeasureTheory.instMeasurableMul₂SubtypeMemAddSubgroup_definitions MeasureTheory.instMeasurableAddSubtypeMemAddSubgroup_definitions MeasureTheory.instMeasurableInvSubtypeMemSubgroup_definitions AutomorphicForm.compactSpace_maximalCompactAway AutomorphicForm.compactSpace_adelicMaximalCompact AutomorphicForm.isProbabilityMeasure_maximalCompactHaar AutomorphicForm.isHaarMeasure_maximalCompactHaar AutomorphicForm.compactSpace_maximalCompactAt AutomorphicForm.isProbabilityMeasure_maximalCompactAwayHaar AutomorphicForm.isHaarMeasure_maximalCompactAwayHaar AutomorphicForm.isProbabilityMeasure_maximalCompactAtHaar AutomorphicForm.isHaarMeasure_maximalCompactAtHaar
attribute [-simp] M4aHerbrand.IdeleGaloisDescent.mk.sizeOf_spec M4aHerbrand.IdeleGaloisDescent.mk.injEq ContinuousAddEquiv.restrictedProductPi_apply RestrictedProduct.flatten_homeomorph_apply RestrictedProduct.flatten_homeomorph'_symm_apply ContinuousMulEquiv.restrictedProductPi_symm_apply RestrictedProduct.flatten_homeomorph'_apply RestrictedProduct.flatten_homeomorph_symm_apply ContinuousMulEquiv.restrictedProductPi_apply ContinuousAddEquiv.restrictedProductPi_symm_apply RingEquiv.restrictedProductCongr_symm_apply RingEquiv.restrictedProductCongrRight_apply MulEquiv.restrictedProductCongrRight_apply Equiv.restrictedProductProd_symm_apply_coe Equiv.restrictedProductCongrRight_apply AddEquiv.restrictedProductCongr_apply Equiv.restrictedProductCongrLeft'_symm_apply_apply Equiv.restrictedProductCongr_apply_apply Equiv.restrictedProductCongrLeft_apply_apply RestrictedProduct.flatten_equiv'_apply AddEquiv.restrictedProductCongrRight_apply Equiv.restrictedProductCongr_symm_apply Equiv.restrictedProductCongrRight_symm_apply RestrictedProduct.flatten_equiv'_symm_apply AddEquiv.restrictedProductCongrLeft'_apply Equiv.restrictedProductCongrLeft'_apply RestrictedProduct.flatten_apply RingEquiv.restrictedProductCongr_apply_apply RingEquiv.restrictedProductCongrLeft'_apply Equiv.restrictedProductProd_apply RestrictedProduct.flatten_equiv_apply RestrictedProduct.flatten_equiv_symm_apply LinearEquiv.restrictedProductCongrLeft'_apply RestrictedProduct.not_mem_support RestrictedProduct.mem_structureSubring_iff RestrictedProduct.not_mem_mulSupport RestrictedProduct.support_neg RestrictedProduct.mem_indexSupport_iff RestrictedProduct.mulSupport_inv RestrictedProduct.mapAlongLinearMap_apply
attribute [-simp] ContinuousAddEquiv.preimage_mulLeft_smul IsModuleTopology.continuousLinearEquiv_apply AlgEquiv.extendScalars_symm_apply IsModuleTopology.Module.Basis.equivFun_homeo_symm_apply IsModuleTopology.Module.Basis.equivFun_homeo_apply IsModuleTopology.continuousAlgEquivOfIsBiscalar_apply AlgEquiv.extendScalars_apply IsModuleTopology.continuousLinearEquiv_symm_apply LocalGL2.coe_localRepSome LocalGL2.coe_diagPi LocalGL2.coe_localRepInf LocalGL2.coe_localRepSome_inv LocalGL2.coe_unipotentInt LocalGL2.coe_weylInt LocalGL2.coe_diagPi_inv LocalGL2.transposeGL_val LocalGL2.transposeGL_one LocalGL2.swapUnit_val

set_option autoImplicit false

open MeasureTheory NumberField NumberField.AdelicFourier NumberField.AdelicBox NumberField.AdelicLevel
p2m_open "NumberField.TateGlobal AutomorphicForm AutomorphicForm.WindowedSiegel LanglandsTunnell.RankinSelberg P2MW.S_LanglandsTunnell_RankinSelberg_exists_forall_summable_norm_godementSection_bruhat_one_one_rat.LanglandsTunnell.RankinSelberg"
open Set Complex Filter Topology
open scoped NNReal

noncomputable section

namespace LanglandsTunnell
p2m_export "LanglandsTunnell" "ratArchGL2"
namespace RankinSelberg
p2m_export "LanglandsTunnell.RankinSelberg" "moduleChar val_moduleChar_apply moduleChar_pos godementEisenstein godementEisenstein_def IsRapidlyDecreasingOnSiegelSets"
namespace GodementAssembly
p2m_open "LanglandsTunnell.RankinSelberg LanglandsTunnell"

variable {F : Type} [Field F] [NumberField F]

theorem norm_norm_cpow (t : (AdeleRing (𝓞 F) F)ˣ) (w : ℂ) :
    ‖((ideleNorm F t : ℝ) : ℂ) ^ w‖ = (ideleNorm F t) ^ w.re :=
  norm_cpow_eq_rpow_re_of_pos (ideleNorm_pos t) w

section Chars

variable {χ μ ν : (AdeleRing (𝓞 F) F)ˣ →* ℂˣ}

end Chars

variable (F) in

def rowOf (ξ : Fin 2 → F) : Fin 2 → AdeleRing (𝓞 F) F := fun i => algebraMap F (AdeleRing (𝓞 F) F) (ξ i)

def theta (Φ : (Fin 2 → AdeleRing (𝓞 F) F) → ℂ) (m : AdelicGL2 (𝓞 F) F) (t : (AdeleRing (𝓞 F) F)ˣ) : ℂ :=
  ∑' ξ : {ξ : Fin 2 → F // ξ ≠ 0},
    Φ ((t : AdeleRing (𝓞 F) F) • Matrix.vecMul (rowOf F ξ.1) (m : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 F) F)))

def thetaAbs (Φ : (Fin 2 → AdeleRing (𝓞 F) F) → ℂ) (m : AdelicGL2 (𝓞 F) F) (t : (AdeleRing (𝓞 F) F)ˣ) : ℝ :=
  ∑' ξ : {ξ : Fin 2 → F // ξ ≠ 0},
    ‖Φ ((t : AdeleRing (𝓞 F) F) • Matrix.vecMul (rowOf F ξ.1) (m : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 F) F)))‖

theorem thetaAbs_nonneg (Φ : (Fin 2 → AdeleRing (𝓞 F) F) → ℂ) (m : AdelicGL2 (𝓞 F) F) (t : (AdeleRing (𝓞 F) F)ˣ) :
    0 ≤ thetaAbs Φ m t := tsum_nonneg fun _ => norm_nonneg _

variable (F) in

def principalUnits : Subgroup (AdeleRing (𝓞 F) F)ˣ :=
  (Units.map (algebraMap F (AdeleRing (𝓞 F) F) : F →* AdeleRing (𝓞 F) F)).range

scoped instance countable_principalUnits : Countable (principalUnits F) := by
  haveI : Countable F :=
    (Module.Free.chooseBasis ℚ F).equivFun.toEquiv.countable_iff.2 inferInstance
  haveI : Countable Fˣ :=
    Function.Injective.countable (f := (Units.val : Fˣ → F)) Units.val_injective
  exact Function.Surjective.countable (MonoidHom.rangeRestrict_surjective _)

theorem smul_def (γ : principalUnits F) (t : (AdeleRing (𝓞 F) F)ˣ) :
    γ • t = (γ : (AdeleRing (𝓞 F) F)ˣ) * t := rfl

section Idele

variable [MeasurableSpace (AdeleRing (𝓞 F) F)ˣ] [BorelSpace (AdeleRing (𝓞 F) F)ˣ]

theorem measurable_ideleNorm : Measurable (ideleNorm F) :=
  (NumberField.TateGlobal.continuous_ideleNorm F).measurable

theorem measurableSet_le_one : MeasurableSet {t : (AdeleRing (𝓞 F) F)ˣ | ideleNorm F t ≤ 1} :=
  measurableSet_le measurable_ideleNorm measurable_const

theorem measurableSet_one_le : MeasurableSet {t : (AdeleRing (𝓞 F) F)ˣ | 1 ≤ ideleNorm F t} :=
  measurableSet_le measurable_const measurable_ideleNorm

variable (ν : Measure (AdeleRing (𝓞 F) F)ˣ) [ν.IsHaarMeasure] {Ω : Set (AdeleRing (𝓞 F) F)ˣ}

end Idele

section Bounds

variable [MeasurableSpace (AdeleRing (𝓞 F) F)ˣ] [BorelSpace (AdeleRing (𝓞 F) F)ˣ]
variable (ν : Measure (AdeleRing (𝓞 F) F)ˣ) [ν.IsHaarMeasure] {Ω : Set (AdeleRing (𝓞 F) F)ˣ}

theorem integrableOn_pow_halves (hΩ : IsFundamentalDomain (principalUnits F) Ω ν) {k : ℝ} (hk : 0 < k) :
    IntegrableOn (fun x => ((ideleNorm F x : ℝ) : ℂ) ^ (-(k : ℂ))) (Ω ∩ {t | 1 ≤ ideleNorm F t}) ν ∧
    IntegrableOn (fun x => ((ideleNorm F x : ℝ) : ℂ) ^ (k : ℂ)) (Ω ∩ {t | ideleNorm F t ≤ 1}) ν := by
  obtain ⟨C, -, hC⟩ :=
    NumberField.TateGlobal.exists_setIntegral_comp_ideleNorm_eq_mul_integral_Ioi_and_setIntegral_ideleNorm_cpow_eq_div F ν
  have h := ((hC Ω hΩ).2.1 (k : ℂ) (by rwa [ofReal_re]))
  exact ⟨h.2.2.1, h.1⟩

theorem majorant_upper {C x : ℝ} (hC : 0 ≤ C) (hx : 1 ≤ x) (N : ℕ) :
    C * (1 + x⁻¹ ^ 2) * min 1 (x⁻¹ ^ N) ≤ 2 * C * x ^ (-(N : ℝ)) := by
  have hx0 : 0 < x := lt_of_lt_of_le one_pos hx
  have hinv : x⁻¹ ≤ 1 := inv_le_one_of_one_le₀ hx
  have h1 : 1 + x⁻¹ ^ 2 ≤ 2 := by nlinarith [pow_le_one₀ (inv_nonneg.mpr hx0.le) hinv (n := 2)]
  have h2 : min 1 (x⁻¹ ^ N) ≤ x ^ (-(N : ℝ)) := by
    rw [Real.rpow_neg hx0.le, Real.rpow_natCast, ← inv_pow]; exact min_le_right _ _
  have h3 : 0 ≤ min 1 (x⁻¹ ^ N) := le_min zero_le_one (pow_nonneg (inv_nonneg.mpr hx0.le) _)
  calc C * (1 + x⁻¹ ^ 2) * min 1 (x⁻¹ ^ N) ≤ C * 2 * x ^ (-(N : ℝ)) := by
        apply mul_le_mul (mul_le_mul_of_nonneg_left h1 hC) h2 h3 (by positivity)
    _ = 2 * C * x ^ (-(N : ℝ)) := by ring

theorem majorant_lower {C x : ℝ} (hC : 0 ≤ C) (hx0 : 0 < x) (hx : x ≤ 1) (N : ℕ) :
    C * (1 + x⁻¹ ^ 2) * min 1 (x⁻¹ ^ N) ≤ 2 * C * x ^ (-(2 : ℝ)) := by
  have hinv : 1 ≤ x⁻¹ := one_le_inv_iff₀.mpr ⟨hx0, hx⟩
  have hsq : 1 ≤ x⁻¹ ^ 2 := one_le_pow₀ hinv
  have h1 : 1 + x⁻¹ ^ 2 ≤ 2 * x⁻¹ ^ 2 := by linarith
  have h2 : min 1 (x⁻¹ ^ N) ≤ 1 := min_le_left _ _
  have h3 : 0 ≤ min 1 (x⁻¹ ^ N) := le_min zero_le_one (pow_nonneg (inv_nonneg.mpr hx0.le) _)
  have hx2 : x ^ (-(2 : ℝ)) = x⁻¹ ^ 2 := by
    rw [Real.rpow_neg hx0.le, inv_pow]; norm_num
  calc C * (1 + x⁻¹ ^ 2) * min 1 (x⁻¹ ^ N) ≤ C * (2 * x⁻¹ ^ 2) * 1 :=
        mul_le_mul (mul_le_mul_of_nonneg_left h1 hC) h2 h3 (by positivity)
    _ = 2 * C * x ^ (-(2 : ℝ)) := by rw [hx2]; ring

theorem lintegral_thetaAbs_lt_top (hΩ : IsFundamentalDomain (principalUnits F) Ω ν) (hΩm : MeasurableSet Ω)
    {Φ : (Fin 2 → AdeleRing (𝓞 F) F) → ℂ} {m : AdelicGL2 (𝓞 F) F} {C : ℝ} (hC : 0 ≤ C) {N : ℕ} {s : ℂ}
    (hs : 2 < s.re) (hN : s.re < N)
    (hsum : ∀ t : (AdeleRing (𝓞 F) F)ˣ, Summable (fun ξ : Fin 2 → F =>
      ‖Φ ((t : AdeleRing (𝓞 F) F) • Matrix.vecMul (rowOf F ξ) (m : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 F) F)))‖))
    (hb : ∀ t : (AdeleRing (𝓞 F) F)ˣ, thetaAbs Φ m t ≤ C * (1 + (ideleNorm F t)⁻¹ ^ 2) * min 1 ((ideleNorm F t)⁻¹ ^ N))
    {χ : (AdeleRing (𝓞 F) F)ˣ →* ℂˣ} (hχu : IsUnitaryChar (𝓞 F) F χ) :
    ∫⁻ t in Ω, ∑' ξ : {ξ : Fin 2 → F // ξ ≠ 0},
        ‖Φ ((t : AdeleRing (𝓞 F) F) • Matrix.vecMul (rowOf F ξ.1) (m : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 F) F)))
          * ((χ t : ℂˣ) : ℂ) * ((ideleNorm F t : ℝ) : ℂ) ^ s‖ₑ ∂ν < ⊤ := by
  set σ : ℝ := s.re with hσ

  have hpt : ∀ t : (AdeleRing (𝓞 F) F)ˣ,
      (∑' ξ : {ξ : Fin 2 → F // ξ ≠ 0},
        ‖Φ ((t : AdeleRing (𝓞 F) F) • Matrix.vecMul (rowOf F ξ.1) (m : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 F) F)))
          * ((χ t : ℂˣ) : ℂ) * ((ideleNorm F t : ℝ) : ℂ) ^ s‖ₑ) =
        ENNReal.ofReal (thetaAbs Φ m t * (ideleNorm F t) ^ σ) := by
    intro t
    have hsub : Summable (fun ξ : {ξ : Fin 2 → F // ξ ≠ 0} =>
        ‖Φ ((t : AdeleRing (𝓞 F) F) • Matrix.vecMul (rowOf F ξ.1) (m : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 F) F)))‖) :=
      (hsum t).subtype _
    simp_rw [enorm_mul, ENNReal.tsum_mul_right]
    rw [ENNReal.ofReal_mul (thetaAbs_nonneg Φ m t), thetaAbs, ENNReal.ofReal_tsum_of_nonneg (fun _ => norm_nonneg _) hsub]
    simp_rw [ofReal_norm]
    have hχ1 : ‖((χ t : ℂˣ) : ℂ)‖ₑ = 1 := by rw [← ofReal_norm, hχu t, ENNReal.ofReal_one]
    rw [hχ1, mul_one, ← ofReal_norm, norm_norm_cpow]
  simp_rw [hpt]

  set G : (AdeleRing (𝓞 F) F)ˣ → ℝ := fun t =>
    if ideleNorm F t ≤ 1 then 2 * C * (ideleNorm F t) ^ (σ - 2) else 2 * C * (ideleNorm F t) ^ (σ - N) with hG
  have hle : ∀ t, thetaAbs Φ m t * (ideleNorm F t) ^ σ ≤ G t := by
    intro t
    have hx0 := ideleNorm_pos t
    by_cases ht : ideleNorm F t ≤ 1
    · rw [hG]; simp only; rw [if_pos ht]
      calc thetaAbs Φ m t * ideleNorm F t ^ σ ≤ 2 * C * (ideleNorm F t) ^ (-(2 : ℝ)) * ideleNorm F t ^ σ :=
            mul_le_mul_of_nonneg_right ((hb t).trans (majorant_lower hC hx0 ht N)) (Real.rpow_nonneg hx0.le _)
        _ = 2 * C * ideleNorm F t ^ (σ - 2) := by
            rw [mul_assoc, ← Real.rpow_add hx0]; congr 2; ring
    · rw [hG]; simp only; rw [if_neg ht]
      have ht' : 1 ≤ ideleNorm F t := (not_le.mp ht).le
      calc thetaAbs Φ m t * ideleNorm F t ^ σ ≤ 2 * C * (ideleNorm F t) ^ (-(N : ℝ)) * ideleNorm F t ^ σ :=
            mul_le_mul_of_nonneg_right ((hb t).trans (majorant_upper hC ht' N)) (Real.rpow_nonneg hx0.le _)
        _ = 2 * C * ideleNorm F t ^ (σ - N) := by
            rw [mul_assoc, ← Real.rpow_add hx0]; congr 2; ring
  have hmono : ∫⁻ t in Ω, ENNReal.ofReal (thetaAbs Φ m t * (ideleNorm F t) ^ σ) ∂ν ≤ ∫⁻ t in Ω, ENNReal.ofReal (G t) ∂ν :=
    lintegral_mono fun t => ENNReal.ofReal_le_ofReal (hle t)
  refine lt_of_le_of_lt hmono ?_

  have hcover : Ω ⊆ (Ω ∩ {t | ideleNorm F t ≤ 1}) ∪ (Ω ∩ {t | 1 ≤ ideleNorm F t}) := by
    intro t ht
    rcases le_total (ideleNorm F t) 1 with h | h
    · exact Or.inl ⟨ht, h⟩
    · exact Or.inr ⟨ht, h⟩
  refine lt_of_le_of_lt ((lintegral_mono_set hcover).trans (lintegral_union_le _ _ _)) ?_
  refine ENNReal.add_lt_top.mpr ⟨?_, ?_⟩
  ·
    have hk : 0 < σ - 2 := by linarith
    have hint := (integrableOn_pow_halves ν hΩ hk).2
    have hI : IntegrableOn (fun t => 2 * C * (ideleNorm F t) ^ (σ - 2)) (Ω ∩ {t | ideleNorm F t ≤ 1}) ν := by
      refine (hint.norm.const_mul (2 * C)).congr (ae_of_all _ fun t => ?_)
      show 2 * C * ‖((ideleNorm F t : ℝ) : ℂ) ^ ((σ - 2 : ℝ) : ℂ)‖ = 2 * C * ideleNorm F t ^ (σ - 2)
      rw [norm_norm_cpow, ofReal_re]
    have hae : ∀ᵐ t ∂ν.restrict (Ω ∩ {t | ideleNorm F t ≤ 1}),
        ENNReal.ofReal (G t) = ENNReal.ofReal (2 * C * (ideleNorm F t) ^ (σ - 2)) :=
      ae_restrict_of_forall_mem (hΩm.inter measurableSet_le_one) fun t ht => by
        have h1 : ideleNorm F t ≤ 1 := ht.2
        rw [hG]; simp only; rw [if_pos h1]
    rw [lintegral_congr_ae hae]
    exact hI.lintegral_lt_top
  ·
    have hk : 0 < (N : ℝ) - σ := by linarith
    have hint := (integrableOn_pow_halves ν hΩ hk).1
    have hI : IntegrableOn (fun t => 2 * C * (ideleNorm F t) ^ (σ - N)) (Ω ∩ {t | 1 ≤ ideleNorm F t}) ν := by
      refine (hint.norm.const_mul (2 * C)).congr (ae_of_all _ fun t => ?_)
      show 2 * C * ‖((ideleNorm F t : ℝ) : ℂ) ^ (-(((N : ℝ) - σ : ℝ) : ℂ))‖ = 2 * C * ideleNorm F t ^ (σ - N)
      rw [norm_norm_cpow, neg_re, ofReal_re, neg_sub]
    have hae : ∀ᵐ t ∂ν.restrict (Ω ∩ {t | 1 ≤ ideleNorm F t}),
        ENNReal.ofReal (G t) = ENNReal.ofReal (2 * C * (ideleNorm F t) ^ (σ - N)) :=
      ae_restrict_of_forall_mem (hΩm.inter measurableSet_one_le) fun t ht => by
        have h2 : 1 ≤ ideleNorm F t := ht.2
        rw [hG]; simp only
        by_cases h1 : ideleNorm F t ≤ 1
        · have heq : ideleNorm F t = 1 := le_antisymm h1 h2
          rw [if_pos h1, heq, Real.one_rpow, Real.one_rpow]
        · rw [if_neg h1]
    rw [lintegral_congr_ae hae]
    exact hI.lintegral_lt_top

end Bounds

section Pointwise

variable [MeasurableSpace (AdeleRing (𝓞 F) F)ˣ] [BorelSpace (AdeleRing (𝓞 F) F)ˣ]

def thetaDual (Φ' : (Fin 2 → AdeleRing (𝓞 F) F) → ℂ) (m : AdelicGL2 (𝓞 F) F) (u : (AdeleRing (𝓞 F) F)ˣ) : ℂ :=
  (((ideleNorm F (Matrix.GeneralLinearGroup.det m))⁻¹ : ℝ) : ℂ) *
    theta Φ' m (u * (Matrix.GeneralLinearGroup.det m)⁻¹)

def upB (ν₀ : Measure (AdeleRing (𝓞 F) F)ˣ) (Ω : Set (AdeleRing (𝓞 F) F)ˣ) (χ : (AdeleRing (𝓞 F) F)ˣ →* ℂˣ)
    (Φ' : (Fin 2 → AdeleRing (𝓞 F) F) → ℂ) (m : AdelicGL2 (𝓞 F) F) (s' : ℂ) : ℂ :=
  ∫ t in Ω ∩ {t | 1 ≤ ideleNorm F t}, thetaDual Φ' m t * ((χ t : ℂˣ) : ℂ)⁻¹ * ((ideleNorm F t : ℝ) : ℂ) ^ s' ∂ν₀

variable (ν₀ : Measure (AdeleRing (𝓞 F) F)ˣ) [ν₀.IsHaarMeasure]
variable {Ω : Set (AdeleRing (𝓞 F) F)ˣ}

variable [MeasurableSpace (AdeleRing (𝓞 F) F)] [BorelSpace (AdeleRing (𝓞 F) F)]
variable (μ₁ : Measure (AdeleRing (𝓞 F) F)) [μ₁.IsAddHaarMeasure] (hμ₁ : μ₁ (adelicBox F) = 1)
variable {ψ : AddChar (AdeleRing (𝓞 F) F) ℂ} (hψ : IsGlobalAddChar F ψ)
variable {μ ν : (AdeleRing (𝓞 F) F)ˣ →* ℂˣ}
variable (hμ : IsUnitaryChar (𝓞 F) F μ) (hν : IsUnitaryChar (𝓞 F) F ν)
variable (hμic : IsIdeleClassChar (𝓞 F) F μ) (hνic : IsIdeleClassChar (𝓞 F) F ν)
variable (hμc : Continuous fun x : (AdeleRing (𝓞 F) F)ˣ => ((μ x : ℂˣ) : ℂ))
variable (hνc : Continuous fun x : (AdeleRing (𝓞 F) F)ˣ => ((ν x : ℂˣ) : ℂ))
variable {Φ : (Fin 2 → AdeleRing (𝓞 F) F) → ℂ} (hΦ : Φ ∈ schwartzBruhat2 F)
variable (hα : ∀ x, 0 < ((moduleChar F x : ℝˣ) : ℝ))

end Pointwise

section Family

variable [MeasurableSpace (AdeleRing (𝓞 F) F)ˣ] [BorelSpace (AdeleRing (𝓞 F) F)ˣ]
variable (ν₀ : Measure (AdeleRing (𝓞 F) F)ˣ) [ν₀.IsHaarMeasure] {Ω : Set (AdeleRing (𝓞 F) F)ˣ}

end Family

section Assembly

variable [MeasurableSpace (AdeleRing (𝓞 F) F)ˣ] [BorelSpace (AdeleRing (𝓞 F) F)ˣ]

end Assembly

section Factor

variable (μ ν : (AdeleRing (𝓞 F) F)ˣ →* ℂˣ)

variable {μ ν}

end Factor

section Assembly2

variable [MeasurableSpace (AdeleRing (𝓞 F) F)ˣ] [BorelSpace (AdeleRing (𝓞 F) F)ˣ]
variable [MeasurableSpace (AdeleRing (𝓞 F) F)] [BorelSpace (AdeleRing (𝓞 F) F)]
variable (ν₀ : Measure (AdeleRing (𝓞 F) F)ˣ) (Ω : Set (AdeleRing (𝓞 F) F)ˣ)
variable (μ₁ : Measure (AdeleRing (𝓞 F) F))
variable (ψ : AddChar (AdeleRing (𝓞 F) F) ℂ) (μ ν : (AdeleRing (𝓞 F) F)ˣ →* ℂˣ) (Φ : (Fin 2 → AdeleRing (𝓞 F) F) → ℂ)

end Assembly2

end LanglandsTunnell.RankinSelberg.GodementAssembly
p2m_reactivate "P2MW.S_LanglandsTunnell_RankinSelberg_exists_forall_summable_norm_godementSection_bruhat_one_one_rat.LanglandsTunnell P2MW.S_LanglandsTunnell_RankinSelberg_exists_forall_summable_norm_godementSection_bruhat_one_one_rat.LanglandsTunnell.RankinSelberg P2MW.S_LanglandsTunnell_RankinSelberg_exists_forall_summable_norm_godementSection_bruhat_one_one_rat.LanglandsTunnell.RankinSelberg.GodementAssembly"
p2m_reactivate "P2MW.S_LanglandsTunnell_RankinSelberg_exists_forall_summable_norm_godementSection_bruhat_one_one_rat.LanglandsTunnell P2MW.S_LanglandsTunnell_RankinSelberg_exists_forall_summable_norm_godementSection_bruhat_one_one_rat.LanglandsTunnell.RankinSelberg"
p2m_reactivate "P2MW.S_LanglandsTunnell_RankinSelberg_exists_forall_summable_norm_godementSection_bruhat_one_one_rat.LanglandsTunnell"

end
p2m_reactivate "P2MW.S_LanglandsTunnell_RankinSelberg_exists_forall_summable_norm_godementSection_bruhat_one_one_rat.LanglandsTunnell P2MW.S_LanglandsTunnell_RankinSelberg_exists_forall_summable_norm_godementSection_bruhat_one_one_rat.LanglandsTunnell.RankinSelberg P2MW.S_LanglandsTunnell_RankinSelberg_exists_forall_summable_norm_godementSection_bruhat_one_one_rat.LanglandsTunnell.RankinSelberg.GodementAssembly"

theorem Ws46.summable_norm_of_summable_complex {ι : Type*} {f : ι → ℂ} (h : Summable f) :
    Summable (fun i => ‖f i‖) := by
  have hre : Summable fun i => (f i).re := Complex.reCLM.summable h
  have him : Summable fun i => (f i).im := Complex.imCLM.summable h
  have hre' := summable_abs_iff.mpr hre
  have him' := summable_abs_iff.mpr him
  refine Summable.of_nonneg_of_le (fun i => norm_nonneg _) (fun i => ?_) (hre'.add him')
  exact Complex.norm_le_abs_re_add_abs_im (f i)

attribute [local instance] NumberField.AdelicHaar.glBorel NumberField.AdelicHaar.borelSpace_glBorel
  NumberField.AdelicHaar.adeleBorel NumberField.AdelicHaar.borelSpace_adeleBorel
  NumberField.Idele.ideleBorel NumberField.Idele.borelSpace_ideleBorel

open MeasureTheory NumberField NumberField.AdelicHaar NumberField.AdelicLevel NumberField.AdelicBox NumberField.AdelicFourier IsDedekindDomain
open AutomorphicForm AutomorphicForm.WindowedSiegel AutomorphicForm.SiegelCovering AutomorphicForm.SiegelCoordinates
p2m_open "LanglandsTunnell P2MW.S_LanglandsTunnell_RankinSelberg_exists_forall_summable_norm_godementSection_bruhat_one_one_rat.LanglandsTunnell LanglandsTunnell.RankinSelberg P2MW.S_LanglandsTunnell_RankinSelberg_exists_forall_summable_norm_godementSection_bruhat_one_one_rat.LanglandsTunnell.RankinSelberg RSCarrier UnramifiedWhittaker"

open LanglandsTunnell.RankinSelberg.GodementAssembly in
theorem solution
    (c u d₁ d₂ : ℝ) (T : Finset (AdelicGL2 (𝓞 ℚ) ℚ))
    (S : Finset (HeightOneSpectrum (𝓞 ℚ)))
    (φ φ' : AdelicGL2 (𝓞 ℚ) ℚ → ℂ)
    (WA WA' FA : GL (Fin 2) ℝ → ℂ) (Wf Wf' Ff : finiteAdelicGL2Subgroup ℚ → ℂ)
    (Φ : (Fin 2 → AdeleRing (𝓞 ℚ) ℚ) → ℂ) (P : ℝ → ℝ) (x₀ : ℝ)
    (D : Set (AdelicGL2 (𝓞 ℚ) ℚ)) (e₁ e₂ cS uS : ℝ) (tS : Finset (AdelicGL2 (𝓞 ℚ) ℚ))
    (_hφc : Continuous φ) (_hφ'c : Continuous φ')
    (_hφd : IsRapidlyDecreasingOnSiegelSets ℚ φ) (_hφ'd : IsRapidlyDecreasingOnSiegelSets ℚ φ')
    (_hφG : ∀ (γ : GL (Fin 2) ℚ) (g : AdelicGL2 (𝓞 ℚ) ℚ), φ (globalPoints (𝓞 ℚ) ℚ γ * g) = φ g)
    (_hφ'G : ∀ (γ : GL (Fin 2) ℚ) (g : AdelicGL2 (𝓞 ℚ) ℚ), φ' (globalPoints (𝓞 ℚ) ℚ γ * g) = φ' g)
    (_hΦ : Φ ∈ schwartzBruhat2 ℚ)
    (_he₁ : 0 < e₁) (_he : e₁ < e₂) (_hcS : 0 < cS) (_hDm : MeasurableSet D)
    (_hDμ : adelicGLHaar (Fin 2) (𝓞 ℚ) ℚ D < ⊤)
    (_hDs : D ⊆ {g | TateGlobal.ideleNorm ℚ (Matrix.GeneralLinearGroup.det g) ∈ Set.Icc e₁ e₂})
    (_hDS : D ⊆ ⋃ t ∈ tS, (· * t) '' integralWindowedSiegelSet ℚ cS uS)
    (_hW : ∀ g : AdelicGL2 (𝓞 ℚ) ℚ,
      whittakerCoefficient ℚ (productionPinsOf ℚ (⋃ x ∈ T, (· * x) '' centreCutSiegelSet ℚ c u d₁ d₂)
            (fun N => levelOne (𝓞 ℚ) ℚ N ⊓ finiteAdelicGL2Subgroup ℚ) (fun v => heckeGen (𝓞 ℚ) ℚ v) (adelicBox ℚ)) NumberField.StandardAddChar.psiQ φ 1 g = WA (ratArchGL2 g) * Wf (finFactor g))
    (_hW' : ∀ g : AdelicGL2 (𝓞 ℚ) ℚ,
      whittakerCoefficient ℚ (productionPinsOf ℚ (⋃ x ∈ T, (· * x) '' centreCutSiegelSet ℚ c u d₁ d₂)
            (fun N => levelOne (𝓞 ℚ) ℚ N ⊓ finiteAdelicGL2Subgroup ℚ) (fun v => heckeGen (𝓞 ℚ) ℚ v) (adelicBox ℚ)) NumberField.StandardAddChar.psiQ⁻¹ φ' 1 g = WA' (ratArchGL2 g) * Wf' (finFactor g))
    (_hΦsplit : ∀ g : AdelicGL2 (𝓞 ℚ) ℚ, Φ (bottomRowVec ℚ g 1) = FA (ratArchGL2 g) * Ff (finFactor g))
    (_hFA : ∀ g : GL (Fin 2) ℝ, FA g = Complex.exp (-(Real.pi *
        (((g : Matrix (Fin 2) (Fin 2) ℝ) 1 0) ^ 2 + ((g : Matrix (Fin 2) (Fin 2) ℝ) 1 1) ^ 2) : ℝ)))
    (_hT : ∀ (a₁ a₂ : ℝ) (h₁ : a₁ ≠ 0) (h₂ : 0 < a₂),
      WA (upperUnit a₁ 0 a₂ h₁ h₂.ne') * WA' (upperUnit a₁ 0 a₂ h₁ h₂.ne') = ((P (a₁ / a₂) : ℝ) : ℂ))
    (_hP0 : ∀ y : ℝ, 0 ≤ P y)
    (_hPint : ∀ σ' : ℝ, x₀ < σ' → Integrable (fun y : ℝ => P y * |y| ^ (σ' - 2)))
    (_hWfm : Measurable Wf) (_hWf'm : Measurable Wf') (_hFfm : Measurable Ff)
    (_harch : @Measurable (GL (Fin 2) ℝ) ℂ (borel _) _ WA ∧ @Measurable (GL (Fin 2) ℝ) ℂ (borel _) _ WA' ∧ Measurable P ∧
      (∀ n ∈ realUnipotent, ∀ g : GL (Fin 2) ℝ, WA (n * g) * WA' (n * g) = WA g * WA' g) ∧
      (∀ κ' ∈ rowIsometrySubgroup ℝ, Matrix.GeneralLinearGroup.det κ' = 1 →
        ∀ g : GL (Fin 2) ℝ, WA (g * κ') * WA' (g * κ') = WA g * WA' g))
    (ϖ : ∀ v : HeightOneSpectrum (𝓞 ℚ), v.adicCompletionIntegers ℚ)
    (hπ : ∀ v : HeightOneSpectrum (𝓞 ℚ), v ∉ S →
      algebraMap (v.adicCompletionIntegers ℚ) (v.adicCompletion ℚ) (ϖ v) ≠ 0)
    (lam om lam' om' : HeightOneSpectrum (𝓞 ℚ) → ℂ) (κ : ℝ)
    (_hfin :
      (∀ v : HeightOneSpectrum (𝓞 ℚ), v ∉ S →
        Valued.v (algebraMap (v.adicCompletionIntegers ℚ) (v.adicCompletion ℚ) (ϖ v)) = WithZero.exp (-1 : ℤ)) ∧
      (∀ v : HeightOneSpectrum (𝓞 ℚ), v ∉ S →
        ‖lam v‖ ≤ ((Ideal.absNorm v.asIdeal : ℕ) : ℝ) ^ κ ∧ ‖om v‖ ≤ ((Ideal.absNorm v.asIdeal : ℕ) : ℝ) ^ κ ∧
        ‖lam' v‖ ≤ ((Ideal.absNorm v.asIdeal : ℕ) : ℝ) ^ κ ∧ ‖om' v‖ ≤ ((Ideal.absNorm v.asIdeal : ℕ) : ℝ) ^ κ) ∧
      (∀ (n : RSCarrier.finUnipotent) (g : finiteAdelicGL2Subgroup ℚ),
        Wf ((n : finiteAdelicGL2Subgroup ℚ) * g) * (Wf' ((n : finiteAdelicGL2Subgroup ℚ) * g) * Ff ((n : finiteAdelicGL2Subgroup ℚ) * g)) =
          Wf g * (Wf' g * Ff g)) ∧
      (∀ v : HeightOneSpectrum (𝓞 ℚ), v ∉ S → ∃ ψ : AddChar (v.adicCompletion ℚ) ℂ,
        (∀ r : v.adicCompletionIntegers ℚ, ψ (algebraMap (v.adicCompletionIntegers ℚ) (v.adicCompletion ℚ) r) = 1) ∧
        (∃ r : v.adicCompletionIntegers ℚ,
          ψ (algebraMap (v.adicCompletionIntegers ℚ) (v.adicCompletion ℚ) r /
            algebraMap (v.adicCompletionIntegers ℚ) (v.adicCompletion ℚ) (ϖ v)) ≠ 1) ∧
        ∀ (x : v.adicCompletion ℚ) (g : AdelicGL2 (𝓞 ℚ) ℚ),
          Wf (finFactor (placeEmbed ℚ v (unipotent x) * g)) = ψ x * Wf (finFactor g)) ∧
      (∀ v : HeightOneSpectrum (𝓞 ℚ), v ∉ S → ∀ (x : GL (Fin 2) (v.adicCompletion ℚ)) (g : AdelicGL2 (𝓞 ℚ) ℚ),
        x ∈ AdelicDock.localLevelOne (𝓞 ℚ) ℚ v ⊤ → Wf (finFactor (g * placeEmbed ℚ v x)) = Wf (finFactor g)) ∧
      (∀ v : HeightOneSpectrum (𝓞 ℚ), v ∉ S → ∀ (x : GL (Fin 2) (v.adicCompletion ℚ)) (g : AdelicGL2 (𝓞 ℚ) ℚ),
        x ∈ AdelicDock.localLevelOne (𝓞 ℚ) ℚ v ⊤ →
          Wf' (finFactor (g * placeEmbed ℚ v x)) * Ff (finFactor (g * placeEmbed ℚ v x)) = Wf' (finFactor g) * Ff (finFactor g)) ∧
      (∀ v : HeightOneSpectrum (𝓞 ℚ), ∀ hv : v ∉ S, ∀ (g : AdelicGL2 (𝓞 ℚ) ℚ) (m n : ℤ), localAt ℚ v g = 1 →
        Wf (finFactor (g * placeEmbed ℚ v
              (diagZ (algebraMap (v.adicCompletionIntegers ℚ) (v.adicCompletion ℚ) (ϖ v)) (hπ v hv) m *
                scalarPi (algebraMap (v.adicCompletionIntegers ℚ) (v.adicCompletion ℚ) (ϖ v)) (hπ v hv) ^ n))) *
          (Wf' (finFactor (g * placeEmbed ℚ v
              (diagZ (algebraMap (v.adicCompletionIntegers ℚ) (v.adicCompletion ℚ) (ϖ v)) (hπ v hv) m *
                scalarPi (algebraMap (v.adicCompletionIntegers ℚ) (v.adicCompletion ℚ) (ϖ v)) (hπ v hv) ^ n))) *
            Ff (finFactor (g * placeEmbed ℚ v
              (diagZ (algebraMap (v.adicCompletionIntegers ℚ) (v.adicCompletion ℚ) (ϖ v)) (hπ v hv) m *
                scalarPi (algebraMap (v.adicCompletionIntegers ℚ) (v.adicCompletion ℚ) (ϖ v)) (hπ v hv) ^ n)))) =
        (if 0 ≤ m ∧ 0 ≤ n then
          (om v * om' v) ^ n.toNat *
            heckeRecursionSeq ((Ideal.absNorm v.asIdeal : ℕ) : ℂ) (lam v) (om v) m.toNat *
            heckeRecursionSeq ((Ideal.absNorm v.asIdeal : ℕ) : ℂ) (lam' v) (om' v) m.toNat
         else 0) * (Wf (finFactor g) * (Wf' (finFactor g) * Ff (finFactor g)))))
    (_hsupp :
      (∃ (Cpt : Set (finiteAdelicGL2Subgroup ℚ)) (B₀ : ℝ), IsCompact Cpt ∧
        (∀ g : finiteAdelicGL2Subgroup ℚ, ‖Wf g * (Wf' g * Ff g)‖ ≤ B₀) ∧
        ∀ g : finiteAdelicGL2Subgroup ℚ,
          (∀ v : HeightOneSpectrum (𝓞 ℚ), v ∉ S →
            ∃ n' ∈ (AutomorphicForm.unipotentGL2Hom (R := v.adicCompletion ℚ)).range,
              ∃ k' ∈ AdelicDock.localLevelOne (𝓞 ℚ) ℚ v ⊤, localAt ℚ v (g : AdelicGL2 (𝓞 ℚ) ℚ) = n' * k') →
          Wf g * (Wf' g * Ff g) ≠ 0 →
            ∃ (n : RSCarrier.finUnipotent) (h : finiteAdelicGL2Subgroup ℚ), h ∈ Cpt ∧
              ∀ v : HeightOneSpectrum (𝓞 ℚ), v ∈ S →
                localAt ℚ v ((((n : finiteAdelicGL2Subgroup ℚ) * g : finiteAdelicGL2Subgroup ℚ)) : AdelicGL2 (𝓞 ℚ) ℚ) =
                  localAt ℚ v (h : AdelicGL2 (𝓞 ℚ) ℚ)))
    :
    letI : MeasurableSpace (GL (Fin 2) ℝ) := borel _
    ∃ σd : ℝ, ∀ s : ℂ, σd < s.re →
      ∀ (ν₀ : Measure (AdeleRing (𝓞 ℚ) ℚ)ˣ) [ν₀.IsHaarMeasure]
        (μf : Measure (finiteAdelicGL2Subgroup ℚ)) [μf.IsHaarMeasure]
        (μNArch : Measure realUnipotent) [μNArch.IsHaarMeasure]
        (μNFin : Measure finUnipotent) [μNFin.IsHaarMeasure],
      (∀ g ∈ D, Summable fun ξ : ℚ =>
        ‖godementSection ℚ ν₀ 1 1 (moduleChar ℚ) (moduleChar_pos ℚ) Φ (s - 1 / 2)
          (adelicWeyl (𝓞 ℚ) ℚ * unipotentGL2 (algebraMap ℚ (AdeleRing (𝓞 ℚ) ℚ) ξ) * g)‖) := by
  refine ⟨1, fun s hs ν₀ _ μf _ μNArch _ μNFin _ g _ => ?_⟩

  obtain ⟨Ω, hΩm, hΩall⟩ :=
    NumberField.TateGlobal.exists_measurableSet_forall_isFundamentalDomain_range_unitsMap_algebraMap ℚ
  have hΩ : IsFundamentalDomain (principalUnits ℚ) Ω ν₀ := hΩall ν₀
  have hΦc : Continuous Φ :=
    (NumberField.AdelicFourier.continuous_integrable_comp_vecMul_mem_and_bottomRowVec_mem_schwartzBruhat_of_mem_schwartzBruhat2
      ℚ Φ _hΦ).1
  have TPΦ := NumberField.AdelicFourier.exists_forall_tsum_norm_apply_smul_vecMul_le_and_continuous_tsum_of_mem_schwartzBruhat2 ℚ _hΦ
  have hχu : IsUnitaryChar (𝓞 ℚ) ℚ ((1 : (AdeleRing (𝓞 ℚ) ℚ)ˣ →* ℂˣ) * 1⁻¹) := fun x => by simp
  set s' : ℂ := s - 1 / 2 with hs'
  have hre : 2 < (2 * s' + 1).re := by
    rw [hs']; simp; linarith
  have hreN : (2 * s' + 1).re < ((⌈(2 * s' + 1).re⌉₊ + 1 : ℕ) : ℝ) := by
    have := Nat.le_ceil ((2 * s' + 1).re); push_cast; linarith
  obtain ⟨C₁, hC₁, hb₁⟩ := TPΦ.1 {g} isCompact_singleton (⌈(2 * s' + 1).re⌉₊ + 1)
  have habs := lintegral_thetaAbs_lt_top ν₀ hΩ hΩm hC₁ hre hreN
    (fun t => (hb₁ g (Set.mem_singleton g) t).1) (fun t => (hb₁ g (Set.mem_singleton g) t).2) hχu
  have hU := AutomorphicForm.summable_godementSection_and_bruhatSeries_eq_mul_setIntegral_tsum_of_lintegral_tsum_enorm_lt_top
    ℚ ν₀ Ω hΩ 1 1 (fun _ => rfl) (fun _ => rfl)
    (by simp only [MonoidHom.one_apply, Units.val_one]; exact continuous_const)
    (by simp only [MonoidHom.one_apply, Units.val_one]; exact continuous_const)
    (moduleChar ℚ) (moduleChar_pos ℚ) Φ hΦc s' g habs
  exact Ws46.summable_norm_of_summable_complex hU.1
