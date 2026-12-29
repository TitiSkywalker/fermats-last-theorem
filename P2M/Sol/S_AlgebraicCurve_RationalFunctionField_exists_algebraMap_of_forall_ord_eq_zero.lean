module
public import Mathlib.FieldTheory.RatFunc.AsPolynomial
public import Mathlib.FieldTheory.RatFunc.Degree
public import Mathlib.NumberTheory.RatFunc.Ostrowski
public import Mathlib.RingTheory.DedekindDomain.Factorization
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Definitions.Def_AlgebraicCurve_RatFuncPlaces
public import Definitions.Def_AlgebraicCurve_PlaceEvaluation
public import Definitions.Def_AlgebraicCurve_RatFuncPlaceInfty
public import Theorems.Thm_AlgebraicCurve_Place_mem_of_ord_nonneg
public import Theorems.Thm_AlgebraicCurve_Place_ord_nonneg_of_mem
public import Theorems.Thm_AlgebraicCurve_Place_ord_algebraMap
public import Theorems.Thm_AlgebraicCurve_Place_ord_eq_neg_log_of_valuationSubring_eq
public import Theorems.Thm_AlgebraicCurve_RationalFunctionField_finite_setOf_ord_ne_zero
public import Theorems.Thm_AlgebraicCurve_RationalFunctionField_degree_eq_zero_of_forall_eq_ord
public import Theorems.Thm_AlgebraicCurve_RationalFunctionField_hasPrincipalDivisors
public import Theorems.Thm_AlgebraicCurve_Place_evalAt_congr
public import Theorems.Thm_AlgebraicCurve_Place_evalAt_algebraMap
public import Theorems.Thm_AlgebraicCurve_Place_evalAt_mul
public import Theorems.Thm_AlgebraicCurve_Place_evalAt_ne_zero
public import Theorems.Thm_AlgebraicCurve_Place_evalAt_inv
public import Theorems.Thm_AlgebraicCurve_Place_evalAt_zpow
public import Theorems.Thm_AlgebraicCurve_Place_isRational_iff_deg_eq_one
public import Theorems.Thm_AlgebraicCurve_Divisor_evalFun_add
public import Theorems.Thm_AlgebraicCurve_Divisor_evalFun_mul
public import Theorems.Thm_AlgebraicCurve_Divisor_evalFun_ne_zero
public import Theorems.Thm_AlgebraicCurve_Divisor_evalFun_zsmul
public import Theorems.Thm_AlgebraicCurve_Divisor_evalFun_zpow_left
public import Theorems.Thm_AlgebraicCurve_Divisor_evalFun_single_sub_single
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicCurve_RationalFunctionField_exists_algebraMap_of_forall_ord_eq_zero
attribute [-instance] AlgebraicCurve.IsCurveOver.instNontrivialKaehler AlgebraicCurve.IsCurveOver.instFreeKaehler AlgebraicCurve.IsCurveOver.toHasPrincipalDivisors AlgebraicCurve.IsCurveOver.instFiniteResidue AlgebraicCurve.instFundamentalIdentityOfSumRamificationInertia AlgebraicCurve.Place.instIsScalarTowerResidueFieldRestrictPushforward AlgebraicCurve.Place.instAlgebraResidueFieldRestrictPushforward AlgebraicCurve.Place.instIsLocalHomRestrictInclusion AlgebraicCurve.SemilinearAut.instDistribMulActionSubtypeProdRingAutMemSubgroupPic0 AlgebraicCurve.SemilinearAut.instDistribMulActionSubtypeProdRingAutMemSubgroupDivisor AlgebraicCurve.Pic0.instModuleZModTorsion AlgebraicCurve.SemilinearAut.instSMulSubtypeProdRingAutMemSubgroupPlace AlgebraicCurve.SemilinearAut.instDistribMulActionTorsion AlgebraicCurve.SemilinearAut.instSMulSubtypeProdRingAutMemSubgroupPic0 AlgebraicCurve.SemilinearAut.instSMulTorsion AlgebraicCurve.SemilinearAut.instMulActionSubtypeProdRingAutMemSubgroupPlace AlgebraicCurve.SemilinearAut.instSMulCommClassZModTorsion AlgebraicCurve.SemilinearAut.instMulSemiringActionSubtypeProdRingAutMemSubgroup instDecEqAlgebraicClosureRat WeierstrassCurve.Affine.Point.instDistribMulActionAlgEquiv WeierstrassCurve.Affine.Point.instModuleZModTorsionBy WeierstrassCurve.Affine.Point.instSMulTorsionBy WeierstrassCurve.Affine.Point.instDistribMulActionTorsionBy WeierstrassCurve.Affine.Point.instSMulAlgEquiv WeierstrassCurve.Affine.Point.instSMulCommClassAlgEquivZModTorsionBy
attribute [-simp] AlgebraicCurve.IsFrobeniusEndo.frobNormRingHom_apply ModularCurve.frobeniusPushforwardGeomLevelPic0_mk ModularCurve.coe_frobeniusGeomLevelEquiv_apply ModularCurve.coe_frobeniusPushforwardGeomLevelDegZero ModularCurve.heckeFibreGeomLevelPic0OfIsCurveOver_mk ModularCurve.frobeniusGeomLevel_apply_coe ModularCurve.frobeniusPullbackGeomLevelPic0OfIsCurveOver_mk ModularCurve.coe_heckeFibreGeomLevelDegZero ModularCurve.coe_frobeniusPullbackGeomLevelDegZero ModularCurve.frobeniusPullbackGeomLevelPic0_mk ModularCurve.frobeniusPullbackGeomLevel_single ModularCurve.heckeFibreGeomLevelPic0_mk ModularCurve.frobeniusPushforwardGeomLevelPic0OfIsCurveOver_mk ModularCurve.frobeniusPushforwardGeomLevel_single ModularCurve.qExpandAlgC_apply AlgebraicCurve.Divisor.mapRestrict_single AlgebraicCurve.Divisor.pushforward_single AlgebraicCurve.Place.coe_restrictInclusion AlgebraicCurve.Place.mem_fiber AlgebraicCurve.Place.restrict_toValuationSubring AlgebraicCurve.Divisor.degree_pushforward AlgebraicCurve.Place.restrictResidueMap_residue AlgebraicCurve.Pic0.coe_pushforwardDegZeroHom AlgebraicCurve.Pic0.coe_pullbackDegZeroHom AlgebraicCurve.Divisor.degree_pushforwardAlong AlgebraicCurve.Pic0.coe_degZeroCorrespondence AlgebraicCurve.Place.mem_fiberAlong AlgebraicCurve.SemilinearAut.toRingAut_inv AlgebraicCurve.SemilinearAut.smul_def AlgebraicCurve.SemilinearAut.smul_single AlgebraicCurve.SemilinearAut.smul_toValuationSubring AlgebraicCurve.SemilinearAut.baseAut_inv AlgebraicCurve.SemilinearAut.baseAut_ofAlgAut AlgebraicCurve.SemilinearAut.toRingAut_ofAlgAut AlgebraicCurve.SemilinearAut.torsionRep_apply AlgebraicCurve.SemilinearAut.toRingAut_one AlgebraicCurve.SemilinearAut.deg_smul AlgebraicCurve.SemilinearAut.degree_smul AlgebraicCurve.SemilinearAut.coe_degZeroSMulHom AlgebraicCurve.SemilinearAut.baseAut_mul
attribute [-simp] AlgebraicCurve.SemilinearAut.coe_smulValuationSubringEquiv_apply AlgebraicCurve.SemilinearAut.baseAut_one AlgebraicCurve.SemilinearAut.ofAlgAut_smul AlgebraicCurve.SemilinearAut.coe_torsion_smul AlgebraicCurve.SemilinearAut.toRingAut_mul AlgebraicCurve.coe_frobeniusPushforwardDegZero AlgebraicCurve.IsFrobeniusEndo.coe_frobeniusPullbackDegZero ModularCurve.jqNModC_one ModularCurve.qExpand_coeff_mul ModularCurve.qExpandₐ_apply ModularCurve.jqN_one ModularCurve.qExpand_single ModularCurve.dedekindPsi_one ModularCurve.ModularPolynomialData.mk.sizeOf_spec ModularCurve.evalAtJ_X ModularCurve.ModularPolynomialData.mk.injEq ModularCurve.constantCoeff_jNum ModularCurve.constantCoeff_eisenstein4 ModularCurve.qExpand_C ModularCurve.coeff_jq_neg_one ModularCurve.constantCoeff_jNumQ ModularCurve.reduceModBivar_C_X ModularCurve.laurentMap_coeff ModularCurve.reduceModBivar_X ModularCurve.laurentMap_single ModularCurve.evalAtJInt_X ModularCurve.evalAtJMod_X ModularCurve.jqNMod_one ModularCurve.aeval_heckeGen ModularCurve.coe_mTorsionGaloisRep_apply ModularCurve.eisensteinSystem_of_dvd ModularCurve.eisensteinSystem_of_not_dvd FreyPackage.mk.sizeOf_spec FreyPackage.mk.injEq WeierstrassCurve.Affine.Point.galoisRepModuleEnd_apply

