module
public import Definitions.Def_LanglandsTunnell_StandardLocalConstantsAt
public import Theorems.Thm_LanglandsTunnell_TateLocal_tateFourier_indicator_setOf_valued_sub_le
public import Theorems.Thm_LanglandsTunnell_TateLocal_modulus_adicCompletion_eq_nnnorm
public import Theorems.Thm_LanglandsTunnell_TateLocal_forall_eq_one_and_exists_ne_one_of_addCharLevel
public import Theorems.Thm_LanglandsTunnell_TateLocal_psiLocal_eq_one_of_mem_integers
public import Theorems.Thm_LanglandsTunnell_TateLocal_psiLocal_ne_one
public import Theorems.Thm_LanglandsTunnell_TateLocal_setIntegral_addChar_mul_charExt_eq_zero_of_valued_ne
public import Theorems.Thm_LanglandsTunnell_TateLocal_setIntegral_addChar_mul_charExt_mul_setIntegral_inv_mul_pow_eq
public import Theorems.Thm_LanglandsTunnell_TateLocal_localZeta_tateFourier_stdTestFunAt
public import Theorems.Thm_LanglandsTunnell_TateLocal_localZeta_stdTestFunAt_eq_real_image_higherUnitsAt
public import Theorems.Thm_LanglandsTunnell_TateLocal_selfDualHaarAt_real_image_higherUnitsAt
public import Theorems.Thm_LanglandsTunnell_TateLocal_selfDualHaarAt_real_integers_mul_real_setOf_valued_le_exp_addCharLevel
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.NormNum
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_LanglandsTunnell_TateLocal_tsum_mul_setIntegral_psiLocal_neg_mul_charExt_eq_mul_charExt_sq_mul_stdRootNumberAt_sq
attribute [-instance] instFiniteResidueFieldAdicCompletionRingOfIntegersWithZeroMultiplicativeInt_definitions NumberField.instCompactSpaceAdicCompletionIntegers Rat.adicCompletion.locallyCompactSpace NumberField.instFiniteResidueFieldAdicCompletionIntegers instWeaklyLocallyCompactSpaceAdicCompletionRingOfIntegers_definitions instLocallyCompactSpaceAdicCompletionRingOfIntegers_definitions IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsDiscreteValuationRingSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.adicCompletion.instDimensionLEOneSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.instLiesOverSubtypeAdicCompletionMemValuationSubringAdicCompletionIntegersCompletionIdealAsIdeal IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsPrincipalIdealRingSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsDiscreteValuationRingSubtypeMemSubringIntegerWithZeroMultiplicativeInt_definitions IsDedekindDomain.HeightOneSpectrum.instIsRankOneDiscreteWithZeroMultiplicativeIntAdicCompletionV_definitions instCountableOfNumberField_definitions IsDedekindDomain.HeightOneSpectrum.Extension.instAlgebraSubtypeAdicCompletionMemValuationSubringAdicCompletionIntegersValEqUnder IsDedekindDomain.HeightOneSpectrum.Extension.instAlgebraSubtypeAdicCompletionMemValuationSubringAdicCompletionIntegersValEqUnder_1 IsDedekindDomain.HeightOneSpectrum.instMulActionHomClassAlgHomTensorProductAdicCompletionForallValEqUnder_definitions IsDedekindDomain.HeightOneSpectrum.Extension.instAlgebraAdicCompletionValEqUnder IsDedekindDomain.HeightOneSpectrum.adicCompletion.instFiniteForallValEqUnderOfFiniteDimensional_definitions IsDedekindDomain.HeightOneSpectrum.instIsBiscalarSubtypeAdicCompletionMemValuationSubringAdicCompletionIntegersTensorProductCoeAlgHomTensorAdicCompletionIntegersTo IsDedekindDomain.HeightOneSpectrum.Extension.instContinuousSMulAdicCompletionValEqUnder IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsModuleTopology IsDedekindDomain.HeightOneSpectrum.Extension.instFiniteSubtypeAdicCompletionMemValuationSubringAdicCompletionIntegersValEqUnderOfFiniteDimensional IsDedekindDomain.HeightOneSpectrum.adicCompletion.instFiniteValEqUnderOfFiniteDimensional_definitions instIsBiscalarTensorProductCoeAlgHomBaseChange_of_algebraMap IsDedekindDomain.HeightOneSpectrum.instIsScalarTowerSubtypeAdicCompletionMemValuationSubringAdicCompletionIntegersValEqUnder_definitions IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsModuleTopologyPi Submodule.instIsTopologicalModuleSubtypeMem Pi.instTopologicalModule IsTopologicalModule.toContinuousSMul IsTopologicalModule.toContinuousAdd instFunLike SemialgHomClass.toSemilinearMapClass instCoeTCSemialgHom SemialgHomClass.toRingHomClass SemialgHomClass.instSemialgHom
attribute [-simp] SemialgHom.baseChange_of_algebraMap_tmul_left SemialgHom.baseChangeRightOfAlgebraMap_apply Pi.semialgHomPi_apply Pi.semialgHom_apply Module.Basis.rightBaseChange_apply LinearEquiv.coe_mulLeft LinearEquiv.coe_mulRight WithVal.semialgebraMap_toFun_ofVal Module.Basis.rightBaseChange_repr IsDedekindDomain.HeightOneSpectrum.adicCompletionIntegers.tensorCoe_tmul IsDedekindDomain.HeightOneSpectrum.tensorAdicCompletionIntegersTo_tmul SemialgHom.baseChangeRightOfAlgebraMap_coe IsDedekindDomain.HeightOneSpectrum.adicCompletion.integerBaseChangeLinearEquiv_tmul_apply SemialgHom.baseChange_of_algebraMap_tmul_right IsLocalization.map_moduleTensorEquiv_symm_tmul IsLocalization.leftModuleTensorEquiv_apply IsLocalization.moduleLid_symm_apply IsLocalization.leftModuleTensorEquiv_symm_apply IsLocalization.map_moduleTensorEquiv_tmul IsModuleTopology.continuousLinearEquiv_apply AlgEquiv.extendScalars_symm_apply IsModuleTopology.Module.Basis.equivFun_homeo_symm_apply IsModuleTopology.Module.Basis.equivFun_homeo_apply IsModuleTopology.continuousAlgEquivOfIsBiscalar_apply AlgEquiv.extendScalars_apply IsModuleTopology.continuousLinearEquiv_symm_apply SemialgHom.restrictScalars_toFun SemialgHom.mk.sizeOf_spec SemialgHom.mk.injEq SemialgHom.coe_coe coe_mk TensorProduct.RightActions.smul_def TensorProduct.RightActions.Module.TensorProduct.comm_symm_apply_tmul TensorProduct.RightActions.LinearMap.baseChange_id TensorProduct.RightActions.algebraMap_eval TensorProduct.RightActions.Module.TensorProduct.comm_apply_tmul TensorProduct.RightActions.Algebra.TensorProduct.comm_symm_apply_tmul TensorProduct.RightActions.Algebra.TensorProduct.comm_apply_tmul

set_option autoImplicit false

open IsDedekindDomain NumberField NumberField.AdelicLevel NumberField.StandardAddChar

open MeasureTheory

noncomputable section

open MeasureTheory IsDedekindDomain NumberField NumberField.AdelicLevel NumberField.StandardAddChar
open scoped NNReal ENNReal Pointwise

