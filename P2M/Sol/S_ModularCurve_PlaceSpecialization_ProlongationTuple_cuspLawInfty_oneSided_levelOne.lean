import Mathlib
import Definitions.Def_ModularCurve_ProlongationTuple
import Definitions.Def_ModularCurve_ModularUnit
import Definitions.Def_ModularCurve_LevelOneProlongationPair
import Definitions.Def_AlgebraicCurve_RatFuncPlaceInfty
import Theorems.Thm_ModularCurve_PlaceSpecialization_exists_levelOneProlongationPair_of_prolongationTuple
import Definitions.Def_AlgebraicCurve_PoleDivisorPackage
import Definitions.Def_ModularCurve_DegeneracyTower
import Definitions.Def_ModularCurve_FrobeniusModL
import Definitions.Def_ModularCurve_NodeLocalizedPresentation
import Definitions.Def_ModularCurve_ReductionModL
import Definitions.Def_ModularCurve_TateSlots
import Definitions.Def_TateCurve_DefectLines
import Definitions.Def_WeierstrassCurve_EDSEngine
import Definitions.Def_AlgebraicCurve_AdelicIndex
import Definitions.Def_Compat_Mathlib430
import Definitions.Def_ModularCurve_NodeLocalized
import Definitions.Def_ModularCurve_TateFormal
import Definitions.Def_NumberTheory_DivisorConvolution
import Theorems.Thm_AlgebraicCurve_Place_exists_of_valuationSubring
import Theorems.Thm_AlgebraicCurve_RationalFunctionField_ord_placeInfty
import Theorems.Thm_ModularCurve_PlaceSpecialization_redFst_eq_placeInfty_of_forall_ord_le_zero
import Theorems.Thm_ModularCurve_existsUnique_kroneckerRemainder
import Theorems.Thm_ModularCurve_exists_isFrickeAutFull_of_neZero
import Theorems.Thm_ModularCurve_finiteDimensional_adjoin_coeffEmb_jq_of_neZero
import Theorems.Thm_ModularCurve_hasPrincipalDivisors_modularFunctionFieldBar_unconditional
import Theorems.Thm_ModularCurve_pow_char_eq_qExpand_of_coeff_fixed
import Theorems.Thm_ModularCurve_qExpand_jqModC_eq_pow_unconditional
import Theorems.Thm_ModularCurve_relfinrank_full_eq_dedekindPsi
import Theorems.Thm_ModularCurve_relfinrank_laurentBaseChange_modularFunctionFieldFull
import Theorems.Thm_TateCurve_defectCoeff_one
import Theorems.Thm_ModularCurve_PlaceSpecialization_LevelOneProlongationPair_cuspLawInfty_oneSided
namespace P2MW.S_ModularCurve_PlaceSpecialization_ProlongationTuple_cuspLawInfty_oneSided_levelOne
attribute [-instance] ModularCurve.PhiGen.instNeZeroPhiGenCosetA AlgebraicCurve.RationalFunctionField.instNontrivialSubtypeUnitsWithZeroMultiplicativeIntMemSubgroupValueGroupRatFuncValuationInftyValuation_definitions AlgebraicCurve.Place.instIsPrimeCenter AlgebraicCurve.Place.instIsFractionRingIntegralClosureAt AlgebraicCurve.Place.instIsTorsionFreeSubtypeMemValuationSubringToValuationSubringIntegralClosureAt AlgebraicCurve.Place.instIsDedekindDomainIntegralClosureAt AlgebraicCurve.Place.instFiniteSubtypeMemValuationSubringToValuationSubringIntegralClosureAt ModularCurve.instIsElliptic_tateLaurent ModularCurve.instIsElliptic_tateBase WeierstrassCurve.instIsEllipticBaseChange WeierstrassCurve.Univ.Affine.instAddGroupPointFieldBaseChangeMvPolynomialCoeffIntCurve WeierstrassCurve.Univ.instIsEllipticFieldPointedCurve WeierstrassCurve.Univ.instCommRingPoly ModularCurve.NodeLocalized.isLocalization_nodeDenominators ModularCurve.NodeLocalized.algebraEvalRange ModularCurve.NodeLocalized.isLocalRing_modularLocalizedAtPoint
attribute [-simp] ModularForm.val_heckeDiagMatrix ModularForm.heckeU_zero ModularForm.heckeU_zero_left ModularForm.heckeT_zero ModularForm.val_heckeMatrix ModularForm.heckeMatrix_zero ModularForm.heckeT_zero_left ModularForm.heckeDiagMatrix_zero ModularForm.val_upperTriangularGL ModularCurve.evalAtJqN_X ModularCurve.qTwistFun_coeff ModularCurve.swapBivar_C_X ModularCurve.PhiGen.cosetA_succ ModularCurve.qTwist_coeff ModularCurve.PhiGen.cosetB_zero ModularCurve.PhiGen.cosetA_zero ModularCurve.qTwist_single ModularCurve.swapBivar_X ModularCurve.aeval_toRingHom_X ModularCurve.PhiGen.cosetB_succ AlgebraicCurve.RationalFunctionField.placeEquivOption_placeInfty AlgebraicCurve.RationalFunctionField.placeEquivOption_symm_some AlgebraicCurve.RationalFunctionField.placeEquivOption_placeOfPoint AlgebraicCurve.RationalFunctionField.placeEquivOption_symm_none AlgebraicCurve.mulAdele_apply AlgebraicCurve.residuePairing_apply_coe AlgebraicCurve.mem_adeleBdd AlgebraicCurve.weilSmul_one AlgebraicCurve.diagonalHom_apply AlgebraicCurve.weilSmul_apply AlgebraicCurve.adeleSpaceMul_coe AlgebraicCurve.mulAdele_one AlgebraicCurve.TranscendenceTower.mk.sizeOf_spec AlgebraicCurve.IntegralBasisInLSpace.mk.injEq AlgebraicCurve.TranscendenceTower.mk.injEq AlgebraicCurve.PoleDivisorPackage.mk.sizeOf_spec AlgebraicCurve.IntegralBasisInLSpace.mk.sizeOf_spec AlgebraicCurve.PoleDivisorPackage.mk.injEq AlgebraicCurve.Place.placeOfPrime_toValuationSubring AlgebraicCurve.Place.mem_fiberOver
attribute [-simp] AlgebraicCurve.Place.fiberEquiv_symm_apply AlgebraicCurve.Place.fiberEquiv_apply AlgebraicCurve.Place.centerHeightOneSpectrum_asIdeal ModularCurve.coe_towerInclBar ModularCurve.coe_towerSubstBar ModularCurve.tateLaurent_a₆ ModularCurve.tatePowerSeries_a₄ ModularCurve.tatePowerSeries_a₆ ModularCurve.tateLaurent_a₄ ModularCurve.tatePowerSeries_a₁ ModularCurve.tatePowerSeries_a₂ ModularCurve.tatePowerSeries_a₃ ModularCurve.tateUnivCurve_a₂ ModularCurve.tateUnivCurve_a₃ ModularCurve.tateUnivCurve_a₆ ModularCurve.nonToricPoint_fst ModularCurve.toricPoint_snd ModularCurve.tateUnivCurve_a₁ ModularCurve.nonToricPoint_snd ModularCurve.tateUnivCurve_a₄ ModularCurve.toricPoint_fst TateCurve.curve_a₂ TateCurve.b_one TateCurve.curve_a₁ TateCurve.term_zero TateCurve.curve_a₆ TateCurve.curve_a₄ TateCurve.curve_a₃ TateCurve.yfun_zero TateCurve.xfun_zero TateCurve.yTerm_zero TateCurve.xTerm_zero TateCurve.xCoeffFull_succ TateCurve.a₆Coeff_zero TateCurve.a₄Coeff_succ TateCurve.a₄Coeff_zero TateCurve.cauchyMul_zero TateCurve.a₆Coeff_succ TateCurve.yCoeffFull_succ TateCurve.xCoeffFull_zero
attribute [-simp] TateCurve.yCoeffFull_zero TateCurve.cauchyMulInt_zero TateCurve.cauchyMulInt3_zero TateCurve.tent_one TateCurve.Gz_zero TateCurve.cauchyMulInt_one TateCurve.tent_zero TateCurve.Fz_zero FLT.DivisorConvolution.sigma_zero_right FLT.DivisorConvolution.sigma_one_right FLT.DivisorConvolution.sigmaConv_one FLT.DivisorConvolution.sigmaConv_zero compl₂EDSAux_neg_two compl₂EDSAux_zero WeierstrassCurve.ωe_zero WeierstrassCurve.Univ.pointedCurve_a₁ WeierstrassCurve.Univ.polyToField_polynomial WeierstrassCurve.Coeff.A₁.sizeOf_spec compl₂EDS_zero compl₂EDS_one WeierstrassCurve.Univ.Affine.smulY_zero Param.C.sizeOf_spec EllSequence.redInvarDenom_zero compl₂EDSAux_two compl₂EDSAux_neg_one compl₂EDSAux_one WeierstrassCurve.Coeff.A₆.sizeOf_spec WeierstrassCurve.ψc_neg WeierstrassCurve.Univ.Affine.smulY_one WeierstrassCurve.Univ.Affine.smulX_one WeierstrassCurve.Coeff.A₂.sizeOf_spec WeierstrassCurve.Univ.pointedCurve_a₄ compl₂EDS_neg WeierstrassCurve.Univ.pointedCurve_a₃ EllSequence.redInvarDenom_two WeierstrassCurve.Univ.pointedCurve_a₆ Param.D.sizeOf_spec WeierstrassCurve.ωe_one WeierstrassCurve.Univ.Affine.smulX_zero WeierstrassCurve.Coeff.A₃.sizeOf_spec
attribute [-simp] EllSequence.redInvarDenom_one WeierstrassCurve.Coeff.A₄.sizeOf_spec WeierstrassCurve.Univ.pointedCurve_a₂ Param.B.sizeOf_spec compl₂EDS_two ModularCurve.NodeLocalized.coe_modularEvalAt ModularCurve.reductionDivAlong_apply ModularCurve.coe_reductionDegZeroAlong ModularCurve.coe_frobeniusModL ModularCurve.coe_frobeniusDegZeroPullbackModL ModularCurve.coe_frobeniusDegZeroPushforwardModL