set_option autoImplicit false

noncomputable section

open Polynomial IsDedekindDomain WithZero IsLocalRing

open scoped Polynomial

namespace AlgebraicCurve
p2m_export "AlgebraicCurve" "Place.mem_maximalIdeal_iff_adicValuation_lt_one Place.ord_ofHeightOneSpectrum_ne_zero_iff Place Place.ext Place.deg Place.ord_inv Divisor Divisor.degree Divisor.degree_single HasPrincipalDivisors Place.ofHeightOneSpectrum Place.ofHeightOneSpectrum_toValuationSubring Place.toValuationSubring Place.evalAt Divisor.evalFun Divisor.evalFun_def Divisor.evalFun_zero RationalFunctionField.hasPrincipalDivisors Place.evalAt_congr Place.evalAt_algebraMap Place.isRational_iff_deg_eq_one Divisor.evalFun_add Divisor.evalFun_mul Divisor.evalFun_zsmul Divisor.evalFun_zpow_left Divisor.evalFun_single_sub_single"
p2m_open "AlgebraicCurve"

scoped instance {K : Type*} [Field K] : HasPrincipalDivisors K (RatFunc K) :=
  RationalFunctionField.hasPrincipalDivisors K

namespace Place
p2m_export "AlgebraicCurve.Place" "adicValuation_valuationSubring isEquiv_adicValuation_of_valuationSubring_eq mem_maximalIdeal_iff_adicValuation_lt_one ord_ofHeightOneSpectrum_ne_zero_iff ext coe_algebraMap ResidueField deg adicValuation adicValuation_coe_eq_one_iff ord ord_mul ord_inv ord_coe_irreducible ord_zpow ofHeightOneSpectrum ofHeightOneSpectrum_toValuationSubring algebraMap_mem' toValuationSubring IsRational evalAt mem_of_ord_nonneg ord_nonneg_of_mem ord_algebraMap ord_eq_neg_log_of_valuationSubring_eq evalAt_congr evalAt_algebraMap evalAt_mul evalAt_ne_zero evalAt_inv isRational_iff_deg_eq_one"
p2m_open "AlgebraicCurve.Place~algebraMap_ne_zero"

