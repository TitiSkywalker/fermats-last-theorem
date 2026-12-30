module
public import Definitions.Def_ModularCurve_FullLevelSemistableCovering
public import Definitions.Def_ModularCurve_SupersingularNodePlaces
public import Definitions.Def_AlgebraicCurve_RegularProlongation
public import Definitions.Def_AlgebraicCurve_ResidueDiscs
public import Definitions.Def_ModularCurve_PlaceWidthChar
public import Definitions.Def_ModularCurve_FullLevelSemistableCoveringW2
public import Definitions.Def_ModularCurve_UVCrossingModel
public import Definitions.Def_AlgebraicCurve_TwoChartIntegralModel
public import Definitions.Def_ModularCurve_FullLevelLevelAutAt

public import Theorems.Thm_ModularCurve_FullLevel_AuxLevel_isLevelAutAt_unique_mul_one_of_exists_ringHom
public import P2M.Sol.S_ModularCurve_exists_mvPolynomial_mul_aeval_fricke_eq_of_qExpansion_coeff_mem
public import P2M.Sol.S_ModularCurve_exists_ratCast_qExpansion_slash_of_mem_Gamma0
public import P2M.Sol.S_ModularForm_exists_mul_eq_mul_norm_of_forall_slash_mul_eq
public import P2M.Sol.S_PowerSeries_mem_range_map_of_monic_of_mul_mem_range
public import Theorems.Thm_CuspForm_exists_basis_gamma1_qCoeff_mem_adjoin_exp
public import Theorems.Thm_ModularCurve_FullLevel_AuxLevel_exists_isLevelAutAt_of_mem_gamma0_of_exists_ringHom
public import Theorems.Thm_ModularCurve_FullLevel_qExpand_mem_and_apply_eq_of_isLevelAutAt_of_mem_Gamma_of_exists_ringHom
public import Theorems.Thm_ModularCurve_exists_mem_laurentBaseChange_coeffMap_mul_qExpansion_eq_of_forall_coeff_mem_range
public import Theorems.Thm_ModularCurve_FullLevel_AuxLevel_exists_finite_subgroup_forall_mem_iff_exists_isLevelAutAt_of_exists_ringHom
public import Theorems.Thm_ModularCurve_FullLevel_qExpand_coeffEmb_jq_mem_and_mem_chartAlgFin_laurentBaseChange_xHFunctionField
public import Theorems.Thm_ModularCurve_qExpand_coeffEmb_mem_laurentBaseChange_xHFunctionField_of_mem_modularFunctionFieldFull
public import Theorems.Thm_ModularCurve_mem_chartAlgFin_and_forall_mem_chartAlgInf_exists_mul_mem_of_coe_eq_coeffEmb_jq_qExpand_of_one_lt
public import P2M.Sol.S_Algebra_IsInvariant_moduleFinite_and_finiteType_of_finiteType
public import Theorems.Thm_IsDiscreteValuationRing_adicCompletion_isDomain_isDiscreteValuationRing_isAdicComplete
public import P2M.Sol.S_ValuationSubring_forall_monic_aeval_not_mem_maximalIdeal_iff_of_isIntegral_adjoin
public import Theorems.Thm_ModularCurve_isCurveOver_and_essFiniteType_laurentBaseChange_xHFunctionField
public import P2M.Sol.S_AlgebraicCurve_essFiniteType_of_transcendental_of_finiteDimensional
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_FullLevel_exists_residuallyTranscendental_trace_of_igusaBranch_of_rigidChart
attribute [-instance] ModularCurve.instFiniteProjectiveLine ModularCurve.unimodularRowSetoid ModularCurve.PhiGen.instNeZeroPhiGenCosetA ModularCurve.instIsDomainTensorProduct AlgebraicClosure.Rat.isGalois AlgebraicCurve.Place.instIsPrimeCenter AlgebraicCurve.Place.instIsFractionRingIntegralClosureAt AlgebraicCurve.Place.instIsTorsionFreeSubtypeMemValuationSubringToValuationSubringIntegralClosureAt AlgebraicCurve.Place.instIsDedekindDomainIntegralClosureAt AlgebraicCurve.Place.instFiniteSubtypeMemValuationSubringToValuationSubringIntegralClosureAt AlgebraicCurve.RationalFunctionField.instNontrivialSubtypeUnitsWithZeroMultiplicativeIntMemSubgroupValueGroupRatFuncValuationInftyValuation_definitions
attribute [-simp] ModularForm.val_heckeDiagMatrix ModularForm.heckeU_zero ModularForm.heckeU_zero_left ModularForm.heckeT_zero ModularForm.val_heckeMatrix ModularForm.heckeMatrix_zero ModularForm.heckeT_zero_left ModularForm.heckeDiagMatrix_zero ModularForm.val_upperTriangularGL ModularCurve.qExpandAlgHomC_apply ModularCurve.ProjectiveLine.map_mk ModularCurve.evalAtJqN_X ModularCurve.qTwistFun_coeff ModularCurve.swapBivar_C_X ModularCurve.PhiGen.cosetA_succ ModularCurve.qTwist_coeff ModularCurve.PhiGen.cosetB_zero ModularCurve.PhiGen.cosetA_zero ModularCurve.qTwist_single ModularCurve.swapBivar_X ModularCurve.aeval_toRingHom_X ModularCurve.PhiGen.cosetB_succ ModularCurve.coe_baseChangeEquiv_apply ModularCurve.baseChangeHom_tmul ModularCurve.coe_cuspidalDivisor₀ AlgebraicCurve.Place.placeOfPrime_toValuationSubring AlgebraicCurve.Place.mem_fiberOver AlgebraicCurve.Place.fiberEquiv_symm_apply AlgebraicCurve.Place.fiberEquiv_apply AlgebraicCurve.Place.centerHeightOneSpectrum_asIdeal ModularCurve.eisensteinNumerator_nineteen ModularCurve.eisensteinNumerator_seventeen ModularCurve.eisensteinNumerator_eleven ModularCurve.eisensteinNumerator_five ModularCurve.eisensteinNumerator_seven ModularCurve.eisensteinNumerator_twentythree ModularCurve.eisensteinNumerator_thirteen ModularCurve.constantCoeff_dedekindEtaUnitQ AlgebraicCurve.RationalFunctionField.placeInfty_toValuationSubring AlgebraicCurve.RationalFunctionField.placeEquivOption_placeInfty
attribute [-simp] AlgebraicCurve.RationalFunctionField.placeEquivOption_symm_some AlgebraicCurve.RationalFunctionField.placeEquivOption_placeOfPoint AlgebraicCurve.RationalFunctionField.placeEquivOption_symm_none

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 0
set_option maxHeartbeats 0

