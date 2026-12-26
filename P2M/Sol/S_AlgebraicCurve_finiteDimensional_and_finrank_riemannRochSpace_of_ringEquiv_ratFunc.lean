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
namespace P2MW.S_AlgebraicCurve_finiteDimensional_and_finrank_riemannRochSpace_of_ringEquiv_ratFunc
attribute [-instance] AlgebraicCurve.IsCurveOver.instNontrivialKaehler AlgebraicCurve.IsCurveOver.instFreeKaehler AlgebraicCurve.IsCurveOver.toHasPrincipalDivisors AlgebraicCurve.IsCurveOver.instFiniteResidue AlgebraicCurve.instFundamentalIdentityOfSumRamificationInertia AlgebraicCurve.Place.instIsScalarTowerResidueFieldRestrictPushforward AlgebraicCurve.Place.instAlgebraResidueFieldRestrictPushforward AlgebraicCurve.Place.instIsLocalHomRestrictInclusion AlgebraicCurve.SemilinearAut.instDistribMulActionSubtypeProdRingAutMemSubgroupPic0 AlgebraicCurve.SemilinearAut.instDistribMulActionSubtypeProdRingAutMemSubgroupDivisor AlgebraicCurve.Pic0.instModuleZModTorsion AlgebraicCurve.SemilinearAut.instSMulSubtypeProdRingAutMemSubgroupPlace AlgebraicCurve.SemilinearAut.instDistribMulActionTorsion AlgebraicCurve.SemilinearAut.instSMulSubtypeProdRingAutMemSubgroupPic0 AlgebraicCurve.SemilinearAut.instSMulTorsion AlgebraicCurve.SemilinearAut.instMulActionSubtypeProdRingAutMemSubgroupPlace AlgebraicCurve.SemilinearAut.instSMulCommClassZModTorsion AlgebraicCurve.SemilinearAut.instMulSemiringActionSubtypeProdRingAutMemSubgroup instDecEqAlgebraicClosureRat WeierstrassCurve.Affine.Point.instDistribMulActionAlgEquiv WeierstrassCurve.Affine.Point.instModuleZModTorsionBy WeierstrassCurve.Affine.Point.instSMulTorsionBy WeierstrassCurve.Affine.Point.instDistribMulActionTorsionBy WeierstrassCurve.Affine.Point.instSMulAlgEquiv WeierstrassCurve.Affine.Point.instSMulCommClassAlgEquivZModTorsionBy AlgebraicCurve.RationalFunctionField.instNontrivialSubtypeUnitsWithZeroMultiplicativeIntMemSubgroupValueGroupRatFuncValuationInftyValuation_definitions
attribute [-simp] AlgebraicCurve.IsFrobeniusEndo.frobNormRingHom_apply ModularCurve.frobeniusPushforwardGeomLevelPic0_mk ModularCurve.coe_frobeniusGeomLevelEquiv_apply ModularCurve.coe_frobeniusPushforwardGeomLevelDegZero ModularCurve.heckeFibreGeomLevelPic0OfIsCurveOver_mk ModularCurve.frobeniusGeomLevel_apply_coe ModularCurve.frobeniusPullbackGeomLevelPic0OfIsCurveOver_mk ModularCurve.coe_heckeFibreGeomLevelDegZero ModularCurve.coe_frobeniusPullbackGeomLevelDegZero ModularCurve.frobeniusPullbackGeomLevelPic0_mk ModularCurve.frobeniusPullbackGeomLevel_single ModularCurve.heckeFibreGeomLevelPic0_mk ModularCurve.frobeniusPushforwardGeomLevelPic0OfIsCurveOver_mk ModularCurve.frobeniusPushforwardGeomLevel_single ModularCurve.qExpandAlgC_apply AlgebraicCurve.Divisor.mapRestrict_single AlgebraicCurve.Divisor.pushforward_single AlgebraicCurve.Place.coe_restrictInclusion AlgebraicCurve.Place.mem_fiber AlgebraicCurve.Place.restrict_toValuationSubring AlgebraicCurve.Divisor.degree_pushforward AlgebraicCurve.Place.restrictResidueMap_residue AlgebraicCurve.Pic0.coe_pushforwardDegZeroHom AlgebraicCurve.Pic0.coe_pullbackDegZeroHom AlgebraicCurve.Divisor.degree_pushforwardAlong AlgebraicCurve.Pic0.coe_degZeroCorrespondence AlgebraicCurve.Place.mem_fiberAlong AlgebraicCurve.SemilinearAut.toRingAut_inv AlgebraicCurve.SemilinearAut.smul_def AlgebraicCurve.SemilinearAut.smul_single AlgebraicCurve.SemilinearAut.smul_toValuationSubring AlgebraicCurve.SemilinearAut.baseAut_inv AlgebraicCurve.SemilinearAut.baseAut_ofAlgAut AlgebraicCurve.SemilinearAut.toRingAut_ofAlgAut AlgebraicCurve.SemilinearAut.torsionRep_apply AlgebraicCurve.SemilinearAut.toRingAut_one AlgebraicCurve.SemilinearAut.deg_smul AlgebraicCurve.SemilinearAut.degree_smul AlgebraicCurve.SemilinearAut.coe_degZeroSMulHom AlgebraicCurve.SemilinearAut.baseAut_mul
attribute [-simp] AlgebraicCurve.SemilinearAut.coe_smulValuationSubringEquiv_apply AlgebraicCurve.SemilinearAut.baseAut_one AlgebraicCurve.SemilinearAut.ofAlgAut_smul AlgebraicCurve.SemilinearAut.coe_torsion_smul AlgebraicCurve.SemilinearAut.toRingAut_mul AlgebraicCurve.coe_frobeniusPushforwardDegZero AlgebraicCurve.IsFrobeniusEndo.coe_frobeniusPullbackDegZero ModularCurve.jqNModC_one ModularCurve.qExpand_coeff_mul ModularCurve.qExpandₐ_apply ModularCurve.jqN_one ModularCurve.qExpand_single ModularCurve.dedekindPsi_one ModularCurve.ModularPolynomialData.mk.sizeOf_spec ModularCurve.evalAtJ_X ModularCurve.ModularPolynomialData.mk.injEq ModularCurve.constantCoeff_jNum ModularCurve.constantCoeff_eisenstein4 ModularCurve.qExpand_C ModularCurve.coeff_jq_neg_one ModularCurve.constantCoeff_jNumQ ModularCurve.reduceModBivar_C_X ModularCurve.laurentMap_coeff ModularCurve.reduceModBivar_X ModularCurve.laurentMap_single ModularCurve.evalAtJInt_X ModularCurve.evalAtJMod_X ModularCurve.jqNMod_one ModularCurve.aeval_heckeGen ModularCurve.coe_mTorsionGaloisRep_apply ModularCurve.eisensteinSystem_of_dvd ModularCurve.eisensteinSystem_of_not_dvd FreyPackage.mk.sizeOf_spec FreyPackage.mk.injEq WeierstrassCurve.Affine.Point.galoisRepModuleEnd_apply AlgebraicCurve.RationalFunctionField.placeEquivOption_placeInfty AlgebraicCurve.RationalFunctionField.placeEquivOption_symm_some AlgebraicCurve.RationalFunctionField.placeEquivOption_placeOfPoint AlgebraicCurve.RationalFunctionField.placeEquivOption_symm_none