variable {K F : Type*} [Field K] [Field F] [Algebra K F] (v : Place K F)

end Place

namespace RationalFunctionField
p2m_export "AlgebraicCurve.RationalFunctionField" "heightOneSpectrumOfIrreducible heightOneSpectrumOfIrreducible_asIdeal exists_irreducible_span finitePlace finitePlace_def algebraMap_mem_ofHeightOneSpectrum deg_finitePlace placeOfPoint placeOfPoint_eq_ofHeightOneSpectrum placeOfPoint_injective deg_placeOfPoint placeInfty placeInfty_toValuationSubring finite_setOf_ord_ne_zero degree_eq_zero_of_forall_eq_ord hasPrincipalDivisors ord_ofHeightOneSpectrum_of_span"
p2m_open "AlgebraicCurve.RationalFunctionField"

variable (K : Type*) [Field K]

theorem ord_finitePlace_ne_zero_iff {p : K[X]} (hp : Irreducible p) {q : K[X]} (hq : q ≠ 0) :
    (finitePlace K hp).ord (algebraMap K[X] (RatFunc K) q) ≠ 0 ↔ p ∣ q := by
  rw [finitePlace, Place.ord_ofHeightOneSpectrum_ne_zero_iff (K := K) _ hq,
    heightOneSpectrumOfIrreducible_asIdeal, Ideal.mem_span_singleton]

section PlaceInfty

variable [DecidableEq (RatFunc K)]