namespace LanglandsTunnell
p2m_export "LanglandsTunnell" "TateLocal.forall_eq_one_and_exists_ne_one_of_addCharLevel TateLocal.psiLocal_eq_one_of_mem_integers TateLocal.psiLocal_ne_one TateLocal.setIntegral_addChar_mul_charExt_eq_zero_of_valued_ne TateLocal.setIntegral_addChar_mul_charExt_mul_setIntegral_inv_mul_pow_eq TateLocal.localZeta_tateFourier_stdTestFunAt TateLocal.localZeta_stdTestFunAt_eq_real_image_higherUnitsAt TateLocal.selfDualHaarAt_real_image_higherUnitsAt TateLocal.selfDualHaarAt_real_integers_mul_real_setOf_valued_le_exp_addCharLevel TateLocal.measureReal_setOf_valued_le_exp"
namespace TateLocal
p2m_export "LanglandsTunnell.TateLocal" "addCharLevel localBorel borelSpace_localBorel integersPositiveCompacts selfDualHaarAt stdTestFunAt stdRootNumberAt higherUnitsAt mem_higherUnitsAt_iff HasConductorExponentAt hasConductorExponentAt_unique localEpsilonAt localEpsilonAt_of_not_hasConductorExponentAt_zero modulus modulus_coe_units tateFourier charExt charExt_zero charExt_of_ne_zero localGammaAt tateFourier_indicator_setOf_valued_sub_le modulus_adicCompletion_eq_nnnorm forall_eq_one_and_exists_ne_one_of_addCharLevel psiLocal_eq_one_of_mem_integers psiLocal_ne_one setIntegral_addChar_mul_charExt_eq_zero_of_valued_ne setIntegral_addChar_mul_charExt_mul_setIntegral_inv_mul_pow_eq localZeta_tateFourier_stdTestFunAt localZeta_stdTestFunAt_eq_real_image_higherUnitsAt selfDualHaarAt_real_image_higherUnitsAt selfDualHaarAt_real_integers_mul_real_setOf_valued_le_exp_addCharLevel measureReal_setOf_valued_le_exp"
namespace Ws47Ramified
p2m_open "LanglandsTunnell.TateLocal LanglandsTunnell"

section Generic

theorem preimage_mul_left_eq_smul {F : Type*} [Field F] (u : Fˣ) (s : Set F) :
    (fun x => (u : F) * x) ⁻¹' s = u⁻¹ • s := by
  ext x
  rw [Set.mem_preimage, Set.mem_smul_set_iff_inv_smul_mem, inv_inv, Units.smul_def, smul_eq_mul]

theorem charExt_units_mul {F : Type*} [Field F] (χ : Fˣ →* ℂˣ) (u : Fˣ) (y : F) :
    charExt χ ((u : F) * y) = (χ u : ℂ) * charExt χ y := by
  by_cases hy : y = 0
  · simp [hy]
  · have hne : (u : F) * y ≠ 0 := mul_ne_zero u.ne_zero hy
    rw [charExt_of_ne_zero χ hne, charExt_of_ne_zero χ hy, ← Units.val_mul, ← map_mul]
    congr 2
    ext
    simp

variable {F : Type*} [Field F] [TopologicalSpace F] [IsTopologicalRing F] [LocallyCompactSpace F]
  [MeasurableSpace F] [BorelSpace F]