set_option autoImplicit false

noncomputable section

open IsLocalRing

namespace AlgebraicCurve
p2m_export "AlgebraicCurve" "riemannRochSpace mem_riemannRochSpace_iff Place Place.coe_algebraMap Place.ord_inv Place.ord_zpow Divisor Divisor.degree Place.ofHeightOneSpectrum Place.congrEquiv Place.congrEquiv_apply Place.residue_algebraMap Place.HasValue"
p2m_open "AlgebraicCurve"

namespace Place
p2m_export "AlgebraicCurve.Place" "ext coe_algebraMap ResidueField deg ord ord_mul ord_inv ord_zpow ofHeightOneSpectrum mk.injEq toValuationSubring mk comapSymmRingEquiv congrRingEquiv ord_congrRingEquiv congrResidueAlgEquiv deg_congrRingEquiv congrEquiv congrEquiv_apply residue_algebraMap HasValue hasValue_one hasValue_algebraMap"
p2m_open "AlgebraicCurve.Place~restrict"

variable {K F : Type*} [Field K] [Field F] [Algebra K F] {v : Place K F}

namespace HasValue p2m_export "AlgebraicCurve.Place.HasValue" "mul inv unique" end HasValue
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
private theorem _root_.AlgebraicCurve.Place.HasValue.const_mul {g : F} {a : K} (c : K) (h : v.HasValue g a) :
    v.HasValue (c • g) (c * a) := by
  rw [Algebra.smul_def]
  exact (hasValue_algebraMap v c).mul h

end HasValue
p2m_export "AlgebraicCurve.Place" "HasValue.const_mul"
namespace HasValue
p2m_open_scoped "AlgebraicCurve.Place.HasValue" in
private theorem _root_.AlgebraicCurve.Place.HasValue.pow {g : F} {a : K} (h : v.HasValue g a) (n : ℕ) : v.HasValue (g ^ n) (a ^ n) := by
  induction n with
  | zero => simpa using hasValue_one v
  | succ n ih =>
    rw [pow_succ, pow_succ]
    exact ih.mul h

end HasValue
p2m_export "AlgebraicCurve.Place" "HasValue.pow"
namespace HasValue
p2m_open_scoped "AlgebraicCurve.Place.HasValue" in
private theorem _root_.AlgebraicCurve.Place.HasValue.zpow {g : F} {a : K} (h : v.HasValue g a) (ha : a ≠ 0) (n : ℤ) :
    v.HasValue (g ^ n) (a ^ n) := by
  cases n with
  | ofNat n =>
    rw [Int.ofNat_eq_natCast, zpow_natCast, zpow_natCast]
    exact h.pow n
  | negSucc n =>
    rw [zpow_negSucc, zpow_negSucc]
    exact (h.pow _).inv (pow_ne_zero _ ha)