theorem placeInfty_ne_ofHeightOneSpectrum (w : HeightOneSpectrum K[X]) :
    placeInfty K ≠ Place.ofHeightOneSpectrum w := by
  intro h
  refine RatFunc.adicValuation_not_isEquiv_infty_valuation w
    ((Valuation.isEquiv_iff_valuationSubring _ _).mpr ?_)
  have h2 := congrArg Place.toValuationSubring h
  rw [placeInfty_toValuationSubring, Place.ofHeightOneSpectrum_toValuationSubring] at h2
  exact h2.symm

end PlaceInfty

variable {K}

theorem eq_ofHeightOneSpectrum_or_eq_placeInfty [DecidableEq (RatFunc K)]
    (v : Place K (RatFunc K)) :
    (∃ w : HeightOneSpectrum K[X], v = Place.ofHeightOneSpectrum w) ∨ v = placeInfty K := by
  rcases (RatFunc.valuation_isEquiv_infty_or_adic (v := v.adicValuation)).or with h | h
  · exact Or.inr (Place.ext (v.adicValuation_valuationSubring.symm.trans
      ((Valuation.isEquiv_iff_valuationSubring _ _).mp h)))
  · obtain ⟨w, hw, -⟩ := h
    exact Or.inl ⟨w, Place.ext (v.adicValuation_valuationSubring.symm.trans
      ((Valuation.isEquiv_iff_valuationSubring _ _).mp hw))⟩

section DegInfty

variable (K) [DecidableEq (RatFunc K)]

end DegInfty

end RationalFunctionField

namespace Place
p2m_export "AlgebraicCurve.Place" "adicValuation_valuationSubring isEquiv_adicValuation_of_valuationSubring_eq mem_maximalIdeal_iff_adicValuation_lt_one ord_ofHeightOneSpectrum_ne_zero_iff ext coe_algebraMap ResidueField deg adicValuation adicValuation_coe_eq_one_iff ord ord_mul ord_inv ord_coe_irreducible ord_zpow ofHeightOneSpectrum ofHeightOneSpectrum_toValuationSubring algebraMap_mem' toValuationSubring IsRational evalAt mem_of_ord_nonneg ord_nonneg_of_mem ord_algebraMap ord_eq_neg_log_of_valuationSubring_eq evalAt_congr evalAt_algebraMap evalAt_mul evalAt_ne_zero evalAt_inv isRational_iff_deg_eq_one"
p2m_open "AlgebraicCurve.Place~algebraMap_ne_zero"

variable {K F : Type*} [Field K] [Field F] [Algebra K F] (v : Place K F)

private theorem _root_.AlgebraicCurve.Place.isUnit_algebraMap {c : K} (hc : c ≠ 0) :
    IsUnit (algebraMap K v.toValuationSubring c) :=
  (isUnit_iff_ne_zero.mpr hc).map _

p2m_export "AlgebraicCurve.Place" "isUnit_algebraMap"

end Place

namespace RationalFunctionField
p2m_export "AlgebraicCurve.RationalFunctionField" "heightOneSpectrumOfIrreducible heightOneSpectrumOfIrreducible_asIdeal exists_irreducible_span finitePlace finitePlace_def algebraMap_mem_ofHeightOneSpectrum deg_finitePlace placeOfPoint placeOfPoint_eq_ofHeightOneSpectrum placeOfPoint_injective deg_placeOfPoint placeInfty placeInfty_toValuationSubring finite_setOf_ord_ne_zero degree_eq_zero_of_forall_eq_ord hasPrincipalDivisors ord_ofHeightOneSpectrum_of_span"
p2m_open "AlgebraicCurve.RationalFunctionField"

variable {K : Type*} [Field K]

section PlaceInftyOrd

variable [DecidableEq (RatFunc K)]

end PlaceInftyOrd

section IrreducibleDivisor

variable [DecidableEq (RatFunc K)]

end IrreducibleDivisor

def principalDivisor {f : RatFunc K} (hf : f ≠ 0) : Divisor K (RatFunc K) :=
  ⟨(finite_setOf_ord_ne_zero hf).toFinset, fun v => v.ord f, fun v => by
    simp [Set.Finite.mem_toFinset]⟩

@[scoped simp]
theorem principalDivisor_apply {f : RatFunc K} (hf : f ≠ 0) (v : Place K (RatFunc K)) :
    principalDivisor hf v = v.ord f := rfl

