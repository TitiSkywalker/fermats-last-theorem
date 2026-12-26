module
public import Mathlib
public import Definitions.Def_AlgebraicCurve_Repartitions
public import Definitions.Def_AlgebraicCurve_RatFuncPlaces
public import Definitions.Def_AlgebraicCurve_RatFuncPlaceInfty
public import Definitions.Def_AlgebraicCurve_GluedPic0
public import Theorems.Thm_AlgebraicCurve_RationalFunctionField_ord_placeOfPoint_algebraMap
public import Theorems.Thm_AlgebraicCurve_RationalFunctionField_ord_placeInfty
public import Theorems.Thm_AlgebraicCurve_RationalFunctionField_eq_placeOfPoint_or_eq_placeInfty
public import Theorems.Thm_AlgebraicCurve_RationalFunctionField_placeOfPoint_ne_placeInfty
public import Theorems.Thm_AlgebraicCurve_RationalFunctionField_deg_placeInfty
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicCurve_finrank_riemannRochSpace_eq_degree_add_one_of_ringEquiv_ratFunc
attribute [-instance] AlgebraicCurve.IsCurveOver.instNontrivialKaehler AlgebraicCurve.IsCurveOver.instFreeKaehler AlgebraicCurve.IsCurveOver.toHasPrincipalDivisors AlgebraicCurve.IsCurveOver.instFiniteResidue AlgebraicCurve.instFundamentalIdentityOfSumRamificationInertia AlgebraicCurve.Place.instIsScalarTowerResidueFieldRestrictPushforward AlgebraicCurve.Place.instAlgebraResidueFieldRestrictPushforward AlgebraicCurve.Place.instIsLocalHomRestrictInclusion AlgebraicCurve.SemilinearAut.instDistribMulActionSubtypeProdRingAutMemSubgroupPic0 AlgebraicCurve.SemilinearAut.instDistribMulActionSubtypeProdRingAutMemSubgroupDivisor AlgebraicCurve.Pic0.instModuleZModTorsion AlgebraicCurve.SemilinearAut.instSMulSubtypeProdRingAutMemSubgroupPlace AlgebraicCurve.SemilinearAut.instDistribMulActionTorsion AlgebraicCurve.SemilinearAut.instSMulSubtypeProdRingAutMemSubgroupPic0 AlgebraicCurve.SemilinearAut.instSMulTorsion AlgebraicCurve.SemilinearAut.instMulActionSubtypeProdRingAutMemSubgroupPlace AlgebraicCurve.SemilinearAut.instSMulCommClassZModTorsion AlgebraicCurve.SemilinearAut.instMulSemiringActionSubtypeProdRingAutMemSubgroup instDecEqAlgebraicClosureRat WeierstrassCurve.Affine.Point.instDistribMulActionAlgEquiv WeierstrassCurve.Affine.Point.instModuleZModTorsionBy WeierstrassCurve.Affine.Point.instSMulTorsionBy WeierstrassCurve.Affine.Point.instDistribMulActionTorsionBy WeierstrassCurve.Affine.Point.instSMulAlgEquiv WeierstrassCurve.Affine.Point.instSMulCommClassAlgEquivZModTorsionBy AlgebraicCurve.RationalFunctionField.instNontrivialSubtypeUnitsWithZeroMultiplicativeIntMemSubgroupValueGroupRatFuncValuationInftyValuation_definitions
attribute [-simp] AlgebraicCurve.IsFrobeniusEndo.frobNormRingHom_apply ModularCurve.frobeniusPushforwardGeomLevelPic0_mk ModularCurve.coe_frobeniusGeomLevelEquiv_apply ModularCurve.coe_frobeniusPushforwardGeomLevelDegZero ModularCurve.heckeFibreGeomLevelPic0OfIsCurveOver_mk ModularCurve.frobeniusGeomLevel_apply_coe ModularCurve.frobeniusPullbackGeomLevelPic0OfIsCurveOver_mk ModularCurve.coe_heckeFibreGeomLevelDegZero ModularCurve.coe_frobeniusPullbackGeomLevelDegZero ModularCurve.frobeniusPullbackGeomLevelPic0_mk ModularCurve.frobeniusPullbackGeomLevel_single ModularCurve.heckeFibreGeomLevelPic0_mk ModularCurve.frobeniusPushforwardGeomLevelPic0OfIsCurveOver_mk ModularCurve.frobeniusPushforwardGeomLevel_single ModularCurve.qExpandAlgC_apply AlgebraicCurve.Divisor.mapRestrict_single AlgebraicCurve.Divisor.pushforward_single AlgebraicCurve.Place.coe_restrictInclusion AlgebraicCurve.Place.mem_fiber AlgebraicCurve.Place.restrict_toValuationSubring AlgebraicCurve.Divisor.degree_pushforward AlgebraicCurve.Place.restrictResidueMap_residue AlgebraicCurve.Pic0.coe_pushforwardDegZeroHom AlgebraicCurve.Pic0.coe_pullbackDegZeroHom AlgebraicCurve.Divisor.degree_pushforwardAlong AlgebraicCurve.Pic0.coe_degZeroCorrespondence AlgebraicCurve.Place.mem_fiberAlong AlgebraicCurve.SemilinearAut.toRingAut_inv AlgebraicCurve.SemilinearAut.smul_def AlgebraicCurve.SemilinearAut.smul_single AlgebraicCurve.SemilinearAut.smul_toValuationSubring AlgebraicCurve.SemilinearAut.baseAut_inv AlgebraicCurve.SemilinearAut.baseAut_ofAlgAut AlgebraicCurve.SemilinearAut.toRingAut_ofAlgAut AlgebraicCurve.SemilinearAut.torsionRep_apply AlgebraicCurve.SemilinearAut.toRingAut_one AlgebraicCurve.SemilinearAut.deg_smul AlgebraicCurve.SemilinearAut.degree_smul AlgebraicCurve.SemilinearAut.coe_degZeroSMulHom AlgebraicCurve.SemilinearAut.baseAut_mul
attribute [-simp] AlgebraicCurve.SemilinearAut.coe_smulValuationSubringEquiv_apply AlgebraicCurve.SemilinearAut.baseAut_one AlgebraicCurve.SemilinearAut.ofAlgAut_smul AlgebraicCurve.SemilinearAut.coe_torsion_smul AlgebraicCurve.SemilinearAut.toRingAut_mul AlgebraicCurve.coe_frobeniusPushforwardDegZero AlgebraicCurve.IsFrobeniusEndo.coe_frobeniusPullbackDegZero ModularCurve.jqNModC_one ModularCurve.qExpand_coeff_mul ModularCurve.qExpandₐ_apply ModularCurve.jqN_one ModularCurve.qExpand_single ModularCurve.dedekindPsi_one ModularCurve.ModularPolynomialData.mk.sizeOf_spec ModularCurve.evalAtJ_X ModularCurve.ModularPolynomialData.mk.injEq ModularCurve.constantCoeff_jNum ModularCurve.constantCoeff_eisenstein4 ModularCurve.qExpand_C ModularCurve.coeff_jq_neg_one ModularCurve.constantCoeff_jNumQ ModularCurve.reduceModBivar_C_X ModularCurve.laurentMap_coeff ModularCurve.reduceModBivar_X ModularCurve.laurentMap_single ModularCurve.evalAtJInt_X ModularCurve.evalAtJMod_X ModularCurve.jqNMod_one ModularCurve.aeval_heckeGen ModularCurve.coe_mTorsionGaloisRep_apply ModularCurve.eisensteinSystem_of_dvd ModularCurve.eisensteinSystem_of_not_dvd FreyPackage.mk.sizeOf_spec FreyPackage.mk.injEq WeierstrassCurve.Affine.Point.galoisRepModuleEnd_apply AlgebraicCurve.RationalFunctionField.placeEquivOption_placeInfty AlgebraicCurve.RationalFunctionField.placeEquivOption_symm_some AlgebraicCurve.RationalFunctionField.placeEquivOption_placeOfPoint AlgebraicCurve.RationalFunctionField.placeEquivOption_symm_none

