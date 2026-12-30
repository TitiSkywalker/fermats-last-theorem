module
public import Definitions.Def_ModularCurve_X0
public import Definitions.Def_ModularCurve_LaurentCoeff
public import Definitions.Def_ModularCurve_PhiGen
public import Definitions.Def_AlgebraicCurve_Correspondence
public import Definitions.Def_ModularCurve_DegeneracyTower
public import Theorems.Thm_ModularCurve_coeffMap_qExpand
public import Theorems.Thm_ModularCurve_PhiGen_splits_prime_at_slot
public import Theorems.Thm_ModularCurve_relfinrank_qExpand_full
public import Theorems.Thm_ModularCurve_relfinrank_full_eq_dedekindPsi
public import Theorems.Thm_ModularCurve_relfinrank_laurentBaseChange
public import Theorems.Thm_ModularCurve_finrank_adjoin_jqNModC_eq_of_prime
public import Theorems.Thm_ModularCurve_modularFunctionFieldBar_eq_restrictScalars
public import Theorems.Thm_ModularCurve_transcendental_jqN
public import Theorems.Thm_ModularCurve_laurentBaseChange_adjoin
public import Theorems.Thm_ModularCurve_laurentBaseChange_mono
public import Theorems.Thm_ModularCurve_qExpand_mem_laurentBaseChange
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_finrankAlong_towerSubstBar_comp_heckeAlphaBar
attribute [-instance] ModularCurve.instIsDomainTensorProduct AlgebraicClosure.Rat.isGalois AlgebraicCurve.Place.instIsPrimeCenter AlgebraicCurve.Place.instIsFractionRingIntegralClosureAt AlgebraicCurve.Place.instIsTorsionFreeSubtypeMemValuationSubringToValuationSubringIntegralClosureAt AlgebraicCurve.Place.instIsDedekindDomainIntegralClosureAt AlgebraicCurve.Place.instFiniteSubtypeMemValuationSubringToValuationSubringIntegralClosureAt AlgebraicCurve.IsCurveOver.instNontrivialKaehler AlgebraicCurve.IsCurveOver.instFreeKaehler AlgebraicCurve.IsCurveOver.toHasPrincipalDivisors AlgebraicCurve.IsCurveOver.instFiniteResidue AlgebraicCurve.Place.instIsRankOneDiscreteWithZeroMultiplicativeIntAdicValuation AlgebraicCurve.Place.instIsTrivialOnWithZeroMultiplicativeIntAdicValuation instDecEqAlgebraicClosureRat WeierstrassCurve.Affine.Point.instDistribMulActionAlgEquiv WeierstrassCurve.Affine.Point.instModuleZModTorsionBy WeierstrassCurve.Affine.Point.instSMulTorsionBy WeierstrassCurve.Affine.Point.instDistribMulActionTorsionBy WeierstrassCurve.Affine.Point.instSMulAlgEquiv WeierstrassCurve.Affine.Point.instSMulCommClassAlgEquivZModTorsionBy
attribute [-simp] ModularForm.val_heckeDiagMatrix ModularForm.heckeU_zero ModularForm.heckeU_zero_left ModularForm.heckeT_zero ModularForm.val_heckeMatrix ModularForm.heckeMatrix_zero ModularForm.heckeT_zero_left ModularForm.heckeDiagMatrix_zero ModularForm.val_upperTriangularGL ModularCurve.coe_baseChangeEquiv_apply ModularCurve.baseChangeHom_tmul ModularCurve.qInftyPlaceBar_toValuationSubring ModularCurve.qSeriesBar_zero ModularCurve.qSeriesBar_add ModularCurve.cuspInftyFull_toValuationSubring ModularCurve.qInftyPlaceRat_toValuationSubring ModularCurve.qSeriesBar_mul ModularCurve.qSeriesBar_div ModularCurve.qSeriesBar_eq_zero_iff ModularCurve.coe_uniformizerBar ModularCurve.qSeriesBar_pow ModularCurve.cuspInfty_toValuationSubring ModularCurve.qSeriesBar_one ModularCurve.qSeriesBar_inv ModularCurve.qSeriesBar_sub ModularCurve.qSeriesBar_neg ModularCurve.jqNModC_one ModularCurve.coe_cuspidalDivisor₀ AlgebraicCurve.Place.placeOfPrime_toValuationSubring AlgebraicCurve.Place.mem_fiberOver AlgebraicCurve.Place.fiberEquiv_symm_apply AlgebraicCurve.Place.fiberEquiv_apply AlgebraicCurve.Place.centerHeightOneSpectrum_asIdeal AlgebraicCurve.IsFrobeniusEndo.frobNormRingHom_apply ModularCurve.frobeniusPushforwardGeomLevelPic0_mk ModularCurve.coe_frobeniusGeomLevelEquiv_apply ModularCurve.coe_frobeniusPushforwardGeomLevelDegZero ModularCurve.heckeFibreGeomLevelPic0OfIsCurveOver_mk ModularCurve.frobeniusGeomLevel_apply_coe ModularCurve.frobeniusPullbackGeomLevelPic0OfIsCurveOver_mk
attribute [-simp] ModularCurve.coe_heckeFibreGeomLevelDegZero ModularCurve.coe_frobeniusPullbackGeomLevelDegZero ModularCurve.frobeniusPullbackGeomLevelPic0_mk ModularCurve.frobeniusPullbackGeomLevel_single ModularCurve.heckeFibreGeomLevelPic0_mk ModularCurve.frobeniusPushforwardGeomLevelPic0OfIsCurveOver_mk ModularCurve.frobeniusPushforwardGeomLevel_single ModularCurve.qExpandAlgC_apply AlgebraicCurve.Place.congrEquiv_symm_apply AlgebraicCurve.RationalFunctionField.heightOneSpectrumOfIrreducible_asIdeal AlgebraicCurve.Place.congrRingEquiv_toValuationSubring AlgebraicCurve.Place.congrEquiv_apply AlgebraicCurve.Place.coe_comapSymmRingEquiv_apply AlgebraicCurve.RationalFunctionField.deg_placeOfPoint AlgebraicCurve.coe_frobeniusPushforwardDegZero AlgebraicCurve.IsFrobeniusEndo.coe_frobeniusPullbackDegZero ModularCurve.reduceModBivar_C_X ModularCurve.laurentMap_coeff ModularCurve.reduceModBivar_X ModularCurve.laurentMap_single ModularCurve.evalAtJInt_X ModularCurve.evalAtJMod_X ModularCurve.jqNMod_one ModularCurve.aeval_heckeGen ModularCurve.coe_mTorsionGaloisRep_apply ModularCurve.eisensteinSystem_of_dvd ModularCurve.eisensteinSystem_of_not_dvd FreyPackage.mk.sizeOf_spec FreyPackage.mk.injEq WeierstrassCurve.Affine.Point.galoisRepModuleEnd_apply ModularCurve.eisensteinNumerator_nineteen ModularCurve.eisensteinNumerator_seventeen ModularCurve.eisensteinNumerator_eleven ModularCurve.eisensteinNumerator_five ModularCurve.eisensteinNumerator_seven ModularCurve.eisensteinNumerator_twentythree ModularCurve.eisensteinNumerator_thirteen ModularCurve.constantCoeff_dedekindEtaUnitQ