open AlgebraicCurve ModularCurve ModularCurve.FullLevel IsLocalRing CongruenceSubgroup AlgebraicCurve.TwoChartIntegralModel
open scoped MatrixGroups

attribute [local instance] ModularCurve.instDecidableEqResidueFieldSemistable
  ModularCurve.instAlgebraResidueFieldModularFunctionFieldCSemistable

namespace S3C4Pernode

variable {k K : Type*} [Field k] [Field K] [Algebra k K]

section PartB

variable (G : Subgroup (K ≃ₐ[k] K))
  (B : Subring K) (hBG : ∀ σ : K ≃ₐ[k] K, σ ∈ G → ∀ f : K, f ∈ B → σ f ∈ B)
  (Õ : Subring K) [IsLocalRing ↥Õ] (hBÕ : B ≤ Õ)
  (hloc : ∀ f : K, f ∈ Õ ↔ ∃ g h : K, g ∈ B ∧ h ∈ B ∧ (∀ hh : h ∈ Õ, IsUnit (⟨h, hh⟩ : ↥Õ)) ∧ f * h = g)

include hBG hBÕ hloc

end PartB

end S3C4Pernode

namespace S3C4Glue

open IsLocalRing Polynomial

@[reducible] noncomputable def traceNode {k₀ : Type} [Field k₀] {Kℓ : Type} [Field Kℓ] [Algebra k₀ Kℓ]
    (K₀ : IntermediateField k₀ Kℓ) (O : Subring Kℓ) : Subring ↥K₀ :=
  O.comap (algebraMap ↥K₀ Kℓ)

theorem isUnit_mk_iff {K : Type} [Field K] (O : Subring K) (x : K) (hx : x ∈ O) :
    IsUnit (⟨x, hx⟩ : ↥O) ↔ ∃ y : K, y ∈ O ∧ x * y = 1 := by
  constructor
  · rintro ⟨u, hu⟩
    refine ⟨((u⁻¹ : (↥O)ˣ) : ↥O), ((u⁻¹ : (↥O)ˣ) : ↥O).2, ?_⟩
    have h := congrArg (fun z : ↥O => (z : K)) u.mul_inv
    rw [hu] at h
    exact h
  · rintro ⟨y, hy, hxy⟩
    exact IsUnit.of_mul_eq_one (b := (⟨y, hy⟩ : ↥O)) (Subtype.ext hxy)