set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 1600000
set_option synthInstance.maxHeartbeats 1600000

open AlgebraicCurve IsLocalRing ModularCurve

noncomputable section

namespace L1E4

variable {q : ℕ} [Fact q.Prime] {A : ValuationSubring (AlgebraicClosure ℚ)}
  {k : Type*} [Field k] [CharP k q] {red : A →+* k}
  {data : ModularPolynomialData q} {hKr : KroneckerCongruence q data}
  {hα : HeckeAlphaBarIntegral (AlgebraicClosure ℚ) 1 q}
  {hβ : HeckeBetaBarIntegral (AlgebraicClosure ℚ) 1 q}

local notation "𝕂" => AlgebraicClosure ℚ

theorem qExpand_congr {R : Type*} [CommRing R] {m n : ℕ} [NeZero m] [NeZero n] (h : m = n)
    (f : LaurentSeries R) : qExpand R m f = qExpand R n f := by
  subst h; rfl

theorem jqFun_eq :
    (PlaceSpecialization.jqFun (q := q) : modularFunctionFieldBar (1 * q))
      = PlaceSpecialization.ProlongationTuple.jQFun 1 q := by
  apply Subtype.ext
  show coeffEmb 𝕂 (qExpand ℚ (1 * q) jq) = coeffEmb 𝕂 (qExpand ℚ q jq)
  rw [qExpand_congr (R := ℚ) (one_mul q) jq]