set_option autoImplicit false
set_option Elab.async false
set_option Elab.async true

noncomputable section

p2m_open "ModularCurve~coeffEmb_qExpand P2MW.S_ModularCurve_finrankAlong_towerSubstBar_comp_heckeAlphaBar.ModularCurve ModularCurve.PhiGen"

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_qExpand qExpandₐ qExpandₐ_apply jq coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ_X ModularPolynomialData modularFunctionFieldFull jqd_mem_full full_degeneracy_map_le coeffEmb coeffEmb_coeff laurentBaseChange coeffEmb_mem_laurentBaseChange qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand towerInclBar towerInclBar_self towerSubstBar dvd_of_eq_roof heckeAlphaBar heckeBetaBar coeffMap_qExpand PhiGen.splits_prime_at_slot relfinrank_qExpand_full relfinrank_full_eq_dedekindPsi relfinrank_laurentBaseChange transcendental_jqN laurentBaseChange_adjoin laurentBaseChange_mono qExpand_mem_laurentBaseChange"
namespace W1
p2m_open "ModularCurve~coeffEmb_qExpand"

variable {K : Type*} [Field K] [Algebra ℚ K]

theorem coeffEmb_qExpand (n : ℕ) [NeZero n] (x : LaurentSeries ℚ) :
    coeffEmb K (qExpand ℚ n x) = qExpand K n (coeffEmb K x) :=
  coeffMap_qExpand (algebraMap ℚ K) n x