end HasValue
p2m_export "AlgebraicCurve.Place" "HasValue.zpow"
theorem ord_prod {ι : Type*} (s : Finset ι) {g : ι → F} (h : ∀ i ∈ s, g i ≠ 0) :
    v.ord (∏ i ∈ s, g i) = ∑ i ∈ s, v.ord (g i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | insert i s hi ih =>
    rw [Finset.prod_insert hi, Finset.sum_insert hi,
      v.ord_mul (h i (Finset.mem_insert_self _ _))
        (Finset.prod_ne_zero_iff.mpr fun j hj => h j (Finset.mem_insert_of_mem hj)),
      ih fun j hj => h j (Finset.mem_insert_of_mem hj)]

end Place

section TwistedPairs

variable {K F : Type*} [Field K] [Field F] [Algebra K F]

end TwistedPairs

end AlgebraicCurve

namespace AlgebraicCurve
p2m_export "AlgebraicCurve" "riemannRochSpace mem_riemannRochSpace_iff Place Place.coe_algebraMap Place.ord_inv Place.ord_zpow Divisor Divisor.degree Place.ofHeightOneSpectrum Place.congrEquiv Place.congrEquiv_apply Place.residue_algebraMap Place.HasValue"
p2m_open "AlgebraicCurve"
namespace RationalFunctionField
p2m_export "AlgebraicCurve.RationalFunctionField" "heightOneSpectrumOfIrreducible heightOneSpectrumOfIrreducible_asIdeal algebraMap_mem_ofHeightOneSpectrum residueOfHeightOneSpectrum residueOfHeightOneSpectrum_apply ker_residueOfHeightOneSpectrum placeOfPoint placeOfPoint_injective deg_placeOfPoint placeInfty ord_placeOfPoint_algebraMap ord_placeInfty eq_placeOfPoint_or_eq_placeInfty placeOfPoint_ne_placeInfty deg_placeInfty"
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

theorem algebraMap_X_sub_C (a : k) :
    algebraMap k[X] (RatFunc k) (X - C a) = RatFunc.X - RatFunc.C a := by
  rw [map_sub, RatFunc.algebraMap_X, RatFunc.algebraMap_C]

theorem ratFunc_X_sub_C_ne_zero (a : k) : (RatFunc.X - RatFunc.C a : RatFunc k) ≠ 0 := by
  rw [← algebraMap_X_sub_C]
  exact (map_ne_zero_iff _ (IsFractionRing.injective k[X] (RatFunc k))).mpr (X_sub_C_ne_zero a)

open scoped Classical in

theorem ord_placeOfPoint_X_sub_C (a b : k) :
    (placeOfPoint k b).ord (RatFunc.X - RatFunc.C a : RatFunc k) = if b = a then 1 else 0 := by
  rw [← algebraMap_X_sub_C, ord_placeOfPoint_algebraMap b (X_sub_C_ne_zero a)]
  split_ifs with h
  · subst h
    exact_mod_cast rootMultiplicity_X_sub_C_self
  · rw [Nat.cast_eq_zero]
    refine rootMultiplicity_eq_zero ?_
    rw [IsRoot, eval_sub, eval_X, eval_C]
    exact sub_ne_zero.mpr h

theorem ord_placeInfty_X_sub_C [DecidableEq (RatFunc k)] (a : k) :
    (placeInfty k).ord (RatFunc.X - RatFunc.C a : RatFunc k) = -1 := by
  rw [ord_placeInfty (ratFunc_X_sub_C_ne_zero a), ← algebraMap_X_sub_C, RatFunc.intDegree_polynomial,
    natDegree_X_sub_C]
  simp

variable (k) in

def divisorFn (E : Divisor k (RatFunc k)) (S : Finset k) : RatFunc k :=
  ∏ a ∈ S, (RatFunc.X - RatFunc.C a) ^ (E (placeOfPoint k a))

theorem divisorFn_ne_zero (E : Divisor k (RatFunc k)) (S : Finset k) : divisorFn k E S ≠ 0 :=
  Finset.prod_ne_zero_iff.mpr fun a _ => zpow_ne_zero _ (ratFunc_X_sub_C_ne_zero a)

theorem ord_placeOfPoint_divisorFn {E : Divisor k (RatFunc k)} {S : Finset k} (hS : divisorPoints k E ⊆ S)
    (b : k) : (placeOfPoint k b).ord (divisorFn k E S) = E (placeOfPoint k b) := by
  classical
  rw [divisorFn, Place.ord_prod _ fun a _ => zpow_ne_zero _ (ratFunc_X_sub_C_ne_zero a)]
  simp only [Place.ord_zpow, ord_placeOfPoint_X_sub_C, mul_ite, mul_one, mul_zero, Finset.sum_ite_eq]
  split_ifs with hb
  · rfl
  · have : b ∉ divisorPoints k E := fun h => hb (hS h)
    rw [mem_divisorPoints, not_not] at this
    exact this.symm

theorem ord_placeInfty_divisorFn [DecidableEq (RatFunc k)] (E : Divisor k (RatFunc k)) (S : Finset k) :
    (placeInfty k).ord (divisorFn k E S) = -∑ a ∈ S, E (placeOfPoint k a) := by
  rw [divisorFn, Place.ord_prod _ fun a _ => zpow_ne_zero _ (ratFunc_X_sub_C_ne_zero a)]
  simp only [Place.ord_zpow, ord_placeInfty_X_sub_C, mul_neg, mul_one, Finset.sum_neg_distrib]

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

end Points

end RationalFunctionField
p2m_reactivate "P2MW.S_AlgebraicCurve_finiteDimensional_and_finrank_riemannRochSpace_of_ringEquiv_ratFunc.AlgebraicCurve.RationalFunctionField"
end AlgebraicCurve
p2m_reactivate "P2MW.S_AlgebraicCurve_finiteDimensional_and_finrank_riemannRochSpace_of_ringEquiv_ratFunc.AlgebraicCurve.RationalFunctionField P2MW.S_AlgebraicCurve_finiteDimensional_and_finrank_riemannRochSpace_of_ringEquiv_ratFunc.AlgebraicCurve"

namespace AlgebraicCurve
p2m_export "AlgebraicCurve" "riemannRochSpace mem_riemannRochSpace_iff Place Place.coe_algebraMap Place.ord_inv Place.ord_zpow Divisor Divisor.degree Place.ofHeightOneSpectrum Place.congrEquiv Place.congrEquiv_apply Place.residue_algebraMap Place.HasValue"
p2m_open "AlgebraicCurve"
namespace RationalFunctionField
p2m_export "AlgebraicCurve.RationalFunctionField" "heightOneSpectrumOfIrreducible heightOneSpectrumOfIrreducible_asIdeal algebraMap_mem_ofHeightOneSpectrum residueOfHeightOneSpectrum residueOfHeightOneSpectrum_apply ker_residueOfHeightOneSpectrum placeOfPoint placeOfPoint_injective deg_placeOfPoint placeInfty ord_placeOfPoint_algebraMap ord_placeInfty eq_placeOfPoint_or_eq_placeInfty placeOfPoint_ne_placeInfty deg_placeInfty"
p2m_open "AlgebraicCurve.RationalFunctionField"

open Polynomial
open scoped Polynomial

section RiemannRoch

variable {k : Type*} [Field k]

theorem algebraMap_ne_zero' {P : k[X]} (hP : P ≠ 0) : algebraMap k[X] (RatFunc k) P ≠ 0 :=
  (map_ne_zero_iff _ (IsFractionRing.injective k[X] (RatFunc k))).mpr hP

theorem mem_degreeLT_iff_natDegree {P : k[X]} {n : ℕ} : P ∈ degreeLT k n ↔ P = 0 ∨ P.natDegree < n := by
  rw [mem_degreeLT]
  rcases eq_or_ne P 0 with rfl | hP
  · simp
  · rw [degree_eq_natDegree hP, Nat.cast_lt]
    simp [hP]

theorem ord_placeOfPoint_div_divisorFn {E : Divisor k (RatFunc k)} {S : Finset k}
    (hS : divisorPoints k E ⊆ S) {P : k[X]} (hP : P ≠ 0) (b : k) :
    (placeOfPoint k b).ord (algebraMap k[X] (RatFunc k) P / divisorFn k E S)
      = (rootMultiplicity b P : ℤ) - E (placeOfPoint k b) := by
  rw [div_eq_mul_inv, (placeOfPoint k b).ord_mul (algebraMap_ne_zero' hP) (inv_ne_zero (divisorFn_ne_zero E S)),
    Place.ord_inv, ord_placeOfPoint_algebraMap b hP, ord_placeOfPoint_divisorFn hS]
  ring

theorem ord_placeInfty_div_divisorFn [DecidableEq (RatFunc k)] (E : Divisor k (RatFunc k)) (S : Finset k)
    {P : k[X]} (hP : P ≠ 0) :
    (placeInfty k).ord (algebraMap k[X] (RatFunc k) P / divisorFn k E S)
      = (∑ a ∈ S, E (placeOfPoint k a)) - P.natDegree := by
  rw [div_eq_mul_inv, (placeInfty k).ord_mul (algebraMap_ne_zero' hP) (inv_ne_zero (divisorFn_ne_zero E S)),
    Place.ord_inv, ord_placeInfty (algebraMap_ne_zero' hP), RatFunc.intDegree_polynomial,
    ord_placeInfty_divisorFn]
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
  rw [key, div_eq_mul_inv, (placeOfPoint k a).ord_mul (algebraMap_ne_zero' hnum0)
      (inv_ne_zero (algebraMap_ne_zero' (RatFunc.denom_ne_zero f))), Place.ord_inv,
    ord_placeOfPoint_algebraMap a hnum0, ord_placeOfPoint_algebraMap a (RatFunc.denom_ne_zero f), h1] at h3
  simp only [CharP.cast_eq_zero, Left.nonneg_neg_iff] at h3
  omega

variable [IsAlgClosed k] [DecidableEq (RatFunc k)]

theorem div_divisorFn_mem_riemannRochSpace (E : Divisor k (RatFunc k)) {P : k[X]}
    (hP : P ∈ degreeLT k (E.degree + 1).toNat) :
    algebraMap k[X] (RatFunc k) P / divisorFn k E (divisorPoints k E) ∈ riemannRochSpace E := by
  rcases eq_or_ne P 0 with rfl | hP0
  · simp
  have hPd : (P.natDegree : ℤ) ≤ E.degree := by
    rcases mem_degreeLT_iff_natDegree.mp hP with h | h
    · exact absurd h hP0
    · omega
  rw [mem_riemannRochSpace_iff]
  intro v
  right
  rcases eq_placeOfPoint_or_eq_placeInfty k v with ⟨b, rfl⟩ | rfl
  · rw [ord_placeOfPoint_div_divisorFn subset_rfl hP0]
    have : (0 : ℤ) ≤ rootMultiplicity b P := Nat.cast_nonneg _
    linarith
  · rw [ord_placeInfty_div_divisorFn _ _ hP0]
    rw [degree_eq_sum_divisorPoints] at hPd
    linarith

set_option maxHeartbeats 1600000 in

theorem exists_eq_div_divisorFn_of_mem (E : Divisor k (RatFunc k)) {f : RatFunc k}
    (hf : f ∈ riemannRochSpace E) :
    ∃ P : k[X], P ∈ degreeLT k (E.degree + 1).toNat ∧
      f = algebraMap k[X] (RatFunc k) P / divisorFn k E (divisorPoints k E) := by
  rcases eq_or_ne f 0 with rfl | hf0
  · exact ⟨0, Submodule.zero_mem _, by simp⟩
  have hh := divisorFn_ne_zero E (divisorPoints k E)
  have hg : ∀ a : k, 0 ≤ (placeOfPoint k a).ord (f * divisorFn k E (divisorPoints k E)) := by
    intro a
    rw [(placeOfPoint k a).ord_mul hf0 hh, ord_placeOfPoint_divisorFn subset_rfl]
    have := ((mem_riemannRochSpace_iff.mp hf) (placeOfPoint k a)).resolve_left hf0
    linarith
  obtain ⟨P, hP⟩ := exists_eq_algebraMap_of_forall_ord_nonneg hg
  have hP0 : P ≠ 0 := by
    rintro rfl
    rw [map_zero] at hP
    exact (mul_ne_zero hf0 hh) hP
  have hfP : f = algebraMap k[X] (RatFunc k) P / divisorFn k E (divisorPoints k E) := by
    rw [eq_div_iff hh, hP]
  refine ⟨P, ?_, hfP⟩
  have hinf := ((mem_riemannRochSpace_iff.mp hf) (placeInfty k)).resolve_left hf0
  rw [hfP, ord_placeInfty_div_divisorFn _ _ hP0] at hinf
  have hd := degree_eq_sum_divisorPoints (k := k) E
  rw [mem_degreeLT_iff_natDegree]
  right
  omega

omit [IsAlgClosed k] [DecidableEq (RatFunc k)] in

def divDivisorFn (E : Divisor k (RatFunc k)) : k[X] →ₗ[k] RatFunc k :=
  (LinearMap.mulRight k (divisorFn k E (divisorPoints k E))⁻¹).comp
    (IsScalarTower.toAlgHom k k[X] (RatFunc k)).toLinearMap

omit [IsAlgClosed k] [DecidableEq (RatFunc k)] in
@[scoped simp]
theorem divDivisorFn_apply (E : Divisor k (RatFunc k)) (P : k[X]) :
    divDivisorFn E P = algebraMap k[X] (RatFunc k) P / divisorFn k E (divisorPoints k E) := by
  simp [divDivisorFn, div_eq_mul_inv]

omit [IsAlgClosed k] [DecidableEq (RatFunc k)] in
theorem divDivisorFn_injective (E : Divisor k (RatFunc k)) : Function.Injective (divDivisorFn E) := by
  intro P Q hPQ
  simp only [divDivisorFn_apply] at hPQ
  exact IsFractionRing.injective k[X] (RatFunc k) ((div_left_inj' (divisorFn_ne_zero E _)).mp hPQ)

def riemannRochSpaceEquiv (E : Divisor k (RatFunc k)) :
    degreeLT k (E.degree + 1).toNat ≃ₗ[k] riemannRochSpace E :=
  LinearEquiv.ofBijective
    ((divDivisorFn E).restrict (p := degreeLT k (E.degree + 1).toNat) (q := riemannRochSpace E)
      (fun P hP => by
        rw [divDivisorFn_apply]
        exact div_divisorFn_mem_riemannRochSpace E hP))
    ⟨fun P Q h => Subtype.ext (divDivisorFn_injective E (congrArg Subtype.val h)),
      fun ⟨f, hf⟩ => by
        obtain ⟨P, hP, rfl⟩ := exists_eq_div_divisorFn_of_mem E hf
        exact ⟨⟨P, hP⟩, Subtype.ext (by simp [LinearMap.restrict_apply])⟩⟩

omit [IsAlgClosed k] [DecidableEq (RatFunc k)] in
theorem finrank_degreeLT (n : ℕ) : Module.finrank k (degreeLT k n) = n := by
  rw [LinearEquiv.finrank_eq (degreeLTEquiv k n), Module.finrank_fin_fun]

theorem finrank_riemannRochSpace (E : Divisor k (RatFunc k)) :
    Module.finrank k (riemannRochSpace E) = (E.degree + 1).toNat := by
  rw [← (riemannRochSpaceEquiv E).finrank_eq, finrank_degreeLT]

end RiemannRoch
p2m_reactivate "P2MW.S_AlgebraicCurve_finiteDimensional_and_finrank_riemannRochSpace_of_ringEquiv_ratFunc.AlgebraicCurve.RationalFunctionField P2MW.S_AlgebraicCurve_finiteDimensional_and_finrank_riemannRochSpace_of_ringEquiv_ratFunc.AlgebraicCurve"

end RationalFunctionField
p2m_reactivate "P2MW.S_AlgebraicCurve_finiteDimensional_and_finrank_riemannRochSpace_of_ringEquiv_ratFunc.AlgebraicCurve.RationalFunctionField P2MW.S_AlgebraicCurve_finiteDimensional_and_finrank_riemannRochSpace_of_ringEquiv_ratFunc.AlgebraicCurve"
end AlgebraicCurve
p2m_reactivate "P2MW.S_AlgebraicCurve_finiteDimensional_and_finrank_riemannRochSpace_of_ringEquiv_ratFunc.AlgebraicCurve.RationalFunctionField P2MW.S_AlgebraicCurve_finiteDimensional_and_finrank_riemannRochSpace_of_ringEquiv_ratFunc.AlgebraicCurve"

namespace AlgebraicCurve
p2m_export "AlgebraicCurve" "riemannRochSpace mem_riemannRochSpace_iff Place Place.coe_algebraMap Place.ord_inv Place.ord_zpow Divisor Divisor.degree Place.ofHeightOneSpectrum Place.congrEquiv Place.congrEquiv_apply Place.residue_algebraMap Place.HasValue"
p2m_open "AlgebraicCurve"
namespace RationalFunctionField
p2m_export "AlgebraicCurve.RationalFunctionField" "heightOneSpectrumOfIrreducible heightOneSpectrumOfIrreducible_asIdeal algebraMap_mem_ofHeightOneSpectrum residueOfHeightOneSpectrum residueOfHeightOneSpectrum_apply ker_residueOfHeightOneSpectrum placeOfPoint placeOfPoint_injective deg_placeOfPoint placeInfty ord_placeOfPoint_algebraMap ord_placeInfty eq_placeOfPoint_or_eq_placeInfty placeOfPoint_ne_placeInfty deg_placeInfty"
p2m_open "AlgebraicCurve.RationalFunctionField"

open Polynomial
open scoped Polynomial

section Values

variable {k : Type*} [Field k]

end Values
p2m_reactivate "P2MW.S_AlgebraicCurve_finiteDimensional_and_finrank_riemannRochSpace_of_ringEquiv_ratFunc.AlgebraicCurve.RationalFunctionField P2MW.S_AlgebraicCurve_finiteDimensional_and_finrank_riemannRochSpace_of_ringEquiv_ratFunc.AlgebraicCurve"

end RationalFunctionField
p2m_reactivate "P2MW.S_AlgebraicCurve_finiteDimensional_and_finrank_riemannRochSpace_of_ringEquiv_ratFunc.AlgebraicCurve.RationalFunctionField P2MW.S_AlgebraicCurve_finiteDimensional_and_finrank_riemannRochSpace_of_ringEquiv_ratFunc.AlgebraicCurve"
end AlgebraicCurve
p2m_reactivate "P2MW.S_AlgebraicCurve_finiteDimensional_and_finrank_riemannRochSpace_of_ringEquiv_ratFunc.AlgebraicCurve.RationalFunctionField P2MW.S_AlgebraicCurve_finiteDimensional_and_finrank_riemannRochSpace_of_ringEquiv_ratFunc.AlgebraicCurve"

namespace AlgebraicCurve
p2m_export "AlgebraicCurve" "riemannRochSpace mem_riemannRochSpace_iff Place Place.coe_algebraMap Place.ord_inv Place.ord_zpow Divisor Divisor.degree Place.ofHeightOneSpectrum Place.congrEquiv Place.congrEquiv_apply Place.residue_algebraMap Place.HasValue"
p2m_open "AlgebraicCurve"
namespace RationalFunctionField
p2m_export "AlgebraicCurve.RationalFunctionField" "heightOneSpectrumOfIrreducible heightOneSpectrumOfIrreducible_asIdeal algebraMap_mem_ofHeightOneSpectrum residueOfHeightOneSpectrum residueOfHeightOneSpectrum_apply ker_residueOfHeightOneSpectrum placeOfPoint placeOfPoint_injective deg_placeOfPoint placeInfty ord_placeOfPoint_algebraMap ord_placeInfty eq_placeOfPoint_or_eq_placeInfty placeOfPoint_ne_placeInfty deg_placeInfty"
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
p2m_reactivate "P2MW.S_AlgebraicCurve_finiteDimensional_and_finrank_riemannRochSpace_of_ringEquiv_ratFunc.AlgebraicCurve.RationalFunctionField P2MW.S_AlgebraicCurve_finiteDimensional_and_finrank_riemannRochSpace_of_ringEquiv_ratFunc.AlgebraicCurve"

section Nodes

variable {k : Type*} [Field k] [DecidableEq k] [IsAlgClosed k] [DecidableEq (RatFunc k)]
variable {ι : Type*}

variable [Fintype ι] [DecidableEq ι]

end Nodes
p2m_reactivate "P2MW.S_AlgebraicCurve_finiteDimensional_and_finrank_riemannRochSpace_of_ringEquiv_ratFunc.AlgebraicCurve.RationalFunctionField P2MW.S_AlgebraicCurve_finiteDimensional_and_finrank_riemannRochSpace_of_ringEquiv_ratFunc.AlgebraicCurve"

end RationalFunctionField
p2m_reactivate "P2MW.S_AlgebraicCurve_finiteDimensional_and_finrank_riemannRochSpace_of_ringEquiv_ratFunc.AlgebraicCurve.RationalFunctionField P2MW.S_AlgebraicCurve_finiteDimensional_and_finrank_riemannRochSpace_of_ringEquiv_ratFunc.AlgebraicCurve"
end AlgebraicCurve
p2m_reactivate "P2MW.S_AlgebraicCurve_finiteDimensional_and_finrank_riemannRochSpace_of_ringEquiv_ratFunc.AlgebraicCurve.RationalFunctionField P2MW.S_AlgebraicCurve_finiteDimensional_and_finrank_riemannRochSpace_of_ringEquiv_ratFunc.AlgebraicCurve"

namespace AlgebraicCurve
p2m_export "AlgebraicCurve" "riemannRochSpace mem_riemannRochSpace_iff Place Place.coe_algebraMap Place.ord_inv Place.ord_zpow Divisor Divisor.degree Place.ofHeightOneSpectrum Place.congrEquiv Place.congrEquiv_apply Place.residue_algebraMap Place.HasValue"
p2m_open "AlgebraicCurve"

namespace Place
p2m_export "AlgebraicCurve.Place" "ext coe_algebraMap ResidueField deg ord ord_mul ord_inv ord_zpow ofHeightOneSpectrum mk.injEq toValuationSubring mk comapSymmRingEquiv congrRingEquiv ord_congrRingEquiv congrResidueAlgEquiv deg_congrRingEquiv congrEquiv congrEquiv_apply residue_algebraMap HasValue hasValue_one hasValue_algebraMap"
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

end CongrTransport
p2m_reactivate "P2MW.S_AlgebraicCurve_finiteDimensional_and_finrank_riemannRochSpace_of_ringEquiv_ratFunc.AlgebraicCurve.RationalFunctionField P2MW.S_AlgebraicCurve_finiteDimensional_and_finrank_riemannRochSpace_of_ringEquiv_ratFunc.AlgebraicCurve"

end Place
p2m_reactivate "P2MW.S_AlgebraicCurve_finiteDimensional_and_finrank_riemannRochSpace_of_ringEquiv_ratFunc.AlgebraicCurve.RationalFunctionField P2MW.S_AlgebraicCurve_finiteDimensional_and_finrank_riemannRochSpace_of_ringEquiv_ratFunc.AlgebraicCurve"

section CongrTwisted

variable {K F F' : Type*} [Field K] [Field F] [Field F'] [Algebra K F] [Algebra K F']
variable (e : F ≃+* F') (he : ∀ a : K, e (algebraMap K F a) = algebraMap K F' a)

end CongrTwisted
p2m_reactivate "P2MW.S_AlgebraicCurve_finiteDimensional_and_finrank_riemannRochSpace_of_ringEquiv_ratFunc.AlgebraicCurve.RationalFunctionField P2MW.S_AlgebraicCurve_finiteDimensional_and_finrank_riemannRochSpace_of_ringEquiv_ratFunc.AlgebraicCurve"

namespace RationalFunctionField
p2m_export "AlgebraicCurve.RationalFunctionField" "heightOneSpectrumOfIrreducible heightOneSpectrumOfIrreducible_asIdeal algebraMap_mem_ofHeightOneSpectrum residueOfHeightOneSpectrum residueOfHeightOneSpectrum_apply ker_residueOfHeightOneSpectrum placeOfPoint placeOfPoint_injective deg_placeOfPoint placeInfty ord_placeOfPoint_algebraMap ord_placeInfty eq_placeOfPoint_or_eq_placeInfty placeOfPoint_ne_placeInfty deg_placeInfty"
p2m_open "AlgebraicCurve.RationalFunctionField"

section Model

variable {k F : Type*} [Field k] [DecidableEq k] [IsAlgClosed k] [DecidableEq (RatFunc k)] [Field F] [Algebra k F]
variable {ι : Type*} [Fintype ι]

end Model
p2m_reactivate "P2MW.S_AlgebraicCurve_finiteDimensional_and_finrank_riemannRochSpace_of_ringEquiv_ratFunc.AlgebraicCurve.RationalFunctionField P2MW.S_AlgebraicCurve_finiteDimensional_and_finrank_riemannRochSpace_of_ringEquiv_ratFunc.AlgebraicCurve"

end RationalFunctionField
p2m_reactivate "P2MW.S_AlgebraicCurve_finiteDimensional_and_finrank_riemannRochSpace_of_ringEquiv_ratFunc.AlgebraicCurve.RationalFunctionField P2MW.S_AlgebraicCurve_finiteDimensional_and_finrank_riemannRochSpace_of_ringEquiv_ratFunc.AlgebraicCurve"

end AlgebraicCurve
p2m_reactivate "P2MW.S_AlgebraicCurve_finiteDimensional_and_finrank_riemannRochSpace_of_ringEquiv_ratFunc.AlgebraicCurve.RationalFunctionField P2MW.S_AlgebraicCurve_finiteDimensional_and_finrank_riemannRochSpace_of_ringEquiv_ratFunc.AlgebraicCurve"

namespace AlgebraicCurve
p2m_export "AlgebraicCurve" "riemannRochSpace mem_riemannRochSpace_iff Place Place.coe_algebraMap Place.ord_inv Place.ord_zpow Divisor Divisor.degree Place.ofHeightOneSpectrum Place.congrEquiv Place.congrEquiv_apply Place.residue_algebraMap Place.HasValue"
p2m_open "AlgebraicCurve"
namespace RationalFunctionField
p2m_export "AlgebraicCurve.RationalFunctionField" "heightOneSpectrumOfIrreducible heightOneSpectrumOfIrreducible_asIdeal algebraMap_mem_ofHeightOneSpectrum residueOfHeightOneSpectrum residueOfHeightOneSpectrum_apply ker_residueOfHeightOneSpectrum placeOfPoint placeOfPoint_injective deg_placeOfPoint placeInfty ord_placeOfPoint_algebraMap ord_placeInfty eq_placeOfPoint_or_eq_placeInfty placeOfPoint_ne_placeInfty deg_placeInfty"
p2m_open "AlgebraicCurve.RationalFunctionField"

section ModelRR

variable {k F : Type*} [Field k] [IsAlgClosed k] [DecidableEq (RatFunc k)] [Field F] [Algebra k F]

theorem riemannRochSpace_eq_map_of_ringEquiv
    (e : RatFunc k ≃+* F) (he : ∀ c : k, e (algebraMap k (RatFunc k) c) = algebraMap k F c)
    (E : Divisor k F) :
    riemannRochSpace E
      = Submodule.map ((AlgEquiv.ofRingEquiv (f := e) he).toLinearEquiv : RatFunc k →ₗ[k] F)
          (riemannRochSpace (Finsupp.mapDomain (Place.congrEquiv e he).symm E)) := by
  set E₀ : Divisor k (RatFunc k) := Finsupp.mapDomain (Place.congrEquiv e he).symm E with hE₀
  have hEE : E = Finsupp.mapDomain (Place.congrEquiv e he) E₀ :=
    (Place.mapDomain_congrEquiv_mapDomain_symm e he E).symm
  ext f'
  obtain ⟨f, rfl⟩ := e.surjective f'
  constructor
  · intro h
    rw [hEE, Place.mem_riemannRochSpace_mapDomain_congrEquiv_iff] at h
    exact ⟨f, h, rfl⟩
  · rintro ⟨g, hg, hge⟩
    simp only [LinearEquiv.coe_coe, AlgEquiv.toLinearEquiv_apply, AlgEquiv.ofRingEquiv_apply,
      EmbeddingLike.apply_eq_iff_eq] at hge
    subst hge
    rw [hEE, Place.mem_riemannRochSpace_mapDomain_congrEquiv_iff]
    exact hg

theorem finiteDimensional_and_finrank_riemannRochSpace_of_ringEquiv
    (e : RatFunc k ≃+* F) (he : ∀ c : k, e (algebraMap k (RatFunc k) c) = algebraMap k F c)
    (E : Divisor k F) :
    FiniteDimensional k (riemannRochSpace E) ∧
      Module.finrank k (riemannRochSpace E) = (E.degree + 1).toNat := by
  set E₀ : Divisor k (RatFunc k) := Finsupp.mapDomain (Place.congrEquiv e he).symm E with hE₀
  have hEE : E = Finsupp.mapDomain (Place.congrEquiv e he) E₀ :=
    (Place.mapDomain_congrEquiv_mapDomain_symm e he E).symm
  have hd : E₀.degree = E.degree := by rw [hEE, Place.degree_mapDomain_congrEquiv]
  have hmap := riemannRochSpace_eq_map_of_ringEquiv e he E
  haveI : FiniteDimensional k (riemannRochSpace E₀) := LinearEquiv.finiteDimensional (riemannRochSpaceEquiv E₀)
  constructor
  · rw [hmap]
    infer_instance
  · rw [hmap, LinearEquiv.finrank_map_eq, finrank_riemannRochSpace E₀, hd]

end ModelRR
p2m_reactivate "P2MW.S_AlgebraicCurve_finiteDimensional_and_finrank_riemannRochSpace_of_ringEquiv_ratFunc.AlgebraicCurve.RationalFunctionField P2MW.S_AlgebraicCurve_finiteDimensional_and_finrank_riemannRochSpace_of_ringEquiv_ratFunc.AlgebraicCurve"

end RationalFunctionField
p2m_reactivate "P2MW.S_AlgebraicCurve_finiteDimensional_and_finrank_riemannRochSpace_of_ringEquiv_ratFunc.AlgebraicCurve.RationalFunctionField P2MW.S_AlgebraicCurve_finiteDimensional_and_finrank_riemannRochSpace_of_ringEquiv_ratFunc.AlgebraicCurve"
end AlgebraicCurve
p2m_reactivate "P2MW.S_AlgebraicCurve_finiteDimensional_and_finrank_riemannRochSpace_of_ringEquiv_ratFunc.AlgebraicCurve.RationalFunctionField P2MW.S_AlgebraicCurve_finiteDimensional_and_finrank_riemannRochSpace_of_ringEquiv_ratFunc.AlgebraicCurve"

end
p2m_reactivate "P2MW.S_AlgebraicCurve_finiteDimensional_and_finrank_riemannRochSpace_of_ringEquiv_ratFunc.AlgebraicCurve.RationalFunctionField P2MW.S_AlgebraicCurve_finiteDimensional_and_finrank_riemannRochSpace_of_ringEquiv_ratFunc.AlgebraicCurve"

open _root_.AlgebraicCurve _root_.P2MW.S_AlgebraicCurve_finiteDimensional_and_finrank_riemannRochSpace_of_ringEquiv_ratFunc.AlgebraicCurve _root_.AlgebraicCurve.RationalFunctionField _root_.P2MW.S_AlgebraicCurve_finiteDimensional_and_finrank_riemannRochSpace_of_ringEquiv_ratFunc.AlgebraicCurve.RationalFunctionField in
theorem solution
    {k F : Type*} [Field k] [IsAlgClosed k] [Field F] [Algebra k F]
    (e : RatFunc k ≃+* F) (he : ∀ c : k, e (algebraMap k (RatFunc k) c) = algebraMap k F c)
    (E : Divisor k F) :
    FiniteDimensional k ↥(riemannRochSpace E) ∧
      Module.finrank k ↥(riemannRochSpace E) = (E.degree + 1).toNat := by
  classical
  exact finiteDimensional_and_finrank_riemannRochSpace_of_ringEquiv e he E