theorem jFun_eq :
    (PlaceSpecialization.jFun (q := q) : modularFunctionFieldBar (1 * q))
      = PlaceSpecialization.ProlongationTuple.jFun 1 q := rfl

theorem tInfty_eq :
    (PlaceSpecialization.tInfty (q := q) : modularFunctionFieldBar (1 * q))
      = PlaceSpecialization.ProlongationTuple.tInfty 1 q := by
  show PlaceSpecialization.jqFun (q := q) / PlaceSpecialization.jFun (q := q) ^ (1 * q)
      = PlaceSpecialization.ProlongationTuple.jQFun 1 q / PlaceSpecialization.ProlongationTuple.jFun 1 q ^ q
  rw [jqFun_eq, jFun_eq]
  exact congrArg (fun n : ℕ => PlaceSpecialization.ProlongationTuple.jQFun 1 q
      / PlaceSpecialization.ProlongationTuple.jFun 1 q ^ n) (one_mul q)

theorem isInftySide_iff (P : PlaceSpecialization A q 1 data hKr k red hα hβ)
    (W : Place 𝕂 (modularFunctionFieldBar (1 * q))) :
    PlaceSpecialization.ProlongationTuple.IsInftySide P W ↔ PlaceSpecialization.IsInftySide P W := by
  constructor
  · rintro ⟨hc, τ, hτ, hv⟩
    refine ⟨fun a => hc a, τ, hτ, ?_⟩
    rw [tInfty_eq]; exact hv
  · rintro ⟨hc, τ, hτ, hv⟩
    refine ⟨fun a => hc a, τ, hτ, ?_⟩
    rw [← tInfty_eq]; exact hv