end ModularCurve.W1

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_qExpand qExpandₐ qExpandₐ_apply jq coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ_X ModularPolynomialData modularFunctionFieldFull jqd_mem_full full_degeneracy_map_le coeffEmb coeffEmb_coeff laurentBaseChange coeffEmb_mem_laurentBaseChange qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand towerInclBar towerInclBar_self towerSubstBar dvd_of_eq_roof heckeAlphaBar heckeBetaBar coeffMap_qExpand PhiGen.splits_prime_at_slot relfinrank_qExpand_full relfinrank_full_eq_dedekindPsi relfinrank_laurentBaseChange transcendental_jqN laurentBaseChange_adjoin laurentBaseChange_mono qExpand_mem_laurentBaseChange"
namespace W1
p2m_open "ModularCurve~coeffEmb_qExpand"

variable {K : Type*} [Field K] [Algebra ℚ K]

def qTwistEquiv (u : Kˣ) : LaurentSeries K ≃+* LaurentSeries K where
  toFun := qTwist u
  invFun := qTwist u⁻¹
  left_inv := fun f => by
    show qTwist u⁻¹ (qTwist u f) = f
    rw [qTwist_qTwist, inv_mul_cancel, qTwist_one_apply]
  right_inv := fun f => by
    show qTwist u (qTwist u⁻¹ f) = f
    rw [qTwist_qTwist, mul_inv_cancel, qTwist_one_apply]
  map_mul' := map_mul _
  map_add' := map_add _

omit [Algebra ℚ K] in
@[scoped simp] theorem qTwistEquiv_apply (u : Kˣ) (f : LaurentSeries K) : qTwistEquiv u f = qTwist u f := rfl

end ModularCurve.W1
p2m_reactivate "P2MW.S_ModularCurve_finrankAlong_towerSubstBar_comp_heckeAlphaBar.ModularCurve P2MW.S_ModularCurve_finrankAlong_towerSubstBar_comp_heckeAlphaBar.ModularCurve.W1"
p2m_reactivate "P2MW.S_ModularCurve_finrankAlong_towerSubstBar_comp_heckeAlphaBar.ModularCurve"

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_qExpand qExpandₐ qExpandₐ_apply jq coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ_X ModularPolynomialData modularFunctionFieldFull jqd_mem_full full_degeneracy_map_le coeffEmb coeffEmb_coeff laurentBaseChange coeffEmb_mem_laurentBaseChange qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand towerInclBar towerInclBar_self towerSubstBar dvd_of_eq_roof heckeAlphaBar heckeBetaBar coeffMap_qExpand PhiGen.splits_prime_at_slot relfinrank_qExpand_full relfinrank_full_eq_dedekindPsi relfinrank_laurentBaseChange transcendental_jqN laurentBaseChange_adjoin laurentBaseChange_mono qExpand_mem_laurentBaseChange"
namespace W1
p2m_open "ModularCurve~coeffEmb_qExpand"

variable {K : Type*} [Field K] [Algebra ℚ K]

end ModularCurve.W1
p2m_reactivate "P2MW.S_ModularCurve_finrankAlong_towerSubstBar_comp_heckeAlphaBar.ModularCurve P2MW.S_ModularCurve_finrankAlong_towerSubstBar_comp_heckeAlphaBar.ModularCurve.W1"
p2m_reactivate "P2MW.S_ModularCurve_finrankAlong_towerSubstBar_comp_heckeAlphaBar.ModularCurve P2MW.S_ModularCurve_finrankAlong_towerSubstBar_comp_heckeAlphaBar.ModularCurve.W1"

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_qExpand qExpandₐ qExpandₐ_apply jq coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ_X ModularPolynomialData modularFunctionFieldFull jqd_mem_full full_degeneracy_map_le coeffEmb coeffEmb_coeff laurentBaseChange coeffEmb_mem_laurentBaseChange qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand towerInclBar towerInclBar_self towerSubstBar dvd_of_eq_roof heckeAlphaBar heckeBetaBar coeffMap_qExpand PhiGen.splits_prime_at_slot relfinrank_qExpand_full relfinrank_full_eq_dedekindPsi relfinrank_laurentBaseChange transcendental_jqN laurentBaseChange_adjoin laurentBaseChange_mono qExpand_mem_laurentBaseChange"
namespace W1
p2m_open "ModularCurve~coeffEmb_qExpand"

variable {K : Type*} [Field K] [Algebra ℚ K]

