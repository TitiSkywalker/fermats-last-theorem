import Definitions.Def_ModularCurve_HeckeOperator
import Definitions.Def_ModularCurve_CuspidalClass
import Theorems.Thm_ModularCurve_modularFunctionFieldFull_algHom_ext
import Theorems.Thm_ModularCurve_isFrickeAutFull_frickeInvolutionFull_prime
import Theorems.Thm_ModularCurve_heckeBetaBar_coeffEmb
import Mathlib.LinearAlgebra.Dimension.Finrank
import Mathlib.FieldTheory.Relrank
import Theorems.Thm_ModularCurve_relfinrank_laurentBaseChange_modularFunctionFieldFull
import Theorems.Thm_ModularCurve_relfinrank_modularFunctionFieldFull_prime
import Theorems.Thm_ModularCurve_relfinrank_full_sq
import Theorems.Thm_ModularCurve_dedekindPsi_prime_pow
import Mathlib.Algebra.Algebra.Rat
import Theorems.Thm_ModularCurve_isFrickeAutFull_frickeInvolutionFull_sq
import Theorems.Thm_AlgebraicCurve_Place_sum_ramificationIndex_mul_inertiaDeg
import Theorems.Thm_ModularCurve_frickeInvolutionFull_apply_apply
import Theorems.Thm_ModularCurve_deg_cuspZeroBar
import Theorems.Thm_ModularCurve_isCusp_cuspInftyBar
import Theorems.Thm_ModularCurve_eq_cuspInftyBar_or_eq_cuspZeroBar
import Theorems.Thm_ModularCurve_exists_modularPolynomialData_evalSymm
import Theorems.Thm_AlgebraicCurve_Place_mem_toValuationSubring_of_isIntegral_adjoin
import Mathlib.FieldTheory.Perfect
import Theorems.Thm_ModularCurve_order_qExpand
import Theorems.Thm_ModularCurve_ord_cuspInftyBar_coeffEmb_jq
import Theorems.Thm_ModularCurve_ord_cuspInftyBar_coeffEmb_qExpand
import Theorems.Thm_ModularCurve_deg_cuspInftyBar
import Theorems.Thm_AlgebraicCurve_Place_sum_ramificationIndex_mul_inertiaDeg_le_finrank
import Theorems.Thm_AlgebraicCurve_Place_inertiaDeg_pos
import P2M.Util
namespace P2MW.S_ModularCurve_heckeAlphaBar_frickeInvolutionBar_sq
attribute [-instance] AlgebraicCurve.IsCurveOver.instNontrivialKaehler AlgebraicCurve.IsCurveOver.instFreeKaehler AlgebraicCurve.IsCurveOver.toHasPrincipalDivisors AlgebraicCurve.IsCurveOver.instFiniteResidue AlgebraicCurve.Place.instIsRankOneDiscreteWithZeroMultiplicativeIntAdicValuation AlgebraicCurve.Place.instIsTrivialOnWithZeroMultiplicativeIntAdicValuation instDecEqAlgebraicClosureRat WeierstrassCurve.Affine.Point.instDistribMulActionAlgEquiv WeierstrassCurve.Affine.Point.instModuleZModTorsionBy WeierstrassCurve.Affine.Point.instSMulTorsionBy WeierstrassCurve.Affine.Point.instDistribMulActionTorsionBy WeierstrassCurve.Affine.Point.instSMulAlgEquiv WeierstrassCurve.Affine.Point.instSMulCommClassAlgEquivZModTorsionBy
attribute [-simp] ModularForm.val_heckeDiagMatrix ModularForm.heckeU_zero ModularForm.heckeU_zero_left ModularForm.heckeT_zero ModularForm.val_heckeMatrix ModularForm.heckeMatrix_zero ModularForm.heckeT_zero_left ModularForm.heckeDiagMatrix_zero ModularForm.val_upperTriangularGL ModularCurve.jqNModC_one AlgebraicCurve.IsFrobeniusEndo.frobNormRingHom_apply ModularCurve.frobeniusPushforwardGeomLevelPic0_mk ModularCurve.coe_frobeniusGeomLevelEquiv_apply ModularCurve.coe_frobeniusPushforwardGeomLevelDegZero ModularCurve.heckeFibreGeomLevelPic0OfIsCurveOver_mk ModularCurve.frobeniusGeomLevel_apply_coe ModularCurve.frobeniusPullbackGeomLevelPic0OfIsCurveOver_mk ModularCurve.coe_heckeFibreGeomLevelDegZero ModularCurve.coe_frobeniusPullbackGeomLevelDegZero ModularCurve.frobeniusPullbackGeomLevelPic0_mk ModularCurve.frobeniusPullbackGeomLevel_single ModularCurve.heckeFibreGeomLevelPic0_mk ModularCurve.frobeniusPushforwardGeomLevelPic0OfIsCurveOver_mk ModularCurve.frobeniusPushforwardGeomLevel_single ModularCurve.qExpandAlgC_apply AlgebraicCurve.Place.congrEquiv_symm_apply AlgebraicCurve.RationalFunctionField.heightOneSpectrumOfIrreducible_asIdeal AlgebraicCurve.Place.congrRingEquiv_toValuationSubring AlgebraicCurve.Place.congrEquiv_apply AlgebraicCurve.Place.coe_comapSymmRingEquiv_apply AlgebraicCurve.RationalFunctionField.deg_placeOfPoint AlgebraicCurve.coe_frobeniusPushforwardDegZero AlgebraicCurve.IsFrobeniusEndo.coe_frobeniusPullbackDegZero ModularCurve.reduceModBivar_C_X ModularCurve.laurentMap_coeff ModularCurve.reduceModBivar_X ModularCurve.laurentMap_single ModularCurve.evalAtJInt_X ModularCurve.evalAtJMod_X ModularCurve.jqNMod_one
attribute [-simp] ModularCurve.aeval_heckeGen ModularCurve.coe_mTorsionGaloisRep_apply ModularCurve.eisensteinSystem_of_dvd ModularCurve.eisensteinSystem_of_not_dvd FreyPackage.mk.sizeOf_spec FreyPackage.mk.injEq WeierstrassCurve.Affine.Point.galoisRepModuleEnd_apply ModularCurve.eisensteinNumerator_nineteen ModularCurve.eisensteinNumerator_seventeen ModularCurve.eisensteinNumerator_eleven ModularCurve.eisensteinNumerator_five ModularCurve.eisensteinNumerator_seven ModularCurve.eisensteinNumerator_twentythree ModularCurve.eisensteinNumerator_thirteen ModularCurve.constantCoeff_dedekindEtaUnitQ