theorem redBar_eq {P : PlaceSpecialization A q 1 data hKr k red hα hβ}
    (R : PlaceSpecialization.ProlongationTuple P) (R' : P.LevelOneProlongationPair) :
    R'.redBar = R.redBar := by
  apply RingHom.ext
  intro x
  obtain ⟨a, rfl⟩ : ∃ a : A, IsLocalRing.residue A a = x := Ideal.Quotient.mk_surjective x
  rw [R'.redBar_residue, R.redBar_residue]

theorem ι_eq {P : PlaceSpecialization A q 1 data hKr k red hα hβ}
    (R : PlaceSpecialization.ProlongationTuple P) (R' : P.LevelOneProlongationPair)
    (x : modularFunctionFieldFullC (ResidueField A) 1) : R'.ι x = R.ι x := by
  apply Subtype.ext
  rw [R'.ι_coe, R.ι_coe, redBar_eq R R']

section Clauses

variable {P : PlaceSpecialization A q 1 data hKr k red hα hβ}

open Classical in

theorem clause_cuspInfty (R : PlaceSpecialization.ProlongationTuple P)
    (f : modularFunctionFieldBar (1 * q)) (h₁ : f ∈ R.R₁.integers) (hf : R.R₁.residue ⟨f, h₁⟩ ≠ 0)
    (D : Divisor 𝕂 (modularFunctionFieldBar (1 * q))) (hD : ∀ W, D W = W.ord f)
    (c : Place 𝕂 (modularFunctionFieldBar (1 * q)))
    (hc : PlaceSpecialization.ProlongationTuple.IsInftySide P c) :
    Finsupp.mapDomain P.reduceFst (D.filter (PlaceSpecialization.ProlongationTuple.IsInftySide P))
        (P.reduceFst c) = (P.reduceFst c).ord (R.residue₁ ⟨f, h₁⟩) := by

  have hred : P.reduceFst c = P.reduceFst (cuspInftyBar (1 * q)) := by
    show P.redFst c = P.redFst (cuspInftyBar (1 * q))
    rw [PlaceSpecialization.redFst_eq_placeInfty_of_forall_ord_le_zero P c hc.1,
      PlaceSpecialization.redFst_cuspInftyBar P]
  obtain ⟨R', h1, h2⟩ := PlaceSpecialization.exists_levelOneProlongationPair_of_prolongationTuple R
  have hι : ∀ x, R'.ι x = R.ι x := ι_eq R R'
  revert h1 h2 hι
  cases R' with
  | mk redBar' hrb ι' hι' R₁' R₂' f1 f2 f3 f4 =>
    intro h1 h2 hι
    dsimp only at h1 h2 hι
    subst h1 h2
    have key := PlaceSpecialization.LevelOneProlongationPair.cuspLawInfty_oneSided
      (⟨redBar', hrb, ι', hι', R.R₁, R.R₂, f1, f2, f3, f4⟩ : P.LevelOneProlongationPair) f h₁ hf D hD
    have hfilter : D.filter (PlaceSpecialization.ProlongationTuple.IsInftySide P)
        = D.filter (PlaceSpecialization.IsInftySide P) := by
      ext W
      by_cases hW : PlaceSpecialization.IsInftySide P W
      · rw [Finsupp.filter_apply_pos _ _ hW, Finsupp.filter_apply_pos _ _ ((isInftySide_iff P W).mpr hW)]
      · rw [Finsupp.filter_apply_neg _ _ hW,
          Finsupp.filter_apply_neg _ _ (fun h => hW ((isInftySide_iff P W).mp h))]
    have lhs : Finsupp.mapDomain P.reduceFst (D.filter (PlaceSpecialization.ProlongationTuple.IsInftySide P))
          (P.reduceFst (cuspInftyBar (1 * q)))
        = Finsupp.mapDomain P.redFst (D.filter (PlaceSpecialization.IsInftySide P))
          (P.redFst (cuspInftyBar (1 * q))) := by
      rw [hfilter]; rfl
    have rhs : (R.residue₁ ⟨f, h₁⟩ : modularFunctionFieldC k 1)
        = PlaceSpecialization.LevelOneProlongationPair.residue₁
            (⟨redBar', hrb, ι', hι', R.R₁, R.R₂, f1, f2, f3, f4⟩ : P.LevelOneProlongationPair) ⟨f, h₁⟩ := by
      show R.ι (R.R₁.residue ⟨f, h₁⟩) = ι' (R.R₁.residue ⟨f, h₁⟩)
      exact (hι _).symm
    rw [hred, lhs, rhs]
    exact key

end Clauses

end L1E4

end

open L1E4 in
open ModularCurve.PlaceSpecialization (ProlongationTuple) in
open ModularCurve.PlaceSpecialization.ProlongationTuple (IsInftySide) in

open Classical in
theorem solution {q : ℕ} [Fact q.Prime]
    {A : ValuationSubring (AlgebraicClosure ℚ)} {k : Type*} [Field k]
    [CharP k q] {red : A →+* k} {data : ModularPolynomialData q}
    {hKr : KroneckerCongruence q data}
    {hα : HeckeAlphaBarIntegral (AlgebraicClosure ℚ) 1 q}
    {hβ : HeckeBetaBarIntegral (AlgebraicClosure ℚ) 1 q}
    (P : PlaceSpecialization A q 1 data hKr k red hα hβ)
    (R : ProlongationTuple P) (hmodel : R.IsModel) :
    ∀ (f : modularFunctionFieldBar (1 * q)) (h₁ : f ∈ R.R₁.integers),
      R.R₁.residue ⟨f, h₁⟩ ≠ 0 →
      ∀ D : Divisor (AlgebraicClosure ℚ) (modularFunctionFieldBar (1 * q)),
        (∀ W, D W = W.ord f) →
        ∀ c : Place (AlgebraicClosure ℚ) (modularFunctionFieldBar (1 * q)),
          IsInftySide P c →
          Finsupp.mapDomain P.reduceFst (D.filter (IsInftySide P)) (P.reduceFst c)
            = (P.reduceFst c).ord (R.residue₁ ⟨f, h₁⟩) :=
  fun f h₁ hf D hD c hc => clause_cuspInfty R f h₁ hf D hD c hc