private theorem prod_form_ne_zero (N : ℕ) (ζ : Kˣ) (p : ℕ) [NeZero p] (e : ℕ) [NeZero e]
    (u : Kˣ) :
    (Polynomial.X - Polynomial.C (qExpand K (p * (p * e)) (qTwist (u ^ (p * p)) (coeffEmb K jq)))) *
        ∏ b ∈ Finset.range p,
          (Polynomial.X - Polynomial.C (qExpand K e (qTwist (u * ζ ^ (b * (N / p))) (coeffEmb K jq)))) ≠ 0 :=
  mul_ne_zero (Polynomial.X_sub_C_ne_zero _)
    (Polynomial.monic_prod_of_monic _ _ fun _ _ => Polynomial.monic_X_sub_C _).ne_zero

end ModularCurve.W1
p2m_reactivate "P2MW.S_ModularCurve_finrankAlong_towerSubstBar_comp_heckeAlphaBar.ModularCurve P2MW.S_ModularCurve_finrankAlong_towerSubstBar_comp_heckeAlphaBar.ModularCurve.W1"
p2m_reactivate "P2MW.S_ModularCurve_finrankAlong_towerSubstBar_comp_heckeAlphaBar.ModularCurve P2MW.S_ModularCurve_finrankAlong_towerSubstBar_comp_heckeAlphaBar.ModularCurve.W1"

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_qExpand qExpandₐ qExpandₐ_apply jq coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ_X ModularPolynomialData modularFunctionFieldFull jqd_mem_full full_degeneracy_map_le coeffEmb coeffEmb_coeff laurentBaseChange coeffEmb_mem_laurentBaseChange qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand towerInclBar towerInclBar_self towerSubstBar dvd_of_eq_roof heckeAlphaBar heckeBetaBar coeffMap_qExpand PhiGen.splits_prime_at_slot relfinrank_qExpand_full relfinrank_full_eq_dedekindPsi relfinrank_laurentBaseChange transcendental_jqN laurentBaseChange_adjoin laurentBaseChange_mono qExpand_mem_laurentBaseChange"
namespace W1
p2m_open "ModularCurve~coeffEmb_qExpand"

end ModularCurve.W1
p2m_reactivate "P2MW.S_ModularCurve_finrankAlong_towerSubstBar_comp_heckeAlphaBar.ModularCurve P2MW.S_ModularCurve_finrankAlong_towerSubstBar_comp_heckeAlphaBar.ModularCurve.W1"
p2m_reactivate "P2MW.S_ModularCurve_finrankAlong_towerSubstBar_comp_heckeAlphaBar.ModularCurve P2MW.S_ModularCurve_finrankAlong_towerSubstBar_comp_heckeAlphaBar.ModularCurve.W1"