end RationalFunctionField
p2m_reactivate "P2MW.S_AlgebraicCurve_RationalFunctionField_exists_algebraMap_of_forall_ord_eq_zero.AlgebraicCurve.RationalFunctionField"

namespace RationalFunctionField
p2m_export "AlgebraicCurve.RationalFunctionField" "heightOneSpectrumOfIrreducible heightOneSpectrumOfIrreducible_asIdeal exists_irreducible_span finitePlace finitePlace_def algebraMap_mem_ofHeightOneSpectrum deg_finitePlace placeOfPoint placeOfPoint_eq_ofHeightOneSpectrum placeOfPoint_injective deg_placeOfPoint placeInfty placeInfty_toValuationSubring finite_setOf_ord_ne_zero degree_eq_zero_of_forall_eq_ord hasPrincipalDivisors ord_ofHeightOneSpectrum_of_span"
p2m_open "AlgebraicCurve.RationalFunctionField"

variable (K : Type*) [Field K]

theorem placeOfPoint_ne_placeInfty [DecidableEq (RatFunc K)] (a : K) :
    placeOfPoint K a ≠ placeInfty K := by
  rw [placeOfPoint_eq_ofHeightOneSpectrum]
  exact fun h => placeInfty_ne_ofHeightOneSpectrum K _ h.symm

variable {K}

variable (K)

theorem exists_eq_placeOfPoint [IsAlgClosed K] (w : HeightOneSpectrum K[X]) :
    ∃ a : K, Place.ofHeightOneSpectrum (K := K) (F := RatFunc K) w = placeOfPoint K a := by
  obtain ⟨p, hp, hwp⟩ := exists_irreducible_span K w

  have hdeg : p.degree ≠ 0 := by
    rw [IsAlgClosed.degree_eq_one_of_irreducible K hp]
    exact one_ne_zero
  obtain ⟨a, ha⟩ := IsAlgClosed.exists_root p hdeg
  refine ⟨a, ?_⟩

  have hassoc : Associated ((X : K[X]) - C a) p :=
    (irreducible_X_sub_C a).associated_of_dvd hp (dvd_iff_isRoot.mpr ha)
  have hideal : w = heightOneSpectrumOfIrreducible K (irreducible_X_sub_C a) :=
    HeightOneSpectrum.ext (by
      rw [hwp, heightOneSpectrumOfIrreducible_asIdeal]
      exact (Ideal.span_singleton_eq_span_singleton.mpr hassoc).symm)
  rw [hideal, placeOfPoint_eq_ofHeightOneSpectrum]

theorem eq_placeOfPoint_or_eq_placeInfty [IsAlgClosed K] [DecidableEq (RatFunc K)]
    (v : Place K (RatFunc K)) :
    (∃ a : K, v = placeOfPoint K a) ∨ v = placeInfty K := by
  rcases eq_ofHeightOneSpectrum_or_eq_placeInfty v with ⟨w, hw⟩ | hw
  · obtain ⟨a, ha⟩ := exists_eq_placeOfPoint K w
    exact Or.inl ⟨a, hw.trans ha⟩
  · exact Or.inr hw

private def ofOption [DecidableEq (RatFunc K)] : Option K → Place K (RatFunc K) :=
  fun o => o.elim (placeInfty K) (placeOfPoint K)

private theorem ofOption_bijective [IsAlgClosed K] [DecidableEq (RatFunc K)] :
    Function.Bijective (ofOption K) := by
  constructor
  · rintro (_ | a) (_ | b) h
    · rfl
    · exact absurd h.symm (placeOfPoint_ne_placeInfty K b)
    · exact absurd h (placeOfPoint_ne_placeInfty K a)
    · exact congrArg some (placeOfPoint_injective K h)
  · intro v
    rcases eq_placeOfPoint_or_eq_placeInfty K v with ⟨a, ha⟩ | ha
    · exact ⟨some a, ha.symm⟩
    · exact ⟨none, ha.symm⟩

def placeEquivOption [IsAlgClosed K] [DecidableEq (RatFunc K)] :
    Place K (RatFunc K) ≃ Option K :=
  (Equiv.ofBijective (ofOption K) (ofOption_bijective K)).symm

@[scoped simp]
theorem placeEquivOption_symm_some [IsAlgClosed K] [DecidableEq (RatFunc K)] (a : K) :
    (placeEquivOption K).symm (some a) = placeOfPoint K a := rfl

