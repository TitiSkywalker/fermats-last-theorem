import Mathlib
import Definitions.Def_QuaternionAlgebra_EichlerOrder
import Definitions.Def_QuaternionAlgebra_ReducedNorm
import Definitions.Def_WeierstrassCurve_RationalEnd
import Definitions.Def_WeierstrassCurve_KernelIdeal
import Definitions.Def_CerednikDrinfeld_ClassSetGraph
import Definitions.Def_ModularCurve_SSDegeneracyHecke
import Definitions.Def_DualIsogenyAPI
import Theorems.Thm_WeierstrassCurve_relIndex_annihilator_eq_sq_natCard_and_mem_of_forall_apply_torsion_eq_zero
import Theorems.Thm_WeierstrassCurve_exists_mem_rationalHomSet_ker_eq_forall_exists_eq_comp
import Theorems.Thm_CerednikDrinfeld_classSet_mk_eq_iff_nonempty_variableChange_of_kernelIdealSet
import Theorems.Thm_CerednikDrinfeld_exists_units_image_kernelIdealSet_eq_image_mul_of_exists_variableChange
import Theorems.Thm_QuaternionAlgebra_IsOrder_exists_mem_primeHeckeSet_eq_ofFiniteIdele_mul_iff
import Theorems.Thm_QuaternionAlgebra_IsEichlerOrder_exists_ringEquiv_mem_localBox_iff_of_notMem
import Theorems.Thm_QuaternionAlgebra_IsOrder_exists_intCast_eq_nrd_and_exists_intCast_eq_trd
import Theorems.Thm_WeierstrassCurve_comp_mem_rationalHomSet
import Theorems.Thm_WeierstrassCurve_add_mem_rationalHomSet
import Theorems.Thm_WeierstrassCurve_surjective_of_mem_rationalHomSet
import Theorems.Thm_WeierstrassCurve_exists_isDualPair_of_mem_rationalHomSet
import Theorems.Thm_WeierstrassCurve_exists_mem_rationalHomSet_eq_smul_of_forall_smul_eq_zero
import Theorems.Thm_WeierstrassCurve_card_torsion_of_isAlgClosed
import Theorems.Thm_WeierstrassCurve_exists_addEquiv_point_variableChange
import Theorems.Thm_Submodule_ofFiniteIdele_diagonal_mul
import Theorems.Thm_Submodule_ofFiniteIdele_eq_ofFiniteIdele_iff
import Definitions.Def_Submodule_LocalBox
import Theorems.Thm_CerednikDrinfeld_exists_mem_rationalHomSet_comp_eq_id_forall_mem_ker_of_image_kernelIdealSet_eq_image_mul
import Theorems.Thm_QuaternionAlgebra_IsOrder_heckeKernel_primeHeckeSet_mk_mk_eq_natCard
import Theorems.Thm_QuaternionAlgebra_IsOrder_mem_finiteIdeleStabilizer_iff_forall_map_finiteAdeleEvalAt_mem_localBoxUnits
import Theorems.Thm_Submodule_localBox_inf
import Theorems.Thm_Submodule_mem_localBox_conjByFiniteIdele_iff
import Theorems.Thm_QuaternionAlgebra_IsOrder_conjByFiniteIdele
import Definitions.Def_QuaternionAlgebra_ClassSetHecke
import Definitions.Def_QuaternionAlgebra_Order
import Theorems.Thm_Submodule_finiteAdeleBox_conjByFiniteIdele
import Theorems.Thm_Submodule_exists_units_finiteAdeleEvalAt_eq
import Theorems.Thm_QuaternionAlgebra_IsOrder_finite_setOf_exists_mem_quotientMk_eq_of_subset_primeHeckeSet
import Theorems.Thm_Submodule_mem_finiteAdeleBox_iff_forall_finiteAdeleEvalAt_mem_localBox
import Definitions.Def_Submodule_FiniteAdeleBox
import Theorems.Thm_QuaternionAlgebra_IsOrder_exists_basis_span_eq
import Theorems.Thm_QuaternionAlgebra_IsEichlerOrder_localBox_eq_localBox_of_isMaximalOrder_of_le_of_not_dvd
import Theorems.Thm_Submodule_mem_localBox_ofFiniteIdele_iff
import Theorems.Thm_Submodule_finiteAdeleBox_ofFiniteIdele
import P2M.Util
namespace P2MW.S_CerednikDrinfeld_exists_units_image_kernelIdealSet_pair_eq_image_mul_of_comp_eq_id_forall_mem_ker
attribute [-instance] WeierstrassCurve.instIsEllipticBaseChange WeierstrassCurve.Univ.Affine.instAddGroupPointFieldBaseChangeMvPolynomialCoeffIntCurve WeierstrassCurve.Univ.instIsEllipticFieldPointedCurve WeierstrassCurve.Univ.instCommRingPoly AlgebraicCurve.Place.instIsPrimeCenter AlgebraicCurve.Place.instIsFractionRingIntegralClosureAt AlgebraicCurve.Place.instIsTorsionFreeSubtypeMemValuationSubringToValuationSubringIntegralClosureAt AlgebraicCurve.Place.instIsDedekindDomainIntegralClosureAt AlgebraicCurve.Place.instFiniteSubtypeMemValuationSubringToValuationSubringIntegralClosureAt WeierstrassCurve.Affine.instIsScalarTowerPolynomialRatFuncFunctionField_definitions WeierstrassCurve.Affine.instAlgebraRatFuncFunctionField_definitions WeierstrassCurve.Affine.instIsScalarTowerRatFuncFunctionField_definitions WeierstrassCurve.Affine.CoordinateRing.moduleFinite WeierstrassCurve.Affine.instDecidableEqFunctionField WeierstrassCurve.Affine.CoordinateRing.isIntegral IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsDiscreteValuationRingSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.adicCompletion.instDimensionLEOneSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.instLiesOverSubtypeAdicCompletionMemValuationSubringAdicCompletionIntegersCompletionIdealAsIdeal IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsPrincipalIdealRingSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsDiscreteValuationRingSubtypeMemSubringIntegerWithZeroMultiplicativeInt_definitions IsDedekindDomain.HeightOneSpectrum.instIsRankOneDiscreteWithZeroMultiplicativeIntAdicCompletionV_definitions
attribute [-simp] AddMonoid.End.dualEndDataOfSurjective_trace AddMonoid.End.dualEndDataOfSurjective_norm compl₂EDSAux_neg_two compl₂EDSAux_zero WeierstrassCurve.ωe_zero WeierstrassCurve.Univ.pointedCurve_a₁ WeierstrassCurve.Univ.polyToField_polynomial WeierstrassCurve.Coeff.A₁.sizeOf_spec compl₂EDS_zero compl₂EDS_one WeierstrassCurve.Univ.Affine.smulY_zero Param.C.sizeOf_spec EllSequence.redInvarDenom_zero compl₂EDSAux_two compl₂EDSAux_neg_one compl₂EDSAux_one WeierstrassCurve.Coeff.A₆.sizeOf_spec WeierstrassCurve.ψc_neg WeierstrassCurve.Univ.Affine.smulY_one WeierstrassCurve.Univ.Affine.smulX_one WeierstrassCurve.Coeff.A₂.sizeOf_spec WeierstrassCurve.Univ.pointedCurve_a₄ compl₂EDS_neg WeierstrassCurve.Univ.pointedCurve_a₃ EllSequence.redInvarDenom_two WeierstrassCurve.Univ.pointedCurve_a₆ Param.D.sizeOf_spec WeierstrassCurve.ωe_one WeierstrassCurve.Univ.Affine.smulX_zero WeierstrassCurve.Coeff.A₃.sizeOf_spec EllSequence.redInvarDenom_one WeierstrassCurve.Coeff.A₄.sizeOf_spec WeierstrassCurve.Univ.pointedCurve_a₂ Param.B.sizeOf_spec compl₂EDS_two WeierstrassCurve.Universal.halveX_zero WeierstrassCurve.Universal.specialize_X_one WeierstrassCurve.Universal.coeff_halve WeierstrassCurve.Universal.specialize_X_two WeierstrassCurve.Universal.halveCoeff_zero
attribute [-simp] WeierstrassCurve.Universal.specialize_X_four WeierstrassCurve.Universal.coeff_halveX WeierstrassCurve.Universal.specialize_X_three WeierstrassCurve.Universal.specialize_X_zero WeierstrassCurve.veluPointMap2_zero WeierstrassCurve.veluQuotient2_a₂ WeierstrassCurve.veluQuotient2_a₃ WeierstrassCurve.veluQuotient2_a₁ WeierstrassCurve.veluWSum_empty WeierstrassCurve.veluQuotient_a₁ WeierstrassCurve.veluQuotient_a₃ WeierstrassCurve.veluQuotient_empty WeierstrassCurve.veluTSum_empty WeierstrassCurve.veluQuotient_a₂ WeierstrassCurve.veluX_empty WeierstrassCurve.veluY_empty WeierstrassCurve.Affine.Point.coordsOrZero_some WeierstrassCurve.Affine.Point.coordsOrZero_zero WeierstrassCurve.vcInvEmbedding_apply WeierstrassCurve.map_veluU WeierstrassCurve.map_veluT WeierstrassCurve.map_veluW WeierstrassCurve.map_veluGy WeierstrassCurve.map_veluGx WeierstrassCurve.map_veluWSum_singleton WeierstrassCurve.map_veluTSum_singleton WeierstrassCurve.veluPointMap3_zero WeierstrassCurve.Affine.IsogenyEndDatum.mk.injEq WeierstrassCurve.Affine.IsogenyHomDatum.mk.sizeOf_spec WeierstrassCurve.Affine.IsogenyHomDatum.mk.injEq WeierstrassCurve.Affine.IsogenyEndDatum.mk.sizeOf_spec AlgebraicCurve.Pic0.coe_pushforwardAlongDegZero WeierstrassCurve.Affine.pointMapOfPushforward_apply WeierstrassCurve.Affine.pointClass_zero WeierstrassCurve.Affine.pic0ToPoint_pointClass WeierstrassCurve.Affine.deg_placeOfPoint WeierstrassCurve.Affine.coe_pointDivisor WeierstrassCurve.Affine.pointEquivPlace_symm_placeOfPoint WeierstrassCurve.Affine.pointEquivPlace_apply WeierstrassCurve.Affine.genusOnePic0Equiv_symm_apply
attribute [-simp] WeierstrassCurve.Affine.pointDivisor_zero WeierstrassCurve.Affine.pic0ToPoint_mk WeierstrassCurve.Affine.divisorSum_single WeierstrassCurve.Affine.genusOnePic0Equiv_apply AlgebraicCurve.Place.placeOfPrime_toValuationSubring AlgebraicCurve.Place.mem_fiberOver AlgebraicCurve.Place.fiberEquiv_symm_apply AlgebraicCurve.Place.fiberEquiv_apply AlgebraicCurve.Place.centerHeightOneSpectrum_asIdeal WeierstrassCurve.Affine.ratFuncToFunctionField_algebraMap WeierstrassCurve.Affine.pointHom_mk_C_C WeierstrassCurve.Affine.Point.yc_some WeierstrassCurve.Affine.Point.xc_some WeierstrassCurve.Affine.pointPull_algebraMap WeierstrassCurve.Affine.pointHom_mk_C_X WeierstrassCurve.Affine.pointHom_mk_Y WeierstrassCurve.Affine.placeOf_asIdeal WeierstrassCurve.pointAddEquivOfEq_refl QuaternionAlgebra.baseChangeRight_tmul QuaternionAlgebra.mapOfAlgebraMapEq_apply QuaternionAlgebra.baseChange_tmul