theorem C3aux_exists_emb (k₀ : IntermediateField ℚ (AlgebraicClosure ℚ)) (m : ℕ) [NeZero m]
    (ξ : ↥k₀) (hξ : IsPrimitiveRoot ξ m) :
    ∃ ι : ↥k₀ →+* ℂ, ι ξ = Complex.exp (2 * Real.pi * Complex.I / m) := by
  haveI hQbar : Algebra.IsAlgebraic ℚ (AlgebraicClosure ℚ) := by
    have h := AlgebraicClosure.isAlgebraic ℚ
    convert h
    rfl
    rfl
  haveI : Algebra.IsAlgebraic ℚ ↥k₀ :=
    Algebra.IsAlgebraic.of_injective (k₀.val) (k₀.val).toRingHom.injective
  have hmin : minpoly ℚ ξ = Polynomial.cyclotomic m ℚ :=
    (Polynomial.cyclotomic_eq_minpoly_rat hξ (Nat.pos_of_ne_zero (NeZero.ne m))).symm
  have hroot : Complex.exp (2 * Real.pi * Complex.I / m) ∈ (minpoly ℚ ξ).rootSet ℂ := by
    rw [hmin, Polynomial.mem_rootSet]
    refine ⟨Polynomial.cyclotomic_ne_zero m ℚ, ?_⟩
    rw [Polynomial.aeval_def, Polynomial.eval₂_eq_eval_map, Polynomial.map_cyclotomic]
    exact (Polynomial.isRoot_cyclotomic_iff.mpr (Complex.isPrimitiveRoot_exp m (NeZero.ne m))).eq_zero
  rw [← Algebra.IsAlgebraic.range_eval_eq_rootSet_minpoly ℂ ξ] at hroot
  obtain ⟨ψ, hψ⟩ := hroot
  exact ⟨ψ.toRingHom, hψ⟩

open IsLocalRing

@[reducible] noncomputable def subringAction {k K : Type} [Field k] [Field K] [Algebra k K] (G : Subgroup (K ≃ₐ[k] K)) (B : Subring K)
    (hBG : ∀ σ : K ≃ₐ[k] K, σ ∈ G → ∀ f : K, f ∈ B → σ f ∈ B) : MulSemiringAction ↥G ↥B where
  smul σ b := ⟨(σ : K ≃ₐ[k] K) (b : K), hBG σ σ.2 _ b.2⟩
  one_smul b := Subtype.ext (by change ((1 : ↥G) : K ≃ₐ[k] K) (b : K) = b; rw [OneMemClass.coe_one, AlgEquiv.one_apply])
  mul_smul σ τ b := Subtype.ext (by
    change ((σ * τ : ↥G) : K ≃ₐ[k] K) (b : K) = (σ : K ≃ₐ[k] K) ((τ : K ≃ₐ[k] K) (b : K))
    rw [Subgroup.coe_mul, AlgEquiv.mul_apply])
  smul_zero σ := Subtype.ext (by change (σ : K ≃ₐ[k] K) ((0 : ↥B) : K) = 0; simp)
  smul_add σ a b := Subtype.ext (by change (σ : K ≃ₐ[k] K) ((a + b : ↥B) : K) = _; simp; rfl)
  smul_one σ := Subtype.ext (by change (σ : K ≃ₐ[k] K) ((1 : ↥B) : K) = 1; simp)
  smul_mul σ a b := Subtype.ext (by change (σ : K ≃ₐ[k] K) ((a * b : ↥B) : K) = _; simp; rfl)

open IsLocalRing

open IsLocalRing

