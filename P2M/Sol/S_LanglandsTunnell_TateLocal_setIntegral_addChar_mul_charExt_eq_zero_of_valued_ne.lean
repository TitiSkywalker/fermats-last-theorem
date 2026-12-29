module
public import Definitions.Def_LanglandsTunnell_TateLocalConstantsAt
public import Mathlib.MeasureTheory.Group.Integral
public import Definitions.Def_LanglandsTunnell_StandardLocalConstantsAt
public import Theorems.Thm_LanglandsTunnell_TateLocal_tateFourier_indicator_setOf_valued_sub_le
public import Theorems.Thm_LanglandsTunnell_TateLocal_modulus_adicCompletion_eq_nnnorm
public import Theorems.Thm_LanglandsTunnell_TateLocal_forall_eq_one_and_exists_ne_one_of_addCharLevel
public import Theorems.Thm_LanglandsTunnell_TateLocal_psiLocal_eq_one_of_mem_integers
public import Theorems.Thm_LanglandsTunnell_TateLocal_psiLocal_ne_one
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_LanglandsTunnell_TateLocal_setIntegral_addChar_mul_charExt_eq_zero_of_valued_ne
attribute [-instance] instFiniteResidueFieldAdicCompletionRingOfIntegersWithZeroMultiplicativeInt_definitions NumberField.instCompactSpaceAdicCompletionIntegers Rat.adicCompletion.locallyCompactSpace NumberField.instFiniteResidueFieldAdicCompletionIntegers instWeaklyLocallyCompactSpaceAdicCompletionRingOfIntegers_definitions instLocallyCompactSpaceAdicCompletionRingOfIntegers_definitions IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsDiscreteValuationRingSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.adicCompletion.instDimensionLEOneSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.instLiesOverSubtypeAdicCompletionMemValuationSubringAdicCompletionIntegersCompletionIdealAsIdeal IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsPrincipalIdealRingSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsDiscreteValuationRingSubtypeMemSubringIntegerWithZeroMultiplicativeInt_definitions IsDedekindDomain.HeightOneSpectrum.instIsRankOneDiscreteWithZeroMultiplicativeIntAdicCompletionV_definitions instCountableOfNumberField_definitions IsDedekindDomain.HeightOneSpectrum.Extension.instAlgebraSubtypeAdicCompletionMemValuationSubringAdicCompletionIntegersValEqUnder IsDedekindDomain.HeightOneSpectrum.Extension.instAlgebraSubtypeAdicCompletionMemValuationSubringAdicCompletionIntegersValEqUnder_1 IsDedekindDomain.HeightOneSpectrum.instMulActionHomClassAlgHomTensorProductAdicCompletionForallValEqUnder_definitions IsDedekindDomain.HeightOneSpectrum.Extension.instAlgebraAdicCompletionValEqUnder IsDedekindDomain.HeightOneSpectrum.adicCompletion.instFiniteForallValEqUnderOfFiniteDimensional_definitions IsDedekindDomain.HeightOneSpectrum.instIsBiscalarSubtypeAdicCompletionMemValuationSubringAdicCompletionIntegersTensorProductCoeAlgHomTensorAdicCompletionIntegersTo IsDedekindDomain.HeightOneSpectrum.Extension.instContinuousSMulAdicCompletionValEqUnder IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsModuleTopology IsDedekindDomain.HeightOneSpectrum.Extension.instFiniteSubtypeAdicCompletionMemValuationSubringAdicCompletionIntegersValEqUnderOfFiniteDimensional IsDedekindDomain.HeightOneSpectrum.adicCompletion.instFiniteValEqUnderOfFiniteDimensional_definitions instIsBiscalarTensorProductCoeAlgHomBaseChange_of_algebraMap IsDedekindDomain.HeightOneSpectrum.instIsScalarTowerSubtypeAdicCompletionMemValuationSubringAdicCompletionIntegersValEqUnder_definitions IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsModuleTopologyPi Submodule.instIsTopologicalModuleSubtypeMem Pi.instTopologicalModule IsTopologicalModule.toContinuousSMul IsTopologicalModule.toContinuousAdd instFunLike SemialgHomClass.toSemilinearMapClass instCoeTCSemialgHom SemialgHomClass.toRingHomClass SemialgHomClass.instSemialgHom
attribute [-simp] SemialgHom.baseChange_of_algebraMap_tmul_left SemialgHom.baseChangeRightOfAlgebraMap_apply Pi.semialgHomPi_apply Pi.semialgHom_apply Module.Basis.rightBaseChange_apply LinearEquiv.coe_mulLeft LinearEquiv.coe_mulRight WithVal.semialgebraMap_toFun_ofVal Module.Basis.rightBaseChange_repr IsDedekindDomain.HeightOneSpectrum.adicCompletionIntegers.tensorCoe_tmul IsDedekindDomain.HeightOneSpectrum.tensorAdicCompletionIntegersTo_tmul SemialgHom.baseChangeRightOfAlgebraMap_coe IsDedekindDomain.HeightOneSpectrum.adicCompletion.integerBaseChangeLinearEquiv_tmul_apply SemialgHom.baseChange_of_algebraMap_tmul_right IsLocalization.map_moduleTensorEquiv_symm_tmul IsLocalization.leftModuleTensorEquiv_apply IsLocalization.moduleLid_symm_apply IsLocalization.leftModuleTensorEquiv_symm_apply IsLocalization.map_moduleTensorEquiv_tmul IsModuleTopology.continuousLinearEquiv_apply AlgEquiv.extendScalars_symm_apply IsModuleTopology.Module.Basis.equivFun_homeo_symm_apply IsModuleTopology.Module.Basis.equivFun_homeo_apply IsModuleTopology.continuousAlgEquivOfIsBiscalar_apply AlgEquiv.extendScalars_apply IsModuleTopology.continuousLinearEquiv_symm_apply SemialgHom.restrictScalars_toFun SemialgHom.mk.sizeOf_spec SemialgHom.mk.injEq SemialgHom.coe_coe coe_mk TensorProduct.RightActions.smul_def TensorProduct.RightActions.Module.TensorProduct.comm_symm_apply_tmul TensorProduct.RightActions.LinearMap.baseChange_id TensorProduct.RightActions.algebraMap_eval TensorProduct.RightActions.Module.TensorProduct.comm_apply_tmul TensorProduct.RightActions.Algebra.TensorProduct.comm_symm_apply_tmul TensorProduct.RightActions.Algebra.TensorProduct.comm_apply_tmul

