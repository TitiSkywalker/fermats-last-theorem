module
public import Definitions.Def_ModularCurve_HeckeOperator
public import Definitions.Def_ModularCurve_DegeneracyTower
public import Definitions.Def_ModularCurve_CharLFrobeniusGeomLevelUnconditional
public import Theorems.Thm_ModularCurve_qExpand_jqModC_eq_pow_unconditional
public import Theorems.Thm_AlgebraicCurve_separableAlong_of_charZero
public import Theorems.Thm_AlgebraicCurve_Place_sum_ramificationIndexAlong_mul_inertiaDegAlong
public import Theorems.Thm_AlgebraicCurve_Place_exists_ord_pos
public import Theorems.Thm_AlgebraicCurve_Place_mem_of_ord_nonneg
public import Theorems.Thm_AlgebraicCurve_Place_ord_eq_zero_iff_adicValuation_eq_one
public import Theorems.Thm_ModularCurve_finrankAlong_heckeBetaBar
public import Theorems.Thm_ModularCurve_towerSubstBar_finiteAlong
public import Theorems.Thm_ModularCurve_mapDomain_heckeDivBar_single
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_sum_ramificationIndexAlong_heckeBetaBar_of_deg_eq_one
attribute [-instance] ModularCurve.PhiGen.instNeZeroPhiGenCosetA ModularCurve.instIsDomainTensorProduct AlgebraicClosure.Rat.isGalois AlgebraicCurve.Place.instIsPrimeCenter AlgebraicCurve.Place.instIsFractionRingIntegralClosureAt AlgebraicCurve.Place.instIsTorsionFreeSubtypeMemValuationSubringToValuationSubringIntegralClosureAt AlgebraicCurve.Place.instIsDedekindDomainIntegralClosureAt AlgebraicCurve.Place.instFiniteSubtypeMemValuationSubringToValuationSubringIntegralClosureAt
attribute [-simp] ModularCurve.evalAtJqN_X ModularCurve.qTwistFun_coeff ModularCurve.swapBivar_C_X ModularCurve.PhiGen.cosetA_succ ModularCurve.qTwist_coeff ModularCurve.PhiGen.cosetB_zero ModularCurve.PhiGen.cosetA_zero ModularCurve.qTwist_single ModularCurve.swapBivar_X ModularCurve.aeval_toRingHom_X ModularCurve.PhiGen.cosetB_succ ModularForm.val_heckeDiagMatrix ModularForm.heckeU_zero ModularForm.heckeU_zero_left ModularForm.heckeT_zero ModularForm.val_heckeMatrix ModularForm.heckeMatrix_zero ModularForm.heckeT_zero_left ModularForm.heckeDiagMatrix_zero ModularForm.val_upperTriangularGL ModularCurve.coe_baseChangeEquiv_apply ModularCurve.baseChangeHom_tmul ModularCurve.qInftyPlaceBar_toValuationSubring ModularCurve.qSeriesBar_zero ModularCurve.qSeriesBar_add ModularCurve.cuspInftyFull_toValuationSubring ModularCurve.qInftyPlaceRat_toValuationSubring ModularCurve.qSeriesBar_mul ModularCurve.qSeriesBar_div ModularCurve.qSeriesBar_eq_zero_iff ModularCurve.coe_uniformizerBar ModularCurve.qSeriesBar_pow ModularCurve.cuspInfty_toValuationSubring ModularCurve.qSeriesBar_one ModularCurve.qSeriesBar_inv ModularCurve.qSeriesBar_sub ModularCurve.qSeriesBar_neg ModularCurve.coe_cuspidalDivisor₀ AlgebraicCurve.Place.placeOfPrime_toValuationSubring AlgebraicCurve.Place.mem_fiberOver
attribute [-simp] AlgebraicCurve.Place.fiberEquiv_symm_apply AlgebraicCurve.Place.fiberEquiv_apply AlgebraicCurve.Place.centerHeightOneSpectrum_asIdeal ModularCurve.eisensteinNumerator_nineteen ModularCurve.eisensteinNumerator_seventeen ModularCurve.eisensteinNumerator_eleven ModularCurve.eisensteinNumerator_five ModularCurve.eisensteinNumerator_seven ModularCurve.eisensteinNumerator_twentythree ModularCurve.eisensteinNumerator_thirteen ModularCurve.constantCoeff_dedekindEtaUnitQ