@[reducible] noncomputable def subalgAction' {k K : Type} [Field k] [Field K] [Algebra k K] {R : Type} [CommRing R] [Algebra R K]
    (G : Subgroup (K ≃ₐ[k] K)) (B : Subalgebra R K)
    (hBG : ∀ σ : K ≃ₐ[k] K, σ ∈ G → ∀ f : K, f ∈ B → σ f ∈ B) : MulSemiringAction ↥G ↥B where
  smul σ b := ⟨(σ : K ≃ₐ[k] K) (b : K), hBG σ σ.2 _ b.2⟩
  one_smul b := Subtype.ext (by change ((1 : ↥G) : K ≃ₐ[k] K) (b : K) = b; rw [OneMemClass.coe_one, AlgEquiv.one_apply])
  mul_smul σ τ b := Subtype.ext (by
    change ((σ * τ : ↥G) : K ≃ₐ[k] K) (b : K) = (σ : K ≃ₐ[k] K) ((τ : K ≃ₐ[k] K) (b : K))
    rw [Subgroup.coe_mul, AlgEquiv.mul_apply])
  smul_zero σ := Subtype.ext (by change (σ : K ≃ₐ[k] K) ((0 : ↥B) : K) = 0; simp)
  smul_add σ a b := Subtype.ext (by change (σ : K ≃ₐ[k] K) ((a + b : ↥B) : K) = _; simp; rfl)
  smul_one σ := Subtype.ext (by change (σ : K ≃ₐ[k] K) ((1 : ↥B) : K) = 1; simp)
  smul_mul σ a b := Subtype.ext (by change (σ : K ≃ₐ[k] K) ((a * b : ↥B) : K) = _; simp; rfl)

end S3C4Glue

namespace S3C4Glue

open IsLocalRing

theorem mem_maximalIdeal_comap_iff {k K : Type} [Field k] [Field K] [Algebra k K]
    (K₀ : IntermediateField k K) (V : ValuationSubring K) (f : ↥K₀) (hf : f ∈ V.comap (algebraMap ↥K₀ K)) :
    (⟨f, hf⟩ : ↥(V.comap (algebraMap ↥K₀ K))) ∈ IsLocalRing.maximalIdeal ↥(V.comap (algebraMap ↥K₀ K)) ↔
      (⟨(f : K), hf⟩ : ↥V) ∈ IsLocalRing.maximalIdeal ↥V := by
  rw [IsLocalRing.mem_maximalIdeal, IsLocalRing.mem_maximalIdeal, mem_nonunits_iff, mem_nonunits_iff, not_iff_not]
  rw [isUnit_mk_iff (V.comap (algebraMap ↥K₀ K)).toSubring f hf]
  rw [isUnit_mk_iff V.toSubring (f : K) hf]
  constructor
  · rintro ⟨y, hy, hfy⟩
    exact ⟨(y : K), hy, by exact_mod_cast congrArg (fun z : ↥K₀ => (z : K)) hfy⟩
  · rintro ⟨y, hy, hfy⟩
    have hf0 : (f : K) ≠ 0 := fun h0 => by rw [h0, zero_mul] at hfy; exact zero_ne_one hfy
    have hyeq : y = ((f⁻¹ : ↥K₀) : K) := by
      rw [eq_inv_of_mul_eq_one_right hfy]; push_cast; rfl
    refine ⟨f⁻¹, ?_, ?_⟩
    · show ((f⁻¹ : ↥K₀) : K) ∈ V; rw [← hyeq]; exact hy
    · exact mul_inv_cancel₀ (fun h0 => hf0 (by rw [h0]; rfl))

end S3C4Glue

open S3C4Glue in

