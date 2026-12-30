module
public import Mathlib
public import Definitions.Def_ModularCurve_X1HeckeOperator
public import Definitions.Def_FLTPrelim_Ramification
public import Definitions.Def_ModularCurve_TwoChartModel
public import Definitions.Def_AlgebraicCurve_TwoChartIntegralModel
public import Definitions.Def_ModularCurve_JOnePGeom
public import Definitions.Def_AlgebraicGeometry_NeronModelPropertyBundleCarrier
public import Definitions.Def_AlgebraicGeometry_RelativePicardFunctor
public import Definitions.Def_AlgebraicGeometry_RepresentsRelSubPic
public import Definitions.Def_AlgebraicGeometry_RelPicardAlgEquivZeroCut
public import Definitions.Def_SheafOfModules_Monoidal
public import Definitions.Def_AlgebraicGeometry_SmoothProperCurveBase
public import Definitions.Def_AlgebraicGeometry_RelativePic0DesignationBaseChange
public import Definitions.Def_AlgebraicGeometry_RelSubPicBaseChange
public import Definitions.Def_AlgebraicGeometry_RelPicardPullback
public import Definitions.Def_AlgebraicGeometry_ModulesRigidify
public import Definitions.Def_AlgebraicGeometry_NeronModelEndomorphismExtension
public import Definitions.Def_ModularCurve_JOnePOpsV2
public import Definitions.Def_ModularCurve_X1HeckeModule
public import Definitions.Def_AlgebraicCurve_PlaceEvaluation
public import Definitions.Def_AlgebraicGeometry_RelSubPicGroup
public import Theorems.Thm_AlgebraicGeometry_Scheme_Modules_IsInvertible_exists_tensor_inverse
public import Definitions.Def_AlgebraicGeometry_RelPicardAlgEquivZeroGroupCut
public import Definitions.Def_AlgebraicCurve_CurveModel
public import Definitions.Def_AlgebraicCurve_IsCurveOver
public import Definitions.Def_AlgebraicGeometry_IdealSheafModule
public import Definitions.Def_AlgebraicGeometry_RelEffCartierDivOfPoint
public import Definitions.Def_ModularCurve_IgusaFunctionFieldX1
public import Definitions.Def_AlgebraicCurve_GluedPic0
public import Definitions.Def_ModularCurve_AtkinLehnerPartial
public import Definitions.Def_ModularForm_HeckeOperator
public import Definitions.Def_ModularCurve_JqCoeff
public import Theorems.Thm_ModularCurve_XOneP_exists_algEquiv_x1FunctionFieldBar_coeffMap_apply_eq_atkinLehnerSlash_p
public import Theorems.Thm_EisensteinWeightOne_tsum_coeff_e1Chi3_mul_exp_eq_tsum_exp_hexagonal
public import Theorems.Thm_ModularCurve_exists_algEquiv_laurentBaseChange_qExpFunctionFieldC_coeffMap_apply_eq_of_slash_heckeDiagMatrix
public import Theorems.Thm_ModularCurve_exists_odd_isIntegralQExp_qExpansion_atkinLehnerSlash_coeff_mem_adjoin_exp_of_three_le
public import Theorems.Thm_ModularCurve_XOneP_exists_algEquiv_laurentBaseChange_x1x0FunctionFieldC_coeffMap_apply_eq_atkinLehnerSlash_sq
public import P2M.Sol.S_ModularForm_exists_coe_eq_slash_and_qExpansion_coeff_mem_range_of_mem_gamma0_of_mul_eq
public import P2M.Sol.S_UpperHalfPlane_qExpansion_coeff_nat_mul
public import Theorems.Thm_ModularCurve_XOneP_exists_coprime_apply_heckeAlphaOneBar_eq_heckeBetaOneBar_diamondAutBar_of_atkinLehnerSlash_p_of_atkinLehnerSlash_sq
public import Theorems.Thm_ModularCurve_exists_algEquiv_laurentBaseChange_cover
public import Theorems.Thm_ModularCurve_XOneP_coe_apply_coeffEmb_eq_coeffEmb_atkinLehnerInvolutionFull_of_atkinLehnerSlash_p
public import Theorems.Thm_ModularCurve_XOneP_coe_apply_eq_coeffEmb_qExpand_mul_jq_of_atkinLehnerSlash_p
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_XOneP_exists_coprime_algEquiv_algEquiv_apply_heckeAlphaOneBar_eq_heckeBetaOneBar_diamondAutBar_and_apply_heckeBetaOneBar_eq_of_atkinLehnerInvolutionFull
attribute [-instance] CohCarrier.iotaDeg_range_finiteIndex CohCarrier.Gamma0Upper_finiteIndex CohCarrier.HeckeData.V_isScalarTower CohCarrier.HeckeData.opSubalgebra_isMulCommutative CohCarrier.HeckeData.mTheta_isPrime ModularCurve.PhiGen.instNeZeroPhiGenCosetA
attribute [-simp] CohCarrier.conjUpperMat_apply_11 CohCarrier.conjUpperMat_apply_10 CohCarrier.mem_Gamma0Upper CohCarrier.val_gamma0Units ModularCurve.JH.torsionGaloisRep_apply CohCarrier.Gen.dia.sizeOf_spec CohCarrier.Gen.U.injEq CohCarrier.Gen.T.sizeOf_spec CohCarrier.Gen.U.sizeOf_spec CohCarrier.Gen.T.injEq CohCarrier.Gen.dia.injEq CohCarrier.HeckeData.mk.sizeOf_spec CohCarrier.HeckeData.opAlgHom_X CohCarrier.HeckeData.toMLₒ_apply CohCarrier.HeckeData.mk.injEq CohCarrier.frickeH1L_apply CohCarrier.frickeMat_apply_10 CohCarrier.frickeEquiv_symm_apply CohCarrier.frickeMat_apply_01 CohCarrier.coe_frickeHom CohCarrier.frickeMat_apply_00 CohCarrier.frickeMat_apply_11 CohCarrier.frickeEquiv_apply CohCarrier.frickeH1_apply ModularCurve.evalAtJqN_X ModularCurve.qTwistFun_coeff ModularCurve.swapBivar_C_X ModularCurve.PhiGen.cosetA_succ ModularCurve.qTwist_coeff ModularCurve.PhiGen.cosetB_zero ModularCurve.PhiGen.cosetA_zero ModularCurve.qTwist_single ModularCurve.swapBivar_X ModularCurve.aeval_toRingHom_X ModularCurve.PhiGen.cosetB_succ ModularCurve.qExpandAlgHomC_apply