open AlgebraicCurve ModularCurve Finset

namespace S09S3

local notation "𝕂" => AlgebraicClosure ℚ

section Generic

variable {K F F' : Type*} [Field K] [Field F] [Field F'] [Algebra K F] [Algebra K F']

theorem deg_restrictAlong_mul_inertiaDegAlong (φ : F →ₐ[K] F') (hφ : φ.toRingHom.IsIntegral) (w : Place K F') :
    (w.restrictAlong φ hφ).deg * w.inertiaDegAlong φ hφ = w.deg := by
  letI := algebraAlong φ
  haveI := isScalarTower_along φ
  haveI := isIntegral_along φ hφ
  exact w.deg_restrict_mul_inertiaDeg

theorem inertiaDegAlong_eq_one_of_deg_eq_one (φ : F →ₐ[K] F') (hφ : φ.toRingHom.IsIntegral) (w : Place K F')
    (hw : w.deg = 1) : w.inertiaDegAlong φ hφ = 1 := by
  have h := deg_restrictAlong_mul_inertiaDegAlong φ hφ w
  rw [hw] at h
  exact Nat.eq_one_of_mul_eq_one_left h

end Generic

section Level

variable (N ℓ : ℕ) [NeZero N] [hl : Fact ℓ.Prime]

theorem finiteAlong_beta : FiniteAlong 𝕂 (heckeBetaBar 𝕂 N ℓ) := by
  rw [heckeBetaBar_eq_towerSubstBar]
  exact towerSubstBar_finiteAlong 𝕂 ℓ dvd_rfl

theorem sum_ramificationIndexAlong_heckeBetaBar (hlN : ¬ ℓ ∣ N) (hβ : HeckeBetaBarIntegral 𝕂 N ℓ)
    [HasPrincipalDivisors 𝕂 (modularFunctionFieldBar (N * ℓ))]
    (hdeg1 : ∀ W : Place 𝕂 (modularFunctionFieldBar (N * ℓ)), W.deg = 1)
    (v : Place 𝕂 (modularFunctionFieldBar N)) :
    ∑ W ∈ Place.fiberAlong (heckeBetaBar 𝕂 N ℓ) hβ v, (W.ramificationIndexAlong (heckeBetaBar 𝕂 N ℓ) : ℤ) = ℓ + 1 := by
  have h := Place.sum_ramificationIndexAlong_mul_inertiaDegAlong (heckeBetaBar 𝕂 N ℓ) hβ (finiteAlong_beta N ℓ)
    (separableAlong_of_charZero (heckeBetaBar 𝕂 N ℓ) hβ) v
  rw [finrankAlong_heckeBetaBar 𝕂 N ℓ, if_neg hlN] at h
  push_cast at h
  rw [← h]
  refine Finset.sum_congr rfl fun W _ => ?_
  rw [inertiaDegAlong_eq_one_of_deg_eq_one _ hβ W (hdeg1 W), Nat.cast_one, mul_one]

variable {k : Type*} [Field k] [CharP k ℓ]

end Level

end S09S3

theorem solution (N ℓ : ℕ) [NeZero N] [Fact ℓ.Prime] (hlN : ¬ ℓ ∣ N) (hβ : HeckeBetaBarIntegral (AlgebraicClosure ℚ) N ℓ) [HasPrincipalDivisors (AlgebraicClosure ℚ) (modularFunctionFieldBar (N * ℓ))] (hdeg1 : ∀ W : Place (AlgebraicClosure ℚ) (modularFunctionFieldBar (N * ℓ)), W.deg = 1) (v : Place (AlgebraicClosure ℚ) (modularFunctionFieldBar N)) : ∑ W ∈ Place.fiberAlong (heckeBetaBar (AlgebraicClosure ℚ) N ℓ) hβ v, (W.ramificationIndexAlong (heckeBetaBar (AlgebraicClosure ℚ) N ℓ) : ℤ) = ℓ + 1 := S09S3.sum_ramificationIndexAlong_heckeBetaBar N ℓ hlN hβ hdeg1 v