set_option autoImplicit false
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false

open scoped Quaternion TensorProduct NumberField Pointwise
p2m_open "QuaternionAlgebra~baseChange CerednikDrinfeld P2MW.S_CerednikDrinfeld_exists_units_image_kernelIdealSet_pair_eq_image_mul_of_comp_eq_id_forall_mem_ker.CerednikDrinfeld IsDedekindDomain"

noncomputable section

namespace CerednikDrinfeld
p2m_export "CerednikDrinfeld" "exists_units_image_kernelIdealSet_eq_image_mul_of_exists_variableChange"
namespace BrandtLevel
p2m_open "CerednikDrinfeld"

section Points

open Polynomial WeierstrassCurve
open scoped Polynomial.Bivariate

variable {F : Type*} [Field F] {k : Type*} [Field k] [Algebra F k]

def bc (x y : k) : F[X][Y] →+* k :=
  (evalEvalRingHom x y).comp (mapRingHom (mapRingHom (algebraMap F k)))

theorem evalEvalBC_eq (p : F[X][Y]) (x y : k) : WeierstrassCurve.evalEvalBC k p x y = bc x y p := rfl

@[scoped simp] theorem bc_CC (x y : k) (a : F) : bc x y (C (C a)) = algebraMap F k a := by
  simp [bc]

variable [DecidableEq k]

abbrev Pt (k : Type*) [Field k] [Algebra F k] (W : WeierstrassCurve F) :=
  (W.baseChange k).toAffine.Point

section Generic

variable (W : WeierstrassCurve F)

omit [DecidableEq k] in
theorem exists_some_of_eq {Q : Pt k W} {x₁ y₁ : k} {h₁ : (W.baseChange k).toAffine.Nonsingular x₁ y₁}
    (hQ : Q = .some x₁ y₁ h₁) {x₂ y₂ : k} (hx : x₁ = x₂) (hy : y₁ = y₂) :
    ∃ h₂, Q = .some x₂ y₂ h₂ := by
  subst hx hy; exact ⟨h₁, hQ⟩

omit [DecidableEq k] in