set_option autoImplicit false

p2m_open "MeasureTheory IsDedekindDomain NumberField LanglandsTunnell.TateLocal P2MW.S_LanglandsTunnell_TateLocal_setIntegral_addChar_mul_charExt_eq_zero_of_valued_ne.LanglandsTunnell.TateLocal"

open IsDedekindDomain NumberField NumberField.AdelicLevel NumberField.StandardAddChar

open MeasureTheory

noncomputable section

open MeasureTheory IsDedekindDomain NumberField NumberField.AdelicLevel NumberField.StandardAddChar
open scoped NNReal ENNReal Pointwise

namespace LanglandsTunnell
namespace TateLocal
p2m_export "LanglandsTunnell.TateLocal" "higherUnitsAt mem_higherUnitsAt_iff mem_higherUnitsAt_zero_iff HasConductorExponentAt modulus modulus_coe_units tateFourier charExt charExt_of_ne_zero addCharLevel localBorel borelSpace_localBorel integersPositiveCompacts selfDualHaarAt tateFourier_indicator_setOf_valued_sub_le modulus_adicCompletion_eq_nnnorm"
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

theorem setIntegral_mul_charExt_eq_zero (μ : Measure F) [μ.IsAddHaarMeasure] [μ.Regular] {S : Set F}
    (hSm : MeasurableSet S) (g : F → ℂ) (χ : Fˣ →* ℂˣ) {u₁ : Fˣ} (hu₁ : modulus (u₁ : F) = 1)
    (hχ : χ u₁ ≠ 1) (hS : ∀ y, (u₁ : F) * y ∈ S ↔ y ∈ S) (hg : ∀ y ∈ S, g ((u₁ : F) * y) = g y) :
    ∫ y in S, g y * charExt χ y ∂μ = 0 := by
  set Φ : F → ℂ := S.indicator fun y => g y * charExt χ y with hΦdef
  have hΦ : ∀ y, Φ ((u₁ : F) * y) = (χ u₁ : ℂ) * Φ y := by
    intro y
    by_cases hy : y ∈ S
    · rw [hΦdef, Set.indicator_of_mem ((hS y).mpr hy), Set.indicator_of_mem hy, hg y hy,
        charExt_units_mul]
      ring
    · rw [hΦdef, Set.indicator_of_notMem (fun h => hy ((hS y).mp h)), Set.indicator_of_notMem hy,
        mul_zero]
  have hI : ∫ y, Φ y ∂μ = (χ u₁ : ℂ) * ∫ y, Φ y ∂μ := by
    calc ∫ y, Φ y ∂μ = ∫ y, Φ ((u₁ : F) * y) ∂μ := integral_comp_mul_left_of_modulus_eq_one μ hu₁ Φ
      _ = ∫ y, (χ u₁ : ℂ) * Φ y ∂μ := by simp_rw [hΦ]
      _ = (χ u₁ : ℂ) * ∫ y, Φ y ∂μ := integral_const_mul _ _
  have h1 : (1 - (χ u₁ : ℂ)) * ∫ y, Φ y ∂μ = 0 := by
    rw [sub_mul, one_mul, sub_eq_zero]; exact hI
  have hne : (χ u₁ : ℂ) ≠ 1 := fun h => hχ (Units.val_eq_one.mp h)
  rcases mul_eq_zero.mp h1 with h | h
  · exact absurd (sub_eq_zero.mp h).symm hne
  · rwa [hΦdef, integral_indicator hSm] at h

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