noncomputable section

p2m_open "AlgebraicCurve ModularCurve~mem_restrictAlong_iff IntermediateField"

namespace FibreSol

section Generic

variable {K F F' : Type*} [Field K] [Field F] [Field F'] [Algebra K F] [Algebra K F']

variable (α β : F →ₐ[K] F') (hα : α.toRingHom.IsIntegral) (hβ : β.toRingHom.IsIntegral)
  (σ : F' ≃ₐ[K] F') (τ : F ≃ₐ[K] F) (h : ∀ x, α (τ x) = σ (β x))
include h

end Generic

section GenericDeg

variable {K F F' : Type*} [Field K] [Field F] [Field F'] [Algebra K F] [Algebra K F']

theorem algHom_ext_baseChange {L : Type*} [Field L] [Algebra ℚ L] (F₀ : IntermediateField ℚ (LaurentSeries ℚ))
    {A : Type*} [DivisionRing A] [Algebra L A] {f g : laurentBaseChange L F₀ →ₐ[L] A}
    (hfg : ∀ x : F₀, f ⟨coeffEmb L x, coeffEmb_mem_laurentBaseChange L x.2⟩ = g ⟨coeffEmb L x, coeffEmb_mem_laurentBaseChange L x.2⟩) :
    f = g := by
  ext ⟨y, hy⟩
  change y ∈ IntermediateField.adjoin L (coeffEmb L '' (F₀ : Set (LaurentSeries ℚ))) at hy
  induction hy using IntermediateField.adjoin_induction with
  | mem y hyS =>
      obtain ⟨x, hx, rfl⟩ := hyS
      exact hfg ⟨x, hx⟩
  | algebraMap r =>
      have hr : (⟨algebraMap L (LaurentSeries L) r, (laurentBaseChange L F₀).algebraMap_mem r⟩ : laurentBaseChange L F₀)
          = algebraMap L (laurentBaseChange L F₀) r := Subtype.ext rfl
      rw [hr, f.commutes, g.commutes]
  | add x y hx hy ihx ihy =>
      show f (⟨x, hx⟩ + ⟨y, hy⟩) = g (⟨x, hx⟩ + ⟨y, hy⟩)
      rw [map_add, map_add, ihx, ihy]
  | inv x hx ih =>
      show f (⟨x, hx⟩⁻¹) = g (⟨x, hx⟩⁻¹)
      rw [map_inv₀, map_inv₀, ih]
  | mul x y hx hy ihx ihy =>
      show f (⟨x, hx⟩ * ⟨y, hy⟩) = g (⟨x, hx⟩ * ⟨y, hy⟩)
      rw [map_mul, map_mul, ihx, ihy]

end GenericDeg

section LevelSq

local notation "𝕂" => AlgebraicClosure ℚ

variable (p : ℕ) [hp : Fact p.Prime]

scoped instance : NeZero p := ⟨hp.out.ne_zero⟩

def betaQRingHom : modularFunctionFieldFull p →+* modularFunctionFieldFull (p * p) where
  toFun x := ⟨qExpand ℚ p x, full_degeneracy_map_le (N := p) p ⟨x, x.2, rfl⟩⟩
  map_one' := Subtype.ext (map_one (qExpand ℚ p))
  map_mul' _ _ := Subtype.ext (map_mul (qExpand ℚ p) _ _)
  map_zero' := Subtype.ext (map_zero (qExpand ℚ p))
  map_add' _ _ := Subtype.ext (map_add (qExpand ℚ p) _ _)

def betaQ : modularFunctionFieldFull p →ₐ[ℚ] modularFunctionFieldFull (p * p) := (betaQRingHom p).toRatAlgHom

theorem coe_fricke_sq (h2 : IsFrickeAutFull (p * p) (frickeInvolutionFull (p * p))) (x : modularFunctionFieldFull p) :
    ((frickeInvolutionFull p x : modularFunctionFieldFull p) : LaurentSeries ℚ)
      = ((frickeInvolutionFull (p * p) (betaQ p x) : modularFunctionFieldFull (p * p)) : LaurentSeries ℚ) := by
  have h1 : IsFrickeAutFull p (frickeInvolutionFull p) := isFrickeAutFull_frickeInvolutionFull_prime p
  let f : modularFunctionFieldFull p →ₐ[ℚ] LaurentSeries ℚ :=
    ((algebraMap (modularFunctionFieldFull p) (LaurentSeries ℚ)).comp
      (frickeInvolutionFull p).toRingEquiv.toRingHom).toRatAlgHom
  let g : modularFunctionFieldFull p →ₐ[ℚ] LaurentSeries ℚ :=
    ((algebraMap (modularFunctionFieldFull (p * p)) (LaurentSeries ℚ)).comp
      ((frickeInvolutionFull (p * p)).toRingEquiv.toRingHom.comp (betaQRingHom p))).toRatAlgHom
  suffices hfg : f = g from congrArg (fun φ => φ x) hfg
  refine modularFunctionFieldFull_algHom_ext (fun d hne hd => ?_)
  haveI := hne
  show ((frickeInvolutionFull p ⟨qExpand ℚ d jq, _⟩ : modularFunctionFieldFull p) : LaurentSeries ℚ)
    = ((frickeInvolutionFull (p * p) (betaQ p ⟨qExpand ℚ d jq, jqd_mem_full p hd⟩) : modularFunctionFieldFull (p * p)) : LaurentSeries ℚ)
  have hb : betaQ p ⟨qExpand ℚ d jq, jqd_mem_full p hd⟩
      = ⟨qExpand ℚ (p * d) jq, jqd_mem_full (p * p) (mul_dvd_mul_left p hd)⟩ :=
    Subtype.ext (qExpand_qExpand d p jq)
  rw [hb]
  rcases (Nat.dvd_prime hp.out).mp hd with rfl | rfl
  · rw [h1 1 p (one_mul p) inferInstance inferInstance,
      h2 (p * 1) p (by ring) inferInstance inferInstance]
  · rw [h1 d 1 (mul_one d) inferInstance inferInstance,
      h2 (d * d) 1 (mul_one _) inferInstance inferInstance]

theorem alpha_fricke_eq_fricke_beta (h2 : IsFrickeAutFull (p * p) (frickeInvolutionFull (p * p))) (x : modularFunctionFieldBar p) :
    heckeAlphaBar 𝕂 p p (frickeInvolutionBar p x) = frickeInvolutionBar (p * p) (heckeBetaBar 𝕂 p p x) := by
  set f : modularFunctionFieldBar p →ₐ[𝕂] modularFunctionFieldBar (p * p) :=
    (heckeAlphaBar 𝕂 p p).comp (frickeInvolutionBar p).toAlgHom
  set g : modularFunctionFieldBar p →ₐ[𝕂] modularFunctionFieldBar (p * p) :=
    (frickeInvolutionBar (p * p)).toAlgHom.comp (heckeBetaBar 𝕂 p p)
  suffices hfg : f = g from congrArg (fun φ => φ x) hfg
  refine algHom_ext_baseChange (modularFunctionFieldFull p) (fun y => ?_)
  apply Subtype.ext
  show ((heckeAlphaBar 𝕂 p p (frickeInvolutionBar p ⟨coeffEmb 𝕂 y, _⟩) : modularFunctionFieldBar (p * p)) : LaurentSeries 𝕂)
    = ((frickeInvolutionBar (p * p) (heckeBetaBar 𝕂 p p ⟨coeffEmb 𝕂 y, _⟩) : modularFunctionFieldBar (p * p)) : LaurentSeries 𝕂)
  rw [coe_heckeAlphaBar, frickeInvolutionBar_def, coe_geomAut_coeffEmb]
  have hb : heckeBetaBar 𝕂 p p ⟨coeffEmb 𝕂 (y : LaurentSeries ℚ), coeffEmb_mem_laurentBaseChange 𝕂 y.2⟩
      = ⟨coeffEmb 𝕂 ((betaQ p y : modularFunctionFieldFull (p * p)) : LaurentSeries ℚ),
          coeffEmb_mem_laurentBaseChange 𝕂 (betaQ p y).2⟩ :=
    Subtype.ext (heckeBetaBar_coeffEmb p p y.2)
  rw [hb, frickeInvolutionBar_def, coe_geomAut_coeffEmb, coe_fricke_sq p h2 y]

end LevelSq

section Degrees

local notation "𝕂" => AlgebraicClosure ℚ

variable (p : ℕ) [hp : Fact p.Prime]

end Degrees

section Cusps

local notation "𝕂" => AlgebraicClosure ℚ

variable (p : ℕ) [hp : Fact p.Prime]

abbrev jb (N : ℕ) [NeZero N] : modularFunctionFieldBar N :=
  ⟨coeffEmb 𝕂 jq, coeffEmb_mem_laurentBaseChange 𝕂 (jq_mem_full N)⟩

end Cusps

section Zero

local notation "𝕂" => AlgebraicClosure ℚ

variable (p : ℕ) [hp : Fact p.Prime]

end Zero

section Discharge

local notation "𝕂" => AlgebraicClosure ℚ

variable (p : ℕ) [hp : Fact p.Prime]

end Discharge

end FibreSol
p2m_reactivate "P2MW.S_ModularCurve_heckeAlphaBar_frickeInvolutionBar_sq.FibreSol"

end
p2m_reactivate "P2MW.S_ModularCurve_heckeAlphaBar_frickeInvolutionBar_sq.FibreSol"

p2m_open "ModularCurve~mem_restrictAlong_iff" in open AlgebraicCurve FibreSol in
theorem solution (p : ℕ) [hp : Fact (Nat.Prime p)] (x : modularFunctionFieldBar p) : heckeAlphaBar (AlgebraicClosure ℚ) p p (frickeInvolutionBar p x) = frickeInvolutionBar (p * p) (heckeBetaBar (AlgebraicClosure ℚ) p p x) :=
  FibreSol.alpha_fricke_eq_fricke_beta p (isFrickeAutFull_frickeInvolutionFull_sq p) x