theorem infinite_point [IsAlgClosed k] [W.IsElliptic] : Infinite (Pt k W) := by
  haveI : (W.baseChange k).IsElliptic :=
    (inferInstance : (W.map (algebraMap F k)).IsElliptic)
  have hy : ∀ x : k, ∃ y : k, (W.baseChange k).toAffine.Nonsingular x y := by
    intro x
    have hdeg : ((W.baseChange k).toAffine.polynomial.map (evalRingHom x)).degree ≠ 0 := by
      rw [WeierstrassCurve.Affine.monic_polynomial.degree_map,
        WeierstrassCurve.Affine.degree_polynomial]
      norm_num
    obtain ⟨y, hy⟩ := IsAlgClosed.exists_root _ hdeg
    refine ⟨y, ((W.baseChange k).toAffine.equation_iff_nonsingular).mp ?_⟩
    rw [IsRoot.def, map_evalRingHom_eval] at hy
    exact hy
  choose f hf using hy
  refine Infinite.of_injective (fun x : k => (Affine.Point.some x (f x) (hf x) : Pt k W)) ?_
  intro x x' hxx'
  exact (WeierstrassCurve.Affine.Point.some.inj hxx').left

end Generic

variable {W₁ W₂ : WeierstrassCurve F}

theorem neg_mem_rationalHomSet {α : Pt k W₁ →+ Pt k W₂} (hα : α ∈ rationalHomSet k W₁ W₂) :
    -α ∈ rationalHomSet k W₁ W₂ := by
  rcases hα with rfl | ⟨nX, dX, nY, dY, B, hB, hrep⟩
  · rw [neg_zero]; exact zero_mem_rationalHomSet k W₁ W₂
  refine Or.inr ⟨nX, dX, -(nY * dX) - C (C W₂.a₁) * nX * dY - C (C W₂.a₃) * dX * dY, dY * dX,
    B, hB, ?_⟩
  intro x y h hx
  obtain ⟨hdX, hdY, h', hP⟩ := hrep x y h hx
  simp only [evalEvalBC_eq] at hdX hdY hP ⊢
  refine ⟨hdX, by rw [map_mul]; exact mul_ne_zero hdY hdX, ?_⟩
  have hneg : (-α) (.some x y h) =
      .some (bc x y nX / bc x y dX)
        ((W₂.baseChange k).toAffine.negY (bc x y nX / bc x y dX) (bc x y nY / bc x y dY))
        ((Affine.nonsingular_neg ..).mpr h') := by
    rw [AddMonoidHom.neg_apply, hP]; rfl
  refine exists_some_of_eq W₂ hneg rfl ?_
  simp only [Affine.negY, map_sub, map_neg, map_mul, bc_CC]
  change -(bc x y nY / bc x y dY) - algebraMap F k W₂.a₁ * (bc x y nX / bc x y dX)
      - algebraMap F k W₂.a₃ = _
  field_simp

theorem sub_mem_rationalHomSet [IsAlgClosed k] [W₁.IsElliptic] [W₂.IsElliptic]
    {α β : Pt k W₁ →+ Pt k W₂} (hα : α ∈ rationalHomSet k W₁ W₂)
    (hβ : β ∈ rationalHomSet k W₁ W₂) : α - β ∈ rationalHomSet k W₁ W₂ := by
  rw [sub_eq_add_neg]
  exact add_mem_rationalHomSet k W₁ W₂ hα (neg_mem_rationalHomSet hβ)

theorem eq_zero_of_finite_range [IsAlgClosed k] [W₁.IsElliptic] [W₂.IsElliptic]
    {α : Pt k W₁ →+ Pt k W₂} (hα : α ∈ rationalHomSet k W₁ W₂) (hfin : (Set.range α).Finite) :
    α = 0 := by
  by_contra hα0
  have hsurj := WeierstrassCurve.surjective_of_mem_rationalHomSet k hα hα0
  haveI := infinite_point (k := k) W₂
  rw [hsurj.range_eq] at hfin
  exact Set.infinite_univ hfin

theorem finite_torsion [IsAlgClosed k] (W : WeierstrassCurve F) [W.IsElliptic] {n : ℕ} (hn : n ≠ 0)
    (hnk : (n : k) ≠ 0) : {P : Pt k W | (n : ℤ) • P = 0}.Finite := by
  have hcard : Nat.card (Submodule.torsionBy ℤ (Pt k W) (n : ℤ)) = n ^ 2 :=
    WeierstrassCurve.card_torsion_of_isAlgClosed (K := k) W hnk
  haveI : Finite (Submodule.torsionBy ℤ (Pt k W) (n : ℤ)) := by
    refine Nat.finite_of_card_ne_zero ?_
    rw [hcard]; exact pow_ne_zero 2 hn
  have : {P : Pt k W | (n : ℤ) • P = 0} = ((Submodule.torsionBy ℤ (Pt k W) (n : ℤ)) : Set (Pt k W)) := by
    ext P; exact (Submodule.mem_torsionBy_iff _ _).symm
  rw [this]
  exact Set.toFinite _

theorem eq_zero_of_nsmul_eq_zero [IsAlgClosed k] [W₁.IsElliptic] [W₂.IsElliptic]
    {α : Pt k W₁ →+ Pt k W₂} (hα : α ∈ rationalHomSet k W₁ W₂) {n : ℕ} (hn : n ≠ 0)
    (hnk : (n : k) ≠ 0) (h : n • α = 0) : α = 0 := by
  refine eq_zero_of_finite_range hα ((finite_torsion W₂ hn hnk).subset ?_)
  rintro _ ⟨P, rfl⟩
  have := DFunLike.congr_fun h P
  rw [AddMonoidHom.nsmul_apply, AddMonoidHom.zero_apply] at this
  change (n : ℤ) • α P = 0
  rw [natCast_zsmul]; exact this

theorem exists_ne_zero_smul_eq_zero [IsAlgClosed k] (W : WeierstrassCurve F) [W.IsElliptic]
    {ℓ : ℕ} (hℓ : ℓ.Prime) (hℓk : (ℓ : k) ≠ 0) :
    ∃ Q : Pt k W, Q ≠ 0 ∧ (ℓ : ℤ) • Q = 0 := by
  have hcard : Nat.card (Submodule.torsionBy ℤ (Pt k W) (ℓ : ℤ)) = ℓ ^ 2 :=
    WeierstrassCurve.card_torsion_of_isAlgClosed (K := k) W hℓk
  haveI : Finite (Submodule.torsionBy ℤ (Pt k W) (ℓ : ℤ)) := by
    refine Nat.finite_of_card_ne_zero ?_
    rw [hcard]; exact pow_ne_zero 2 hℓ.ne_zero
  have hnt : Nontrivial (Submodule.torsionBy ℤ (Pt k W) (ℓ : ℤ)) := by
    rw [← Finite.one_lt_card_iff_nontrivial, hcard]
    exact Nat.one_lt_pow two_ne_zero hℓ.one_lt
  obtain ⟨⟨Q, hQ⟩, hQ0⟩ := exists_ne (0 : Submodule.torsionBy ℤ (Pt k W) (ℓ : ℤ))
  refine ⟨Q, fun h => hQ0 (Subtype.ext h), ?_⟩
  exact (Submodule.mem_torsionBy_iff _ _).mp hQ

theorem smul_id_ne_zero [IsAlgClosed k] (W : WeierstrassCurve F) [W.IsElliptic] {n : ℤ} (hn : n ≠ 0) :
    (n • AddMonoidHom.id (Pt k W)) ≠ 0 := by
  intro hzero
  obtain ⟨ℓ, hℓle, hℓ⟩ := Nat.exists_infinite_primes (max n.natAbs (ringChar k) + 1)
  have hℓn : n.natAbs < ℓ := lt_of_lt_of_le (Nat.lt_succ_of_le (le_max_left _ _)) hℓle
  have hℓc : ringChar k < ℓ := lt_of_lt_of_le (Nat.lt_succ_of_le (le_max_right _ _)) hℓle
  have hℓk : (ℓ : k) ≠ 0 := by
    intro h0
    have hdvd : ringChar k ∣ ℓ := (CharP.cast_eq_zero_iff k (ringChar k) ℓ).mp h0
    rcases (Nat.dvd_prime hℓ).mp hdvd with h1 | h2
    · exact CharP.ringChar_ne_one h1
    · exact absurd h2 hℓc.ne
  obtain ⟨Q, hQ0, hQℓ⟩ := exists_ne_zero_smul_eq_zero (k := k) W hℓ hℓk
  have hQn : n • Q = 0 := by
    have := DFunLike.congr_fun hzero Q
    rwa [AddMonoidHom.zsmul_apply, AddMonoidHom.id_apply, AddMonoidHom.zero_apply] at this
  have hnd : ¬ (ℓ : ℤ) ∣ n := by
    intro hd
    rw [Int.natCast_dvd] at hd
    exact absurd (Nat.le_of_dvd (Int.natAbs_pos.mpr hn) hd) (not_le.mpr hℓn)
  have hcop : IsCoprime (ℓ : ℤ) n :=
    (Irreducible.coprime_iff_not_dvd (Nat.prime_iff_prime_int.mp hℓ).irreducible).mpr hnd
  obtain ⟨a, b, hab⟩ := hcop
  apply hQ0
  calc Q = (a * (ℓ : ℤ) + b * n) • Q := by rw [hab, one_smul]
    _ = 0 := by rw [add_smul, mul_smul, mul_smul, hQℓ, hQn, smul_zero, smul_zero, add_zero]

end Points

section Quaternion

variable {a b : ℚ}

end Quaternion

section Adelic

variable {a b : ℚ}

local notation "𝔸f" => FiniteAdeleRing (𝓞 ℚ) ℚ

variable (Λ : Submodule ℤ ℍ[ℚ, a, b])

def place (p : ℕ) (hp : p.Prime) : HeightOneSpectrum (𝓞 ℚ) :=
  (Rat.HeightOneSpectrum.primesEquiv (R := 𝓞 ℚ)).symm ⟨p, hp⟩

end Adelic

section Frame

open WeierstrassCurve

variable {κ : Type} [Field κ] [IsAlgClosed κ] [DecidableEq κ]
variable {a b : ℚ}

def homGrp (W X₀ : WeierstrassCurve κ) [W.IsElliptic] [X₀.IsElliptic] : AddSubgroup (Pt κ W →+ Pt κ X₀) where
  carrier := rationalHomSet κ W X₀
  zero_mem' := zero_mem_rationalHomSet κ W X₀
  add_mem' ha hb := add_mem_rationalHomSet κ W X₀ ha hb
  neg_mem' ha := neg_mem_rationalHomSet ha

variable {X₀ W : WeierstrassCurve κ} [X₀.IsElliptic] [W.IsElliptic]

structure IsKernelFrame (Λ : Submodule ℤ ℍ[ℚ, a, b])
    (θ : ↥(rationalEndSubring κ X₀) →+* ℍ[ℚ, a, b]) (χ : Pt κ X₀ →+ Pt κ W) (d : (ℍ[ℚ, a, b])ˣ)
    (x : (ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ) : Prop where
  isOrder : IsOrder Λ
  inj : Function.Injective θ
  range_eq : Set.range θ = (Λ : Set ℍ[ℚ, a, b])
  mem : χ ∈ rationalHomSet κ X₀ W
  ne_zero : χ ≠ 0
  ker_eq : θ '' (kernelIdealSet κ X₀ W χ) =
    star '' ((d • Submodule.ofFiniteIdele Λ x : Submodule ℤ ℍ[ℚ, a, b]) : Set ℍ[ℚ, a, b])

def compEnd {χ : Pt κ X₀ →+ Pt κ W} (hχ : χ ∈ rationalHomSet κ X₀ W) (ρ : homGrp W X₀) :
    ↥(rationalEndSubring κ X₀) :=
  ⟨(ρ.1).comp χ, Subring.subset_closure (comp_mem_rationalHomSet κ X₀ W X₀ hχ ρ.2)⟩

@[scoped simp] theorem coe_compEnd {χ : Pt κ X₀ →+ Pt κ W} (hχ : χ ∈ rationalHomSet κ X₀ W) (ρ : homGrp W X₀) :
    ((compEnd hχ ρ : ↥(rationalEndSubring κ X₀)) : AddMonoid.End (Pt κ X₀)) = (ρ.1).comp χ := rfl

variable {Λ : Submodule ℤ ℍ[ℚ, a, b]} {θ : ↥(rationalEndSubring κ X₀) →+* ℍ[ℚ, a, b]} {χ : Pt κ X₀ →+ Pt κ W}
  {d : (ℍ[ℚ, a, b])ˣ} {x : (ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ}

def ann (X₀ : WeierstrassCurve κ) [X₀.IsElliptic] (U : AddSubgroup (Pt κ W)) : AddSubgroup (Pt κ W →+ Pt κ X₀) where
  carrier := {ρ | ρ ∈ rationalHomSet κ W X₀ ∧ U ≤ ρ.ker}
  zero_mem' := ⟨zero_mem_rationalHomSet κ W X₀, fun _ _ => rfl⟩
  add_mem' {u v} hu hv := ⟨add_mem_rationalHomSet κ W X₀ hu.1 hv.1, fun P hP => by
    change (u + v) P = 0
    rw [AddMonoidHom.add_apply, show u P = 0 from hu.2 hP, show v P = 0 from hv.2 hP, add_zero]⟩
  neg_mem' {u} hu := ⟨neg_mem_rationalHomSet hu.1, fun P hP => by
    change (-u) P = 0
    rw [AddMonoidHom.neg_apply, show u P = 0 from hu.2 hP, neg_zero]⟩

end Frame

section VarChange

open Polynomial WeierstrassCurve
open scoped Polynomial.Bivariate

variable {k : Type*} [Field k] [DecidableEq k]

omit [DecidableEq k] in
private theorem exists_eq_some {W : WeierstrassCurve k}
    {P : W.toAffine.Point} {u v u' v' : k}
    {h₀ : W.toAffine.Nonsingular u v} (hP : P = .some u v h₀)
    (hu : u = u') (hv : v = v') :
    ∃ h'', P = .some u' v' h'' := by
  subst hu hv
  exact ⟨h₀, hP⟩

end VarChange

section SubgroupToLattice

open WeierstrassCurve

variable {κ : Type} [Field κ] [IsAlgClosed κ] [DecidableEq κ]
variable {a b : ℚ}
variable {X₀ W W' : WeierstrassCurve κ} [X₀.IsElliptic] [W.IsElliptic] [W'.IsElliptic]

theorem nsmul_id_ne_zero (W : WeierstrassCurve κ) [W.IsElliptic] {ℓ : ℕ} (hℓ : ℓ ≠ 0) (hℓκ : (ℓ : κ) ≠ 0) :
    (ℓ • AddMonoidHom.id (Pt κ W)) ≠ 0 := by
  intro h
  have h0 := eq_zero_of_nsmul_eq_zero (id_mem_rationalHomSet κ W) hℓ hℓκ h
  haveI := infinite_point (k := κ) W
  obtain ⟨P, hP⟩ := exists_ne (0 : Pt κ W)
  exact hP (by simpa using DFunLike.congr_fun h0 P)

theorem mem_ann_iff_of_dualPair' {ℓ : ℕ} (hℓ : ℓ ≠ 0) (hℓκ : (ℓ : κ) ≠ 0)
    {U : AddSubgroup (Pt κ W)} (hU : Nat.card U = ℓ)
    {ψ : Pt κ W →+ Pt κ W'} (hψ : ψ ∈ rationalHomSet κ W W') {ψ' : Pt κ W' →+ Pt κ W}
    (hψ' : ψ' ∈ rationalHomSet κ W' W) (hker : ψ.ker = U)
    (h1 : ψ'.comp ψ = ℓ • AddMonoidHom.id _) (h2 : ψ.comp ψ' = ℓ • AddMonoidHom.id _)
    (ρ : Pt κ W →+ Pt κ X₀) :
    ρ ∈ ann X₀ U ↔ ∃ ρ' ∈ rationalHomSet κ W' X₀, ρ = ρ'.comp ψ := by
  constructor
  · rintro ⟨hρ, hρU⟩

    have hUκ : ((Nat.card U : ℕ) : κ) ≠ 0 := by rw [hU]; exact hℓκ
    obtain ⟨V, hV, π, hπ, hπs, hπker, huniv⟩ :=
      WeierstrassCurve.exists_mem_rationalHomSet_ker_eq_forall_exists_eq_comp W U hUκ
    haveI := hV
    obtain ⟨ρV, hρV, hρeq⟩ := huniv X₀ ρ hρ hρU

    have hψ0 : ψ ≠ 0 := by
      intro h0
      apply nsmul_id_ne_zero W hℓ hℓκ
      rw [← h1, h0, AddMonoidHom.comp_zero]
    have hψs := WeierstrassCurve.surjective_of_mem_rationalHomSet κ hψ hψ0

    have hkill : ∀ Q : Pt κ W', (ℓ : ℤ) • Q = 0 → (π.comp ψ') Q = 0 := by
      intro Q hQ
      obtain ⟨P, rfl⟩ := hψs Q
      have hℓP : ℓ • P ∈ U := by
        rw [← hker, AddMonoidHom.mem_ker, map_nsmul, ← natCast_zsmul, hQ]
      rw [AddMonoidHom.comp_apply, show ψ' (ψ P) = (ψ'.comp ψ) P from rfl, h1, AddMonoidHom.nsmul_apply,
        AddMonoidHom.id_apply]
      rw [← hπker] at hℓP
      exact hℓP
    obtain ⟨β, hβ, hβeq⟩ := WeierstrassCurve.exists_mem_rationalHomSet_eq_smul_of_forall_smul_eq_zero κ W' V hℓκ
      (comp_mem_rationalHomSet κ W' W V hψ' hπ) hkill

    have hβψ : β.comp ψ = π := by
      have hD : β.comp ψ - π ∈ rationalHomSet κ W V :=
        sub_mem_rationalHomSet (comp_mem_rationalHomSet κ W W' V hψ hβ) hπ
      have hℓD : ℓ • (β.comp ψ - π) = 0 := by
        ext P
        rw [AddMonoidHom.nsmul_apply, AddMonoidHom.sub_apply, AddMonoidHom.comp_apply, smul_sub,
          ← natCast_zsmul, ← hβeq (ψ P), AddMonoidHom.comp_apply, show ψ' (ψ P) = (ψ'.comp ψ) P from rfl, h1,
          AddMonoidHom.nsmul_apply, AddMonoidHom.id_apply, map_nsmul, AddMonoidHom.zero_apply, sub_self]
      exact sub_eq_zero.mp (eq_zero_of_nsmul_eq_zero hD hℓ hℓκ hℓD)
    refine ⟨ρV.comp β, comp_mem_rationalHomSet κ W' V X₀ hβ hρV, ?_⟩
    rw [AddMonoidHom.comp_assoc, hβψ]; exact hρeq
  · rintro ⟨ρ', hρ', rfl⟩
    refine ⟨comp_mem_rationalHomSet κ W W' X₀ hψ hρ', fun P hP => ?_⟩
    rw [← hker] at hP
    rw [AddMonoidHom.mem_ker, AddMonoidHom.comp_apply, show ψ P = 0 from hP, map_zero]

variable {Λ : Submodule ℤ ℍ[ℚ, a, b]} {θ : ↥(rationalEndSubring κ X₀) →+* ℍ[ℚ, a, b]}
  {χ : Pt κ X₀ →+ Pt κ W} {d : (ℍ[ℚ, a, b])ˣ} {x : (ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ}
  {χ' : Pt κ X₀ →+ Pt κ W'} {d' : (ℍ[ℚ, a, b])ˣ} {y : (ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ}

end SubgroupToLattice

section Definite

variable {a b : ℚ}

theorem nrd_pos_of_ne_zero' (ha : a < 0) (hb : b < 0) {x : ℍ[ℚ, a, b]} (hx : x ≠ 0) : 0 < nrd x := by
  obtain ⟨x₀, x₁, x₂, x₃⟩ := x
  simp only [nrd_mk]
  have h1 : 0 ≤ x₀ ^ 2 := sq_nonneg _
  have h2 : 0 ≤ -a * x₁ ^ 2 := mul_nonneg (by linarith) (sq_nonneg _)
  have h3 : 0 ≤ -b * x₂ ^ 2 := mul_nonneg (by linarith) (sq_nonneg _)
  have h4 : 0 ≤ a * b * x₃ ^ 2 := mul_nonneg (le_of_lt (mul_pos_of_neg_of_neg ha hb)) (sq_nonneg _)
  by_contra hle
  push Not at hle
  have e1 : x₀ ^ 2 = 0 := by nlinarith
  have e2 : -a * x₁ ^ 2 = 0 := by nlinarith
  have e3 : -b * x₂ ^ 2 = 0 := by nlinarith
  have e4 : a * b * x₃ ^ 2 = 0 := by nlinarith
  have hx₀ : x₀ = 0 := by simpa using e1
  have hx₁ : x₁ = 0 := by
    rcases mul_eq_zero.mp e2 with h | h
    · linarith
    · simpa using h
  have hx₂ : x₂ = 0 := by
    rcases mul_eq_zero.mp e3 with h | h
    · linarith
    · simpa using h
  have hx₃ : x₃ = 0 := by
    rcases mul_eq_zero.mp e4 with h | h
    · exact absurd h (mul_pos_of_neg_of_neg ha hb).ne'
    · simpa using h
  exact hx (by subst hx₀ hx₁ hx₂ hx₃; rfl)

theorem isUnit_of_ne_zero' (ha : a < 0) (hb : b < 0) {x : ℍ[ℚ, a, b]} (hx : x ≠ 0) : IsUnit x := by
  have hn : nrd x ≠ 0 := (nrd_pos_of_ne_zero' ha hb hx).ne'
  refine ⟨⟨x, (nrd x)⁻¹ • star x, ?_, ?_⟩, rfl⟩
  · rw [mul_smul_comm, mul_star_eq_coe_nrd, QuaternionAlgebra.smul_coe, inv_mul_cancel₀ hn,
      QuaternionAlgebra.coe_one]
  · rw [smul_mul_assoc, star_mul_eq_coe_nrd, QuaternionAlgebra.smul_coe, inv_mul_cancel₀ hn,
      QuaternionAlgebra.coe_one]

end Definite

section Backward

open WeierstrassCurve

variable {κ : Type} [Field κ] [IsAlgClosed κ] [DecidableEq κ]
variable {a b : ℚ}
variable {X₀ W W' W₁ W₁' : WeierstrassCurve κ} [X₀.IsElliptic] [W.IsElliptic] [W'.IsElliptic]
  [W₁.IsElliptic] [W₁'.IsElliptic]

theorem exists_units_image_pair_of_iso
    (q' : ℕ) [Fact q'.Prime] [CharP κ q'] (hss : ∀ P : Pt κ X₀, q' • P = 0 → P = 0)
    (ha : a < 0) (hb : b < 0)
    (θ : ↥(rationalEndSubring κ X₀) →+* ℍ[ℚ, a, b]) (hθ : Function.Injective θ)
    {χ : Pt κ X₀ →+ Pt κ W} (hχ : χ ∈ rationalHomSet κ X₀ W) (hχ0 : χ ≠ 0)
    {χ' : Pt κ X₀ →+ Pt κ W'} (hχ' : χ' ∈ rationalHomSet κ X₀ W') (hχ'0 : χ' ≠ 0)
    {N : ℕ} (hN0 : N ≠ 0) (hNκ : (N : κ) ≠ 0)
    {ψ : Pt κ W →+ Pt κ W₁} (hψ : ψ ∈ rationalHomSet κ W W₁)
    {ψd : Pt κ W₁ →+ Pt κ W} (hψd : ψd ∈ rationalHomSet κ W₁ W)
    (hψ1 : ψd.comp ψ = N • AddMonoidHom.id _) (hψ2 : ψ.comp ψd = N • AddMonoidHom.id _)
    (hψN : Nat.card ψ.ker = N)
    {ψ' : Pt κ W' →+ Pt κ W₁'} (hψ' : ψ' ∈ rationalHomSet κ W' W₁')
    {ψd' : Pt κ W₁' →+ Pt κ W'} (hψd' : ψd' ∈ rationalHomSet κ W₁' W')
    (hψ'1 : ψd'.comp ψ' = N • AddMonoidHom.id _) (hψ'2 : ψ'.comp ψd' = N • AddMonoidHom.id _)
    (hψ'N : Nat.card ψ'.ker = N)
    {φ : Pt κ W →+ Pt κ W'} (hφ : φ ∈ rationalHomSet κ W W')
    {φ' : Pt κ W' →+ Pt κ W} (hφ' : φ' ∈ rationalHomSet κ W' W)
    (hi1 : φ'.comp φ = AddMonoidHom.id _) (hi2 : φ.comp φ' = AddMonoidHom.id _)
    (hlev : ∀ T ∈ ψ.ker, φ T ∈ ψ'.ker) :
    ∃ c : (ℍ[ℚ, a, b])ˣ,
      θ '' kernelIdealSet κ X₀ W' χ' = (· * (c : ℍ[ℚ, a, b])) '' (θ '' kernelIdealSet κ X₀ W χ) ∧
      θ '' kernelIdealSet κ X₀ W₁' (ψ'.comp χ') = (· * (c : ℍ[ℚ, a, b])) '' (θ '' kernelIdealSet κ X₀ W₁ (ψ.comp χ)) := by
  classical

  haveI : Finite ψ'.ker := Nat.finite_of_card_ne_zero (by rw [hψ'N]; exact hN0)
  haveI : Finite ψ.ker := Nat.finite_of_card_ne_zero (by rw [hψN]; exact hN0)
  have hφinj : Function.Injective φ := by
    intro P Q h
    have := congrArg φ' h
    have hP : φ' (φ P) = P := congrArg (fun f => f P) hi1
    have hQ : φ' (φ Q) = Q := congrArg (fun f => f Q) hi1
    rw [hP, hQ] at this
    exact this
  let f : ψ.ker → ψ'.ker := fun T => ⟨φ T.1, hlev T.1 T.2⟩
  have hf : Function.Injective f := by
    intro T T' h
    apply Subtype.ext
    exact hφinj (congrArg Subtype.val h)
  have hfb : Function.Bijective f :=
    hf.bijective_of_nat_card_le (by rw [hψN, hψ'N])
  have hlev' : ∀ T' ∈ ψ'.ker, φ' T' ∈ ψ.ker := by
    intro T' hT'
    obtain ⟨T, hT⟩ := hfb.2 ⟨T', hT'⟩
    have : φ T.1 = T' := congrArg Subtype.val hT
    rw [← this, show φ' (φ T.1) = T.1 from congrArg (fun f => f T.1) hi1]
    exact T.2

  set χ₂ : Pt κ X₀ →+ Pt κ W' := φ.comp χ with hχ₂def
  have hχ₂ : χ₂ ∈ rationalHomSet κ X₀ W' := WeierstrassCurve.comp_mem_rationalHomSet κ X₀ W W' hχ hφ
  have hχsurj := WeierstrassCurve.surjective_of_mem_rationalHomSet κ hχ hχ0
  have hχ₂0 : χ₂ ≠ 0 := by
    intro h0
    apply hχ0
    ext P
    have hP : φ (χ P) = 0 := congrArg (fun f => f P) h0
    have := congrArg φ' hP
    rw [show φ' (φ (χ P)) = χ P from congrArg (fun f => f (χ P)) hi1, map_zero] at this
    rw [AddMonoidHom.zero_apply]; exact this
  obtain ⟨σ₂, hσ₂, n, hn, hdual⟩ := WeierstrassCurve.exists_isDualPair_of_mem_rationalHomSet κ X₀ W' hχ₂ hχ₂0
  have hs : σ₂.comp χ' ∈ rationalHomSet κ X₀ X₀ := WeierstrassCurve.comp_mem_rationalHomSet κ X₀ W' X₀ hχ' hσ₂
  set s : ↥(rationalEndSubring κ X₀) := ⟨σ₂.comp χ', Subring.subset_closure hs⟩ with hsdef

  have hF1 : ∀ ρ' ∈ rationalHomSet κ W₁' X₀, ∃ ρ ∈ rationalHomSet κ W₁ X₀, (ρ'.comp ψ').comp φ = ρ.comp ψ := by
    intro ρ' hρ'
    have hmem : (ρ'.comp ψ').comp φ ∈ ann X₀ ψ.ker := by
      refine ⟨WeierstrassCurve.comp_mem_rationalHomSet κ W W' X₀ hφ
        (WeierstrassCurve.comp_mem_rationalHomSet κ W' W₁' X₀ hψ' hρ'), fun T hT => ?_⟩
      rw [AddMonoidHom.mem_ker, AddMonoidHom.comp_apply, AddMonoidHom.comp_apply,
        show ψ' (φ T) = 0 from hlev T hT, map_zero]
    obtain ⟨ρ, hρ, hρeq⟩ := (mem_ann_iff_of_dualPair' hN0 hNκ hψN hψ hψd rfl hψ1 hψ2 _).mp hmem
    exact ⟨ρ, hρ, hρeq⟩
  have hF2 : ∀ ρ ∈ rationalHomSet κ W₁ X₀, ∃ ρ' ∈ rationalHomSet κ W₁' X₀, (ρ.comp ψ).comp φ' = ρ'.comp ψ' := by
    intro ρ hρ
    have hmem : (ρ.comp ψ).comp φ' ∈ ann X₀ ψ'.ker := by
      refine ⟨WeierstrassCurve.comp_mem_rationalHomSet κ W' W X₀ hφ'
        (WeierstrassCurve.comp_mem_rationalHomSet κ W W₁ X₀ hψ hρ), fun T hT => ?_⟩
      rw [AddMonoidHom.mem_ker, AddMonoidHom.comp_apply, AddMonoidHom.comp_apply,
        show ψ (φ' T) = 0 from hlev' T hT, map_zero]
    obtain ⟨ρ', hρ', hρeq⟩ := (mem_ann_iff_of_dualPair' hN0 hNκ hψ'N hψ' hψd' rfl hψ'1 hψ'2 _).mp hmem
    exact ⟨ρ', hρ', hρeq⟩

  have hA : ∀ a' ∈ kernelIdealSet κ X₀ W' χ', ∃ b' ∈ kernelIdealSet κ X₀ W χ,
      a' * (n : ↥(rationalEndSubring κ X₀)) = b' * s := by
    rintro a' ⟨ρ, hρ, hρa⟩
    have hρe : ρ.comp φ ∈ rationalHomSet κ W X₀ := WeierstrassCurve.comp_mem_rationalHomSet κ W W' X₀ hφ hρ
    have hb : (ρ.comp φ).comp χ ∈ rationalHomSet κ X₀ X₀ := WeierstrassCurve.comp_mem_rationalHomSet κ X₀ W X₀ hχ hρe
    refine ⟨⟨_, Subring.subset_closure hb⟩, ⟨_, hρe, rfl⟩, ?_⟩
    apply Subtype.ext
    apply AddMonoidHom.ext
    intro P
    show (a' : AddMonoid.End (Pt κ X₀)) (((n : ↥(rationalEndSubring κ X₀)) : AddMonoid.End (Pt κ X₀)) P) =
      ρ (φ (χ (σ₂ (χ' P))))
    rw [SubringClass.coe_intCast, AddMonoid.End.intCast_apply, hρa]
    show ρ (χ' (n • P)) = ρ (φ (χ (σ₂ (χ' P))))
    rw [map_zsmul, ← hdual.comp_right (χ' P)]
    rfl
  have hB : ∀ b' ∈ kernelIdealSet κ X₀ W χ, ∃ a' ∈ kernelIdealSet κ X₀ W' χ',
      b' * s = a' * (n : ↥(rationalEndSubring κ X₀)) := by
    rintro b' ⟨ρ', hρ', hρb⟩
    have hρ : ρ'.comp φ' ∈ rationalHomSet κ W' X₀ := WeierstrassCurve.comp_mem_rationalHomSet κ W' W X₀ hφ' hρ'
    have ha' : (ρ'.comp φ').comp χ' ∈ rationalHomSet κ X₀ X₀ := WeierstrassCurve.comp_mem_rationalHomSet κ X₀ W' X₀ hχ' hρ
    refine ⟨⟨_, Subring.subset_closure ha'⟩, ⟨_, hρ, rfl⟩, ?_⟩
    apply Subtype.ext
    apply AddMonoidHom.ext
    intro P
    show (b' : AddMonoid.End (Pt κ X₀)) (σ₂ (χ' P)) =
      ρ' (φ' (χ' (((n : ↥(rationalEndSubring κ X₀)) : AddMonoid.End (Pt κ X₀)) P)))
    rw [SubringClass.coe_intCast, AddMonoid.End.intCast_apply, hρb]
    show ρ' (χ (σ₂ (χ' P))) = ρ' (φ' (χ' (n • P)))
    rw [map_zsmul, ← hdual.comp_right (χ' P)]
    show ρ' (χ (σ₂ (χ' P))) = ρ' (φ' (φ (χ (σ₂ (χ' P)))))
    rw [show φ' (φ (χ (σ₂ (χ' P)))) = χ (σ₂ (χ' P)) from DFunLike.congr_fun hi1 (χ (σ₂ (χ' P)))]
  have hA₂ : ∀ a' ∈ kernelIdealSet κ X₀ W₁' (ψ'.comp χ'), ∃ b' ∈ kernelIdealSet κ X₀ W₁ (ψ.comp χ),
      a' * (n : ↥(rationalEndSubring κ X₀)) = b' * s := by
    rintro a' ⟨ρ, hρ, hρa⟩
    obtain ⟨ρ₁, hρ₁, hρ₁eq⟩ := hF1 ρ hρ
    have hb : (ρ₁.comp ψ).comp χ ∈ rationalHomSet κ X₀ X₀ :=
      WeierstrassCurve.comp_mem_rationalHomSet κ X₀ W X₀ hχ (WeierstrassCurve.comp_mem_rationalHomSet κ W W₁ X₀ hψ hρ₁)
    refine ⟨⟨_, Subring.subset_closure hb⟩, ⟨_, hρ₁, rfl⟩, ?_⟩
    apply Subtype.ext
    apply AddMonoidHom.ext
    intro P
    show (a' : AddMonoid.End (Pt κ X₀)) (((n : ↥(rationalEndSubring κ X₀)) : AddMonoid.End (Pt κ X₀)) P) =
      ρ₁ (ψ (χ (σ₂ (χ' P))))
    rw [SubringClass.coe_intCast, AddMonoid.End.intCast_apply, hρa]
    show ρ (ψ' (χ' (n • P))) = ρ₁ (ψ (χ (σ₂ (χ' P))))
    rw [map_zsmul, ← hdual.comp_right (χ' P)]
    exact congrArg (fun f => f (χ (σ₂ (χ' P)))) hρ₁eq
  have hB₂ : ∀ b' ∈ kernelIdealSet κ X₀ W₁ (ψ.comp χ), ∃ a' ∈ kernelIdealSet κ X₀ W₁' (ψ'.comp χ'),
      b' * s = a' * (n : ↥(rationalEndSubring κ X₀)) := by
    rintro b' ⟨ρ, hρ, hρb⟩
    obtain ⟨ρ₁', hρ₁', hρ₁eq⟩ := hF2 ρ hρ
    have ha' : (ρ₁'.comp ψ').comp χ' ∈ rationalHomSet κ X₀ X₀ :=
      WeierstrassCurve.comp_mem_rationalHomSet κ X₀ W' X₀ hχ'
        (WeierstrassCurve.comp_mem_rationalHomSet κ W' W₁' X₀ hψ' hρ₁')
    refine ⟨⟨_, Subring.subset_closure ha'⟩, ⟨_, hρ₁', rfl⟩, ?_⟩
    apply Subtype.ext
    apply AddMonoidHom.ext
    intro P
    show (b' : AddMonoid.End (Pt κ X₀)) (σ₂ (χ' P)) =
      ρ₁' (ψ' (χ' (((n : ↥(rationalEndSubring κ X₀)) : AddMonoid.End (Pt κ X₀)) P)))
    rw [SubringClass.coe_intCast, AddMonoid.End.intCast_apply, hρb]
    show ρ (ψ (χ (σ₂ (χ' P)))) = ρ₁' (ψ' (χ' (n • P)))
    rw [map_zsmul, ← hdual.comp_right (χ' P)]
    show ρ (ψ (χ (σ₂ (χ' P)))) = ρ₁' (ψ' (φ (χ (σ₂ (χ' P)))))
    have := congrArg (fun f => f (φ (χ (σ₂ (χ' P))))) hρ₁eq
    simp only [AddMonoidHom.coe_comp, Function.comp_apply] at this
    rw [show φ' (φ (χ (σ₂ (χ' P)))) = χ (σ₂ (χ' P)) from DFunLike.congr_fun hi1 (χ (σ₂ (χ' P)))] at this
    exact this

  have hn0 : (n : ℍ[ℚ, a, b]) ≠ 0 := by
    intro h
    have h2 := congrArg QuaternionAlgebra.re h
    rw [QuaternionAlgebra.re_intCast] at h2
    have h3 : (n : ℚ) = 0 := h2
    exact hn.ne' (by exact_mod_cast h3)
  obtain ⟨un, hun⟩ := isUnit_of_ne_zero' ha hb hn0
  have hs0 : s ≠ 0 := by
    intro h0
    have hσ0 : σ₂ = 0 := by
      ext Q
      obtain ⟨P, rfl⟩ := WeierstrassCurve.surjective_of_mem_rationalHomSet κ hχ' hχ'0 Q
      have := congrArg (fun t : ↥(rationalEndSubring κ X₀) => (t : AddMonoid.End (Pt κ X₀)) P) h0
      simp [hsdef] at this
      exact this
    apply smul_id_ne_zero (k := κ) X₀ hn.ne'
    ext P
    rw [AddMonoidHom.zsmul_apply, AddMonoidHom.id_apply, AddMonoidHom.zero_apply, ← hdual.comp_left P, hσ0,
      AddMonoidHom.zero_apply]
  have hθs0 : θ s ≠ 0 := fun h => hs0 (hθ (by rw [h, map_zero]))
  obtain ⟨us, hus⟩ := isUnit_of_ne_zero' ha hb hθs0
  refine ⟨us * un⁻¹, ?_, ?_⟩
  · ext z
    simp only [Set.mem_image, exists_exists_and_eq_and, Units.val_mul]
    constructor
    · rintro ⟨a', ha', rfl⟩
      obtain ⟨b', hb', hab⟩ := hA a' ha'
      refine ⟨b', hb', ?_⟩
      have h1 : θ a' * (n : ℍ[ℚ, a, b]) = θ b' * θ s := by
        rw [← map_intCast θ, ← map_mul, ← map_mul, hab]
      rw [hus, ← mul_assoc, ← h1, ← hun, Units.mul_inv_cancel_right]
    · rintro ⟨b', hb', rfl⟩
      obtain ⟨a', ha', hba⟩ := hB b' hb'
      refine ⟨a', ha', ?_⟩
      have h1 : θ b' * θ s = θ a' * (n : ℍ[ℚ, a, b]) := by
        rw [← map_intCast θ, ← map_mul, ← map_mul, hba]
      rw [hus, ← mul_assoc, h1, ← hun, Units.mul_inv_cancel_right]
  · ext z
    simp only [Set.mem_image, exists_exists_and_eq_and, Units.val_mul]
    constructor
    · rintro ⟨a', ha', rfl⟩
      obtain ⟨b', hb', hab⟩ := hA₂ a' ha'
      refine ⟨b', hb', ?_⟩
      have h1 : θ a' * (n : ℍ[ℚ, a, b]) = θ b' * θ s := by
        rw [← map_intCast θ, ← map_mul, ← map_mul, hab]
      rw [hus, ← mul_assoc, ← h1, ← hun, Units.mul_inv_cancel_right]
    · rintro ⟨b', hb', rfl⟩
      obtain ⟨a', ha', hba⟩ := hB₂ b' hb'
      refine ⟨a', ha', ?_⟩
      have h1 : θ b' * θ s = θ a' * (n : ℍ[ℚ, a, b]) := by
        rw [← map_intCast θ, ← map_mul, ← map_mul, hba]
      rw [hus, ← mul_assoc, h1, ← hun, Units.mul_inv_cancel_right]

end Backward

end CerednikDrinfeld.BrandtLevel
p2m_reactivate "P2MW.S_CerednikDrinfeld_exists_units_image_kernelIdealSet_pair_eq_image_mul_of_comp_eq_id_forall_mem_ker.CerednikDrinfeld P2MW.S_CerednikDrinfeld_exists_units_image_kernelIdealSet_pair_eq_image_mul_of_comp_eq_id_forall_mem_ker.CerednikDrinfeld.BrandtLevel"
p2m_reactivate "P2MW.S_CerednikDrinfeld_exists_units_image_kernelIdealSet_pair_eq_image_mul_of_comp_eq_id_forall_mem_ker.CerednikDrinfeld"

open WeierstrassCurve CerednikDrinfeld.BrandtLevel in
theorem solution
    {κ : Type} [Field κ] [IsAlgClosed κ] [DecidableEq κ]
    (q' : ℕ) [Fact q'.Prime] [CharP κ q']
    (X₀ : WeierstrassCurve κ) [X₀.IsElliptic] (hss : ∀ P : X₀.toAffine.Point, q' • P = 0 → P = 0)
    (a b : ℚ) (ha : a < 0) (hb : b < 0)
    (θ : ↥(WeierstrassCurve.rationalEndSubring κ X₀) →+* ℍ[ℚ, a, b]) (hθ : Function.Injective θ)
    (W W' W₁ W₁' : WeierstrassCurve κ) [W.IsElliptic] [W'.IsElliptic] [W₁.IsElliptic] [W₁'.IsElliptic]
    (χ : X₀.toAffine.Point →+ W.toAffine.Point) (hχ : χ ∈ WeierstrassCurve.rationalHomSet κ X₀ W) (hχ0 : χ ≠ 0)
    (χ' : X₀.toAffine.Point →+ W'.toAffine.Point) (hχ' : χ' ∈ WeierstrassCurve.rationalHomSet κ X₀ W') (hχ'0 : χ' ≠ 0)
    (N : ℕ) (hN0 : N ≠ 0) (hNκ : (N : κ) ≠ 0)
    (ψ : W.toAffine.Point →+ W₁.toAffine.Point) (hψ : ψ ∈ WeierstrassCurve.rationalHomSet κ W W₁)
    (ψd : W₁.toAffine.Point →+ W.toAffine.Point) (hψd : ψd ∈ WeierstrassCurve.rationalHomSet κ W₁ W)
    (hψ1 : ψd.comp ψ = N • AddMonoidHom.id _) (hψ2 : ψ.comp ψd = N • AddMonoidHom.id _)
    (hψN : Nat.card ψ.ker = N)
    (ψ' : W'.toAffine.Point →+ W₁'.toAffine.Point) (hψ' : ψ' ∈ WeierstrassCurve.rationalHomSet κ W' W₁')
    (ψd' : W₁'.toAffine.Point →+ W'.toAffine.Point) (hψd' : ψd' ∈ WeierstrassCurve.rationalHomSet κ W₁' W')
    (hψ'1 : ψd'.comp ψ' = N • AddMonoidHom.id _) (hψ'2 : ψ'.comp ψd' = N • AddMonoidHom.id _)
    (hψ'N : Nat.card ψ'.ker = N)
    (φ : W.toAffine.Point →+ W'.toAffine.Point) (hφ : φ ∈ WeierstrassCurve.rationalHomSet κ W W')
    (φ' : W'.toAffine.Point →+ W.toAffine.Point) (hφ' : φ' ∈ WeierstrassCurve.rationalHomSet κ W' W)
    (hi1 : φ'.comp φ = AddMonoidHom.id _) (hi2 : φ.comp φ' = AddMonoidHom.id _)
    (hlev : ∀ T ∈ ψ.ker, φ T ∈ ψ'.ker) :
    ∃ c : (ℍ[ℚ, a, b])ˣ,
      θ '' WeierstrassCurve.kernelIdealSet κ X₀ W' χ' =
          (· * (c : ℍ[ℚ, a, b])) '' (θ '' WeierstrassCurve.kernelIdealSet κ X₀ W χ) ∧
        θ '' WeierstrassCurve.kernelIdealSet κ X₀ W₁' (ψ'.comp χ') =
          (· * (c : ℍ[ℚ, a, b])) '' (θ '' WeierstrassCurve.kernelIdealSet κ X₀ W₁ (ψ.comp χ)) :=
  exists_units_image_pair_of_iso q' hss ha hb θ hθ hχ hχ0 hχ' hχ'0 hN0 hNκ hψ hψd hψ1 hψ2 hψN hψ' hψd' hψ'1 hψ'2 hψ'N
    hφ hφ' hi1 hi2 hlev

end
p2m_reactivate "P2MW.S_CerednikDrinfeld_exists_units_image_kernelIdealSet_pair_eq_image_mul_of_comp_eq_id_forall_mem_ker.CerednikDrinfeld P2MW.S_CerednikDrinfeld_exists_units_image_kernelIdealSet_pair_eq_image_mul_of_comp_eq_id_forall_mem_ker.CerednikDrinfeld.BrandtLevel"