theorem exists_unit_of_hasConductorExponentAt {χ : (v.adicCompletion K)ˣ →* ℂˣ} {a : ℕ} (ha : 1 ≤ a)
    (hχ : HasConductorExponentAt K v χ a) {j : ℕ} (hj : 1 ≤ j) :
    ∃ u₁ : (v.adicCompletion K)ˣ, Valued.v (u₁ : v.adicCompletion K) = 1 ∧
      Valued.v ((u₁ : v.adicCompletion K) - 1) ≤ WithZero.exp (-((a - j : ℕ) : ℤ)) ∧ χ⁻¹ u₁ ≠ 1 := by
  obtain ⟨u₁, hmem, hne⟩ := hχ.2 (a - j) (by omega)
  obtain ⟨hval, hball⟩ := (mem_higherUnitsAt_iff K v).mp hmem
  refine ⟨u₁, hval, ?_, by rwa [MonoidHom.inv_apply, inv_ne_one]⟩
  rcases hball with h0 | h
  · rw [h0, Nat.cast_zero, neg_zero, WithZero.exp_zero]
    calc Valued.v ((u₁ : v.adicCompletion K) - 1)
        ≤ max (Valued.v (u₁ : v.adicCompletion K)) (Valued.v (1 : v.adicCompletion K)) :=
          Valuation.map_sub _ _ _
      _ = 1 := by rw [hval, map_one, max_self]
  · exact h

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
p2m_open "LanglandsTunnell.TateLocal P2MW.S_LanglandsTunnell_TateLocal_setIntegral_addChar_mul_charExt_eq_zero_of_valued_ne.LanglandsTunnell.TateLocal P2MW.S_LanglandsTunnell_TateLocal_setIntegral_addChar_mul_charExt_eq_zero_of_valued_ne.LanglandsTunnell.TateLocal.Ws47Ramified"
open scoped NNReal ENNReal

variable {K : Type} [Field K] [NumberField K] (v : HeightOneSpectrum (𝓞 K))