@[scoped simp]
theorem placeEquivOption_symm_none [IsAlgClosed K] [DecidableEq (RatFunc K)] :
    (placeEquivOption K).symm none = placeInfty K := rfl

@[scoped simp]
theorem placeEquivOption_placeOfPoint [IsAlgClosed K] [DecidableEq (RatFunc K)] (a : K) :
    placeEquivOption K (placeOfPoint K a) = some a :=
  (Equiv.ofBijective (ofOption K) (ofOption_bijective K)).symm_apply_apply (some a)

@[scoped simp]
theorem placeEquivOption_placeInfty [IsAlgClosed K] [DecidableEq (RatFunc K)] :
    placeEquivOption K (placeInfty K) = none :=
  (Equiv.ofBijective (ofOption K) (ofOption_bijective K)).symm_apply_apply none

end RationalFunctionField
p2m_reactivate "P2MW.S_AlgebraicCurve_RationalFunctionField_exists_algebraMap_of_forall_ord_eq_zero.AlgebraicCurve.RationalFunctionField"

namespace RationalFunctionField
p2m_export "AlgebraicCurve.RationalFunctionField" "heightOneSpectrumOfIrreducible heightOneSpectrumOfIrreducible_asIdeal exists_irreducible_span finitePlace finitePlace_def algebraMap_mem_ofHeightOneSpectrum deg_finitePlace placeOfPoint placeOfPoint_eq_ofHeightOneSpectrum placeOfPoint_injective deg_placeOfPoint placeInfty placeInfty_toValuationSubring finite_setOf_ord_ne_zero degree_eq_zero_of_forall_eq_ord hasPrincipalDivisors ord_ofHeightOneSpectrum_of_span"
p2m_open "AlgebraicCurve.RationalFunctionField"

variable {K : Type*} [Field K]

theorem algebraMap_polynomial_ne_zero {q : K[X]} (hq : q ≠ 0) :
    algebraMap K[X] (RatFunc K) q ≠ 0 :=
  RatFunc.algebraMap_ne_zero hq

theorem algebraMap_C (c : K) :
    algebraMap K[X] (RatFunc K) (C c) = algebraMap K (RatFunc K) c := by
  rw [IsScalarTower.algebraMap_apply K K[X] (RatFunc K), Polynomial.algebraMap_eq]

section PlaceInfty

variable [DecidableEq (RatFunc K)]

end PlaceInfty
p2m_reactivate "P2MW.S_AlgebraicCurve_RationalFunctionField_exists_algebraMap_of_forall_ord_eq_zero.AlgebraicCurve.RationalFunctionField"

section CrossRatio

variable [DecidableEq (RatFunc K)]

end CrossRatio
p2m_reactivate "P2MW.S_AlgebraicCurve_RationalFunctionField_exists_algebraMap_of_forall_ord_eq_zero.AlgebraicCurve.RationalFunctionField"

section Reciprocity

variable [IsAlgClosed K] [DecidableEq (RatFunc K)]

local instance : DecidableEq (Place K (RatFunc K)) := Classical.decEq _

omit [IsAlgClosed K] [DecidableEq (RatFunc K)] in