theorem map_mul_left_eq_smul (μ : Measure F) [μ.IsAddHaarMeasure] [μ.Regular] (u : Fˣ) :
    Measure.map (fun x => (u : F) * x) μ = ((modulus (u : F) : ℝ≥0∞)⁻¹) • μ := by
  ext s hs
  rw [Measure.map_apply (measurable_const_mul _) hs, preimage_mul_left_eq_smul,
    Measure.smul_apply, smul_eq_mul, ← distribHaarChar_mul μ u⁻¹ s, map_inv, modulus_coe_units,
    ENNReal.coe_inv distribHaarChar_pos.ne']

theorem map_mul_left_of_modulus_eq_one (μ : Measure F) [μ.IsAddHaarMeasure] [μ.Regular] {u : Fˣ}
    (hu : modulus (u : F) = 1) : Measure.map (fun x => (u : F) * x) μ = μ := by
  rw [map_mul_left_eq_smul μ u, hu, ENNReal.coe_one, inv_one, one_smul]

theorem integral_comp_mul_left_of_modulus_eq_one (μ : Measure F) [μ.IsAddHaarMeasure] [μ.Regular]
    {u : Fˣ} (hu : modulus (u : F) = 1) (Φ : F → ℂ) :
    ∫ y, Φ y ∂μ = ∫ y, Φ ((u : F) * y) ∂μ := by
  calc ∫ y, Φ y ∂μ = ∫ y, Φ y ∂(Measure.map (fun x => (u : F) * x) μ) := by
        rw [map_mul_left_of_modulus_eq_one μ hu]
    _ = ∫ y, Φ ((u : F) * y) ∂μ := by
        rw [← MeasurableEquiv.coe_mulLeft₀ u.ne_zero, integral_map_equiv]; rfl

theorem setIntegral_comp_mul_left_of_modulus_eq_one (μ : Measure F) [μ.IsAddHaarMeasure] [μ.Regular]
    {u : Fˣ} (hu : modulus (u : F) = 1) (Φ : F → ℂ) {S : Set F} (hS : MeasurableSet S) :
    ∫ y in S, Φ y ∂μ = ∫ y in (fun y => (u : F) * y) ⁻¹' S, Φ ((u : F) * y) ∂μ := by
  have hpre : MeasurableSet ((fun y => (u : F) * y) ⁻¹' S) := (measurable_const_mul (u : F)) hS
  rw [← integral_indicator hS, ← integral_indicator hpre,
    integral_comp_mul_left_of_modulus_eq_one μ hu (S.indicator Φ)]
  congr 1

end Generic

section Kv

variable {K : Type} [Field K] [NumberField K] (v : HeightOneSpectrum (𝓞 K))

theorem valued_uniformizerUnit_zpow (m : ℤ) :
    Valued.v ((uniformizerUnit K v ^ m : (v.adicCompletion K)ˣ) : v.adicCompletion K)
      = WithZero.exp (-m) := by
  rw [Units.val_zpow_eq_zpow_val, map_zpow₀, valued_uniformizerUnit, ← WithZero.exp_zsmul]
  congr 1
  simp

theorem norm_eq_zpow_of_valued {x : v.adicCompletion K} {m : ℤ} (hx : Valued.v x = WithZero.exp m) :
    ‖x‖ = (Ideal.absNorm v.asIdeal : ℝ) ^ m := by
  rw [NumberField.FinitePlace.norm_def, hx,
    show (WithZero.exp m) = ((Multiplicative.ofAdd m : Multiplicative ℤ) : WithZero (Multiplicative ℤ))
      from rfl,
    WithZeroMulInt.toNNReal_neg_apply _ WithZero.coe_ne_zero, WithZero.unzero_coe, toAdd_ofAdd,
    NNReal.coe_zpow, NNReal.coe_natCast]

theorem coe_modulus_of_valued {x : v.adicCompletion K} {m : ℤ} (hx : Valued.v x = WithZero.exp m) :
    (modulus x : ℝ) = (Ideal.absNorm v.asIdeal : ℝ) ^ m := by
  rw [modulus_adicCompletion_eq_nnnorm K v x, coe_nnnorm, norm_eq_zpow_of_valued v hx]

theorem modulus_eq_one_of_valued {u : v.adicCompletion K} (hu : Valued.v u = 1) : modulus u = 1 := by
  rw [← NNReal.coe_inj, NNReal.coe_one, coe_modulus_of_valued v (m := 0) (by rw [hu, WithZero.exp_zero]),
    zpow_zero]

theorem valued_neg_one : Valued.v (-1 : v.adicCompletion K) = 1 := by
  rw [Valuation.map_neg, map_one]

theorem isClosed_ball (k : ℤ) : IsClosed {x : v.adicCompletion K | Valued.v x ≤ WithZero.exp k} := by
  have ht : ((uniformizerUnit K v ^ (-k) : (v.adicCompletion K)ˣ) : v.adicCompletion K) ≠ 0 :=
    Units.ne_zero _
  have h := isClosed_setOf_valued_le v _ ht
  rw [valued_uniformizerUnit_zpow, neg_neg] at h
  exact h

theorem isOpen_ball (k : ℤ) : IsOpen {x : v.adicCompletion K | Valued.v x ≤ WithZero.exp k} := by
  have ht : ((uniformizerUnit K v ^ (-k) : (v.adicCompletion K)ˣ) : v.adicCompletion K) ≠ 0 :=
    Units.ne_zero _
  have h := isOpen_setOf_valued_le v _ ht
  rw [valued_uniformizerUnit_zpow, neg_neg] at h
  exact h

theorem units_set_eq_diff :
    {u : v.adicCompletion K | Valued.v u = 1}
      = {y : v.adicCompletion K | Valued.v y ≤ WithZero.exp (-(0 : ℤ))}
          \ {y : v.adicCompletion K | Valued.v y ≤ WithZero.exp (-(1 : ℤ))} := by
  ext y
  simp only [Set.mem_setOf_eq, Set.mem_diff, neg_zero]
  constructor
  · intro hy
    refine ⟨by rw [hy, WithZero.exp_zero], fun h => ?_⟩
    rw [hy, ← WithZero.exp_zero, WithZero.exp_le_exp] at h
    omega
  · rintro ⟨h1, h2⟩
    have hne : Valued.v y ≠ 0 := fun h0 => h2 (by rw [h0]; exact zero_le')
    obtain ⟨m, hm⟩ : ∃ m : ℤ, Valued.v y = WithZero.exp m := ⟨_, (WithZero.exp_log hne).symm⟩
    rw [hm, WithZero.exp_le_exp] at h1 h2
    rw [hm, ← WithZero.exp_zero]
    congr 1
    omega

theorem isClosed_units_set : IsClosed {u : v.adicCompletion K | Valued.v u = 1} := by
  rw [units_set_eq_diff]
  exact (isClosed_ball v _).sdiff (isOpen_ball v _)

theorem measurableSet_units_set [MeasurableSpace (v.adicCompletion K)] [BorelSpace (v.adicCompletion K)] :
    MeasurableSet {u : v.adicCompletion K | Valued.v u = 1} :=
  (isClosed_units_set v).measurableSet

theorem preimage_mul_units_set {c : v.adicCompletion K} (hc : Valued.v c = 1) :
    (fun y => c * y) ⁻¹' {u : v.adicCompletion K | Valued.v u = 1} = {u : v.adicCompletion K | Valued.v u = 1} := by
  ext y
  simp only [Set.mem_preimage, Set.mem_setOf_eq, map_mul, hc, one_mul]

theorem isAddHaarMeasure_selfDualHaarAt :
    letI := localBorel K v
    (selfDualHaarAt K v).IsAddHaarMeasure := by
  letI := localBorel K v
  haveI : BorelSpace (v.adicCompletion K) := borelSpace_localBorel K v
  set c : ℝ≥0 := (Ideal.absNorm v.asIdeal : ℝ≥0) ^ (-(addCharLevel (psiLocal K v) : ℝ) / 2) with hc
  have hc0 : c ≠ 0 := by
    rw [hc]
    exact (NNReal.rpow_pos (by exact_mod_cast Nat.pos_of_ne_zero (Ideal.absNorm_eq_zero_iff.not.mpr v.ne_bot))).ne'
  have hdef : selfDualHaarAt K v = (c : ℝ≥0∞) • Measure.addHaarMeasure (integersPositiveCompacts K v) := rfl
  rw [hdef]
  exact Measure.IsAddHaarMeasure.smul _ (by exact_mod_cast hc0) ENNReal.coe_ne_top

end Kv

end LanglandsTunnell.TateLocal.Ws47Ramified

end

section ShellSmall
open MeasureTheory IsDedekindDomain NumberField NumberField.AdelicLevel NumberField.StandardAddChar
p2m_open "LanglandsTunnell.TateLocal P2MW.S_LanglandsTunnell_TateLocal_tsum_mul_setIntegral_psiLocal_neg_mul_charExt_eq_mul_charExt_sq_mul_stdRootNumberAt_sq.LanglandsTunnell.TateLocal P2MW.S_LanglandsTunnell_TateLocal_tsum_mul_setIntegral_psiLocal_neg_mul_charExt_eq_mul_charExt_sq_mul_stdRootNumberAt_sq.LanglandsTunnell.TateLocal.Ws47Ramified"
open scoped NNReal ENNReal

variable {K : Type} [Field K] [NumberField K] (v : HeightOneSpectrum (𝓞 K))

end ShellSmall

section ShellLarge
open MeasureTheory IsDedekindDomain NumberField NumberField.AdelicLevel NumberField.StandardAddChar
p2m_open "LanglandsTunnell.TateLocal P2MW.S_LanglandsTunnell_TateLocal_tsum_mul_setIntegral_psiLocal_neg_mul_charExt_eq_mul_charExt_sq_mul_stdRootNumberAt_sq.LanglandsTunnell.TateLocal P2MW.S_LanglandsTunnell_TateLocal_tsum_mul_setIntegral_psiLocal_neg_mul_charExt_eq_mul_charExt_sq_mul_stdRootNumberAt_sq.LanglandsTunnell.TateLocal.Ws47Ramified"
open scoped NNReal ENNReal

variable {K : Type} [Field K] [NumberField K] (v : HeightOneSpectrum (𝓞 K))

end ShellLarge

open MeasureTheory IsDedekindDomain NumberField NumberField.StandardAddChar
p2m_open "LanglandsTunnell.TateLocal P2MW.S_LanglandsTunnell_TateLocal_tsum_mul_setIntegral_psiLocal_neg_mul_charExt_eq_mul_charExt_sq_mul_stdRootNumberAt_sq.LanglandsTunnell.TateLocal P2MW.S_LanglandsTunnell_TateLocal_tsum_mul_setIntegral_psiLocal_neg_mul_charExt_eq_mul_charExt_sq_mul_stdRootNumberAt_sq.LanglandsTunnell.TateLocal.Ws47Ramified"

namespace Ws47
namespace Shell

variable {K : Type} [Field K] [NumberField K] (v : HeightOneSpectrum (𝓞 K))

theorem hasConductorExponentAt_of_eq_inv {χ χ' : (v.adicCompletion K)ˣ →* ℂˣ} {f : ℕ}
    (hχ : HasConductorExponentAt K v χ f)
    (hχ' : ∀ u : (v.adicCompletion K)ˣ, Valued.v (u : v.adicCompletion K) = 1 → χ' u = (χ u)⁻¹) :
    HasConductorExponentAt K v χ' f := by
  refine ⟨fun u hu => ?_, fun m hm => ?_⟩
  · rw [hχ' u hu.1, hχ.1 u hu, inv_one]
  · obtain ⟨u, hu, hne⟩ := hχ.2 m hm
    exact ⟨u, hu, by rw [hχ' u hu.1]; exact fun h => hne (inv_eq_one.mp h)⟩

private theorem _root_.Ws47.Shell.valued_zpow_mul (ϖ : v.adicCompletionIntegers K)
    (hϖ : Valued.v (algebraMap (v.adicCompletionIntegers K) (v.adicCompletion K) ϖ) = WithZero.exp (-1 : ℤ))
    {y : v.adicCompletion K} {e : ℤ} (hy : Valued.v y = WithZero.exp e) (m : ℤ) :
    Valued.v (algebraMap (v.adicCompletionIntegers K) (v.adicCompletion K) ϖ ^ m * y) = WithZero.exp (e - m) := by
  rw [map_mul, map_zpow₀, hϖ, hy, ← WithZero.exp_zsmul, ← WithZero.exp_add]
  congr 1
  simp only [smul_eq_mul, mul_one]
  ring

p2m_export "Ws47.Shell" "valued_zpow_mul"

private theorem _root_.Ws47.Shell.tsum_shell_eq_single [MeasurableSpace (v.adicCompletion K)] [BorelSpace (v.adicCompletion K)]
    (μ : Measure (v.adicCompletion K)) [μ.IsAddHaarMeasure] (ψ : AddChar (v.adicCompletion K) ℂ) (n : ℤ)
    (hψn : ∀ x : v.adicCompletion K, Valued.v x ≤ WithZero.exp n → ψ x = 1)
    (hψn' : ∃ x : v.adicCompletion K, Valued.v x ≤ WithZero.exp (n + 1) ∧ ψ x ≠ 1)
    (η : (v.adicCompletion K)ˣ →* ℂˣ) (f : ℕ) (hf : 1 ≤ f) (hη : HasConductorExponentAt K v η f)
    (ϖ : v.adicCompletionIntegers K)
    (hϖ : Valued.v (algebraMap (v.adicCompletionIntegers K) (v.adicCompletion K) ϖ) = WithZero.exp (-1 : ℤ))
    (y : v.adicCompletion K) (e : ℤ) (hy : Valued.v y = WithZero.exp e) (a : ℤ → ℂ) (τ : ℂ) :
    (∑' m : ℤ, a m * τ ^ m *
        ((∫ u in {u : v.adicCompletion K | Valued.v u = 1},
            ψ (algebraMap (v.adicCompletionIntegers K) (v.adicCompletion K) ϖ ^ m * y * u) * charExt η u ∂μ)
          / ((μ.real {u : v.adicCompletion K | Valued.v u = 1} : ℝ) : ℂ)))
      = a (e - n - f) * τ ^ (e - n - f) *
        ((∫ u in {u : v.adicCompletion K | Valued.v u = 1},
            ψ (algebraMap (v.adicCompletionIntegers K) (v.adicCompletion K) ϖ ^ (e - n - f) * y * u) * charExt η u ∂μ)
          / ((μ.real {u : v.adicCompletion K | Valued.v u = 1} : ℝ) : ℂ)) := by
  refine tsum_eq_single (e - n - f) fun m hm => ?_
  have hval : Valued.v (algebraMap (v.adicCompletionIntegers K) (v.adicCompletion K) ϖ ^ m * y)
      ≠ WithZero.exp (n + f) := by
    rw [valued_zpow_mul v ϖ hϖ hy m]
    intro h
    have := WithZero.exp_injective h
    omega
  rw [LanglandsTunnell.TateLocal.setIntegral_addChar_mul_charExt_eq_zero_of_valued_ne K v μ ψ n hψn hψn' η f hf hη
    _ hval, zero_div, mul_zero]

p2m_export "Ws47.Shell" "tsum_shell_eq_single"

end Ws47.Shell

namespace LanglandsTunnell
p2m_export "LanglandsTunnell" "TateLocal.forall_eq_one_and_exists_ne_one_of_addCharLevel TateLocal.psiLocal_eq_one_of_mem_integers TateLocal.psiLocal_ne_one TateLocal.setIntegral_addChar_mul_charExt_eq_zero_of_valued_ne TateLocal.setIntegral_addChar_mul_charExt_mul_setIntegral_inv_mul_pow_eq TateLocal.localZeta_tateFourier_stdTestFunAt TateLocal.localZeta_stdTestFunAt_eq_real_image_higherUnitsAt TateLocal.selfDualHaarAt_real_image_higherUnitsAt TateLocal.selfDualHaarAt_real_integers_mul_real_setOf_valued_le_exp_addCharLevel TateLocal.measureReal_setOf_valued_le_exp"
namespace TateLocal
p2m_export "LanglandsTunnell.TateLocal" "addCharLevel localBorel borelSpace_localBorel integersPositiveCompacts selfDualHaarAt stdTestFunAt stdRootNumberAt higherUnitsAt mem_higherUnitsAt_iff HasConductorExponentAt hasConductorExponentAt_unique localEpsilonAt localEpsilonAt_of_not_hasConductorExponentAt_zero modulus modulus_coe_units tateFourier charExt charExt_zero charExt_of_ne_zero localGammaAt tateFourier_indicator_setOf_valued_sub_le modulus_adicCompletion_eq_nnnorm forall_eq_one_and_exists_ne_one_of_addCharLevel psiLocal_eq_one_of_mem_integers psiLocal_ne_one setIntegral_addChar_mul_charExt_eq_zero_of_valued_ne setIntegral_addChar_mul_charExt_mul_setIntegral_inv_mul_pow_eq localZeta_tateFourier_stdTestFunAt localZeta_stdTestFunAt_eq_real_image_higherUnitsAt selfDualHaarAt_real_image_higherUnitsAt selfDualHaarAt_real_integers_mul_real_setOf_valued_le_exp_addCharLevel measureReal_setOf_valued_le_exp"
namespace Ws47Shell
p2m_open "LanglandsTunnell.TateLocal LanglandsTunnell"

open MeasureTheory IsDedekindDomain NumberField NumberField.StandardAddChar
p2m_open "LanglandsTunnell.TateLocal P2MW.S_LanglandsTunnell_TateLocal_tsum_mul_setIntegral_psiLocal_neg_mul_charExt_eq_mul_charExt_sq_mul_stdRootNumberAt_sq.LanglandsTunnell.TateLocal P2MW.S_LanglandsTunnell_TateLocal_tsum_mul_setIntegral_psiLocal_neg_mul_charExt_eq_mul_charExt_sq_mul_stdRootNumberAt_sq.LanglandsTunnell.TateLocal.Ws47Ramified"
open scoped NNReal ENNReal

variable {K : Type} [Field K] [NumberField K] (v : HeightOneSpectrum (𝓞 K))

theorem psiLocal_level_data :
    (∀ x : v.adicCompletion K, Valued.v x ≤ WithZero.exp (addCharLevel (psiLocal K v)) → psiLocal K v x = 1) ∧
      ∃ x : v.adicCompletion K, Valued.v x ≤ WithZero.exp (addCharLevel (psiLocal K v) + 1) ∧ psiLocal K v x ≠ 1 :=
  LanglandsTunnell.TateLocal.forall_eq_one_and_exists_ne_one_of_addCharLevel K v (psiLocal K v)
    ⟨0, fun x hx => LanglandsTunnell.TateLocal.psiLocal_eq_one_of_mem_integers K v x
      ((HeightOneSpectrum.mem_adicCompletionIntegers (𝓞 K) K v).mpr (hx))⟩
    (LanglandsTunnell.TateLocal.psiLocal_ne_one K v)

private theorem _root_.LanglandsTunnell.TateLocal.Ws47Shell.tsum_shell_eq_single (η : (v.adicCompletion K)ˣ →* ℂˣ) (f : ℕ) (hf : 1 ≤ f)
    (hη : HasConductorExponentAt K v η f)
    (ϖ : v.adicCompletionIntegers K)
    (hϖ : Valued.v (algebraMap (v.adicCompletionIntegers K) (v.adicCompletion K) ϖ) = WithZero.exp (-1 : ℤ))
    (y : v.adicCompletion K) (e : ℤ) (hy : Valued.v y = WithZero.exp e) (a : ℤ → ℂ) (t : ℂ) :
    letI := localBorel K v
    (∑' m : ℤ, a m * t ^ m *
        ((∫ u in {u : v.adicCompletion K | Valued.v u = 1},
            psiLocal K v (algebraMap (v.adicCompletionIntegers K) (v.adicCompletion K) ϖ ^ m * y * u)
              * charExt η u ∂(selfDualHaarAt K v))
          / (((selfDualHaarAt K v).real {u : v.adicCompletion K | Valued.v u = 1} : ℝ) : ℂ)))
      = a (e - addCharLevel (psiLocal K v) - f) * t ^ (e - addCharLevel (psiLocal K v) - f) *
        ((∫ u in {u : v.adicCompletion K | Valued.v u = 1},
            psiLocal K v (algebraMap (v.adicCompletionIntegers K) (v.adicCompletion K) ϖ
                ^ (e - addCharLevel (psiLocal K v) - f) * y * u)
              * charExt η u ∂(selfDualHaarAt K v))
          / (((selfDualHaarAt K v).real {u : v.adicCompletion K | Valued.v u = 1} : ℝ) : ℂ)) := by
  letI := localBorel K v
  haveI : BorelSpace (v.adicCompletion K) := borelSpace_localBorel K v
  haveI := isAddHaarMeasure_selfDualHaarAt v
  obtain ⟨hψn, hψn'⟩ := psiLocal_level_data v
  exact Ws47.Shell.tsum_shell_eq_single v (selfDualHaarAt K v) (psiLocal K v) _ hψn hψn' η f hf hη ϖ hϖ y e hy a t

p2m_export "LanglandsTunnell.TateLocal.Ws47Shell" "tsum_shell_eq_single"

theorem setIntegral_units_charExt_congr [MeasurableSpace (v.adicCompletion K)] [BorelSpace (v.adicCompletion K)]
    (μ : Measure (v.adicCompletion K)) (χ χ' : (v.adicCompletion K)ˣ →* ℂˣ)
    (hχ' : ∀ u : (v.adicCompletion K)ˣ, Valued.v (u : v.adicCompletion K) = 1 → χ' u = (χ u)⁻¹)
    (Φ : v.adicCompletion K → ℂ) :
    ∫ u in {u : v.adicCompletion K | Valued.v u = 1}, Φ u * charExt χ' u ∂μ = ∫ u in {u : v.adicCompletion K | Valued.v u = 1}, Φ u * charExt χ⁻¹ u ∂μ := by
  refine setIntegral_congr_fun (measurableSet_units_set v) fun u hu => ?_
  have hu0 : u ≠ 0 := (Valuation.ne_zero_iff _).mp (by rw [hu]; exact one_ne_zero)
  show Φ u * charExt χ' u = Φ u * charExt χ⁻¹ u
  rw [charExt_of_ne_zero χ' hu0, charExt_of_ne_zero χ⁻¹ hu0, MonoidHom.inv_apply,
    hχ' _ (by rw [Units.val_mk0]; exact hu)]

theorem setIntegral_units_comp_neg [MeasurableSpace (v.adicCompletion K)] [BorelSpace (v.adicCompletion K)]
    (μ : Measure (v.adicCompletion K)) [μ.IsAddHaarMeasure] (η : (v.adicCompletion K)ˣ →* ℂˣ)
    (Φ : v.adicCompletion K → ℂ) :
    ∫ u in {u : v.adicCompletion K | Valued.v u = 1}, Φ (-u) * charExt η u ∂μ = charExt η (-1) * ∫ u in {u : v.adicCompletion K | Valued.v u = 1}, Φ u * charExt η u ∂μ := by
  have hmod : modulus (((-1 : (v.adicCompletion K)ˣ) : (v.adicCompletion K)ˣ) : v.adicCompletion K) = 1 := by
    rw [Units.val_neg, Units.val_one]
    exact modulus_eq_one_of_valued v (valued_neg_one v)
  have hm1 : (-1 : v.adicCompletion K) ≠ 0 := neg_ne_zero.mpr one_ne_zero
  have hu1 : Units.mk0 (-1 : v.adicCompletion K) hm1 = -1 := Units.ext rfl
  have hce : charExt η (-1) = ((η (-1) : ℂˣ) : ℂ) := by rw [charExt_of_ne_zero η hm1, hu1]
  have hsq : ((η (-1) : ℂˣ) : ℂ) ^ 2 = 1 := by
    rw [← Units.val_pow_eq_pow_val, ← map_pow, neg_one_sq, map_one, Units.val_one]
  rw [setIntegral_comp_mul_left_of_modulus_eq_one μ hmod (fun u => Φ (-u) * charExt η u)
      (measurableSet_units_set v)]
  rw [Units.val_neg, Units.val_one, preimage_mul_units_set v (valued_neg_one v), ← integral_const_mul]
  refine setIntegral_congr_fun (measurableSet_units_set v) fun u _ => ?_
  have hneg : charExt η ((-1 : v.adicCompletion K) * u) = ((η (-1) : ℂˣ) : ℂ) * charExt η u := by
    have := charExt_units_mul η (-1) u
    rwa [Units.val_neg, Units.val_one] at this
  show Φ (-(-1 * u)) * charExt η (-1 * u) = charExt η (-1) * (Φ u * charExt η u)
  rw [hneg, hce, show -(-1 * u) = u by ring]
  ring

theorem gauss_product_selfDual (χ : (v.adicCompletion K)ˣ →* ℂˣ) (f : ℕ) (hf : 1 ≤ f)
    (hχ : HasConductorExponentAt K v χ f) (c : v.adicCompletion K)
    (hc : Valued.v c = WithZero.exp (addCharLevel (psiLocal K v) + f)) :
    letI := localBorel K v
    (∫ u in {u : v.adicCompletion K | Valued.v u = 1}, psiLocal K v (c * u) * charExt χ u ∂(selfDualHaarAt K v)) *
          (∫ u in {u : v.adicCompletion K | Valued.v u = 1}, psiLocal K v (c * u) * charExt χ⁻¹ u ∂(selfDualHaarAt K v)) *
        (Ideal.absNorm v.asIdeal : ℂ) ^ f =
      charExt χ (-1) *
        (((selfDualHaarAt K v).real (v.adicCompletionIntegers K : Set (v.adicCompletion K)) : ℝ) : ℂ) ^ 2 := by
  letI := localBorel K v
  haveI : BorelSpace (v.adicCompletion K) := borelSpace_localBorel K v
  haveI := isAddHaarMeasure_selfDualHaarAt v
  obtain ⟨hψn, hψn'⟩ := psiLocal_level_data v
  exact LanglandsTunnell.TateLocal.setIntegral_addChar_mul_charExt_mul_setIntegral_inv_mul_pow_eq
    K v (selfDualHaarAt K v) (psiLocal K v) _ hψn hψn' χ f hf hχ c hc

private theorem _root_.LanglandsTunnell.TateLocal.Ws47Shell.hasConductorExponentAt_of_eq_inv {χ χ' : (v.adicCompletion K)ˣ →* ℂˣ} {f : ℕ}
    (hχ : HasConductorExponentAt K v χ f)
    (hχ' : ∀ u : (v.adicCompletion K)ˣ, Valued.v (u : v.adicCompletion K) = 1 → χ' u = (χ u)⁻¹) :
    HasConductorExponentAt K v χ' f :=
  Ws47.Shell.hasConductorExponentAt_of_eq_inv v hχ hχ'

p2m_export "LanglandsTunnell.TateLocal.Ws47Shell" "hasConductorExponentAt_of_eq_inv"
end LanglandsTunnell.TateLocal.Ws47Shell

namespace LanglandsTunnell
p2m_export "LanglandsTunnell" "TateLocal.forall_eq_one_and_exists_ne_one_of_addCharLevel TateLocal.psiLocal_eq_one_of_mem_integers TateLocal.psiLocal_ne_one TateLocal.setIntegral_addChar_mul_charExt_eq_zero_of_valued_ne TateLocal.setIntegral_addChar_mul_charExt_mul_setIntegral_inv_mul_pow_eq TateLocal.localZeta_tateFourier_stdTestFunAt TateLocal.localZeta_stdTestFunAt_eq_real_image_higherUnitsAt TateLocal.selfDualHaarAt_real_image_higherUnitsAt TateLocal.selfDualHaarAt_real_integers_mul_real_setOf_valued_le_exp_addCharLevel TateLocal.measureReal_setOf_valued_le_exp"
namespace TateLocal
p2m_export "LanglandsTunnell.TateLocal" "addCharLevel localBorel borelSpace_localBorel integersPositiveCompacts selfDualHaarAt stdTestFunAt stdRootNumberAt higherUnitsAt mem_higherUnitsAt_iff HasConductorExponentAt hasConductorExponentAt_unique localEpsilonAt localEpsilonAt_of_not_hasConductorExponentAt_zero modulus modulus_coe_units tateFourier charExt charExt_zero charExt_of_ne_zero localGammaAt tateFourier_indicator_setOf_valued_sub_le modulus_adicCompletion_eq_nnnorm forall_eq_one_and_exists_ne_one_of_addCharLevel psiLocal_eq_one_of_mem_integers psiLocal_ne_one setIntegral_addChar_mul_charExt_eq_zero_of_valued_ne setIntegral_addChar_mul_charExt_mul_setIntegral_inv_mul_pow_eq localZeta_tateFourier_stdTestFunAt localZeta_stdTestFunAt_eq_real_image_higherUnitsAt selfDualHaarAt_real_image_higherUnitsAt selfDualHaarAt_real_integers_mul_real_setOf_valued_le_exp_addCharLevel measureReal_setOf_valued_le_exp"
namespace Ws47Shell
p2m_open "LanglandsTunnell.TateLocal LanglandsTunnell"

p2m_open "LanglandsTunnell.TateLocal P2MW.S_LanglandsTunnell_TateLocal_tsum_mul_setIntegral_psiLocal_neg_mul_charExt_eq_mul_charExt_sq_mul_stdRootNumberAt_sq.LanglandsTunnell.TateLocal P2MW.S_LanglandsTunnell_TateLocal_tsum_mul_setIntegral_psiLocal_neg_mul_charExt_eq_mul_charExt_sq_mul_stdRootNumberAt_sq.LanglandsTunnell.TateLocal.Ws47Ramified"
open scoped NNReal ENNReal

variable {K : Type} [Field K] [NumberField K] (v : HeightOneSpectrum (𝓞 K))

theorem setIntegral_units_comp_mul_unit [MeasurableSpace (v.adicCompletion K)] [BorelSpace (v.adicCompletion K)]
    (μ : Measure (v.adicCompletion K)) [μ.IsAddHaarMeasure] (η : (v.adicCompletion K)ˣ →* ℂˣ)
    (w : v.adicCompletion K) (hw : Valued.v w = 1) (Φ : v.adicCompletion K → ℂ) :
    ∫ u in {u : v.adicCompletion K | Valued.v u = 1}, Φ (w * u) * charExt η u ∂μ = (charExt η w)⁻¹ * ∫ u in {u : v.adicCompletion K | Valued.v u = 1}, Φ u * charExt η u ∂μ := by
  have hw0 : w ≠ 0 := fun h => by rw [h, map_zero] at hw; exact zero_ne_one hw
  obtain ⟨wu, rfl⟩ : ∃ wu : (v.adicCompletion K)ˣ, (wu : v.adicCompletion K) = w := ⟨Units.mk0 w hw0, Units.val_mk0 hw0⟩
  have hmod : modulus (wu : v.adicCompletion K) = 1 := modulus_eq_one_of_valued v hw
  have key := setIntegral_comp_mul_left_of_modulus_eq_one μ hmod (fun y => Φ y * charExt η y)
    (measurableSet_units_set v)
  rw [preimage_mul_units_set v hw] at key

  have e : (fun y => Φ ((wu : v.adicCompletion K) * y) * charExt η ((wu : v.adicCompletion K) * y)) =
      fun y => (η wu : ℂ) * (Φ ((wu : v.adicCompletion K) * y) * charExt η y) := by
    funext y; rw [charExt_units_mul]; ring
  rw [e, integral_const_mul] at key
  have hne : (η wu : ℂ) ≠ 0 := Units.ne_zero _
  rw [charExt_of_ne_zero η wu.ne_zero, show Units.mk0 (wu : v.adicCompletion K) wu.ne_zero = wu from Units.mk0_val wu wu.ne_zero,
    key, ← mul_assoc, inv_mul_cancel₀ hne, one_mul]

theorem stdRootNumberAt_eq (χ : (v.adicCompletion K)ˣ →* ℂˣ) (f : ℕ) (hf : 1 ≤ f)
    (hχ : HasConductorExponentAt K v χ f)
    (hs : ‖(χ⁻¹ (uniformizerUnit K v) : ℂ) * (Ideal.absNorm v.asIdeal : ℂ) ^ (-(1 - (1 / 2 : ℂ)))‖ < 1) :
    letI := localBorel K v
    stdRootNumberAt K v χ
      = (χ (uniformizerUnit K v) : ℂ) ^ (addCharLevel (psiLocal K v) + f : ℤ)
          * ((((Ideal.absNorm v.asIdeal : ℝ) ^ (addCharLevel (psiLocal K v) + f : ℤ) : ℝ) : ℂ)) ^ (1 - (1 / 2 : ℂ))
          * ∫ u in {u : v.adicCompletion K | Valued.v u = 1},
              psiLocal K v
                  (((uniformizerUnit K v ^ (-(addCharLevel (psiLocal K v) + f : ℤ)) : (v.adicCompletion K)ˣ) :
                      v.adicCompletion K) * u)
                * charExt χ⁻¹ u ∂(selfDualHaarAt K v) := by
  letI := localBorel K v
  haveI : BorelSpace (v.adicCompletion K) := borelSpace_localBorel K v
  haveI : (selfDualHaarAt K v).IsAddHaarMeasure := isAddHaarMeasure_selfDualHaarAt v
  have hnot0 : ¬ HasConductorExponentAt K v χ 0 := fun h0 => by
    have := hasConductorExponentAt_unique K v h0 hχ; omega
  have hnum := LanglandsTunnell.TateLocal.localZeta_tateFourier_stdTestFunAt K v χ f hf hχ (1 / 2) hs
  have hden := LanglandsTunnell.TateLocal.localZeta_stdTestFunAt_eq_real_image_higherUnitsAt K v χ f hf hχ (1 / 2)
  have hmass := LanglandsTunnell.TateLocal.selfDualHaarAt_real_image_higherUnitsAt K v f hf
  have hN0 : (Ideal.absNorm v.asIdeal : ℝ) ≠ 0 :=
    Nat.cast_ne_zero.mpr (Ideal.absNorm_eq_zero_iff.not.mpr v.ne_bot)
  have hNpos : (0 : ℝ) < (Ideal.absNorm v.asIdeal : ℝ) := by positivity
  have hM0 : (((selfDualHaarAt K v).real
      (((↑) : (v.adicCompletion K)ˣ → v.adicCompletion K) '' higherUnitsAt K v f) : ℝ) : ℂ) ≠ 0 := by
    rw [hmass]
    exact_mod_cast (mul_pos (zpow_pos hNpos _) (Real.rpow_pos_of_pos hNpos _)).ne'
  show localEpsilonAt K v (selfDualHaarAt K v) (psiLocal K v) (stdTestFunAt K v χ) χ (1 / 2) = _
  rw [localEpsilonAt_of_not_hasConductorExponentAt_zero K v _ _ _ hnot0, localGammaAt, hnum, hden]
  field_simp

theorem selfDual_real_integers_sq_mul_zpow :
    letI := localBorel K v
    (((selfDualHaarAt K v).real (v.adicCompletionIntegers K : Set (v.adicCompletion K)) : ℝ) : ℂ) ^ 2
        * (Ideal.absNorm v.asIdeal : ℂ) ^ (addCharLevel (psiLocal K v)) = 1 := by
  letI := localBorel K v
  haveI : BorelSpace (v.adicCompletion K) := borelSpace_localBorel K v
  haveI : (selfDualHaarAt K v).IsAddHaarMeasure := isAddHaarMeasure_selfDualHaarAt v
  have h92 := LanglandsTunnell.TateLocal.selfDualHaarAt_real_integers_mul_real_setOf_valued_le_exp_addCharLevel K v
  have hfb := LanglandsTunnell.TateLocal.measureReal_setOf_valued_le_exp K v (selfDualHaarAt K v)
    (addCharLevel (psiLocal K v))
  rw [hfb] at h92

  have hN0 : (Ideal.absNorm v.asIdeal : ℝ) ≠ 0 :=
    Nat.cast_ne_zero.mpr (Ideal.absNorm_eq_zero_iff.not.mpr v.ne_bot)
  have h' : ((selfDualHaarAt K v).real (v.adicCompletionIntegers K : Set (v.adicCompletion K))) ^ 2
      * (Ideal.absNorm v.asIdeal : ℝ) ^ (addCharLevel (psiLocal K v)) = 1 := by
    rw [← h92]; ring
  have := congrArg (fun r : ℝ => (r : ℂ)) h'
  push_cast at this
  exact this

theorem cpow_one_sub_half_sq (r : ℝ) (hr : 0 ≤ r) : (((r : ℂ)) ^ (1 - (1 / 2 : ℂ))) ^ 2 = (r : ℂ) := by
  rw [show (1 - (1 / 2 : ℂ)) = ((2 : ℕ) : ℂ)⁻¹ by norm_num]
  exact Complex.cpow_nat_inv_pow _ two_ne_zero

theorem hasConductorExponentAt_inv {χ : (v.adicCompletion K)ˣ →* ℂˣ} {f : ℕ}
    (hχ : HasConductorExponentAt K v χ f) : HasConductorExponentAt K v χ⁻¹ f := by
  refine ⟨fun u hu => by rw [MonoidHom.inv_apply, hχ.1 u hu, inv_one], fun m hm => ?_⟩
  obtain ⟨u, hu, hne⟩ := hχ.2 m hm
  exact ⟨u, hu, fun h => hne (inv_eq_one.mp (by rwa [MonoidHom.inv_apply] at h))⟩

theorem charExt_inv (χ : (v.adicCompletion K)ˣ →* ℂˣ) (y : v.adicCompletion K) :
    charExt χ⁻¹ y = (charExt χ y)⁻¹ := by
  by_cases hy : y = 0
  · rw [hy, charExt_zero, charExt_zero, inv_zero]
  · rw [charExt_of_ne_zero _ hy, charExt_of_ne_zero _ hy, MonoidHom.inv_apply, Units.val_inv_eq_inv_val]

theorem charExt_inv_neg_one (χ : (v.adicCompletion K)ˣ →* ℂˣ) :
    charExt χ⁻¹ (-1 : v.adicCompletion K) = charExt χ (-1) := by
  have hm1 : (-1 : v.adicCompletion K) ≠ 0 := neg_ne_zero.mpr one_ne_zero
  have hu : Units.mk0 (-1 : v.adicCompletion K) hm1 = -1 := Units.ext rfl
  rw [charExt_inv, charExt_of_ne_zero χ hm1, hu]
  have hsq : χ (-1 : (v.adicCompletion K)ˣ) * χ (-1) = 1 := by
    rw [← map_mul, neg_one_mul, neg_neg, map_one]
  rw [← Units.val_inv_eq_inv_val, inv_eq_of_mul_eq_one_right hsq]

theorem valued_zpow_mul {ϖ : v.adicCompletionIntegers K}
    (hϖ : Valued.v (algebraMap (v.adicCompletionIntegers K) (v.adicCompletion K) ϖ) = WithZero.exp (-1 : ℤ))
    {y : v.adicCompletion K} {e : ℤ} (hy : Valued.v y = WithZero.exp e) (m : ℤ) :
    Valued.v (algebraMap (v.adicCompletionIntegers K) (v.adicCompletion K) ϖ ^ m * y) = WithZero.exp (e - m) := by
  rw [map_mul, map_zpow₀, hϖ, hy, ← WithZero.exp_zsmul, ← WithZero.exp_add]
  congr 1
  simp only [smul_eq_mul, mul_one]
  ring

theorem algebra_core (a t t' K P Nn Nf I J M χm1 cw cwi μUi : ℂ)
    (hcw : cw * cwi = 1) (hP : P ^ 2 = Nn * Nf) (hE3 : I * J * Nf = χm1 * M ^ 2) (hL6 : M ^ 2 * Nn = 1) :
    a * t' * (χm1 * J * μUi) * t * K ^ 2 = a * t * (I * μUi) * t' * cw ^ 2 * (K * P * (cwi * J)) ^ 2 := by
  set C := a * t * t' * K ^ 2 * J * μUi with hC
  linear_combination (-(C * P ^ 2 * I * J * (cw * cwi + 1))) * hcw + (-(C * I * J)) * hP
    + (-(C * Nn)) * hE3 + (-(C * χm1)) * hL6

end LanglandsTunnell.TateLocal.Ws47Shell

open _root_.LanglandsTunnell.TateLocal _root_.P2MW.S_LanglandsTunnell_TateLocal_tsum_mul_setIntegral_psiLocal_neg_mul_charExt_eq_mul_charExt_sq_mul_stdRootNumberAt_sq.LanglandsTunnell.TateLocal in
theorem solution
    (K : Type) [Field K] [NumberField K] (v : HeightOneSpectrum (𝓞 K))
    (χ : (v.adicCompletion K)ˣ →* ℂˣ) (f : ℕ) (hf : 1 ≤ f) (hχ : HasConductorExponentAt K v χ f)
    (χ' : (v.adicCompletion K)ˣ →* ℂˣ)
    (hχ' : ∀ u : (v.adicCompletion K)ˣ, Valued.v (u : v.adicCompletion K) = 1 → χ' u = (χ u)⁻¹)
    (ϖ : v.adicCompletionIntegers K)
    (hϖ : Valued.v (algebraMap (v.adicCompletionIntegers K) (v.adicCompletion K) ϖ) = WithZero.exp (-1 : ℤ))
    (x : v.adicCompletion K) (e : ℤ) (hx : Valued.v x = WithZero.exp e)
    (a : ℤ → ℂ) (t t' : ℂ)
    (hs : ‖(χ⁻¹ (uniformizerUnit K v) : ℂ) * (Ideal.absNorm v.asIdeal : ℂ) ^ (-(1 - (1 / 2 : ℂ)))‖ < 1) :
    letI := localBorel K v
    (∑' m : ℤ, a m * t' ^ m *
          ((∫ u in {u : v.adicCompletion K | Valued.v u = 1},
              psiLocal K v (algebraMap (v.adicCompletionIntegers K) (v.adicCompletion K) ϖ ^ m * -x * u)
                * charExt χ' u ∂(selfDualHaarAt K v))
            / (((selfDualHaarAt K v).real
                  {u : v.adicCompletion K | Valued.v u = 1} : ℝ) : ℂ)))
        * t ^ (e - addCharLevel (psiLocal K v) - f)
        * ((χ (uniformizerUnit K v) : ℂˣ) : ℂ) ^ (2 * (addCharLevel (psiLocal K v) + f))
      = (∑' m : ℤ, a m * t ^ m *
            ((∫ u in {u : v.adicCompletion K | Valued.v u = 1},
                psiLocal K v (algebraMap (v.adicCompletionIntegers K) (v.adicCompletion K) ϖ ^ m * x * u)
                  * charExt χ u ∂(selfDualHaarAt K v))
              / (((selfDualHaarAt K v).real
                    {u : v.adicCompletion K | Valued.v u = 1} : ℝ) : ℂ)))
          * t' ^ (e - addCharLevel (psiLocal K v) - f)
          * charExt χ
              (algebraMap (v.adicCompletionIntegers K) (v.adicCompletion K) ϖ ^ (e - addCharLevel (psiLocal K v) - f)
                * x
                * ((uniformizerUnit K v ^ (addCharLevel (psiLocal K v) + f : ℤ) : (v.adicCompletion K)ˣ) :
                    v.adicCompletion K)) ^ 2
          * stdRootNumberAt K v χ ^ 2 := by
  letI := localBorel K v
  haveI : BorelSpace (v.adicCompletion K) := borelSpace_localBorel K v
  haveI : (selfDualHaarAt K v).IsAddHaarMeasure := Ws47Ramified.isAddHaarMeasure_selfDualHaarAt v

  set n : ℤ := addCharLevel (psiLocal K v) with hn
  set ϖK : v.adicCompletion K := algebraMap (v.adicCompletionIntegers K) (v.adicCompletion K) ϖ with hϖK
  set m₀ : ℤ := e - n - f with hm₀
  set μU : ℂ := (((selfDualHaarAt K v).real {u : v.adicCompletion K | Valued.v u = 1} : ℝ) : ℂ) with hμU
  have hχinv : HasConductorExponentAt K v χ⁻¹ f := Ws47Shell.hasConductorExponentAt_inv v hχ

  have hL : (∑' m : ℤ, a m * t' ^ m *
        ((∫ u in {u : v.adicCompletion K | Valued.v u = 1}, psiLocal K v (ϖK ^ m * -x * u) * charExt χ' u ∂(selfDualHaarAt K v)) / μU))
      = ∑' m : ℤ, a m * t' ^ m *
        ((∫ u in {u : v.adicCompletion K | Valued.v u = 1}, psiLocal K v (ϖK ^ m * -x * u) * charExt χ⁻¹ u ∂(selfDualHaarAt K v)) / μU) :=
    tsum_congr fun m => by rw [Ws47Shell.setIntegral_units_charExt_congr v (selfDualHaarAt K v) χ χ' hχ']
  have hnegx : Valued.v (-x) = WithZero.exp e := by rw [Valuation.map_neg, hx]
  have E1L := Ws47Shell.tsum_shell_eq_single v χ⁻¹ f hf hχinv ϖ hϖ (-x) e hnegx a t'
  have E1R := Ws47Shell.tsum_shell_eq_single v χ f hf hχ ϖ hϖ x e hx a t

  set c : v.adicCompletion K := ϖK ^ m₀ * x with hc
  have hneg : (∫ u in {u : v.adicCompletion K | Valued.v u = 1}, psiLocal K v (ϖK ^ m₀ * -x * u) * charExt χ⁻¹ u ∂(selfDualHaarAt K v))
      = charExt χ (-1) * ∫ u in {u : v.adicCompletion K | Valued.v u = 1}, psiLocal K v (c * u) * charExt χ⁻¹ u ∂(selfDualHaarAt K v) := by
    have e1 : (fun u => psiLocal K v (ϖK ^ m₀ * -x * u) * charExt χ⁻¹ u)
        = fun u => (fun u' => psiLocal K v (c * u')) (-u) * charExt χ⁻¹ u := by
      funext u; simp only [hc]; ring_nf
    have E2 := Ws47Shell.setIntegral_units_comp_neg v (selfDualHaarAt K v) χ⁻¹ (fun u' => psiLocal K v (c * u'))
    rw [Ws47Shell.charExt_inv_neg_one v] at E2
    rw [e1]
    exact E2

  have hcv : Valued.v c = WithZero.exp (n + f) := by
    rw [hc, Ws47Shell.valued_zpow_mul v hϖ hx, hm₀]; congr 1; ring
  have E3 := Ws47Shell.gauss_product_selfDual v χ f hf hχ c hcv

  have E5 := Ws47Shell.stdRootNumberAt_eq v χ f hf hχ hs
  set w : v.adicCompletion K := c * ((uniformizerUnit K v ^ (n + f : ℤ) : (v.adicCompletion K)ˣ) : v.adicCompletion K)
    with hw
  have hwv : Valued.v w = 1 := by
    rw [hw, map_mul, hcv, Ws47Ramified.valued_uniformizerUnit_zpow, ← WithZero.exp_add]
    convert WithZero.exp_zero using 2; ring
  have hw0 : w ≠ 0 := fun h => by rw [h, map_zero] at hwv; exact zero_ne_one hwv
  have hG0 : (∫ u in {u : v.adicCompletion K | Valued.v u = 1}, psiLocal K v
        (((uniformizerUnit K v ^ (-(n + f : ℤ)) : (v.adicCompletion K)ˣ) : v.adicCompletion K) * u)
          * charExt χ⁻¹ u ∂(selfDualHaarAt K v))
      = (charExt χ w)⁻¹ * ∫ u in {u : v.adicCompletion K | Valued.v u = 1}, psiLocal K v (c * u) * charExt χ⁻¹ u ∂(selfDualHaarAt K v) := by
    have L4 := Ws47Shell.setIntegral_units_comp_mul_unit v (selfDualHaarAt K v) χ⁻¹ w hwv
      (fun y => psiLocal K v (((uniformizerUnit K v ^ (-(n + f : ℤ)) : (v.adicCompletion K)ˣ) : v.adicCompletion K) * y))

    have e2 : (fun u => psiLocal K v (c * u) * charExt χ⁻¹ u) = fun u =>
        psiLocal K v (((uniformizerUnit K v ^ (-(n + f : ℤ)) : (v.adicCompletion K)ˣ) : v.adicCompletion K) * (w * u))
          * charExt χ⁻¹ u := by
      funext u; congr 2; rw [hw, zpow_neg, Units.val_inv_eq_inv_val]; field_simp
    rw [e2, L4, Ws47Shell.charExt_inv v, inv_inv, ← mul_assoc, inv_mul_cancel₀ ?_, one_mul]
    rw [charExt_of_ne_zero χ hw0]; exact Units.ne_zero _

  rw [hL, E1L, E1R, hneg, E5, hG0]
  have hcw0 : charExt χ w ≠ 0 := by rw [charExt_of_ne_zero χ hw0]; exact Units.ne_zero _
  have hP := Ws47Shell.cpow_one_sub_half_sq ((Ideal.absNorm v.asIdeal : ℝ) ^ (n + f : ℤ)) (by positivity)
  have hN0 : (Ideal.absNorm v.asIdeal : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr (Ideal.absNorm_eq_zero_iff.not.mpr v.ne_bot)
  have hP' : (((((Ideal.absNorm v.asIdeal : ℝ) ^ (n + f : ℤ) : ℝ) : ℂ)) ^ (1 - (1 / 2 : ℂ))) ^ 2
      = (Ideal.absNorm v.asIdeal : ℂ) ^ n * (Ideal.absNorm v.asIdeal : ℂ) ^ (f : ℤ) := by
    rw [hP]; push_cast; rw [zpow_add₀ hN0]
  have hL6 := Ws47Shell.selfDual_real_integers_sq_mul_zpow v
  have hE3' : (∫ u in {u : v.adicCompletion K | Valued.v u = 1}, psiLocal K v (c * u) * charExt χ u ∂(selfDualHaarAt K v)) *
      (∫ u in {u : v.adicCompletion K | Valued.v u = 1}, psiLocal K v (c * u) * charExt χ⁻¹ u ∂(selfDualHaarAt K v)) *
      (Ideal.absNorm v.asIdeal : ℂ) ^ (f : ℤ) = charExt χ (-1) *
        (((selfDualHaarAt K v).real (v.adicCompletionIntegers K : Set (v.adicCompletion K)) : ℝ) : ℂ) ^ 2 := by
    rw [zpow_natCast]; exact E3
  have hK : ((χ (uniformizerUnit K v) : ℂˣ) : ℂ) ^ (2 * (n + f)) = (((χ (uniformizerUnit K v) : ℂˣ) : ℂ) ^ (n + f : ℤ)) ^ 2 := by
    rw [mul_comm, zpow_mul]; norm_cast
  rw [hK, div_eq_mul_inv, div_eq_mul_inv]
  exact Ws47Shell.algebra_core (a m₀) (t ^ m₀) (t' ^ m₀) _ _ _ _ _ _ _ _ _ _ _
    (mul_inv_cancel₀ hcw0) hP' hE3' hL6