set_option autoImplicit false

noncomputable section

open IsLocalRing

namespace AlgebraicCurve
p2m_export "AlgebraicCurve" "riemannRochSpace mem_riemannRochSpace_iff Place Place.coe_algebraMap Place.ord_inv Divisor Divisor.degree Place.ofHeightOneSpectrum RationalFunctionField.placeOfPoint Place.congrEquiv Place.congrEquiv_apply Place.residue_algebraMap"
p2m_open "AlgebraicCurve"

namespace Place
p2m_export "AlgebraicCurve.Place" "adicValuation_eq_exp_neg_ord ext coe_algebraMap ResidueField deg adicValuation ord ord_mul ord_inv ofHeightOneSpectrum mk.injEq toValuationSubring mk mem_iff_adicValuation_le_one mem_maximalIdeal_iff_adicValuation_lt_one comapSymmRingEquiv congrRingEquiv ord_congrRingEquiv congrResidueAlgEquiv deg_congrRingEquiv congrEquiv congrEquiv_apply residue_algebraMap HasValue hasValue_algebraMap"
p2m_open "AlgebraicCurve.Place~restrict"

variable {K F : Type*} [Field K] [Field F] [Algebra K F] {v : Place K F}

namespace HasValue p2m_export "AlgebraicCurve.Place.HasValue" "residue_eq mul inv unique" end HasValue
namespace HasValue
p2m_open_scoped "AlgebraicCurve.Place.HasValue" in
private theorem _root_.AlgebraicCurve.Place.HasValue.add {g g' : F} {a a' : K} (h : v.HasValue g a) (h' : v.HasValue g' a') :
    v.HasValue (g + g') (a + a') := by
  obtain ⟨hg, hr⟩ := h
  obtain ⟨hg', hr'⟩ := h'
  refine ⟨add_mem hg hg', ?_⟩
  have hx : (⟨g + g', add_mem hg hg'⟩ : v.toValuationSubring) = ⟨g, hg⟩ + ⟨g', hg'⟩ := rfl
  rw [hx, map_add, hr, hr', map_add]

end HasValue
p2m_export "AlgebraicCurve.Place" "HasValue.add"
namespace HasValue
p2m_open_scoped "AlgebraicCurve.Place.HasValue" in
private theorem _root_.AlgebraicCurve.Place.HasValue.neg {g : F} {a : K} (h : v.HasValue g a) : v.HasValue (-g) (-a) := by
  obtain ⟨hg, hr⟩ := h
  refine ⟨neg_mem hg, ?_⟩
  have hx : (⟨-g, neg_mem hg⟩ : v.toValuationSubring) = -⟨g, hg⟩ := rfl
  rw [hx, map_neg, hr, map_neg]

end HasValue
p2m_export "AlgebraicCurve.Place" "HasValue.neg"
namespace HasValue
p2m_open_scoped "AlgebraicCurve.Place.HasValue" in
private theorem _root_.AlgebraicCurve.Place.HasValue.smul {g : F} {a : K} (c : K) (h : v.HasValue g a) : v.HasValue (c • g) (c * a) := by
  rw [Algebra.smul_def]
  exact (hasValue_algebraMap v c).mul h

end HasValue
p2m_export "AlgebraicCurve.Place" "HasValue.smul"

end Place

section NodePairs

variable {K F : Type*} [Field K] [Field F] [Algebra K F]

end NodePairs

end AlgebraicCurve

namespace AlgebraicCurve
p2m_export "AlgebraicCurve" "riemannRochSpace mem_riemannRochSpace_iff Place Place.coe_algebraMap Place.ord_inv Divisor Divisor.degree Place.ofHeightOneSpectrum RationalFunctionField.placeOfPoint Place.congrEquiv Place.congrEquiv_apply Place.residue_algebraMap"
p2m_open "AlgebraicCurve"
namespace RationalFunctionField
p2m_export "AlgebraicCurve.RationalFunctionField" "heightOneSpectrumOfIrreducible heightOneSpectrumOfIrreducible_asIdeal algebraMap_mem_ofHeightOneSpectrum residueOfHeightOneSpectrum residueOfHeightOneSpectrum_apply ker_residueOfHeightOneSpectrum surjective_residueOfHeightOneSpectrum placeOfPoint placeOfPoint_injective deg_placeOfPoint placeInfty ord_placeOfPoint_algebraMap ord_placeInfty eq_placeOfPoint_or_eq_placeInfty placeOfPoint_ne_placeInfty deg_placeInfty"
p2m_open "AlgebraicCurve.RationalFunctionField"

open Polynomial
open scoped Polynomial

variable (k : Type*) [Field k]

section Points

def divisorPoints (E : Divisor k (RatFunc k)) : Finset k :=
  E.support.preimage (placeOfPoint k) ((placeOfPoint_injective k).injOn)

variable {k}

@[scoped simp]
theorem mem_divisorPoints {E : Divisor k (RatFunc k)} {a : k} :
    a ∈ divisorPoints k E ↔ E (placeOfPoint k a) ≠ 0 := by
  simp [divisorPoints]

variable (k) in

def divisorPolynomial (E : Divisor k (RatFunc k)) : k[X] :=
  ∏ a ∈ divisorPoints k E, (X - C a) ^ (E (placeOfPoint k a)).toNat

theorem divisorPolynomial_ne_zero (E : Divisor k (RatFunc k)) : divisorPolynomial k E ≠ 0 := by
  rw [divisorPolynomial]
  exact Finset.prod_ne_zero_iff.mpr fun a _ => pow_ne_zero _ (X_sub_C_ne_zero a)

theorem algebraMap_divisorPolynomial_ne_zero (E : Divisor k (RatFunc k)) :
    algebraMap k[X] (RatFunc k) (divisorPolynomial k E) ≠ 0 :=
  (map_ne_zero_iff _ (IsFractionRing.injective k[X] (RatFunc k))).mpr (divisorPolynomial_ne_zero E)

theorem rootMultiplicity_divisorPolynomial (E : Divisor k (RatFunc k)) (b : k) :
    rootMultiplicity b (divisorPolynomial k E) = (E (placeOfPoint k b)).toNat := by
  classical
  rw [divisorPolynomial]
  have key : ∀ s : Finset k, rootMultiplicity b (∏ a ∈ s, (X - C a) ^ (E (placeOfPoint k a)).toNat)
      = if b ∈ s then (E (placeOfPoint k b)).toNat else 0 := by
    intro s
    induction s using Finset.induction_on with
    | empty => simp
    | insert a s ha ih =>
      rw [Finset.prod_insert ha, rootMultiplicity_mul, ih]
      · by_cases hb : b = a
        · subst hb
          rw [rootMultiplicity_X_sub_C_pow]
          simp [ha]
        · have h0 : rootMultiplicity b ((X - C a) ^ (E (placeOfPoint k a)).toNat) = 0 := by
            refine rootMultiplicity_eq_zero ?_
            rw [IsRoot, eval_pow, eval_sub, eval_X, eval_C]
            exact pow_ne_zero _ (sub_ne_zero.mpr hb)
          rw [h0]
          simp [hb]
      · exact mul_ne_zero (pow_ne_zero _ (X_sub_C_ne_zero a))
          (Finset.prod_ne_zero_iff.mpr fun a _ => pow_ne_zero _ (X_sub_C_ne_zero a))
  rw [key]
  by_cases hb : b ∈ divisorPoints k E
  · simp [hb]
  · rw [if_neg hb]
    rw [mem_divisorPoints, not_not] at hb
    simp [hb]

theorem natDegree_divisorPolynomial (E : Divisor k (RatFunc k)) :
    (divisorPolynomial k E).natDegree = ∑ a ∈ divisorPoints k E, (E (placeOfPoint k a)).toNat := by
  rw [divisorPolynomial, natDegree_prod _ _ fun a _ => pow_ne_zero _ (X_sub_C_ne_zero a)]
  simp

theorem ord_placeOfPoint_divisorPolynomial (E : Divisor k (RatFunc k)) (b : k) :
    (placeOfPoint k b).ord (algebraMap k[X] (RatFunc k) (divisorPolynomial k E))
      = (E (placeOfPoint k b)).toNat := by
  rw [ord_placeOfPoint_algebraMap b (divisorPolynomial_ne_zero E), rootMultiplicity_divisorPolynomial]

theorem ord_placeInfty_divisorPolynomial [DecidableEq (RatFunc k)] (E : Divisor k (RatFunc k)) :
    (placeInfty k).ord (algebraMap k[X] (RatFunc k) (divisorPolynomial k E))
      = -((divisorPolynomial k E).natDegree : ℤ) := by
  rw [ord_placeInfty (algebraMap_divisorPolynomial_ne_zero E), RatFunc.intDegree_polynomial]

theorem ord_placeOfPoint_div_divisorPolynomial (E : Divisor k (RatFunc k)) {P : k[X]} (hP : P ≠ 0) (b : k) :
    (placeOfPoint k b).ord (algebraMap k[X] (RatFunc k) P / algebraMap k[X] (RatFunc k) (divisorPolynomial k E))
      = (rootMultiplicity b P : ℤ) - (E (placeOfPoint k b)).toNat := by
  have hP' : algebraMap k[X] (RatFunc k) P ≠ 0 :=
    (map_ne_zero_iff _ (IsFractionRing.injective k[X] (RatFunc k))).mpr hP
  rw [div_eq_mul_inv, (placeOfPoint k b).ord_mul hP' (inv_ne_zero (algebraMap_divisorPolynomial_ne_zero E)),
    Place.ord_inv, ord_placeOfPoint_algebraMap b hP, ord_placeOfPoint_divisorPolynomial]
  ring

theorem ord_placeInfty_div_divisorPolynomial [DecidableEq (RatFunc k)] (E : Divisor k (RatFunc k)) {P : k[X]} (hP : P ≠ 0) :
    (placeInfty k).ord (algebraMap k[X] (RatFunc k) P / algebraMap k[X] (RatFunc k) (divisorPolynomial k E))
      = ((divisorPolynomial k E).natDegree : ℤ) - P.natDegree := by
  have hP' : algebraMap k[X] (RatFunc k) P ≠ 0 :=
    (map_ne_zero_iff _ (IsFractionRing.injective k[X] (RatFunc k))).mpr hP
  rw [div_eq_mul_inv, (placeInfty k).ord_mul hP' (inv_ne_zero (algebraMap_divisorPolynomial_ne_zero E)),
    Place.ord_inv, ord_placeInfty hP', RatFunc.intDegree_polynomial, ord_placeInfty_divisorPolynomial]
  ring

open scoped Classical in

theorem support_subset_insert [IsAlgClosed k] [DecidableEq (RatFunc k)] (E : Divisor k (RatFunc k)) :
    E.support ⊆ insert (placeInfty k) ((divisorPoints k E).image (placeOfPoint k)) := by
  intro v hv
  rcases eq_placeOfPoint_or_eq_placeInfty k v with ⟨a, rfl⟩ | rfl
  · refine Finset.mem_insert_of_mem (Finset.mem_image_of_mem _ ?_)
    exact mem_divisorPoints.mpr (Finsupp.mem_support_iff.mp hv)
  · exact Finset.mem_insert_self _ _

theorem degree_eq_sum_divisorPoints [IsAlgClosed k] [DecidableEq (RatFunc k)] (E : Divisor k (RatFunc k)) :
    E.degree = (∑ a ∈ divisorPoints k E, E (placeOfPoint k a)) + E (placeInfty k) := by
  classical
  have h1 : E.degree = ∑ v ∈ insert (placeInfty k) ((divisorPoints k E).image (placeOfPoint k)),
      E v * (v.deg : ℤ) := by
    rw [Divisor.degree, Finsupp.liftAddHom_apply, Finsupp.sum_of_support_subset E (support_subset_insert E)]
    · rfl
    · intro v _
      exact zero_mul _
  rw [h1, Finset.sum_insert, Finset.sum_image fun a _ b _ h => placeOfPoint_injective k h,
    deg_placeInfty, add_comm]
  · simp [deg_placeOfPoint]
  · simp only [Finset.mem_image, not_exists, not_and]
    exact fun a _ h => placeOfPoint_ne_placeInfty k a h

theorem degree_eq_natDegree_add [IsAlgClosed k] [DecidableEq (RatFunc k)] {E : Divisor k (RatFunc k)}
    (hE : 0 ≤ E) :
    E.degree = (divisorPolynomial k E).natDegree + E (placeInfty k) := by
  rw [degree_eq_sum_divisorPoints, natDegree_divisorPolynomial, Nat.cast_sum]
  congr 1
  exact Finset.sum_congr rfl fun a _ => (Int.toNat_of_nonneg (hE _)).symm

theorem degree_nonneg [IsAlgClosed k] [DecidableEq (RatFunc k)] {E : Divisor k (RatFunc k)}
    (hE : 0 ≤ E) : 0 ≤ E.degree := by
  rw [degree_eq_natDegree_add hE]
  have := hE (placeInfty k)
  simp only [Finsupp.coe_zero, Pi.zero_apply] at this
  omega

end Points

end RationalFunctionField
p2m_reactivate "P2MW.S_AlgebraicCurve_finrank_riemannRochSpace_eq_degree_add_one_of_ringEquiv_ratFunc.AlgebraicCurve.RationalFunctionField"
end AlgebraicCurve
p2m_reactivate "P2MW.S_AlgebraicCurve_finrank_riemannRochSpace_eq_degree_add_one_of_ringEquiv_ratFunc.AlgebraicCurve.RationalFunctionField P2MW.S_AlgebraicCurve_finrank_riemannRochSpace_eq_degree_add_one_of_ringEquiv_ratFunc.AlgebraicCurve"

namespace AlgebraicCurve
p2m_export "AlgebraicCurve" "riemannRochSpace mem_riemannRochSpace_iff Place Place.coe_algebraMap Place.ord_inv Divisor Divisor.degree Place.ofHeightOneSpectrum RationalFunctionField.placeOfPoint Place.congrEquiv Place.congrEquiv_apply Place.residue_algebraMap"
p2m_open "AlgebraicCurve"
namespace RationalFunctionField
p2m_export "AlgebraicCurve.RationalFunctionField" "heightOneSpectrumOfIrreducible heightOneSpectrumOfIrreducible_asIdeal algebraMap_mem_ofHeightOneSpectrum residueOfHeightOneSpectrum residueOfHeightOneSpectrum_apply ker_residueOfHeightOneSpectrum surjective_residueOfHeightOneSpectrum placeOfPoint placeOfPoint_injective deg_placeOfPoint placeInfty ord_placeOfPoint_algebraMap ord_placeInfty eq_placeOfPoint_or_eq_placeInfty placeOfPoint_ne_placeInfty deg_placeInfty"
p2m_open "AlgebraicCurve.RationalFunctionField"

open Polynomial
open scoped Polynomial

section RiemannRoch

variable {k : Type*} [Field k]

theorem ord_placeOfPoint_div (b : k) {P Q : k[X]} (hP : P ≠ 0) (hQ : Q ≠ 0) :
    (placeOfPoint k b).ord (algebraMap k[X] (RatFunc k) P / algebraMap k[X] (RatFunc k) Q)
      = (rootMultiplicity b P : ℤ) - rootMultiplicity b Q := by
  have hP' : algebraMap k[X] (RatFunc k) P ≠ 0 :=
    (map_ne_zero_iff _ (IsFractionRing.injective k[X] (RatFunc k))).mpr hP
  have hQ' : algebraMap k[X] (RatFunc k) Q ≠ 0 :=
    (map_ne_zero_iff _ (IsFractionRing.injective k[X] (RatFunc k))).mpr hQ
  rw [div_eq_mul_inv, (placeOfPoint k b).ord_mul hP' (inv_ne_zero hQ'), Place.ord_inv, ord_placeOfPoint_algebraMap b hP,
    ord_placeOfPoint_algebraMap b hQ]
  ring

theorem exists_eq_algebraMap_of_forall_ord_nonneg [IsAlgClosed k] {f : RatFunc k}
    (hf : ∀ a : k, 0 ≤ (placeOfPoint k a).ord f) :
    ∃ P : k[X], f = algebraMap k[X] (RatFunc k) P := by
  have key : f = algebraMap k[X] (RatFunc k) f.num / algebraMap k[X] (RatFunc k) f.denom :=
    (RatFunc.num_div_denom f).symm
  suffices hden : f.denom = 1 by
    refine ⟨f.num, ?_⟩
    rw [key, hden, map_one, div_one, RatFunc.num_algebraMap]
  by_contra hden
  have hdeg : f.denom.degree ≠ 0 := by
    intro h0
    apply hden
    have h1 : f.denom.natDegree = 0 := natDegree_eq_zero_iff_degree_le_zero.mpr h0.le
    exact (RatFunc.monic_denom f).natDegree_eq_zero.mp h1
  obtain ⟨a, ha⟩ := IsAlgClosed.exists_root f.denom hdeg
  have hnum0 : f.num ≠ 0 := by
    intro h
    rw [RatFunc.num_eq_zero_iff] at h
    subst h
    exact hden RatFunc.denom_zero
  have hnum : ¬ f.num.IsRoot a := fun hn =>
    not_isUnit_X_sub_C a ((RatFunc.isCoprime_num_denom f).isUnit_of_dvd'
      (dvd_iff_isRoot.mpr hn) (dvd_iff_isRoot.mpr ha))
  have h1 : rootMultiplicity a f.num = 0 := rootMultiplicity_eq_zero hnum
  have h2 : 0 < rootMultiplicity a f.denom :=
    (rootMultiplicity_pos (RatFunc.denom_ne_zero f)).mpr ha
  have h3 := hf a
  rw [key, ord_placeOfPoint_div a hnum0 (RatFunc.denom_ne_zero f), h1] at h3
  simp only [CharP.cast_eq_zero, zero_sub, Left.nonneg_neg_iff] at h3
  exact absurd h3 (by exact_mod_cast h2.ne' ∘ fun h => le_antisymm h (Nat.cast_nonneg _) )

variable [IsAlgClosed k] [DecidableEq (RatFunc k)]

theorem div_divisorPolynomial_mem_riemannRochSpace {E : Divisor k (RatFunc k)} (hE : 0 ≤ E) {P : k[X]}
    (hP : (P.natDegree : ℤ) ≤ E.degree) :
    algebraMap k[X] (RatFunc k) P / algebraMap k[X] (RatFunc k) (divisorPolynomial k E)
      ∈ riemannRochSpace E := by
  rcases eq_or_ne P 0 with rfl | hP0
  · simp
  rw [mem_riemannRochSpace_iff]
  intro v
  right
  rcases eq_placeOfPoint_or_eq_placeInfty k v with ⟨b, rfl⟩ | rfl
  · rw [ord_placeOfPoint_div_divisorPolynomial E hP0, Int.toNat_of_nonneg (hE _)]
    have : (0 : ℤ) ≤ rootMultiplicity b P := Nat.cast_nonneg _
    linarith
  · rw [ord_placeInfty_div_divisorPolynomial E hP0]
    rw [degree_eq_natDegree_add hE] at hP
    linarith

theorem exists_eq_div_divisorPolynomial_of_mem {E : Divisor k (RatFunc k)} (hE : 0 ≤ E) {f : RatFunc k}
    (hf : f ∈ riemannRochSpace E) :
    ∃ P : k[X], (P.natDegree : ℤ) ≤ E.degree ∧
      f = algebraMap k[X] (RatFunc k) P / algebraMap k[X] (RatFunc k) (divisorPolynomial k E) := by
  rcases eq_or_ne f 0 with rfl | hf0
  · exact ⟨0, degree_nonneg hE, by simp⟩
  have hh := algebraMap_divisorPolynomial_ne_zero E
  have hg : ∀ a : k, 0 ≤ (placeOfPoint k a).ord (f * algebraMap k[X] (RatFunc k) (divisorPolynomial k E)) := by
    intro a
    rw [(placeOfPoint k a).ord_mul hf0 hh, ord_placeOfPoint_divisorPolynomial, Int.toNat_of_nonneg (hE _)]
    have := ((mem_riemannRochSpace_iff.mp hf) (placeOfPoint k a)).resolve_left hf0
    linarith
  obtain ⟨P, hP⟩ := exists_eq_algebraMap_of_forall_ord_nonneg hg
  have hP0 : P ≠ 0 := by
    rintro rfl
    rw [map_zero] at hP
    exact (mul_ne_zero hf0 hh) hP
  have hfP : f = algebraMap k[X] (RatFunc k) P / algebraMap k[X] (RatFunc k) (divisorPolynomial k E) := by
    rw [eq_div_iff hh, hP]
  refine ⟨P, ?_, hfP⟩
  have hinf := ((mem_riemannRochSpace_iff.mp hf) (placeInfty k)).resolve_left hf0
  rw [hfP, ord_placeInfty_div_divisorPolynomial E hP0] at hinf
  rw [degree_eq_natDegree_add hE]
  linarith

omit [IsAlgClosed k] [DecidableEq (RatFunc k)] in

def divDivisorPolynomial (E : Divisor k (RatFunc k)) : k[X] →ₗ[k] RatFunc k :=
  (LinearMap.mulRight k (algebraMap k[X] (RatFunc k) (divisorPolynomial k E))⁻¹).comp
    (IsScalarTower.toAlgHom k k[X] (RatFunc k)).toLinearMap

omit [IsAlgClosed k] [DecidableEq (RatFunc k)] in
@[scoped simp]
theorem divDivisorPolynomial_apply (E : Divisor k (RatFunc k)) (P : k[X]) :
    divDivisorPolynomial E P
      = algebraMap k[X] (RatFunc k) P / algebraMap k[X] (RatFunc k) (divisorPolynomial k E) := by
  simp [divDivisorPolynomial, div_eq_mul_inv]

omit [IsAlgClosed k] [DecidableEq (RatFunc k)] in
theorem divDivisorPolynomial_injective (E : Divisor k (RatFunc k)) :
    Function.Injective (divDivisorPolynomial E) := by
  intro P Q hPQ
  simp only [divDivisorPolynomial_apply] at hPQ
  exact IsFractionRing.injective k[X] (RatFunc k)
    ((div_left_inj' (algebraMap_divisorPolynomial_ne_zero E)).mp hPQ)

omit [IsAlgClosed k] [DecidableEq (RatFunc k)] in
theorem mem_degreeLT_succ_iff {P : k[X]} {d : ℕ} : P ∈ degreeLT k (d + 1) ↔ P.natDegree ≤ d := by
  rw [mem_degreeLT]
  rcases eq_or_ne P 0 with rfl | hP
  · simp
  · rw [degree_eq_natDegree hP, Nat.cast_lt, Nat.lt_succ_iff]

def riemannRochSpaceEquiv {E : Divisor k (RatFunc k)} (hE : 0 ≤ E) :
    degreeLT k (E.degree.toNat + 1) ≃ₗ[k] riemannRochSpace E :=
  LinearEquiv.ofBijective
    ((divDivisorPolynomial E).restrict (p := degreeLT k (E.degree.toNat + 1)) (q := riemannRochSpace E)
      (fun P hP => by
        rw [divDivisorPolynomial_apply]
        refine div_divisorPolynomial_mem_riemannRochSpace hE ?_
        rw [mem_degreeLT_succ_iff] at hP
        have := degree_nonneg hE
        omega))
    ⟨fun P Q h => Subtype.ext (divDivisorPolynomial_injective E (congrArg Subtype.val h)),
      fun ⟨f, hf⟩ => by
        obtain ⟨P, hP, rfl⟩ := exists_eq_div_divisorPolynomial_of_mem hE hf
        refine ⟨⟨P, ?_⟩, Subtype.ext (by simp [LinearMap.restrict_apply])⟩
        rw [mem_degreeLT_succ_iff]
        have := degree_nonneg hE
        omega⟩

@[scoped simp]
theorem riemannRochSpaceEquiv_apply {E : Divisor k (RatFunc k)} (hE : 0 ≤ E)
    (P : degreeLT k (E.degree.toNat + 1)) :
    (riemannRochSpaceEquiv hE P : RatFunc k)
      = algebraMap k[X] (RatFunc k) P / algebraMap k[X] (RatFunc k) (divisorPolynomial k E) := by
  simp [riemannRochSpaceEquiv, LinearMap.restrict_apply]

omit [IsAlgClosed k] [DecidableEq (RatFunc k)] in
theorem finrank_degreeLT (n : ℕ) : Module.finrank k (degreeLT k n) = n := by
  rw [LinearEquiv.finrank_eq (degreeLTEquiv k n), Module.finrank_fin_fun]

theorem finrank_riemannRochSpace {E : Divisor k (RatFunc k)} (hE : 0 ≤ E) :
    Module.finrank k (riemannRochSpace E) = E.degree.toNat + 1 := by
  rw [← (riemannRochSpaceEquiv hE).finrank_eq, finrank_degreeLT]

end RiemannRoch
p2m_reactivate "P2MW.S_AlgebraicCurve_finrank_riemannRochSpace_eq_degree_add_one_of_ringEquiv_ratFunc.AlgebraicCurve.RationalFunctionField P2MW.S_AlgebraicCurve_finrank_riemannRochSpace_eq_degree_add_one_of_ringEquiv_ratFunc.AlgebraicCurve"

end RationalFunctionField
p2m_reactivate "P2MW.S_AlgebraicCurve_finrank_riemannRochSpace_eq_degree_add_one_of_ringEquiv_ratFunc.AlgebraicCurve.RationalFunctionField P2MW.S_AlgebraicCurve_finrank_riemannRochSpace_eq_degree_add_one_of_ringEquiv_ratFunc.AlgebraicCurve"
end AlgebraicCurve
p2m_reactivate "P2MW.S_AlgebraicCurve_finrank_riemannRochSpace_eq_degree_add_one_of_ringEquiv_ratFunc.AlgebraicCurve.RationalFunctionField P2MW.S_AlgebraicCurve_finrank_riemannRochSpace_eq_degree_add_one_of_ringEquiv_ratFunc.AlgebraicCurve"

namespace AlgebraicCurve
p2m_export "AlgebraicCurve" "riemannRochSpace mem_riemannRochSpace_iff Place Place.coe_algebraMap Place.ord_inv Divisor Divisor.degree Place.ofHeightOneSpectrum RationalFunctionField.placeOfPoint Place.congrEquiv Place.congrEquiv_apply Place.residue_algebraMap"
p2m_open "AlgebraicCurve"
namespace RationalFunctionField
p2m_export "AlgebraicCurve.RationalFunctionField" "heightOneSpectrumOfIrreducible heightOneSpectrumOfIrreducible_asIdeal algebraMap_mem_ofHeightOneSpectrum residueOfHeightOneSpectrum residueOfHeightOneSpectrum_apply ker_residueOfHeightOneSpectrum surjective_residueOfHeightOneSpectrum placeOfPoint placeOfPoint_injective deg_placeOfPoint placeInfty ord_placeOfPoint_algebraMap ord_placeInfty eq_placeOfPoint_or_eq_placeInfty placeOfPoint_ne_placeInfty deg_placeInfty"
p2m_open "AlgebraicCurve.RationalFunctionField"

open Polynomial
open scoped Polynomial

section Values

variable {k : Type*} [Field k]

end Values
p2m_reactivate "P2MW.S_AlgebraicCurve_finrank_riemannRochSpace_eq_degree_add_one_of_ringEquiv_ratFunc.AlgebraicCurve.RationalFunctionField P2MW.S_AlgebraicCurve_finrank_riemannRochSpace_eq_degree_add_one_of_ringEquiv_ratFunc.AlgebraicCurve"

end RationalFunctionField
p2m_reactivate "P2MW.S_AlgebraicCurve_finrank_riemannRochSpace_eq_degree_add_one_of_ringEquiv_ratFunc.AlgebraicCurve.RationalFunctionField P2MW.S_AlgebraicCurve_finrank_riemannRochSpace_eq_degree_add_one_of_ringEquiv_ratFunc.AlgebraicCurve"
end AlgebraicCurve
p2m_reactivate "P2MW.S_AlgebraicCurve_finrank_riemannRochSpace_eq_degree_add_one_of_ringEquiv_ratFunc.AlgebraicCurve.RationalFunctionField P2MW.S_AlgebraicCurve_finrank_riemannRochSpace_eq_degree_add_one_of_ringEquiv_ratFunc.AlgebraicCurve"

namespace AlgebraicCurve
p2m_export "AlgebraicCurve" "riemannRochSpace mem_riemannRochSpace_iff Place Place.coe_algebraMap Place.ord_inv Divisor Divisor.degree Place.ofHeightOneSpectrum RationalFunctionField.placeOfPoint Place.congrEquiv Place.congrEquiv_apply Place.residue_algebraMap"
p2m_open "AlgebraicCurve"
namespace RationalFunctionField
p2m_export "AlgebraicCurve.RationalFunctionField" "heightOneSpectrumOfIrreducible heightOneSpectrumOfIrreducible_asIdeal algebraMap_mem_ofHeightOneSpectrum residueOfHeightOneSpectrum residueOfHeightOneSpectrum_apply ker_residueOfHeightOneSpectrum surjective_residueOfHeightOneSpectrum placeOfPoint placeOfPoint_injective deg_placeOfPoint placeInfty ord_placeOfPoint_algebraMap ord_placeInfty eq_placeOfPoint_or_eq_placeInfty placeOfPoint_ne_placeInfty deg_placeInfty"
p2m_open "AlgebraicCurve.RationalFunctionField"

open Polynomial
open scoped Polynomial

section Interp

variable {k : Type*} [Field k] {ι : Type*}

def wEvalAt (a w : ι → k) (n : ℕ) : degreeLT k n →ₗ[k] (ι → k) where
  toFun P := fun i => w i * (P : k[X]).eval (a i)
  map_add' P Q := by ext i; simp [mul_add]
  map_smul' c P := by ext i; simp; ring

@[scoped simp]
theorem wEvalAt_apply (a w : ι → k) (n : ℕ) (P : degreeLT k n) (i : ι) :
    wEvalAt a w n P i = w i * (P : k[X]).eval (a i) := rfl

variable [Fintype ι] [DecidableEq ι]

variable {V₁ V₂ W : Type*} [AddCommGroup V₁] [Module k V₁] [AddCommGroup V₂] [Module k V₂]
  [AddCommGroup W] [Module k W]

end Interp
p2m_reactivate "P2MW.S_AlgebraicCurve_finrank_riemannRochSpace_eq_degree_add_one_of_ringEquiv_ratFunc.AlgebraicCurve.RationalFunctionField P2MW.S_AlgebraicCurve_finrank_riemannRochSpace_eq_degree_add_one_of_ringEquiv_ratFunc.AlgebraicCurve"

section Nodes

variable {k : Type*} [Field k] [IsAlgClosed k] [DecidableEq (RatFunc k)]
variable {ι : Type*}

variable [Fintype ι] [DecidableEq ι]

end Nodes
p2m_reactivate "P2MW.S_AlgebraicCurve_finrank_riemannRochSpace_eq_degree_add_one_of_ringEquiv_ratFunc.AlgebraicCurve.RationalFunctionField P2MW.S_AlgebraicCurve_finrank_riemannRochSpace_eq_degree_add_one_of_ringEquiv_ratFunc.AlgebraicCurve"

end RationalFunctionField
p2m_reactivate "P2MW.S_AlgebraicCurve_finrank_riemannRochSpace_eq_degree_add_one_of_ringEquiv_ratFunc.AlgebraicCurve.RationalFunctionField P2MW.S_AlgebraicCurve_finrank_riemannRochSpace_eq_degree_add_one_of_ringEquiv_ratFunc.AlgebraicCurve"
end AlgebraicCurve
p2m_reactivate "P2MW.S_AlgebraicCurve_finrank_riemannRochSpace_eq_degree_add_one_of_ringEquiv_ratFunc.AlgebraicCurve.RationalFunctionField P2MW.S_AlgebraicCurve_finrank_riemannRochSpace_eq_degree_add_one_of_ringEquiv_ratFunc.AlgebraicCurve"

namespace AlgebraicCurve
p2m_export "AlgebraicCurve" "riemannRochSpace mem_riemannRochSpace_iff Place Place.coe_algebraMap Place.ord_inv Divisor Divisor.degree Place.ofHeightOneSpectrum RationalFunctionField.placeOfPoint Place.congrEquiv Place.congrEquiv_apply Place.residue_algebraMap"
p2m_open "AlgebraicCurve"

namespace Place
p2m_export "AlgebraicCurve.Place" "adicValuation_eq_exp_neg_ord ext coe_algebraMap ResidueField deg adicValuation ord ord_mul ord_inv ofHeightOneSpectrum mk.injEq toValuationSubring mk mem_iff_adicValuation_le_one mem_maximalIdeal_iff_adicValuation_lt_one comapSymmRingEquiv congrRingEquiv ord_congrRingEquiv congrResidueAlgEquiv deg_congrRingEquiv congrEquiv congrEquiv_apply residue_algebraMap HasValue hasValue_algebraMap"
p2m_open "AlgebraicCurve.Place~restrict"

section CongrTransport

variable {K F F' : Type*} [Field K] [Field F] [Field F'] [Algebra K F] [Algebra K F']
variable (e : F ≃+* F') (he : ∀ a : K, e (algebraMap K F a) = algebraMap K F' a)

theorem mem_riemannRochSpace_mapDomain_congrEquiv_iff (D : Divisor K F) (f : F) :
    e f ∈ riemannRochSpace (Finsupp.mapDomain (congrEquiv e he) D) ↔ f ∈ riemannRochSpace D := by
  rw [mem_riemannRochSpace_iff, mem_riemannRochSpace_iff]
  constructor
  · intro h v
    have := h (congrEquiv e he v)
    rwa [Finsupp.mapDomain_apply (congrEquiv e he).injective, congrEquiv_apply, ord_congrRingEquiv,
      EmbeddingLike.map_eq_zero_iff] at this
  · intro h v'
    obtain ⟨v, rfl⟩ := (congrEquiv e he).surjective v'
    rw [Finsupp.mapDomain_apply (congrEquiv e he).injective, congrEquiv_apply, ord_congrRingEquiv,
      EmbeddingLike.map_eq_zero_iff]
    exact h v

theorem degree_mapDomain_congrEquiv (D : Divisor K F) :
    Divisor.degree (Finsupp.mapDomain (congrEquiv e he) D) = Divisor.degree D := by
  simp only [Divisor.degree, Finsupp.liftAddHom_apply]
  rw [Finsupp.sum_mapDomain_index_inj (congrEquiv e he).injective]
  refine Finsupp.sum_congr fun v _ => ?_
  show D v * ((congrEquiv e he v).deg : ℤ) = D v * (v.deg : ℤ)
  rw [congrEquiv_apply, deg_congrRingEquiv]

theorem mapDomain_congrEquiv_mapDomain_symm (D' : Divisor K F') :
    Finsupp.mapDomain (congrEquiv e he) (Finsupp.mapDomain (congrEquiv e he).symm D') = D' := by
  rw [← Finsupp.mapDomain_comp, Equiv.self_comp_symm, Finsupp.mapDomain_id]

theorem mapDomain_symm_apply (D' : Divisor K F') (v : Place K F) :
    (Finsupp.mapDomain (congrEquiv e he).symm D') v = D' (congrEquiv e he v) := by
  conv_rhs => rw [← mapDomain_congrEquiv_mapDomain_symm e he D']
  rw [Finsupp.mapDomain_apply (congrEquiv e he).injective]

end CongrTransport
p2m_reactivate "P2MW.S_AlgebraicCurve_finrank_riemannRochSpace_eq_degree_add_one_of_ringEquiv_ratFunc.AlgebraicCurve.RationalFunctionField P2MW.S_AlgebraicCurve_finrank_riemannRochSpace_eq_degree_add_one_of_ringEquiv_ratFunc.AlgebraicCurve"

end Place
p2m_reactivate "P2MW.S_AlgebraicCurve_finrank_riemannRochSpace_eq_degree_add_one_of_ringEquiv_ratFunc.AlgebraicCurve.RationalFunctionField P2MW.S_AlgebraicCurve_finrank_riemannRochSpace_eq_degree_add_one_of_ringEquiv_ratFunc.AlgebraicCurve"

section CongrNodes

variable {K F F' : Type*} [Field K] [Field F] [Field F'] [Algebra K F] [Algebra K F']
variable (e : F ≃+* F') (he : ∀ a : K, e (algebraMap K F a) = algebraMap K F' a)

end CongrNodes
p2m_reactivate "P2MW.S_AlgebraicCurve_finrank_riemannRochSpace_eq_degree_add_one_of_ringEquiv_ratFunc.AlgebraicCurve.RationalFunctionField P2MW.S_AlgebraicCurve_finrank_riemannRochSpace_eq_degree_add_one_of_ringEquiv_ratFunc.AlgebraicCurve"

namespace RationalFunctionField
p2m_export "AlgebraicCurve.RationalFunctionField" "heightOneSpectrumOfIrreducible heightOneSpectrumOfIrreducible_asIdeal algebraMap_mem_ofHeightOneSpectrum residueOfHeightOneSpectrum residueOfHeightOneSpectrum_apply ker_residueOfHeightOneSpectrum surjective_residueOfHeightOneSpectrum placeOfPoint placeOfPoint_injective deg_placeOfPoint placeInfty ord_placeOfPoint_algebraMap ord_placeInfty eq_placeOfPoint_or_eq_placeInfty placeOfPoint_ne_placeInfty deg_placeInfty"
p2m_open "AlgebraicCurve.RationalFunctionField"

section Model

variable {k F : Type*} [Field k] [IsAlgClosed k] [DecidableEq (RatFunc k)] [Field F] [Algebra k F]

theorem finrank_riemannRochSpace_of_ringEquiv
    (e : RatFunc k ≃+* F) (he : ∀ c : k, e (algebraMap k (RatFunc k) c) = algebraMap k F c)
    {E : Divisor k F} (hE : 0 ≤ E) :
    Module.finrank k (riemannRochSpace E) = E.degree.toNat + 1 := by
  set E₀ : Divisor k (RatFunc k) := Finsupp.mapDomain (Place.congrEquiv e he).symm E with hE₀
  have hE₀' : 0 ≤ E₀ := fun v => by
    rw [hE₀, Place.mapDomain_symm_apply]
    exact hE _
  have hEE : E = Finsupp.mapDomain (Place.congrEquiv e he) E₀ :=
    (Place.mapDomain_congrEquiv_mapDomain_symm e he E).symm
  have hmap : riemannRochSpace E
      = Submodule.map ((AlgEquiv.ofRingEquiv (f := e) he).toLinearEquiv : RatFunc k →ₗ[k] F)
          (riemannRochSpace E₀) := by
    ext f'
    obtain ⟨f, rfl⟩ := e.surjective f'
    rw [hEE, Place.mem_riemannRochSpace_mapDomain_congrEquiv_iff]
    constructor
    · intro h
      exact ⟨f, h, rfl⟩
    · rintro ⟨g, hg, hge⟩
      simp only [LinearEquiv.coe_coe, AlgEquiv.toLinearEquiv_apply, AlgEquiv.ofRingEquiv_apply,
        EmbeddingLike.apply_eq_iff_eq] at hge
      subst hge
      exact hg
  rw [hmap, LinearEquiv.finrank_map_eq, finrank_riemannRochSpace hE₀', hEE, Place.degree_mapDomain_congrEquiv]

theorem degree_nonneg_of_ringEquiv
    (e : RatFunc k ≃+* F) (he : ∀ c : k, e (algebraMap k (RatFunc k) c) = algebraMap k F c)
    {E : Divisor k F} (hE : 0 ≤ E) : 0 ≤ E.degree := by
  rw [← Place.mapDomain_congrEquiv_mapDomain_symm e he E, Place.degree_mapDomain_congrEquiv]
  exact degree_nonneg (fun v => by rw [Place.mapDomain_symm_apply]; exact hE _)

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

end Model
p2m_reactivate "P2MW.S_AlgebraicCurve_finrank_riemannRochSpace_eq_degree_add_one_of_ringEquiv_ratFunc.AlgebraicCurve.RationalFunctionField P2MW.S_AlgebraicCurve_finrank_riemannRochSpace_eq_degree_add_one_of_ringEquiv_ratFunc.AlgebraicCurve"

end RationalFunctionField
p2m_reactivate "P2MW.S_AlgebraicCurve_finrank_riemannRochSpace_eq_degree_add_one_of_ringEquiv_ratFunc.AlgebraicCurve.RationalFunctionField P2MW.S_AlgebraicCurve_finrank_riemannRochSpace_eq_degree_add_one_of_ringEquiv_ratFunc.AlgebraicCurve"

end AlgebraicCurve
p2m_reactivate "P2MW.S_AlgebraicCurve_finrank_riemannRochSpace_eq_degree_add_one_of_ringEquiv_ratFunc.AlgebraicCurve.RationalFunctionField P2MW.S_AlgebraicCurve_finrank_riemannRochSpace_eq_degree_add_one_of_ringEquiv_ratFunc.AlgebraicCurve"

section Cards
p2m_open "AlgebraicCurve P2MW.S_AlgebraicCurve_finrank_riemannRochSpace_eq_degree_add_one_of_ringEquiv_ratFunc.AlgebraicCurve AlgebraicCurve.RationalFunctionField P2MW.S_AlgebraicCurve_finrank_riemannRochSpace_eq_degree_add_one_of_ringEquiv_ratFunc.AlgebraicCurve.RationalFunctionField"

theorem FltWs24.P1.cardD
    {k F : Type*} [Field k] [IsAlgClosed k] [Field F] [Algebra k F]
    (e : RatFunc k ≃+* F) (he : ∀ c : k, e (algebraMap k (RatFunc k) c) = algebraMap k F c)
    (E : Divisor k F) (hE : 0 ≤ E) :
    (Module.finrank k (riemannRochSpace E) : ℤ) = E.degree + 1 := by
  classical
  rw [AlgebraicCurve.RationalFunctionField.finrank_riemannRochSpace_of_ringEquiv e he hE]
  have := AlgebraicCurve.RationalFunctionField.degree_nonneg_of_ringEquiv e he hE
  omega

end Cards
p2m_reactivate "P2MW.S_AlgebraicCurve_finrank_riemannRochSpace_eq_degree_add_one_of_ringEquiv_ratFunc.AlgebraicCurve.RationalFunctionField P2MW.S_AlgebraicCurve_finrank_riemannRochSpace_eq_degree_add_one_of_ringEquiv_ratFunc.AlgebraicCurve"

end
p2m_reactivate "P2MW.S_AlgebraicCurve_finrank_riemannRochSpace_eq_degree_add_one_of_ringEquiv_ratFunc.AlgebraicCurve.RationalFunctionField P2MW.S_AlgebraicCurve_finrank_riemannRochSpace_eq_degree_add_one_of_ringEquiv_ratFunc.AlgebraicCurve"

open _root_.AlgebraicCurve _root_.P2MW.S_AlgebraicCurve_finrank_riemannRochSpace_eq_degree_add_one_of_ringEquiv_ratFunc.AlgebraicCurve in
theorem solution
    {k F : Type*} [Field k] [IsAlgClosed k] [Field F] [Algebra k F]
    (e : RatFunc k ≃+* F) (he : ∀ c : k, e (algebraMap k (RatFunc k) c) = algebraMap k F c)
    (E : Divisor k F) (hE : 0 ≤ E) :
    (Module.finrank k (riemannRochSpace E) : ℤ) = E.degree + 1 :=
  FltWs24.P1.cardD e he E hE