theorem exists_algebraMap_of_forall_ord_eq_zero {g : RatFunc K} (hg : g ≠ 0)
    (h : ∀ v : Place K (RatFunc K), v.ord g = 0) :
    ∃ c : K, c ≠ 0 ∧ g = algebraMap K (RatFunc K) c := by
  have hnum0 : g.num ≠ 0 := RatFunc.num_ne_zero hg
  have hden0 : g.denom ≠ 0 := g.denom_ne_zero
  have hnum0' : algebraMap K[X] (RatFunc K) g.num ≠ 0 := algebraMap_polynomial_ne_zero hnum0
  have hden0' : algebraMap K[X] (RatFunc K) g.denom ≠ 0 := algebraMap_polynomial_ne_zero hden0
  have hsplit : g = algebraMap K[X] (RatFunc K) g.num
      * (algebraMap K[X] (RatFunc K) g.denom)⁻¹ := by
    rw [← div_eq_mul_inv, g.num_div_denom]

  have hkey : ∀ p : K[X], Irreducible p → ¬p ∣ g.num ∧ ¬p ∣ g.denom := by
    intro p hpirr
    have hord : (finitePlace K hpirr).ord (algebraMap K[X] (RatFunc K) g.num)
        = (finitePlace K hpirr).ord (algebraMap K[X] (RatFunc K) g.denom) := by
      have h0 := h (finitePlace K hpirr)
      rw [hsplit, (finitePlace K hpirr).ord_mul hnum0' (inv_ne_zero hden0'),
        Place.ord_inv] at h0
      omega
    constructor
    · intro hdvd
      refine hpirr.not_isUnit (g.isCoprime_num_denom.isUnit_of_dvd' hdvd ?_)
      refine (ord_finitePlace_ne_zero_iff K hpirr hden0).mp ?_
      rw [← hord]
      exact (ord_finitePlace_ne_zero_iff K hpirr hnum0).mpr hdvd
    · intro hdvd
      refine hpirr.not_isUnit (g.isCoprime_num_denom.isUnit_of_dvd' ?_ hdvd)
      refine (ord_finitePlace_ne_zero_iff K hpirr hnum0).mp ?_
      rw [hord]
      exact (ord_finitePlace_ne_zero_iff K hpirr hden0).mpr hdvd
  have hunit : ∀ q : K[X], q ≠ 0 → (∀ p : K[X], Irreducible p → ¬p ∣ q) → IsUnit q := by
    intro q hq hp
    by_contra hu
    obtain ⟨p, hpirr, hpdvd⟩ := WfDvdMonoid.exists_irreducible_factor hu hq
    exact hp p hpirr hpdvd
  obtain ⟨c₁, hc₁u, hc₁⟩ :=
    Polynomial.isUnit_iff.mp (hunit g.num hnum0 fun p hp => (hkey p hp).1)
  obtain ⟨c₂, hc₂u, hc₂⟩ :=
    Polynomial.isUnit_iff.mp (hunit g.denom hden0 fun p hp => (hkey p hp).2)
  have hc₁0 : c₁ ≠ 0 := fun h0 => hnum0 (by rw [← hc₁, h0, map_zero])
  have hc₂0 : c₂ ≠ 0 := fun h0 => hden0 (by rw [← hc₂, h0, map_zero])
  refine ⟨c₁ / c₂, div_ne_zero hc₁0 hc₂0, ?_⟩
  rw [← g.num_div_denom, ← hc₁, ← hc₂, algebraMap_C, algebraMap_C, map_div₀]

end Reciprocity
p2m_reactivate "P2MW.S_AlgebraicCurve_RationalFunctionField_exists_algebraMap_of_forall_ord_eq_zero.AlgebraicCurve.RationalFunctionField"

end RationalFunctionField
p2m_reactivate "P2MW.S_AlgebraicCurve_RationalFunctionField_exists_algebraMap_of_forall_ord_eq_zero.AlgebraicCurve.RationalFunctionField"

end AlgebraicCurve
p2m_reactivate "P2MW.S_AlgebraicCurve_RationalFunctionField_exists_algebraMap_of_forall_ord_eq_zero.AlgebraicCurve.RationalFunctionField P2MW.S_AlgebraicCurve_RationalFunctionField_exists_algebraMap_of_forall_ord_eq_zero.AlgebraicCurve"

end
p2m_reactivate "P2MW.S_AlgebraicCurve_RationalFunctionField_exists_algebraMap_of_forall_ord_eq_zero.AlgebraicCurve.RationalFunctionField P2MW.S_AlgebraicCurve_RationalFunctionField_exists_algebraMap_of_forall_ord_eq_zero.AlgebraicCurve"

open Polynomial _root_.AlgebraicCurve _root_.P2MW.S_AlgebraicCurve_RationalFunctionField_exists_algebraMap_of_forall_ord_eq_zero.AlgebraicCurve _root_.AlgebraicCurve.RationalFunctionField _root_.P2MW.S_AlgebraicCurve_RationalFunctionField_exists_algebraMap_of_forall_ord_eq_zero.AlgebraicCurve.RationalFunctionField in
theorem solution {K : Type*} [Field K] {g : RatFunc K} (hg : g ≠ 0) (h : ∀ v : Place K (RatFunc K), v.ord g = 0) : ∃ c : K, c ≠ 0 ∧ g = algebraMap K (RatFunc K) c := by
  classical
  exact AlgebraicCurve.RationalFunctionField.exists_algebraMap_of_forall_ord_eq_zero hg h