theorem Ws47.setIntegral_units_addChar_mul_charExt_inv_eq_zero_of_lt
    [MeasurableSpace (v.adicCompletion K)] [BorelSpace (v.adicCompletion K)]
    (μ : Measure (v.adicCompletion K)) [μ.IsAddHaarMeasure] (ψ : AddChar (v.adicCompletion K) ℂ) (n : ℤ)
    (hψn : ∀ x : v.adicCompletion K, Valued.v x ≤ WithZero.exp n → ψ x = 1)
    {χ : (v.adicCompletion K)ˣ →* ℂˣ} {a : ℕ} (ha : 1 ≤ a) (hχ : HasConductorExponentAt K v χ a)
    {t : v.adicCompletion K} {k : ℤ} (hvt : Valued.v t = WithZero.exp k) (hk : k < n + a) :
    ∫ u in {u : v.adicCompletion K | Valued.v u = 1}, ψ (t * u) * charExt χ⁻¹ u ∂μ = 0 := by

  obtain ⟨u₁, hu₁, hu₁', hne⟩ :=
    exists_unit_of_hasConductorExponentAt v ha hχ (j := a - (k - n).toNat) (by omega)
  have hm : k - ((a - (a - (k - n).toNat) : ℕ) : ℤ) ≤ n := by
    have := Int.self_le_toNat (k - n)
    omega
  refine setIntegral_mul_charExt_eq_zero μ (measurableSet_units_set v) (fun y => ψ (t * y)) χ⁻¹
    (modulus_eq_one_of_valued v hu₁) hne (fun y => ?_) (fun y hy => ?_)
  ·
    simp only [Set.mem_setOf_eq, map_mul, hu₁, one_mul]
  ·
    have hy1 : Valued.v y = 1 := hy
    have hsplit : t * ((u₁ : v.adicCompletion K) * y) = t * y + t * ((u₁ : v.adicCompletion K) - 1) * y := by ring
    have hsmall : Valued.v (t * ((u₁ : v.adicCompletion K) - 1) * y) ≤ WithZero.exp n := by
      rw [map_mul, map_mul, hvt, hy1, mul_one]
      calc WithZero.exp k * Valued.v ((u₁ : v.adicCompletion K) - 1)
          ≤ WithZero.exp k * WithZero.exp (-((a - (a - (k - n).toNat) : ℕ) : ℤ)) := mul_le_mul_right hu₁' _
        _ = WithZero.exp (k + -((a - (a - (k - n).toNat) : ℕ) : ℤ)) := (WithZero.exp_add _ _).symm
        _ ≤ WithZero.exp n := WithZero.exp_le_exp.mpr (by omega)
    show ψ (t * ((u₁ : v.adicCompletion K) * y)) = ψ (t * y)
    rw [hsplit, AddChar.map_add_eq_mul, hψn _ hsmall, mul_one]

end ShellSmall

section ShellLarge
open MeasureTheory IsDedekindDomain NumberField NumberField.AdelicLevel NumberField.StandardAddChar
p2m_open "LanglandsTunnell.TateLocal P2MW.S_LanglandsTunnell_TateLocal_setIntegral_addChar_mul_charExt_eq_zero_of_valued_ne.LanglandsTunnell.TateLocal P2MW.S_LanglandsTunnell_TateLocal_setIntegral_addChar_mul_charExt_eq_zero_of_valued_ne.LanglandsTunnell.TateLocal.Ws47Ramified"
open scoped NNReal ENNReal

variable {K : Type} [Field K] [NumberField K] (v : HeightOneSpectrum (𝓞 K))