namespace AlgebraicCurve p2m_export "AlgebraicCurve" "algebraAlong finrankAlong" end AlgebraicCurve
p2m_open_scoped "AlgebraicCurve" in
private theorem AlgebraicCurve.finrankAlong_comp {K F F' F'' : Type*} [Field K] [Field F] [Field F'] [Field F''] [Algebra K F] [Algebra K F'] [Algebra K F''] (φ : F →ₐ[K] F') (χ : F' →ₐ[K] F'') : AlgebraicCurve.finrankAlong K (χ.comp φ) = AlgebraicCurve.finrankAlong K φ * AlgebraicCurve.finrankAlong K χ := by
  letI : Algebra F F' := AlgebraicCurve.algebraAlong φ
  letI : Algebra F' F'' := AlgebraicCurve.algebraAlong χ
  letI : Algebra F F'' := AlgebraicCurve.algebraAlong (χ.comp φ)
  haveI : IsScalarTower F F' F'' := IsScalarTower.of_algebraMap_eq fun _ => rfl
  show Module.finrank F F'' = Module.finrank F F' * Module.finrank F' F''
  exact (Module.finrank_mul_finrank F F' F'').symm

p2m_open_scoped "AlgebraicCurve" in

private theorem AlgebraicCurve.finrankAlong_id {K F : Type*} [Field K] [Field F] [Algebra K F] : AlgebraicCurve.finrankAlong K (AlgHom.id K F) = 1 := by
  letI : Algebra F F := AlgebraicCurve.algebraAlong (AlgHom.id K F)
  show Module.finrank F F = 1
  exact Module.finrank_self F

p2m_open_scoped "AlgebraicCurve" in
private theorem AlgebraicCurve.finrankAlong_eq_relfinrank_fieldRange {K E : Type*} [Field K] [Field E] [Algebra K E] (A B : IntermediateField K E) (φ : A →ₐ[K] B) : AlgebraicCurve.finrankAlong K φ = IntermediateField.relfinrank ((B.val.comp φ).fieldRange) B := by
  have hRB : (B.val.comp φ).fieldRange ≤ B := by
    rintro x ⟨a, rfl⟩
    exact (φ a).2
  rw [IntermediateField.relfinrank_eq_finrank_of_le hRB]
  letI : Algebra A B := AlgebraicCurve.algebraAlong φ
  let i : A ≃+* ((B.val.comp φ).fieldRange) :=
    (AlgEquiv.ofInjectiveField (B.val.comp φ)).toRingEquiv
  let j : B ≃+* (IntermediateField.extendScalars hRB) := RingEquiv.refl _
  exact Algebra.finrank_eq_of_equiv_equiv i j (by
    refine RingHom.ext fun a => Subtype.ext ?_
    rfl)

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_qExpand qExpandₐ qExpandₐ_apply jq coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ_X ModularPolynomialData modularFunctionFieldFull jqd_mem_full full_degeneracy_map_le coeffEmb coeffEmb_coeff laurentBaseChange coeffEmb_mem_laurentBaseChange qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand towerInclBar towerInclBar_self towerSubstBar dvd_of_eq_roof heckeAlphaBar heckeBetaBar coeffMap_qExpand PhiGen.splits_prime_at_slot relfinrank_qExpand_full relfinrank_full_eq_dedekindPsi relfinrank_laurentBaseChange transcendental_jqN laurentBaseChange_adjoin laurentBaseChange_mono qExpand_mem_laurentBaseChange"
namespace W1
p2m_open "ModularCurve~coeffEmb_qExpand"

private theorem full_congr {a b : ℕ} [NeZero a] [NeZero b] (h : a = b) :
    modularFunctionFieldFull a = modularFunctionFieldFull b := by
  subst h; rfl

private theorem dedekindPsi_pos' (A : ℕ) [NeZero A] : 0 < dedekindPsi A := by
  rw [dedekindPsi]
  have h1 : (1 : ℕ) ∈ A.divisors.filter (fun d => Squarefree d) := by
    rw [Finset.mem_filter, Nat.mem_divisors]
    exact ⟨⟨one_dvd A, NeZero.ne A⟩, squarefree_one⟩
  calc 0 < A / 1 := by
        rw [Nat.div_one]
        exact Nat.pos_of_ne_zero (NeZero.ne A)
  _ ≤ ∑ d ∈ A.divisors with Squarefree d, A / d := Finset.single_le_sum (fun _ _ => Nat.zero_le _) h1

private theorem fieldRange_heckeBetaBar (L : Type*) [Field L] [Algebra ℚ L] (A : ℕ) [NeZero A]
    (ℓ : ℕ) [NeZero ℓ] :
    (((laurentBaseChange L (modularFunctionFieldFull (A * ℓ))).val.comp
        (heckeBetaBar L A ℓ)).fieldRange)
      = laurentBaseChange L ((modularFunctionFieldFull A).map (qExpandₐ ℓ)) := by
  refine le_antisymm ?_ ?_
  · rintro x ⟨a, rfl⟩
    show qExpand L ℓ (a : LaurentSeries L) ∈ _
    refine ModularCurve.qExpand_mem_laurentBaseChange ℓ (fun y hy => ?_) a.2
    rw [IntermediateField.mem_map]
    exact ⟨y, hy, rfl⟩
  · rw [laurentBaseChange, IntermediateField.adjoin_le_iff]
    rintro _ ⟨_, ⟨y, hy, rfl⟩, rfl⟩
    show coeffEmb L (qExpand ℚ ℓ y) ∈ _
    rw [coeffEmb_qExpand]
    exact ⟨⟨coeffEmb L y, coeffEmb_mem_laurentBaseChange L hy⟩, rfl⟩

end ModularCurve.W1
p2m_reactivate "P2MW.S_ModularCurve_finrankAlong_towerSubstBar_comp_heckeAlphaBar.ModularCurve P2MW.S_ModularCurve_finrankAlong_towerSubstBar_comp_heckeAlphaBar.ModularCurve.W1"
p2m_reactivate "P2MW.S_ModularCurve_finrankAlong_towerSubstBar_comp_heckeAlphaBar.ModularCurve P2MW.S_ModularCurve_finrankAlong_towerSubstBar_comp_heckeAlphaBar.ModularCurve.W1"

namespace ModularCurve p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_qExpand qExpandₐ qExpandₐ_apply jq coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ_X ModularPolynomialData modularFunctionFieldFull jqd_mem_full full_degeneracy_map_le coeffEmb coeffEmb_coeff laurentBaseChange coeffEmb_mem_laurentBaseChange qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand towerInclBar towerInclBar_self towerSubstBar dvd_of_eq_roof heckeAlphaBar heckeBetaBar coeffMap_qExpand PhiGen.splits_prime_at_slot relfinrank_qExpand_full relfinrank_full_eq_dedekindPsi relfinrank_laurentBaseChange transcendental_jqN laurentBaseChange_adjoin laurentBaseChange_mono qExpand_mem_laurentBaseChange" end ModularCurve
p2m_open_scoped "ModularCurve" in
open ModularCurve.W1 in
private theorem ModularCurve.finrankAlong_heckeBetaBar (L : Type*) [Field L] [Algebra ℚ L] (A : ℕ) [NeZero A] (ℓ : ℕ) [hl : Fact (Nat.Prime ℓ)] : AlgebraicCurve.finrankAlong L (heckeBetaBar L A ℓ) = if ℓ ∣ A then ℓ else ℓ + 1 := by
  classical
  have hB2 := AlgebraicCurve.finrankAlong_eq_relfinrank_fieldRange _ _ (heckeBetaBar L A ℓ)
  have hcong : IntermediateField.relfinrank
      (((laurentBaseChange L (modularFunctionFieldFull (A * ℓ))).val.comp
        (heckeBetaBar L A ℓ)).fieldRange)
      (laurentBaseChange L (modularFunctionFieldFull (A * ℓ)))
      = IntermediateField.relfinrank
          (laurentBaseChange L ((modularFunctionFieldFull A).map (qExpandₐ ℓ)))
          (laurentBaseChange L (modularFunctionFieldFull (A * ℓ))) :=
    congrArg (fun X : IntermediateField L (LaurentSeries L) =>
      IntermediateField.relfinrank X (laurentBaseChange L (modularFunctionFieldFull (A * ℓ))))
      (fieldRange_heckeBetaBar L A ℓ)
  refine (hB2.trans hcong).trans ?_

  have hmemJ : jqN ℓ ∈ (modularFunctionFieldFull A).map (qExpandₐ ℓ) := by
    rw [IntermediateField.mem_map]
    refine ⟨jq, ?_, by rw [qExpandₐ_apply, jqN]⟩
    have h := jqd_mem_full A (one_dvd A)
    rwa [qExpand_one_apply] at h
  have hanchor_le : IntermediateField.adjoin ℚ ({jqN ℓ} : Set (LaurentSeries ℚ))
      ≤ (modularFunctionFieldFull A).map (qExpandₐ ℓ) := by
    rw [IntermediateField.adjoin_le_iff]
    rintro x rfl
    exact hmemJ
  have hmap_le : (modularFunctionFieldFull A).map (qExpandₐ ℓ) ≤ modularFunctionFieldFull (A * ℓ) :=
    full_degeneracy_map_le A ℓ
  have hmemJ2 : jqN ℓ ∈ modularFunctionFieldFull (A * ℓ) := hmap_le hmemJ

  have hXeq : laurentBaseChange L (IntermediateField.adjoin ℚ ({jqN ℓ} : Set (LaurentSeries ℚ)))
      = IntermediateField.adjoin L ({coeffEmb L (jqN ℓ)} : Set (LaurentSeries L)) := by
    rw [ModularCurve.laurentBaseChange_adjoin, Set.image_singleton]
  have hXR : laurentBaseChange L (IntermediateField.adjoin ℚ ({jqN ℓ} : Set (LaurentSeries ℚ)))
      ≤ laurentBaseChange L ((modularFunctionFieldFull A).map (qExpandₐ ℓ)) :=
    ModularCurve.laurentBaseChange_mono L hanchor_le
  have hRB : laurentBaseChange L ((modularFunctionFieldFull A).map (qExpandₐ ℓ))
      ≤ laurentBaseChange L (modularFunctionFieldFull (A * ℓ)) :=
    ModularCurve.laurentBaseChange_mono L hmap_le

  have hTR1a := ModularCurve.relfinrank_laurentBaseChange L
    ((modularFunctionFieldFull A).map (qExpandₐ ℓ)) (jqN ℓ) hmemJ (transcendental_jqN ℓ)
  have hTR1b := ModularCurve.relfinrank_laurentBaseChange L
    (modularFunctionFieldFull (A * ℓ)) (jqN ℓ) hmemJ2 (transcendental_jqN ℓ)

  have hanchor_val : IntermediateField.relfinrank
      (IntermediateField.adjoin ℚ ({jqN ℓ} : Set (LaurentSeries ℚ)))
      ((modularFunctionFieldFull A).map (qExpandₐ ℓ)) = dedekindPsi A := by
    have hmapmap := IntermediateField.relfinrank_map_map
      (IntermediateField.adjoin ℚ ({jq} : Set (LaurentSeries ℚ))) (modularFunctionFieldFull A)
      (qExpandₐ ℓ)
    rw [IntermediateField.adjoin_map, Set.image_singleton] at hmapmap
    rw [show qExpandₐ ℓ jq = jqN ℓ from by rw [qExpandₐ_apply, jqN]] at hmapmap
    rw [hmapmap]
    exact ModularCurve.relfinrank_full_eq_dedekindPsi A
  have hQside : IntermediateField.relfinrank
      (IntermediateField.adjoin ℚ ({jqN ℓ} : Set (LaurentSeries ℚ)))
      (modularFunctionFieldFull (A * ℓ))
      = dedekindPsi A * (if ℓ ∣ A then ℓ else ℓ + 1) := by
    rw [← IntermediateField.relfinrank_mul_relfinrank hanchor_le hmap_le, hanchor_val,
      ModularCurve.relfinrank_qExpand_full A ℓ]

  have hbar : IntermediateField.relfinrank
      (laurentBaseChange L (IntermediateField.adjoin ℚ ({jqN ℓ} : Set (LaurentSeries ℚ))))
      (laurentBaseChange L ((modularFunctionFieldFull A).map (qExpandₐ ℓ)))
      * IntermediateField.relfinrank
        (laurentBaseChange L ((modularFunctionFieldFull A).map (qExpandₐ ℓ)))
        (laurentBaseChange L (modularFunctionFieldFull (A * ℓ)))
      = IntermediateField.relfinrank
          (laurentBaseChange L (IntermediateField.adjoin ℚ ({jqN ℓ} : Set (LaurentSeries ℚ))))
          (laurentBaseChange L (modularFunctionFieldFull (A * ℓ))) :=
    IntermediateField.relfinrank_mul_relfinrank hXR hRB
  rw [hXeq] at hbar
  rw [hTR1a, hanchor_val] at hbar
  rw [hTR1b, hQside] at hbar

  exact Nat.eq_of_mul_eq_mul_left (dedekindPsi_pos' A) hbar

p2m_open_scoped "ModularCurve" in
set_option maxHeartbeats 3200000 in
open ModularCurve.W1 in

private theorem ModularCurve.finrankAlong_towerInclBar_of_eq (L : Type*) [Field L] [Algebra ℚ L] (A B : ℕ) [NeZero A] [NeZero B] (hAB : A = B) (h : A ∣ B) : AlgebraicCurve.finrankAlong L (towerInclBar (N := A) (M := B) L h) = 1 := by
  subst hAB
  have hid : towerInclBar (N := A) (M := A) L h = AlgHom.id L
      (laurentBaseChange L (modularFunctionFieldFull A)) :=
    AlgHom.ext fun x => towerInclBar_self L h x
  exact (congrArg (fun φ => AlgebraicCurve.finrankAlong L φ) hid).trans
    AlgebraicCurve.finrankAlong_id

p2m_open_scoped "ModularCurve" in
set_option maxHeartbeats 3200000 in
open ModularCurve.W1 in

private theorem ModularCurve.finrankAlong_towerSubstBar_roof (L : Type*) [Field L] [Algebra ℚ L] (N : ℕ) [NeZero N] (ℓ ℓ' M : ℕ) [hl : Fact (Nat.Prime ℓ)] [hl' : Fact (Nat.Prime ℓ')] [NeZero M] (hM : M = N * ℓ * ℓ') (hne : ℓ ≠ ℓ') : AlgebraicCurve.finrankAlong L (towerSubstBar L (N * ℓ') ℓ (dvd_of_eq_roof N ℓ ℓ' M hM).2) = AlgebraicCurve.finrankAlong L (heckeBetaBar L N ℓ) := by
  classical
  have hsubst_eq : towerSubstBar L (N * ℓ') ℓ (dvd_of_eq_roof N ℓ ℓ' M hM).2
      = (towerInclBar L (dvd_of_eq_roof N ℓ ℓ' M hM).2).comp (heckeBetaBar L (N * ℓ') ℓ) := rfl
  refine Eq.trans (congrArg (fun φ => AlgebraicCurve.finrankAlong L φ) hsubst_eq) ?_
  refine Eq.trans (AlgebraicCurve.finrankAlong_comp (heckeBetaBar L (N * ℓ') ℓ)
    (towerInclBar L (dvd_of_eq_roof N ℓ ℓ' M hM).2)) ?_
  have hlev : N * ℓ' * ℓ = M := by rw [hM]; ring
  rw [ModularCurve.finrankAlong_towerInclBar_of_eq L (N * ℓ' * ℓ) M hlev
    (dvd_of_eq_roof N ℓ ℓ' M hM).2, mul_one]
  refine (ModularCurve.finrankAlong_heckeBetaBar L (N * ℓ') ℓ).trans
    (Eq.trans ?_ (ModularCurve.finrankAlong_heckeBetaBar L N ℓ).symm)
  have hiff : ℓ ∣ N * ℓ' ↔ ℓ ∣ N := by
    constructor
    · intro h
      exact (Nat.Coprime.dvd_of_dvd_mul_right
        ((Nat.coprime_primes hl.out hl'.out).mpr hne) h)
    · intro h
      exact h.mul_right ℓ'
  by_cases hd : ℓ ∣ N
  · rw [if_pos hd, if_pos (hiff.mpr hd)]
  · rw [if_neg hd, if_neg (fun h => hd (hiff.mp h))]

p2m_open_scoped "ModularCurve" in
set_option maxHeartbeats 3200000 in
open ModularCurve.W1 in
private theorem ModularCurve.finrankAlong_towerSubstBar_comp_heckeAlphaBar (L : Type*) [Field L] [Algebra ℚ L] (N : ℕ) [NeZero N] (ℓ ℓ' M : ℕ) [hl : Fact (Nat.Prime ℓ)] [hl' : Fact (Nat.Prime ℓ')] [NeZero M] (hM : M = N * ℓ * ℓ') (hne : ℓ ≠ ℓ') : AlgebraicCurve.finrankAlong L ((towerSubstBar L (N * ℓ') ℓ (dvd_of_eq_roof N ℓ ℓ' M hM).2).comp (heckeAlphaBar L N ℓ')) = AlgebraicCurve.finrankAlong L (heckeAlphaBar L N ℓ') * AlgebraicCurve.finrankAlong L (heckeBetaBar L N ℓ) := by
  refine Eq.trans (AlgebraicCurve.finrankAlong_comp (heckeAlphaBar L N ℓ')
    (towerSubstBar L (N * ℓ') ℓ (dvd_of_eq_roof N ℓ ℓ' M hM).2)) ?_
  exact congrArg
    (fun t => AlgebraicCurve.finrankAlong L (heckeAlphaBar L N ℓ') * t)
    (ModularCurve.finrankAlong_towerSubstBar_roof L N ℓ ℓ' M hM hne)

end
p2m_reactivate "P2MW.S_ModularCurve_finrankAlong_towerSubstBar_comp_heckeAlphaBar.ModularCurve P2MW.S_ModularCurve_finrankAlong_towerSubstBar_comp_heckeAlphaBar.ModularCurve.W1"

p2m_open "ModularCurve~coeffEmb_qExpand" in open _root_.P2MW.S_ModularCurve_finrankAlong_towerSubstBar_comp_heckeAlphaBar.ModularCurve in

theorem solution (L : Type*) [Field L] [Algebra ℚ L] (N : ℕ) [NeZero N] (ℓ ℓ' M : ℕ) [hl : Fact (Nat.Prime ℓ)] [hl' : Fact (Nat.Prime ℓ')] [NeZero M] (hM : M = N * ℓ * ℓ') (hne : ℓ ≠ ℓ') : AlgebraicCurve.finrankAlong L ((towerSubstBar L (N * ℓ') ℓ (dvd_of_eq_roof N ℓ ℓ' M hM).2).comp (heckeAlphaBar L N ℓ')) = AlgebraicCurve.finrankAlong L (heckeAlphaBar L N ℓ') * AlgebraicCurve.finrankAlong L (heckeBetaBar L N ℓ) :=
  ModularCurve.finrankAlong_towerSubstBar_comp_heckeAlphaBar L N ℓ ℓ' M hM hne