theorem jOf_fixed_harness
    (q : ℕ) [Fact q.Prime] (M' : ℕ) [NeZero M'] (hqM' : ¬ q ∣ M')
    (k₀ : IntermediateField ℚ (AlgebraicClosure ℚ)) (ℓ' : ℕ) [Fact ℓ'.Prime]
    (ξ : ↥k₀) (hξ : IsPrimitiveRoot ξ (q * ℓ'))
    (Kℓ : IntermediateField ↥k₀ (LaurentSeries ↥k₀))
    (hKℓ : Kℓ = ModularCurve.laurentBaseChange ↥k₀
      (ModularCurve.xHFunctionField ((q * ℓ') ^ 2 * M') (ModularCurve.FullLevel.levelH (q * ℓ') M')))
    (hjK : ModularCurve.jqNModC ↥k₀ (q * ℓ') ∈ Kℓ)
    (γ : SL(2, ℤ)) (hγq : γ ∈ CongruenceSubgroup.Gamma q) (hγ0 : γ ∈ CongruenceSubgroup.Gamma0 M')
    (τ : ↥Kℓ ≃ₐ[↥k₀] ↥Kℓ)
    (hτ : ModularCurve.FullLevel.IsLevelAutAt ↥k₀ (q * ℓ') ξ (q * ℓ') ((q * ℓ') ^ 2 * M') (ModularCurve.FullLevel.levelH (q * ℓ') M') γ⁻¹ Kℓ τ) :
    τ ⟨ModularCurve.jqNModC ↥k₀ (q * ℓ'), hjK⟩ = ⟨ModularCurve.jqNModC ↥k₀ (q * ℓ'), hjK⟩ := by
  haveI : NeZero q := ⟨(Fact.out : q.Prime).ne_zero⟩
  haveI : NeZero ℓ' := ⟨(Fact.out : ℓ'.Prime).ne_zero⟩
  have hob73 := S3C4Glue.C3aux_exists_emb k₀ (q * ℓ') ξ hξ
  obtain ⟨ι, hι'⟩ := hob73
  have hι : ∃ ι : ↥k₀ →+* ℂ, ι ξ = Complex.exp (2 * Real.pi * Complex.I / (q * ℓ')) :=
    ⟨ι, by rw [hι']; simp only [Nat.cast_mul]⟩

  have hx0 := ModularCurve.qExpand_coeffEmb_mem_laurentBaseChange_xHFunctionField_of_mem_modularFunctionFieldFull ↥k₀ M' q (q ^ 2 * M')
    ⟨q, by ring⟩ (ModularCurve.FullLevel.levelH q M') jq (modularFunctionField_le_full M' (jq_mem M'))
  have hjq : coeffEmb ↥k₀ jq = ModularCurve.jqModC ↥k₀ := ModularCurve.map_jqModC (algebraMap ℚ ↥k₀)
  have heq : ModularCurve.jqNModC ↥k₀ (q * ℓ') = ModularCurve.qExpand ↥k₀ ℓ' (ModularCurve.qExpand ↥k₀ q (coeffEmb ↥k₀ jq)) := by
    rw [hjq, ModularCurve.qExpand_qExpand, ModularCurve.jqNModC]
    exact ModularCurve.qExpand_congr (Nat.mul_comm q ℓ') _
  exact (ModularCurve.FullLevel.qExpand_mem_and_apply_eq_of_isLevelAutAt_of_mem_Gamma_of_exists_ringHom q M'
    ((Nat.Prime.coprime_iff_not_dvd Fact.out).mpr hqM') ℓ' ↥k₀ ξ hξ hι Kℓ hKℓ).2 _ hx0 ⟨_, hjK⟩ heq γ hγq hγ0 τ hτ

open S3C4Glue in
theorem solution
    (q : ℕ) [Fact q.Prime] (hq : 5 ≤ q) (M' : ℕ) [NeZero M'] (hqM' : ¬ q ∣ M')
    (A : ValuationSubring (AlgebraicClosure ℚ)) (hA : A.LiesOverPrime q)
    (W : Finset (Place (ResidueField A) (modularFunctionFieldC (ResidueField A) M')))
    (hW : ∀ w, w ∈ W ↔ w ∈ ssPlaces q M' (ResidueField A))
    (R₀ : ConstantReduction A ↥(modularFunctionFieldBar M') (modularFunctionFieldC (ResidueField A) M'))
    (hR₀ : ∀ (y : LaurentSeries ↥A) (hy : coeffMap A.subtype y ∈ modularFunctionFieldBar M'),
      ∃ h : (⟨coeffMap A.subtype y, hy⟩ : ↥(modularFunctionFieldBar M')) ∈ R₀.integers,
        ((R₀.residue ⟨_, h⟩ : modularFunctionFieldC (ResidueField A) M') : LaurentSeries (ResidueField A)) =
          coeffMap (IsLocalRing.residue ↥A) y)
    (s : ↥W)

    (k₀ : IntermediateField ℚ (AlgebraicClosure ℚ)) (π₀ : ↥k₀) (hπ : (π₀ : (AlgebraicClosure ℚ)) ∈ A)
    (hdvr : IsDiscreteValuationRing ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))))
    (hunif : maximalIdeal ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))) =
      Ideal.span {(⟨π₀, hπ⟩ : ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))))})
    (ℓ' : ℕ) [Fact ℓ'.Prime] (hℓ'3 : 3 ≤ ℓ') (hℓ'q : ℓ' ≠ q) (hℓ'M : ¬ ℓ' ∣ M')
    (Kℓ : IntermediateField ↥k₀ (LaurentSeries ↥k₀))
    (hKℓ : Kℓ = ModularCurve.laurentBaseChange ↥k₀
      (ModularCurve.xHFunctionField ((q * ℓ') ^ 2 * M') (ModularCurve.FullLevel.levelH (q * ℓ') M')))
    [Algebra ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))) ↥Kℓ] [IsScalarTower ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))) ↥k₀ ↥Kℓ]
    (jℓ : ↥Kℓ) (hjℓ : ((jℓ : LaurentSeries ↥k₀)) = ModularCurve.coeffEmb ↥k₀ ModularCurve.jq) [Fact (jℓ ≠ 0)]
    (y : Ideal ↥(chartAlgFin ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))) (↥Kℓ) jℓ)) (hy : y.IsMaximal)
    (hϖy : algebraMap ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))) ↥(chartAlgFin ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))) (↥Kℓ) jℓ) ⟨π₀, hπ⟩ ∈ y)
    (hss : ∀ (Ω : Type) [Field Ω] [CharP Ω q] [IsAlgClosed Ω] [DecidableEq Ω]
      (φ : ↥(chartAlgFin ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))) (↥Kℓ) jℓ) →+* Ω), RingHom.ker φ = y → φ (jChartFin ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))) (↥Kℓ) jℓ) ∈ ModularCurve.ssJSet q Ω)

    (hover :
    (∀ (g : LaurentSeries ℚ) (hg : g ∈ modularFunctionFieldFull M')
      (hgi : (⟨coeffEmb (AlgebraicClosure ℚ) g, coeffEmb_mem_laurentBaseChange (AlgebraicClosure ℚ) hg⟩ : ↥(modularFunctionFieldBar M')) ∈ R₀.integers),
      (∀ P : Place (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar M'),
        0 ≤ P.ord ((⟨coeffEmb (AlgebraicClosure ℚ) jq,
          coeffEmb_mem_laurentBaseChange (AlgebraicClosure ℚ) (modularFunctionField_le_full M' (jq_mem M'))⟩ :
          ↥(modularFunctionFieldBar M')) : ↥(modularFunctionFieldBar M')) →
        0 ≤ P.ord ((⟨coeffEmb (AlgebraicClosure ℚ) g, coeffEmb_mem_laurentBaseChange (AlgebraicClosure ℚ) hg⟩ : ↥(modularFunctionFieldBar M')) :
          ↥(modularFunctionFieldBar M'))) →
      (R₀.residue ⟨_, hgi⟩ : modularFunctionFieldC (ResidueField A) M') ∈
          (s : Place (ResidueField A) (modularFunctionFieldC (ResidueField A) M')).toValuationSubring →
      ∀ (hgK : ModularCurve.qExpand ↥k₀ ℓ' (coeffEmb ↥k₀ g) ∈ Kℓ)
        (hgC : (⟨_, hgK⟩ : ↥Kℓ) ∈ AlgebraicCurve.TwoChartIntegralModel.chartAlgFin ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))) (↥Kℓ) jℓ),
      ∀ (c : ↥k₀) (hc : (c : (AlgebraicClosure ℚ)) ∈ A),
        residue A ⟨(c : (AlgebraicClosure ℚ)), hc⟩ =
          (s : Place (ResidueField A) (modularFunctionFieldC (ResidueField A) M')).evalAt (R₀.residue ⟨_, hgi⟩) →
        (⟨⟨_, hgK⟩, hgC⟩ : ↥(AlgebraicCurve.TwoChartIntegralModel.chartAlgFin ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))) (↥Kℓ) jℓ)) -
            algebraMap ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))) ↥(AlgebraicCurve.TwoChartIntegralModel.chartAlgFin ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))) (↥Kℓ) jℓ) ⟨c, hc⟩ ∈ y))
    (hjK : ModularCurve.jqNModC ↥k₀ (q * ℓ') ∈ Kℓ)
    (hjC : (⟨ModularCurve.jqNModC ↥k₀ (q * ℓ'), hjK⟩ : ↥Kℓ) ∈ chartAlgFin ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))) (↥Kℓ) jℓ)
    (a₀ : ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ)))) (ha₀y : (⟨(⟨ModularCurve.jqNModC ↥k₀ (q * ℓ'), hjK⟩ : ↥Kℓ), hjC⟩ : ↥(chartAlgFin ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))) (↥Kℓ) jℓ)) - algebraMap ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))) ↥(chartAlgFin ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))) (↥Kℓ) jℓ) a₀ ∈ y)
    (ξ : ↥k₀) (hξ : IsPrimitiveRoot ξ (q * ℓ'))
    (G : Subgroup (↥Kℓ ≃ₐ[↥k₀] ↥Kℓ))
    (hGatt : ∀ τ : ↥Kℓ ≃ₐ[↥k₀] ↥Kℓ, τ ∈ G → ∃ γ : SL(2, ℤ), γ ∈ CongruenceSubgroup.Gamma q ∧ γ ∈ CongruenceSubgroup.Gamma0 M' ∧
      ModularCurve.FullLevel.IsLevelAutAt ↥k₀ (q * ℓ') ξ (q * ℓ') ((q * ℓ') ^ 2 * M') (ModularCurve.FullLevel.levelH (q * ℓ') M') γ⁻¹ Kℓ τ)
    (K₀ : IntermediateField ↥k₀ ↥Kℓ) (hK₀ : K₀ = IntermediateField.fixedField G)
    (Õ : Subring ↥Kℓ)
    (Wx : ValuationSubring ↥Kℓ)
    (hOWx : ∀ f : ↥Kℓ, f ∈ Õ → f ∈ Wx)
    (hWxdvr : IsDiscreteValuationRing ↥Wx)
    (hCWx : ∀ b : ↥(chartAlgFin ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))) (↥Kℓ) jℓ), (b : ↥Kℓ) ∈ Wx)
    (hVA : ∀ x : ↥k₀, algebraMap ↥k₀ ↥Kℓ x ∈ Wx ↔ ∃ a : ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))), algebraMap ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))) ↥k₀ a = x)
    (hcentre : ∀ b : ↥(chartAlgFin ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))) (↥Kℓ) jℓ), (∀ hb : (b : ↥Kℓ) ∈ Wx, (⟨(b : ↥Kℓ), hb⟩ : ↥Wx) ∈ maximalIdeal ↥Wx) → b ∈ y)
    (hne : ∃ b : ↥(chartAlgFin ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))) (↥Kℓ) jℓ), b ∈ y ∧ ∀ hb : (b : ↥Kℓ) ∈ Wx, (⟨(b : ↥Kℓ), hb⟩ : ↥Wx) ∉ maximalIdeal ↥Wx)
    (hVj : ∀ p : Polynomial ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))),
      (∃ hm : Polynomial.aeval (⟨ModularCurve.jqNModC ↥k₀ (q * ℓ'), hjK⟩ : ↥Kℓ) (p.map (algebraMap ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))) ↥k₀)) ∈ Wx, (⟨_, hm⟩ : ↥Wx) ∈ maximalIdeal ↥Wx) →
        ∀ i, p.coeff i ∈ maximalIdeal ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ)))) :
    ∃ t : ↥(Wx.comap (algebraMap ↥K₀ ↥Kℓ)), ∀ p : Polynomial ↥k₀, (∀ i, ((p.coeff i : ↥k₀) : (AlgebraicClosure ℚ)) ∈ A) →
        (∃ hm : Polynomial.aeval (t : ↥K₀) p ∈ Wx.comap (algebraMap ↥K₀ ↥Kℓ), (⟨_, hm⟩ : ↥(Wx.comap (algebraMap ↥K₀ ↥Kℓ))) ∈ maximalIdeal ↥(Wx.comap (algebraMap ↥K₀ ↥Kℓ))) →
          ∀ i, ∃ hc : algebraMap ↥k₀ ↥K₀ (p.coeff i) ∈ Wx.comap (algebraMap ↥K₀ ↥Kℓ), (⟨_, hc⟩ : ↥(Wx.comap (algebraMap ↥K₀ ↥Kℓ))) ∈ maximalIdeal ↥(Wx.comap (algebraMap ↥K₀ ↥Kℓ)) := by
  classical

  have hfix : ∀ τ : ↥Kℓ ≃ₐ[↥k₀] ↥Kℓ, τ ∈ G → τ ⟨_, hjK⟩ = ⟨_, hjK⟩ := by
    intro τ hτ
    have hob74 := hGatt τ hτ
    obtain ⟨γ, hγq, hγ0, hatt⟩ := hob74
    exact jOf_fixed_harness q M' hqM' k₀ ℓ' ξ hξ Kℓ hKℓ hjK γ hγq hγ0 τ hatt
  have hF : (⟨_, hjK⟩ : ↥Kℓ) ∈ K₀ := by rw [hK₀, IntermediateField.mem_fixedField_iff]; exact hfix
  have hjWx : (⟨_, hjK⟩ : ↥Kℓ) ∈ Wx := hCWx ⟨_, hjC⟩
  refine ⟨⟨⟨_, hF⟩, hjWx⟩, ?_⟩
  intro p hpA hm i

  have hlift : p ∈ Polynomial.lifts (algebraMap ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))) ↥k₀) := by
    rw [Polynomial.lifts_iff_coeff_lifts]
    intro n
    exact ⟨⟨p.coeff n, hpA n⟩, rfl⟩
  have hob75 := (Polynomial.mem_lifts _).mp hlift
  obtain ⟨p', hp'⟩ := hob75

  obtain ⟨hm1, hm2⟩ := hm
  have heval : ((Polynomial.aeval ((⟨⟨_, hF⟩, hjWx⟩ : ↥(Wx.comap (algebraMap ↥K₀ ↥Kℓ))) : ↥K₀) p : ↥K₀) : ↥Kℓ) =
      Polynomial.aeval (⟨ModularCurve.jqNModC ↥k₀ (q * ℓ'), hjK⟩ : ↥Kℓ) (p'.map (algebraMap ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))) ↥k₀)) := by
    rw [hp']
    change algebraMap ↥K₀ ↥Kℓ (Polynomial.aeval (⟨_, hF⟩ : ↥K₀) p) = _
    rw [← Polynomial.aeval_algebraMap_apply]
    rfl
  have hmWx : ∃ hm : Polynomial.aeval (⟨ModularCurve.jqNModC ↥k₀ (q * ℓ'), hjK⟩ : ↥Kℓ) (p'.map (algebraMap ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))) ↥k₀)) ∈ Wx,
      (⟨_, hm⟩ : ↥Wx) ∈ maximalIdeal ↥Wx := by
    have hm1' : Polynomial.aeval (⟨ModularCurve.jqNModC ↥k₀ (q * ℓ'), hjK⟩ : ↥Kℓ) (p'.map (algebraMap ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))) ↥k₀)) ∈ Wx := by
      rw [← heval]; exact hm1
    refine ⟨hm1', ?_⟩
    have h2 := (S3C4Glue.mem_maximalIdeal_comap_iff K₀ Wx _ hm1).mp hm2
    have hel : (⟨_, hm1'⟩ : ↥Wx) =
        ⟨(((Polynomial.aeval ((⟨⟨_, hF⟩, hjWx⟩ : ↥(Wx.comap (algebraMap ↥K₀ ↥Kℓ))) : ↥K₀) p : ↥K₀) : ↥Kℓ)), hm1⟩ :=
      Subtype.ext heval.symm
    rw [hel]; exact h2
  have hci : p'.coeff i ∈ maximalIdeal ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))) := hVj p' hmWx i

  have hcoeff : p.coeff i = algebraMap ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))) ↥k₀ (p'.coeff i) := by rw [← hp', Polynomial.coeff_map]
  have hcW : algebraMap ↥k₀ ↥Kℓ (p.coeff i) ∈ Wx := (hVA _).mpr ⟨p'.coeff i, hcoeff.symm⟩
  have hcK₀ : algebraMap ↥k₀ ↥K₀ (p.coeff i) ∈ Wx.comap (algebraMap ↥K₀ ↥Kℓ) := hcW
  refine ⟨hcK₀, ?_⟩
  rw [S3C4Glue.mem_maximalIdeal_comap_iff K₀ Wx _ hcK₀]

  show (⟨algebraMap ↥k₀ ↥Kℓ (p.coeff i), hcW⟩ : ↥Wx) ∈ maximalIdeal ↥Wx
  rw [IsLocalRing.mem_maximalIdeal, mem_nonunits_iff]
  intro hu
  apply (IsLocalRing.mem_maximalIdeal _).mp hci
  have hob76 := (S3C4Glue.isUnit_mk_iff Wx.toSubring _ hcW).mp hu
  obtain ⟨v, hvW, hv⟩ := hob76

  have hc0 : algebraMap ↥k₀ ↥Kℓ (p.coeff i) ≠ 0 := fun h0 => by rw [h0, zero_mul] at hv; exact zero_ne_one hv
  have hveq : v = algebraMap ↥k₀ ↥Kℓ (p.coeff i)⁻¹ := by
    rw [eq_inv_of_mul_eq_one_right hv, map_inv₀]
  have hob77 := (hVA _).mp (hveq ▸ hvW)
  obtain ⟨a', ha'⟩ := hob77
  refine isUnit_iff_exists_inv.mpr ⟨a', ?_⟩
  apply IsFractionRing.injective ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))) ↥k₀
  rw [map_mul, map_one, ha', ← hcoeff]
  have hci0 : (p.coeff i) ≠ 0 := fun h0 => hc0 (by rw [h0, map_zero])
  exact mul_inv_cancel₀ hci0