theorem Ws47.setIntegral_units_addChar_mul_charExt_inv_eq_zero_of_le
    [MeasurableSpace (v.adicCompletion K)] [BorelSpace (v.adicCompletion K)]
    (μ : Measure (v.adicCompletion K)) [μ.IsAddHaarMeasure] (ψ : AddChar (v.adicCompletion K) ℂ) (n : ℤ)
    (hψn' : ∃ x : v.adicCompletion K, Valued.v x ≤ WithZero.exp (n + 1) ∧ ψ x ≠ 1)
    {χ : (v.adicCompletion K)ˣ →* ℂˣ} {a : ℕ} (ha : 1 ≤ a) (hχ1 : ∀ u ∈ higherUnitsAt K v a, χ u = 1)
    {t : v.adicCompletion K} {k : ℤ} (hvt : Valued.v t = WithZero.exp k) (hk : n + a + 1 ≤ k) :
    ∫ u in {u : v.adicCompletion K | Valued.v u = 1}, ψ (t * u) * charExt χ⁻¹ u ∂μ = 0 := by
  obtain ⟨x, hx, hψx⟩ := hψn'
  have ht0 : t ≠ 0 := by
    intro h; rw [h, map_zero] at hvt; exact WithZero.coe_ne_zero hvt.symm
  set z : v.adicCompletion K := x / t with hz
  have htz : t * z = x := by rw [hz, mul_div_cancel₀ _ ht0]
  have hvz : Valued.v z ≤ WithZero.exp (-(a : ℤ)) := by
    rw [hz, map_div₀, hvt, div_eq_mul_inv, ← WithZero.exp_neg]
    calc Valued.v x * WithZero.exp (-k)
        ≤ WithZero.exp (n + 1) * WithZero.exp (-k) := by gcongr
      _ = WithZero.exp (n + 1 + -k) := (WithZero.exp_add _ _).symm
      _ ≤ WithZero.exp (-(a : ℤ)) := WithZero.exp_le_exp.mpr (by omega)
  have hvz1 : Valued.v z < 1 := by
    refine lt_of_le_of_lt hvz ?_
    rw [← WithZero.exp_zero, WithZero.exp_lt_exp]; omega

  set S : Set (v.adicCompletion K) := {u | Valued.v u = 1} with hS
  have hSm : MeasurableSet S := measurableSet_units_set v
  have hmemS : ∀ u : v.adicCompletion K, u + z ∈ S ↔ u ∈ S := by
    intro u
    simp only [hS, Set.mem_setOf_eq]
    constructor
    · intro h
      have : u = (u + z) + (-z) := by ring
      rw [this]
      refine le_antisymm ?_ ?_
      · refine (Valuation.map_add _ _ _).trans ?_
        rw [h, Valuation.map_neg, max_eq_left hvz1.le]
      ·
        by_contra hlt
        push Not at hlt
        have h1 : Valued.v ((u + z + -z) + z) ≤ max (Valued.v (u + z + -z)) (Valued.v z) := Valuation.map_add _ _ _
        rw [show u + z + -z + z = u + z by ring, h] at h1
        exact absurd h1 (not_le.mpr (max_lt hlt hvz1))
    · intro h
      rw [Valuation.map_add_eq_of_lt_left _ (by rwa [h]), h]
  have hchar : ∀ u ∈ S, charExt χ⁻¹ (u + z) = charExt χ⁻¹ u := by
    intro u hu
    have hu1 : Valued.v u = 1 := hu
    have hu0 : u ≠ 0 := by intro h; rw [h, map_zero] at hu1; exact zero_ne_one hu1
    have he1 : Valued.v (1 + z / u) = 1 := by
      rw [Valuation.map_add_eq_of_lt_left _ ?_, map_one]
      rw [map_one, map_div₀, hu1, div_one]; exact hvz1
    have he0 : (1 + z / u) ≠ 0 := by intro h; rw [h, map_zero] at he1; exact zero_ne_one he1
    have hmem : Units.mk0 (1 + z / u) he0 ∈ higherUnitsAt K v a := by
      refine (mem_higherUnitsAt_iff K v).mpr ⟨he1, Or.inr ?_⟩
      show Valued.v ((1 + z / u) - 1) ≤ WithZero.exp (-(a : ℤ))
      rw [add_sub_cancel_left, map_div₀, hu1, div_one]; exact hvz
    have hsplit : u + z = ((Units.mk0 (1 + z / u) he0 : (v.adicCompletion K)ˣ) : v.adicCompletion K) * u := by
      rw [Units.val_mk0]; field_simp
    rw [hsplit, charExt_units_mul, MonoidHom.inv_apply, hχ1 _ hmem, inv_one, Units.val_one, one_mul]

  set F : v.adicCompletion K → ℂ := fun u => ψ (t * u) * charExt χ⁻¹ u with hF
  have hI : ∫ u in S, F u ∂μ = ψ x * ∫ u in S, F u ∂μ := by
    calc ∫ u in S, F u ∂μ = ∫ u, S.indicator F u ∂μ := (integral_indicator hSm).symm
      _ = ∫ u, S.indicator F (u + z) ∂μ := (integral_add_right_eq_self _ z).symm
      _ = ∫ u, S.indicator (fun u => ψ x * F u) u ∂μ := by
          congr 1; funext u
          by_cases hu : u ∈ S
          · rw [Set.indicator_of_mem ((hmemS u).mpr hu), Set.indicator_of_mem hu, hF]
            simp only
            rw [mul_add, htz, AddChar.map_add_eq_mul, hchar u hu]; ring
          · rw [Set.indicator_of_notMem (fun h => hu ((hmemS u).mp h)), Set.indicator_of_notMem hu]
      _ = ψ x * ∫ u in S, F u ∂μ := by rw [integral_indicator hSm, integral_const_mul]
  have : (1 - ψ x) * ∫ u in S, F u ∂μ = 0 := by linear_combination hI
  rcases mul_eq_zero.mp this with h | h
  · exact absurd (sub_eq_zero.mp h).symm hψx
  · exact h

end ShellLarge

open MeasureTheory IsDedekindDomain NumberField _root_.LanglandsTunnell.TateLocal _root_.P2MW.S_LanglandsTunnell_TateLocal_setIntegral_addChar_mul_charExt_eq_zero_of_valued_ne.LanglandsTunnell.TateLocal in

theorem solution
    (K : Type) [Field K] [NumberField K] (v : HeightOneSpectrum (𝓞 K))
    [MeasurableSpace (v.adicCompletion K)] [BorelSpace (v.adicCompletion K)]
    (μ : Measure (v.adicCompletion K)) [μ.IsAddHaarMeasure] (ψ : AddChar (v.adicCompletion K) ℂ) (n : ℤ)
    (hψn : ∀ x : v.adicCompletion K, Valued.v x ≤ WithZero.exp n → ψ x = 1)
    (hψn' : ∃ x : v.adicCompletion K, Valued.v x ≤ WithZero.exp (n + 1) ∧ ψ x ≠ 1)
    (χ : (v.adicCompletion K)ˣ →* ℂˣ) (f : ℕ) (hf : 1 ≤ f) (hχ : HasConductorExponentAt K v χ f)
    (c : v.adicCompletion K) (hc : Valued.v c ≠ WithZero.exp (n + f)) :
    (∫ u in {u : v.adicCompletion K | Valued.v u = 1}, ψ (c * u) * charExt χ u ∂μ) = 0 := by

  have hχinv : HasConductorExponentAt K v χ⁻¹ f := by
    refine ⟨fun u hu => ?_, fun m hm => ?_⟩
    · rw [MonoidHom.inv_apply, hχ.1 u hu, inv_one]
    · obtain ⟨u, hu, hne⟩ := hχ.2 m hm
      exact ⟨u, hu, by rwa [MonoidHom.inv_apply, inv_ne_one]⟩
  rcases eq_or_ne c 0 with rfl | hc0
  ·
    obtain ⟨u₁, hmem, hne⟩ := hχ.2 0 (by omega)
    have hu₁ : Valued.v (u₁ : v.adicCompletion K) = 1 := (mem_higherUnitsAt_zero_iff K v).mp hmem
    have h := LanglandsTunnell.TateLocal.Ws47Ramified.setIntegral_mul_charExt_eq_zero μ
      (LanglandsTunnell.TateLocal.Ws47Ramified.measurableSet_units_set v) (fun y => ψ (0 * y)) χ
      (LanglandsTunnell.TateLocal.Ws47Ramified.modulus_eq_one_of_valued v hu₁) hne
      (fun y => by simp only [Set.mem_setOf_eq, map_mul, hu₁, one_mul])
      (fun y _ => by simp only [zero_mul])
    exact h
  ·
    obtain ⟨k, hk⟩ : ∃ k : ℤ, Valued.v c = WithZero.exp k :=
      ⟨_, (WithZero.exp_log ((Valuation.ne_zero_iff _).mpr hc0)).symm⟩
    have hk' : k ≠ n + f := fun h => hc (by rw [hk, h])
    have e : χ⁻¹⁻¹ = χ := by ext u; simp
    rcases lt_or_gt_of_ne hk' with h | h
    · have := Ws47.setIntegral_units_addChar_mul_charExt_inv_eq_zero_of_lt v μ ψ n hψn hf hχinv hk h
      rwa [e] at this
    · have := Ws47.setIntegral_units_addChar_mul_charExt_inv_eq_zero_of_le v μ ψ n hψn' hf
        (χ := χ⁻¹) (fun u hu => hχinv.1 u hu) hk (by omega)
      rwa [e] at this