set_option autoImplicit false

p2m_open "CategoryTheory CategoryTheory.Limits CategoryTheory.MonoidalCategory AlgebraicGeometry AlgebraicGeometry.RelPicard NeronModelInfra GoodReductionJacobian AlgebraicGeometry.SmoothProperCurve AlgebraicCurve"

open scoped MatrixGroups ModularForm

theorem solution
    (p : ℕ) [Fact p.Prime] (M : ℕ) [NeZero M] (hM : 5 ≤ M) (hpM : ¬ p ∣ M) [NeZero p]

    (hβdef : ModularCurve.HeckeBetaOneDefined (M * p) p) :
    ∃ d d' : ℕ, d.Coprime (M * p) ∧ d'.Coprime (M * p) ∧
      ∃ (τ : ↥(ModularCurve.x1FunctionFieldBar (M * p)) ≃ₐ[AlgebraicClosure ℚ] ↥(ModularCurve.x1FunctionFieldBar (M * p)))
        (W : ↥(ModularCurve.laurentBaseChange (AlgebraicClosure ℚ) (ModularCurve.x1x0FunctionFieldC ℚ (M * p) (M * p * p))) ≃ₐ[AlgebraicClosure ℚ] ↥(ModularCurve.laurentBaseChange (AlgebraicClosure ℚ) (ModularCurve.x1x0FunctionFieldC ℚ (M * p) (M * p * p)))),

        (∀ (f : ↥(ModularCurve.modularFunctionFieldFull (M * p)))
          (hf : ModularCurve.coeffEmb (AlgebraicClosure ℚ) (f : LaurentSeries ℚ) ∈ ModularCurve.x1FunctionFieldBar (M * p)),
          ((τ ⟨ModularCurve.coeffEmb (AlgebraicClosure ℚ) (f : LaurentSeries ℚ), hf⟩ : ↥(ModularCurve.x1FunctionFieldBar (M * p))) : LaurentSeries (AlgebraicClosure ℚ)) =
            ModularCurve.coeffEmb (AlgebraicClosure ℚ) ((ModularCurve.atkinLehnerInvolutionFull M p f :
              ↥(ModularCurve.modularFunctionFieldFull (M * p))) : LaurentSeries ℚ)) ∧

        (∀ x : ↥(ModularCurve.x1FunctionFieldBar (M * p)),
          W (ModularCurve.heckeAlphaOneBar (AlgebraicClosure ℚ) (M * p) p x) =
            ModularCurve.heckeBetaOneBar (AlgebraicClosure ℚ) (M * p) p
              (ModularCurve.diamondAutBar (M * p) d (τ x))) ∧

        (∀ x : ↥(ModularCurve.x1FunctionFieldBar (M * p)),
          W (ModularCurve.heckeBetaOneBar (AlgebraicClosure ℚ) (M * p) p x) =
            ModularCurve.heckeAlphaOneBar (AlgebraicClosure ℚ) (M * p) p
              (ModularCurve.diamondAutBar (M * p) d' (τ x))) := by
  classical
  haveI : Algebra.IsAlgebraic ℚ (AlgebraicClosure ℚ) := AlgebraicClosure.isAlgebraic ℚ

  let ι : AlgebraicClosure ℚ →+* ℂ := ((IsAlgClosed.lift : AlgebraicClosure ℚ →ₐ[ℚ] ℂ) : AlgebraicClosure ℚ →+* ℂ)

  have hcop : Nat.Coprime p M := (Nat.Prime.coprime_iff_not_dvd Fact.out).mpr hpM
  obtain ⟨u, v, huv⟩ := Nat.isCoprime_iff_coprime.mpr hcop
  obtain ⟨u₂, v₂, huv₂⟩ := Nat.isCoprime_iff_coprime.mpr (Nat.Coprime.pow_left 2 hcop)
  have hrel : (p : ℤ) * u - (M : ℤ) * (-v) = 1 := by linear_combination huv
  have hrel₂ : (p : ℤ) ^ 2 * u₂ - (M : ℤ) * (-v₂) = 1 := by
    push_cast at huv₂
    linear_combination huv₂
  let γ : SL(2, ℤ) := ⟨!![1, -v; (M : ℤ), (p : ℤ) * u], by rw [Matrix.det_fin_two_of]; linear_combination hrel⟩
  let γ' : SL(2, ℤ) := ⟨!![u, -(-v); -(M : ℤ), (p : ℤ)], by rw [Matrix.det_fin_two_of]; linear_combination hrel⟩
  let δ : SL(2, ℤ) := ⟨!![1, -v₂; (M : ℤ), (p : ℤ) ^ 2 * u₂], by rw [Matrix.det_fin_two_of]; linear_combination hrel₂⟩
  let δ' : SL(2, ℤ) := ⟨!![u₂, -(-v₂); -(M : ℤ), (p : ℤ) ^ 2], by rw [Matrix.det_fin_two_of]; linear_combination hrel₂⟩

  obtain ⟨τ, hτ⟩ := ModularCurve.XOneP.exists_algEquiv_x1FunctionFieldBar_coeffMap_apply_eq_atkinLehnerSlash_p p M hpM (-v) u hrel γ γ' rfl rfl ι
  obtain ⟨W, hW⟩ := ModularCurve.XOneP.exists_algEquiv_laurentBaseChange_x1x0FunctionFieldC_coeffMap_apply_eq_atkinLehnerSlash_sq p M hpM (-v₂) u₂ hrel₂ δ δ' rfl rfl ι

  obtain ⟨d, d', hd, hd', hL1, hL2⟩ :=
    ModularCurve.XOneP.exists_coprime_apply_heckeAlphaOneBar_eq_heckeBetaOneBar_diamondAutBar_of_atkinLehnerSlash_p_of_atkinLehnerSlash_sq p M hpM hM hβdef ι (-v) u hrel γ γ' rfl rfl (-v₂) u₂ hrel₂ δ δ' rfl rfl τ hτ W hW
  have hplus := ModularCurve.XOneP.coe_apply_eq_coeffEmb_qExpand_mul_jq_of_atkinLehnerSlash_p p M hpM (-v) u hrel γ rfl ι τ hτ.2.1 hτ.2.2.2
  have hAL := ModularCurve.XOneP.coe_apply_coeffEmb_eq_coeffEmb_atkinLehnerInvolutionFull_of_atkinLehnerSlash_p p M hpM hM τ hplus
  exact ⟨d, d', hd, hd', τ, W, hAL, hL1, hL2⟩
