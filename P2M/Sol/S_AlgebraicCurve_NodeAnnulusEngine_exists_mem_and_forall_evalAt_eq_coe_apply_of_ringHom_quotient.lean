module
public import Mathlib
public import Definitions.Def_AlgebraicCurve_SemistableCharts
public import Definitions.Def_AlgebraicCurve_RegularProlongation
public import Definitions.Def_AlgebraicCurve_IsCurveOver
public import Definitions.Def_ModularCurve_UVCrossingModel
public import Definitions.Def_AlgebraicCurve_ConstantFieldPullback
public import Theorems.Thm_AlgebraicCurve_Place_ramificationIndex_forgetConstants_eq_one_of_isConstantFieldExtension
public import Theorems.Thm_AlgebraicCurve_Place_mem_iff_ord_nonneg
public import Theorems.Thm_IsLocalRing_exists_notMem_and_mul_eq_of_mem_valuationSubring_of_ringEquiv_adicCompletion_uvCrossingModel
public import P2M.Sol.S_MvPowerSeries_ringKrullDim_fin_eq_of_isDiscreteValuationRing
public import Theorems.Thm_AlgebraicCurve_IsCurveOver_exists_separating_transcendental
public import P2M.Sol.S_AlgebraicCurve_finiteDimensional_adjoin_of_transcendental
public import Theorems.Thm_AlgebraicCurve_Place_deg_ne_zero_of_finiteDimensional_adjoin
public import Theorems.Thm_AlgebraicCurve_Place_adicValuation_isRankOneDiscrete
public import Theorems.Thm_AlgebraicCurve_Place_adicValuation_isTrivialOn
public import Theorems.Thm_AlgebraicCurve_Place_adicValuation_valuationSubring
public import Theorems.Thm_AlgebraicCurve_Place_inertiaDeg_pos_of_finiteDimensional
public import Theorems.Thm_AlgebraicCurve_Place_isEquiv_adicValuation_of_valuationSubring_eq
public import Theorems.Thm_AlgebraicCurve_RationalFunctionField_deg_ofHeightOneSpectrum
public import P2M.Sol.S_IsLocalRing_isReduced_quotient_map_of_flat_of_locallyPrincipalOverring
public import P2M.Sol.S_IntermediateField_finiteDimensional_adjoin_of_linearDisjoint_of_transcendental
public import P2M.Sol.S_IsDiscreteValuationRing_exists_finite_locallyPrincipalOverring
public import Definitions.Def_AlgebraicCurve_StandardAnnulus
public import Definitions.Def_AlgebraicCurve_RatFuncPlaceInfty
public import Theorems.Thm_AlgebraicCurve_Place_eq_of_comap_eq_of_forall_mem_nonunits_iff
public import P2M.Sol.S_Localization_AtPrime_isDiscreteValuationRing_of_height_eq_one
public import Theorems.Thm_AlgebraicCurve_Place_ord_eq_and_sum_deg_eq_deg_of_comap_eq_of_linearDisjoint
public import Theorems.Thm_AlgebraicCurve_Place_exists_toValuationSubring_eq_comap_ringHom_of_isSeparable
public import Theorems.Thm_AlgebraicCurve_Place_mk_mem_maximalIdeal_iff
public import Theorems.Thm_AlgebraicCurve_Place_isRational_iff_deg_eq_one
public import P2M.Sol.S_IsLocalRing_eq_bot_of_lt_of_ne_maximalIdeal_of_ringKrullDim_le_two
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicCurve_NodeAnnulusEngine_exists_mem_and_forall_evalAt_eq_coe_apply_of_ringHom_quotient
attribute [-instance] AlgebraicCurve.Place.instIsPrimeCenter AlgebraicCurve.Place.instIsFractionRingIntegralClosureAt AlgebraicCurve.Place.instIsTorsionFreeSubtypeMemValuationSubringToValuationSubringIntegralClosureAt AlgebraicCurve.Place.instIsDedekindDomainIntegralClosureAt AlgebraicCurve.Place.instFiniteSubtypeMemValuationSubringToValuationSubringIntegralClosureAt AlgebraicCurve.SemilinearAut.instDistribMulActionSubtypeProdRingAutMemSubgroupPic0 AlgebraicCurve.SemilinearAut.instDistribMulActionSubtypeProdRingAutMemSubgroupDivisor AlgebraicCurve.Pic0.instModuleZModTorsion AlgebraicCurve.SemilinearAut.instSMulSubtypeProdRingAutMemSubgroupPlace AlgebraicCurve.SemilinearAut.instDistribMulActionTorsion AlgebraicCurve.SemilinearAut.instSMulSubtypeProdRingAutMemSubgroupPic0 AlgebraicCurve.SemilinearAut.instSMulTorsion AlgebraicCurve.SemilinearAut.instMulActionSubtypeProdRingAutMemSubgroupPlace AlgebraicCurve.SemilinearAut.instSMulCommClassZModTorsion AlgebraicCurve.SemilinearAut.instMulSemiringActionSubtypeProdRingAutMemSubgroup instTopologicallyFGOfFiniteType
attribute [-simp] AlgebraicCurve.Place.placeOfPrime_toValuationSubring AlgebraicCurve.Place.mem_fiberOver AlgebraicCurve.Place.fiberEquiv_symm_apply AlgebraicCurve.Place.fiberEquiv_apply AlgebraicCurve.Place.centerHeightOneSpectrum_asIdeal AlgebraicCurve.IsFrobeniusEndo.frobNormRingHom_apply ModularCurve.frobeniusPushforwardGeomLevelPic0_mk ModularCurve.coe_frobeniusGeomLevelEquiv_apply ModularCurve.coe_frobeniusPushforwardGeomLevelDegZero ModularCurve.heckeFibreGeomLevelPic0OfIsCurveOver_mk ModularCurve.frobeniusGeomLevel_apply_coe ModularCurve.frobeniusPullbackGeomLevelPic0OfIsCurveOver_mk ModularCurve.coe_heckeFibreGeomLevelDegZero ModularCurve.coe_frobeniusPullbackGeomLevelDegZero ModularCurve.frobeniusPullbackGeomLevelPic0_mk ModularCurve.frobeniusPullbackGeomLevel_single ModularCurve.heckeFibreGeomLevelPic0_mk ModularCurve.frobeniusPushforwardGeomLevelPic0OfIsCurveOver_mk ModularCurve.frobeniusPushforwardGeomLevel_single ModularCurve.qExpandAlgC_apply AlgebraicCurve.Divisor.degree_pushforwardAlong AlgebraicCurve.Pic0.coe_degZeroCorrespondence AlgebraicCurve.Place.mem_fiberAlong AlgebraicCurve.SemilinearAut.toRingAut_inv AlgebraicCurve.SemilinearAut.smul_def AlgebraicCurve.SemilinearAut.smul_single AlgebraicCurve.SemilinearAut.smul_toValuationSubring AlgebraicCurve.SemilinearAut.baseAut_inv AlgebraicCurve.SemilinearAut.baseAut_ofAlgAut AlgebraicCurve.SemilinearAut.toRingAut_ofAlgAut AlgebraicCurve.SemilinearAut.torsionRep_apply AlgebraicCurve.SemilinearAut.toRingAut_one AlgebraicCurve.SemilinearAut.deg_smul AlgebraicCurve.SemilinearAut.degree_smul AlgebraicCurve.SemilinearAut.coe_degZeroSMulHom AlgebraicCurve.SemilinearAut.baseAut_mul AlgebraicCurve.SemilinearAut.coe_smulValuationSubringEquiv_apply AlgebraicCurve.SemilinearAut.baseAut_one AlgebraicCurve.SemilinearAut.ofAlgAut_smul AlgebraicCurve.SemilinearAut.coe_torsion_smul
attribute [-simp] AlgebraicCurve.SemilinearAut.toRingAut_mul AlgebraicCurve.coe_frobeniusPushforwardDegZero AlgebraicCurve.IsFrobeniusEndo.coe_frobeniusPullbackDegZero ModularCurve.jqNModC_one ModularCurve.qExpand_coeff_mul ModularCurve.qExpandₐ_apply ModularCurve.jqN_one ModularCurve.qExpand_single ModularCurve.dedekindPsi_one ModularCurve.ModularPolynomialData.mk.sizeOf_spec ModularCurve.evalAtJ_X ModularCurve.ModularPolynomialData.mk.injEq ModularCurve.constantCoeff_jNum ModularCurve.constantCoeff_eisenstein4 ModularCurve.qExpand_C ModularCurve.coeff_jq_neg_one ModularCurve.constantCoeff_jNumQ ModularCurve.reduceModBivar_C_X ModularCurve.laurentMap_coeff ModularCurve.reduceModBivar_X ModularCurve.laurentMap_single ModularCurve.evalAtJInt_X ModularCurve.evalAtJMod_X ModularCurve.jqNMod_one ModularCurve.aeval_heckeGen ModularCurve.coe_mTorsionGaloisRep_apply ModularCurve.eisensteinSystem_of_dvd ModularCurve.eisensteinSystem_of_not_dvd AlgebraicCurve.mulAdele_apply AlgebraicCurve.residuePairing_apply_coe AlgebraicCurve.mem_adeleBdd AlgebraicCurve.weilSmul_one AlgebraicCurve.diagonalHom_apply AlgebraicCurve.weilSmul_apply AlgebraicCurve.adeleSpaceMul_coe AlgebraicCurve.mulAdele_one

set_option autoImplicit false

noncomputable section

open AlgebraicCurve IsLocalRing ModularCurve ModularCurve.UVCrossingModel
open scoped IntermediateField

namespace R1AF8D2b

section Centre

variable {L F : Type*} [Field L] [Field F] [Algebra L F]

variable (N : Subring F) (P : Place L F)

end Centre

section Lengths

variable {A : Type*} [CommRing A]

end Lengths

section Assembly

variable {L F : Type*} [Field L] [Field F] [Algebra L F]
variable {R : Type*} [CommRing R]

end Assembly

section ResidualC

open TensorProduct

variable {A : Type*} [CommRing A]

end ResidualC

section Crossing

variable {W : Type*} [CommRing W]

def evalZero (t : W) : UVCrossingModel W t →+* W ⧸ Ideal.span {t} :=
  Ideal.Quotient.lift (uvCrossingIdeal W t)
    ((Ideal.Quotient.mk (Ideal.span {t})).comp (MvPowerSeries.constantCoeff (σ := Fin 2) (R := W)))
    (by
      intro a ha
      obtain ⟨b, rfl⟩ := Ideal.mem_span_singleton'.mp ha
      rw [map_mul]
      suffices h : ((Ideal.Quotient.mk (Ideal.span {t})).comp (MvPowerSeries.constantCoeff (σ := Fin 2) (R := W)))
          ((MvPowerSeries.X 0 : MvPowerSeries (Fin 2) W) * MvPowerSeries.X 1 - MvPowerSeries.C t) = 0 by
        rw [h, mul_zero]
      rw [RingHom.comp_apply, map_sub, map_mul, MvPowerSeries.constantCoeff_X, MvPowerSeries.constantCoeff_C,
        zero_mul, zero_sub, map_neg, neg_eq_zero, Ideal.Quotient.eq_zero_iff_mem]
      exact Ideal.subset_span (Set.mem_singleton t))

theorem evalZero_const (t w : W) : evalZero t (const t w) = Ideal.Quotient.mk (Ideal.span {t}) w := by
  show Ideal.Quotient.lift _ _ _ (Ideal.Quotient.mk _ (MvPowerSeries.C w)) = _
  rw [Ideal.Quotient.lift_mk, RingHom.comp_apply, MvPowerSeries.constantCoeff_C]

theorem not_isUnit_const_pow (π : W) (hπ : ¬ IsUnit π) (E : ℕ) (hE : 1 ≤ E) :
    ¬ IsUnit (const (π ^ E) π) := by
  intro h
  have h' := h.map (evalZero (π ^ E))
  rw [evalZero_const] at h'
  obtain ⟨u, hu⟩ := Ideal.Quotient.mk_surjective (I := Ideal.span {π ^ E}) (↑(h'.unit⁻¹) : W ⧸ Ideal.span {π ^ E})
  have hmul : Ideal.Quotient.mk (Ideal.span {π ^ E}) (π * u) = 1 := by
    rw [map_mul, hu, IsUnit.mul_val_inv]
  rw [← (Ideal.Quotient.mk (Ideal.span {π ^ E})).map_one, Ideal.Quotient.eq, Ideal.mem_span_singleton] at hmul
  obtain ⟨c, hc⟩ := hmul
  obtain ⟨E', rfl⟩ := Nat.exists_eq_add_of_le hE
  apply hπ
  refine IsUnit.of_mul_eq_one (b := u - π ^ E' * c) ?_
  have : π * u - 1 = π ^ (1 + E') * c := hc
  linear_combination this

end Crossing

section Instance

variable {F : Type*} [Field F]

theorem mem_maximalIdeal_of_not_isUnit_map (N : Subring F) [IsLocalRing N] {R : Type*} [CommRing R]
    (j : N →+* R) (x : N) (hx : ¬ IsUnit (j x)) : x ∈ maximalIdeal N :=
  (IsLocalRing.mem_maximalIdeal x).mpr fun h => hx (h.map j)

end Instance

section CentreDVR

variable {L F : Type*} [Field L] [Field F] [Algebra L F]

variable (N : Subring F) (P : Place L F) {F₀ : Subfield F} (O₀ : ValuationSubring F₀)
  (hO₀ : ∀ x : F₀, x ∈ O₀ ↔ (x : F) ∈ P.toValuationSubring)
  (hN : (N : Set F) ⊆ F₀) (h : ∀ g : F, g ∈ N → g ∈ P.toValuationSubring)

end CentreDVR

section ConstantField

variable {L : Type*} [Field L] {F : Type*} [Field F] [Algebra L F]

abbrev KC (C : Subring L) : Subfield L := Subfield.closure (C : Set L)

abbrev FN (N : Subring F) : Subfield F := Subfield.closure (N : Set F)

variable (C : Subring L) (N : Subring F)

theorem algebraMap_mem_FN (hCmem : ∀ c : L, c ∈ C → algebraMap L F c ∈ N) (k : KC C) : algebraMap L F (k : L) ∈ FN N := by
  have hle : KC C ≤ (FN N).comap (algebraMap L F) := by
    rw [Subfield.closure_le]
    intro c hc
    exact Subfield.subset_closure (hCmem c hc)
  exact hle k.2

@[reducible] def algKFN (hCmem : ∀ c : L, c ∈ C → algebraMap L F c ∈ N) : Algebra (KC C) (FN N) :=
  RingHom.toAlgebra ((algebraMap (KC C) F).codRestrict (FN N) (algebraMap_mem_FN C N hCmem))

theorem isScalarTower_KFN (hCmem : ∀ c : L, c ∈ C → algebraMap L F c ∈ N) :
    letI := algKFN C N hCmem; IsScalarTower (KC C) (FN N) F :=
  letI := algKFN C N hCmem
  IsScalarTower.of_algebraMap_eq fun _ => rfl

@[reducible] def algCK : Algebra C (KC C) :=
  RingHom.toAlgebra ((C.subtype).codRestrict (KC C) (fun c => Subfield.subset_closure c.2))

theorem isScalarTower_CKL : letI := algCK C; IsScalarTower C (KC C) L :=
  letI := algCK C
  IsScalarTower.of_algebraMap_eq fun _ => rfl

theorem isAlgebraic_KC (A : ValuationSubring L) (halg : ∀ a : L, a ∈ A → IsAlgebraic C a) :
    Algebra.IsAlgebraic (KC C) L := by
  letI := algCK C
  haveI := isScalarTower_CKL C
  have hinj : Function.Injective (algebraMap C (KC C)) := by
    intro a b hab
    have := congrArg (fun z : KC C => (z : L)) hab
    exact Subtype.ext this
  have hA : ∀ a : L, a ∈ A → IsAlgebraic (KC C) a := fun a ha =>
    IsAlgebraic.extendScalars (R := C) (S := KC C) (A := L) hinj (halg a ha)
  refine ⟨fun x => ?_⟩
  rcases A.mem_or_inv_mem x with hx | hx
  · exact hA x hx
  · exact IsAlgebraic.inv_iff.mp (hA _ hx)

theorem exists_fraction_of_mem_FN (x : F) (hx : x ∈ FN N) : ∃ r₀ s₀ : N, s₀ ≠ 0 ∧ x * s₀ = r₀ := by
  obtain ⟨y, hy, z, hz, rfl⟩ := Subfield.mem_closure_iff.mp hx
  rw [Subring.closure_eq] at hy hz
  by_cases hz0 : z = 0
  · refine ⟨0, 1, one_ne_zero, ?_⟩
    simp [hz0]
  · refine ⟨⟨y, hy⟩, ⟨z, hz⟩, fun h => hz0 (congrArg Subtype.val h), ?_⟩
    show y / z * z = y
    rw [div_mul_cancel₀ y hz0]

theorem isIntegral_FN (hCmem : ∀ c : L, c ∈ C → algebraMap L F c ∈ N) (hgen : ∀ f : F, ∃ (n : ℕ) (c : Fin n → L) (a : Fin n → N) (b : N),
      (b : F) ≠ 0 ∧ f * (b : F) = ∑ i, c i • ((a i : N) : F)) [Algebra.IsAlgebraic (KC C) L] :
    letI := algKFN C N hCmem; Algebra.IsIntegral (FN N) F := by
  letI := algKFN C N hCmem
  haveI := isScalarTower_KFN C N hCmem
  refine ⟨fun f => ?_⟩
  obtain ⟨n, c, a, b, hb, hfb⟩ := hgen f
  have hconst : ∀ x : L, IsIntegral (FN N) (algebraMap L F x) := fun x => by
    have hK : IsIntegral (KC C) x := (Algebra.IsAlgebraic.isAlgebraic (R := KC C) x).isIntegral
    have hKF : IsIntegral (KC C) (algebraMap L F x) := hK.map (IsScalarTower.toAlgHom (KC C) L F)
    exact hKF.tower_top
  have hsum : IsIntegral (FN N) (f * (b : F)) := by
    rw [hfb]
    refine IsIntegral.sum _ fun i _ => ?_
    rw [Algebra.smul_def]
    exact (hconst (c i)).mul (isIntegral_algebraMap (R := FN N) (x := (⟨(a i : F), Subfield.subset_closure (a i).2⟩ : FN N)))
  have hbinv : IsIntegral (FN N) ((b : F)⁻¹) :=
    isIntegral_algebraMap (R := FN N) (x := (⟨(b : F)⁻¹, inv_mem (Subfield.subset_closure b.2)⟩ : FN N))
  have : f = f * (b : F) * (b : F)⁻¹ := by rw [mul_inv_cancel_right₀ hb]
  rw [this]
  exact hsum.mul hbinv

theorem adjoin_range_eq_top (hCmem : ∀ c : L, c ∈ C → algebraMap L F c ∈ N) (hgen : ∀ f : F, ∃ (n : ℕ) (c : Fin n → L) (a : Fin n → N) (b : N),
      (b : F) ≠ 0 ∧ f * (b : F) = ∑ i, c i • ((a i : N) : F)) :
    letI := algKFN C N hCmem; Algebra.adjoin (FN N) (Set.range (algebraMap L F)) = ⊤ := by
  letI := algKFN C N hCmem
  rw [eq_top_iff]
  intro f _
  obtain ⟨n, c, a, b, hb, hfb⟩ := hgen f
  have hmem : f * (b : F) ∈ Algebra.adjoin (FN N) (Set.range (algebraMap L F)) := by
    rw [hfb]
    refine Subalgebra.sum_mem _ fun i _ => ?_
    rw [Algebra.smul_def]
    refine Subalgebra.mul_mem _ (Algebra.subset_adjoin ⟨c i, rfl⟩) ?_
    exact Subalgebra.algebraMap_mem _ (⟨(a i : F), Subfield.subset_closure (a i).2⟩ : FN N)
  have hbinv : (b : F)⁻¹ ∈ Algebra.adjoin (FN N) (Set.range (algebraMap L F)) :=
    Subalgebra.algebraMap_mem _ (⟨(b : F)⁻¹, inv_mem (Subfield.subset_closure b.2)⟩ : FN N)
  have : f = f * (b : F) * (b : F)⁻¹ := by rw [mul_inv_cancel_right₀ hb]
  rw [this]
  exact Subalgebra.mul_mem _ hmem hbinv

end ConstantField

section ResidualA

variable {L : Type*} [Field L] [CharZero L] [IsAlgClosed L] {F : Type*} [Field F] [Algebra L F]

end ResidualA

section Dimension

end Dimension

section Completion

variable {A : Type*} [CommRing A] [IsNoetherianRing A] (I : Ideal A)

end Completion

section Frame

variable {N : Type*} [CommRing N] [IsLocalRing N] [IsNoetherianRing N]
  {R : Type*} [CommRing R] [IsLocalRing R]
  (ι : AdicCompletion (maximalIdeal N) N ≃+* R)

noncomputable def jmap : N →+* R := ι.toRingHom.comp (algebraMap N (AdicCompletion (maximalIdeal N) N))

omit [IsNoetherianRing N] [IsLocalRing R] in
theorem jmap_apply (x : N) : jmap ι x = ι (algebraMap N _ x) := rfl

end Frame

section FrameLD

variable {L : Type*} [Field L] {F : Type*} [Field F] [Algebra L F]

theorem linearIndependent_coe_of_hld (C : Subring L) (N : Subring F)
    (hCmem : ∀ c : L, c ∈ C → algebraMap L F c ∈ N)
    (hld : ∀ (n : ℕ) (c : Fin n → L) (a : Fin n → N), LinearIndependent C c →
      ∑ i, c i • ((a i : N) : F) = 0 → ∀ i, a i = 0)
    {n : ℕ} (b : Fin n → FN N) (hb : letI := algKFN C N hCmem; LinearIndependent (KC C) b) :
    LinearIndependent L (fun i => ((b i : FN N) : F)) := by
  letI := algKFN C N hCmem
  letI := algCK C
  haveI := isScalarTower_CKL C
  classical
  rw [Fintype.linearIndependent_iff]
  intro g hg

  set V : Submodule (KC C) L := Submodule.span (KC C) (Set.range g) with hV
  haveI : FiniteDimensional (KC C) V := FiniteDimensional.span_of_finite _ (Set.finite_range g)
  set r := Module.finrank (KC C) V with hr
  set e := Module.finBasis (KC C) V with he
  have hgV : ∀ i, g i ∈ V := fun i => Submodule.subset_span ⟨i, rfl⟩
  set co : Fin n → Fin r → KC C := fun i k => e.repr ⟨g i, hgV i⟩ k with hco

  set b' : Fin n → F := fun i => ((b i : FN N) : F) with hb'
  set e' : Fin r → F := fun k => algebraMap L F ((e k : V) : L) with he'
  set co' : Fin n → Fin r → F := fun i k => algebraMap L F ((co i k : KC C) : L) with hco'
  have hgi : ∀ i, algebraMap L F (g i) = ∑ k, co' i k * e' k := by
    intro i
    have h1 := e.sum_repr ⟨g i, hgV i⟩
    have h2 := congrArg (fun v : V => algebraMap L F (v : L)) h1
    simp only [Submodule.coe_sum, map_sum] at h2
    rw [← h2]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [hco', he']
    show algebraMap L F (((e.repr ⟨g i, hgV i⟩ k : KC C) : L) * ((e k : V) : L)) = _
    rw [map_mul]

  have hrel : ∑ k, e' k * (∑ i, co' i k * b' i) = 0 := by
    have h1 : ∑ i, g i • b' i = 0 := hg
    simp_rw [Algebra.smul_def, hgi, Finset.sum_mul] at h1
    rw [Finset.sum_comm] at h1
    rw [← h1]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    ring

  set β : Fin r → FN N := fun k => ∑ i, co i k • b i with hβ
  have hβcoe : ∀ k, ((β k : FN N) : F) = ∑ i, co' i k * b' i := by
    intro k
    rw [hβ]
    simp only [AddSubmonoidClass.coe_finsetSum]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [Algebra.smul_def, Subfield.coe_mul]
    rfl

  have hfr : ∀ k, ∃ r₀ s₀ : N, s₀ ≠ 0 ∧ ((β k : FN N) : F) * s₀ = r₀ :=
    fun k => exists_fraction_of_mem_FN N _ (β k).2
  choose rr ss hss hrs using hfr
  set sp : N := ∏ k, ss k with hsp
  have hsp0 : (sp : F) ≠ 0 := by
    rw [hsp, SubmonoidClass.coe_finsetProd]
    exact Finset.prod_ne_zero_iff.mpr fun k _ => fun h => hss k (Subtype.ext h)
  set a : Fin r → N := fun k => rr k * ∏ j ∈ Finset.univ.erase k, ss j with ha
  have hacoe : ∀ k, ((a k : N) : F) = ((β k : FN N) : F) * (sp : F) := by
    intro k
    rw [ha, Subring.coe_mul, ← hrs k, hsp, SubmonoidClass.coe_finsetProd, SubmonoidClass.coe_finsetProd, mul_assoc,
      Finset.mul_prod_erase Finset.univ (fun j => ((ss j : N) : F)) (Finset.mem_univ k)]

  have heind : LinearIndependent C (fun k => ((e k : V) : L)) := by
    have h1 : LinearIndependent (KC C) (fun k => ((e k : V) : L)) :=
      e.linearIndependent.map' V.subtype (Submodule.ker_subtype V)
    refine h1.restrict_scalars ?_
    intro c₁ c₂ h
    have h2 : algebraMap C (KC C) c₁ = algebraMap C (KC C) c₂ := by simpa [Algebra.smul_def] using h
    exact Subtype.ext (congrArg (fun z : KC C => (z : L)) h2)

  have hzero : ∑ k, ((e k : V) : L) • ((a k : N) : F) = 0 := by
    simp_rw [Algebra.smul_def, hacoe, ← mul_assoc, ← Finset.sum_mul]
    simp_rw [hβcoe]
    rw [show (∑ k, algebraMap L F ((e k : V) : L) * ∑ i, co' i k * b' i) = 0 from hrel, zero_mul]
  have ha0 := hld r (fun k => ((e k : V) : L)) a heind hzero

  have hβ0 : ∀ k, β k = 0 := by
    intro k
    have h1 : ((β k : FN N) : F) * (sp : F) = 0 := by rw [← hacoe, ha0 k]; rfl
    have h2 : ((β k : FN N) : F) = 0 := (mul_eq_zero.mp h1).resolve_right hsp0
    exact Subtype.ext h2
  rw [Fintype.linearIndependent_iff] at hb
  have hco0 : ∀ i k, co i k = 0 := fun i k => hb (fun i => co i k) (hβ0 k) i
  intro i
  apply (algebraMap L F).injective
  rw [hgi, map_zero]
  refine Finset.sum_eq_zero fun k _ => ?_
  show algebraMap L F ((co i k : KC C) : L) * e' k = 0
  rw [hco0 i k]
  simp

theorem finite_residueField_place [IsAlgClosed L] [CharZero L] [IsCurveOver L F] [Algebra.EssFiniteType L F]
    (C : Subring L) (N : Subring F)
    (hCmem : ∀ c : L, c ∈ C → algebraMap L F c ∈ N)
    (hld : ∀ (n : ℕ) (c : Fin n → L) (a : Fin n → N), LinearIndependent C c →
      ∑ i, c i • ((a i : N) : F) = 0 → ∀ i, a i = 0)
    (x : N) (hx : Transcendental L (x : F))
    (P₀ : letI := algKFN C N hCmem; Place (KC C) (FN N)) :
    letI := algKFN C N hCmem; Module.Finite (KC C) P₀.ResidueField := by
  letI := algKFN C N hCmem
  haveI := isScalarTower_KFN C N hCmem
  obtain ⟨t, ht, hfd, -⟩ := IsCurveOver.exists_separating_transcendental (K := L) (F := F)
  haveI := hfd
  haveI hfx : FiniteDimensional L⟮(x : F)⟯ F := AlgebraicCurve.finiteDimensional_adjoin_of_transcendental t hx
  set x₀ : FN N := ⟨x, Subfield.subset_closure x.2⟩ with hx₀
  have hx₀t : Transcendental (KC C) x₀ := by
    intro halg
    apply hx
    have h1 : IsAlgebraic (KC C) ((x₀ : FN N) : F) := halg.algebraMap
    exact h1.extendScalars (algebraMap (KC C) L).injective
  haveI hfx' : FiniteDimensional L⟮algebraMap (FN N) F x₀⟯ F := hfx
  haveI : FiniteDimensional (KC C)⟮x₀⟯ (FN N) :=
    IntermediateField.finiteDimensional_adjoin_of_linearDisjoint_of_transcendental (K₀ := KC C) (L := L)
      (F₀ := FN N) (F := F) (fun n b hb => linearIndependent_coe_of_hld C N hCmem hld b hb) x₀ hx₀t
  have hdeg := AlgebraicCurve.Place.deg_ne_zero_of_finiteDimensional_adjoin (K := KC C) (F := FN N) x₀ hx₀t P₀
  exact Module.finite_of_finrank_pos (Nat.pos_of_ne_zero hdeg)

end FrameLD

section Glue

variable {L : Type*} [Field L] {F : Type*} [Field F] [Algebra L F]

theorem evalAt_eq_zero_iff (P : Place L F) (hP : P.IsRational) {g : F} (hg : g ∈ P.toValuationSubring) :
    P.evalAt g = 0 ↔ (⟨g, hg⟩ : P.toValuationSubring) ∈ maximalIdeal P.toValuationSubring := by
  rw [← IsLocalRing.residue_eq_zero_iff, ← P.algebraMap_evalAt hP hg]
  constructor
  · intro h; rw [h, map_zero]
  · intro h
    exact (algebraMap L P.ResidueField).injective (by rw [h, map_zero])

variable (N : Subring F) (P : Place L F) (h : ∀ g : F, g ∈ N → g ∈ P.toValuationSubring)
  {F₀ : Subfield F} (O₀ : ValuationSubring F₀)
  (hO₀ : ∀ x : F₀, x ∈ O₀ ↔ (x : F) ∈ P.toValuationSubring) (hN : (N : Set F) ⊆ F₀)

end Glue

section Reduced

variable {L : Type*} [Field L] [CharZero L] [IsAlgClosed L] {F : Type*} [Field F] [Algebra L F]

end Reduced

end R1AF8D2b

namespace InjAux

open AlgebraicCurve AlgebraicCurve.GaussReduction

variable {K' F' : Type*} [Field K'] [Field F'] [Algebra K' F']

theorem evalAt_add_of_mem (v : Place K' F') (hv : v.IsRational) {f g : F'}
    (hf : f ∈ v.toValuationSubring) (hg : g ∈ v.toValuationSubring) :
    v.evalAt (f + g) = v.evalAt f + v.evalAt g := by
  apply v.algebraMap_residueField_injective
  rw [map_add, v.algebraMap_evalAt hv (add_mem hf hg), v.algebraMap_evalAt hv hf,
    v.algebraMap_evalAt hv hg, ← map_add]
  rfl

theorem evalAt_neg_of_mem (v : Place K' F') (hv : v.IsRational) {f : F'} (hf : f ∈ v.toValuationSubring) :
    v.evalAt (-f) = -v.evalAt f := by
  apply v.algebraMap_residueField_injective
  rw [map_neg, v.algebraMap_evalAt hv (neg_mem hf), v.algebraMap_evalAt hv hf, ← map_neg]
  rfl

theorem inv_mem_of_evalAt_ne_zero (v : Place K' F') (hv : v.IsRational) {f : F'} (hf : f ∈ v.toValuationSubring)
    (h : v.evalAt f ≠ 0) : f⁻¹ ∈ v.toValuationSubring := by
  rcases v.toValuationSubring.mem_or_inv_mem f with hmem | hmem
  ·
    by_cases hu : IsUnit (⟨f, hf⟩ : v.toValuationSubring)
    · obtain ⟨u, hu⟩ := hu
      have hval : (((u⁻¹ : (v.toValuationSubring)ˣ) : v.toValuationSubring) : F') = f⁻¹ := by
        have h2 := congrArg (fun w : v.toValuationSubring => (w : F')) u.inv_mul
        rw [hu] at h2
        simp only [OneMemClass.coe_one] at h2
        exact eq_inv_of_mul_eq_one_left h2
      rw [← hval]; exact SetLike.coe_mem _
    · exfalso
      apply h
      have hmax : (⟨f, hf⟩ : v.toValuationSubring) ∈ maximalIdeal v.toValuationSubring :=
        (IsLocalRing.mem_maximalIdeal _).mpr hu
      rw [R1AF8D2b.evalAt_eq_zero_iff v hv hf]
      exact hmax
  · exact hmem

end InjAux

end

open AlgebraicCurve IsLocalRing ModularCurve ModularCurve.UVCrossingModel R1AF8D2b

namespace SurjAux

variable {L : Type*} [Field L] {F : Type*} [Field F] [Algebra L F]

theorem exists_place_of_prime
    (𝒩₀ : Subring F) [IsLocalRing ↥𝒩₀] [IsNoetherianRing ↥𝒩₀]
    (C : Subring L) (hCmem : ∀ c : L, c ∈ C → algebraMap L F c ∈ 𝒩₀)
    {W : Type*} [CommRing W] [IsDomain W] [IsDiscreteValuationRing W] [IsAdicComplete (maximalIdeal W) W]
    (π : W) (hπ : Irreducible π) (E : ℕ) (hE : 1 ≤ E)
    (ι : AdicCompletion (maximalIdeal ↥𝒩₀) ↥𝒩₀ ≃+* UVCrossingModel W (π ^ E))
    (𝔭 : Ideal ↥𝒩₀) [𝔭.IsPrime] (h𝔭0 : 𝔭 ≠ ⊥) (h𝔭m : 𝔭 ≠ maximalIdeal ↥𝒩₀)
    (hC𝔭 : ∀ c : ↥C, c ≠ 0 → (⟨algebraMap L F (c : L), hCmem c c.2⟩ : ↥𝒩₀) ∉ 𝔭) :
    letI := algKFN C 𝒩₀ hCmem
    ∃ v : Place (KC C) (FN 𝒩₀), (∀ x : FN 𝒩₀,
      x ∈ v.toValuationSubring ↔ ∃ r s : ↥𝒩₀, s ∉ 𝔭 ∧ (x : F) * (s : F) = (r : F)) ∧
      ∃ e : Localization.AtPrime 𝔭 ≃+* ↥v.toValuationSubring,
        ∀ r : ↥𝒩₀, (((e (algebraMap ↥𝒩₀ (Localization.AtPrime 𝔭) r) : ↥v.toValuationSubring) : ↥(FN 𝒩₀)) : F) = (r : F) := by
  classical
  letI := algKFN C 𝒩₀ hCmem

  haveI : IsIntegrallyClosed ↥𝒩₀ :=
    IsLocalRing.isIntegrallyClosed_of_ringEquiv_adicCompletion_uvCrossingModel π hπ E hE ι
  have hdim : ringKrullDim ↥𝒩₀ ≤ 2 := by
    rw [← IsLocalRing.ringKrullDim_adicCompletion_maximalIdeal_eq ↥𝒩₀, ringKrullDim_eq_of_ringEquiv ι]
    exact ModularCurve.UVCrossingModel.ringKrullDim_le_two π hπ E hE
  have hnotmax : ¬ 𝔭.IsMaximal := fun hmax => h𝔭m (IsLocalRing.eq_maximalIdeal hmax)
  have hht : 𝔭.height = 1 := Ideal.height_eq_one_of_ne_bot_of_not_isMaximal_of_ringKrullDim_le_two hdim 𝔭 h𝔭0 hnotmax
  haveI hDVR : IsDiscreteValuationRing (Localization.AtPrime 𝔭) :=
    Localization.AtPrime.isDiscreteValuationRing_of_height_eq_one 𝔭 hht

  let g : ↥𝒩₀ →+* ↥(FN 𝒩₀) := (𝒩₀.subtype).codRestrict (FN 𝒩₀).toSubring (fun x => Subfield.subset_closure x.2)
  have hg : ∀ x : ↥𝒩₀, ((g x : ↥(FN 𝒩₀)) : F) = (x : F) := fun x => rfl
  have hginj : Function.Injective g := fun a b h => Subtype.ext (by
    have h' := congrArg (fun z : ↥(FN 𝒩₀) => (z : F)) h; exact h')
  have hgunit : ∀ s : 𝔭.primeCompl, IsUnit (g s) := by
    intro s
    apply isUnit_iff_ne_zero.mpr
    intro h0
    have : (s : ↥𝒩₀) = 0 := hginj (by rw [h0, map_zero])
    exact s.2 (this.symm ▸ 𝔭.zero_mem)
  let ψ : Localization.AtPrime 𝔭 →+* ↥(FN 𝒩₀) := IsLocalization.lift (M := 𝔭.primeCompl) hgunit
  have hψalg : ∀ r : ↥𝒩₀, ψ (algebraMap ↥𝒩₀ (Localization.AtPrime 𝔭) r) = g r :=
    fun r => IsLocalization.lift_eq (M := 𝔭.primeCompl) hgunit r
  have hψmk : ∀ (r : ↥𝒩₀) (s : 𝔭.primeCompl), ψ (IsLocalization.mk' _ r s) * g s = g r := by
    intro r s
    rw [← hψalg s, ← map_mul, IsLocalization.mk'_spec, hψalg]
  have hψinj : Function.Injective ψ := by
    refine (IsLocalization.lift_injective_iff (M := 𝔭.primeCompl) hgunit).mpr ?_
    intro a b
    constructor
    · intro h
      exact congrArg g (IsLocalization.injective (Localization.AtPrime 𝔭) 𝔭.primeCompl_le_nonZeroDivisors h)
    · intro h; rw [hginj h]

  have hrange : ∀ x : ↥(FN 𝒩₀), x ∈ ψ.range ↔ ∃ r s : ↥𝒩₀, s ∉ 𝔭 ∧ (x : F) * (s : F) = (r : F) := by
    intro x
    constructor
    · rintro ⟨d, rfl⟩
      obtain ⟨⟨r, s⟩, rfl⟩ := IsLocalization.mk'_surjective 𝔭.primeCompl d
      refine ⟨r, s, s.2, ?_⟩
      have h1 := congrArg (fun z : ↥(FN 𝒩₀) => (z : F)) (hψmk r s)
      simpa only [Subfield.coe_mul, MulMemClass.coe_mul, hg] using h1
    · rintro ⟨r, s, hs, hxs⟩
      refine ⟨IsLocalization.mk' _ r (⟨s, hs⟩ : 𝔭.primeCompl), ?_⟩
      have h1 := hψmk r ⟨s, hs⟩
      have hgs : (g (⟨s, hs⟩ : 𝔭.primeCompl) : ↥(FN 𝒩₀)) ≠ 0 := (hgunit ⟨s, hs⟩).ne_zero
      apply mul_right_cancel₀ hgs
      rw [h1]
      apply Subtype.ext
      show ((r : ↥𝒩₀) : F) = (x : F) * (s : F)
      exact hxs.symm
  have hfrac := exists_fraction_of_mem_FN 𝒩₀

  let O₀ : ValuationSubring ↥(FN 𝒩₀) :=
    { ψ.range with
      mem_or_inv_mem' := fun x => by
        obtain ⟨r₀, s₀, hs₀, hx⟩ := hfrac (x : F) x.2
        have hxF : x * g s₀ = g r₀ := Subtype.ext hx
        have hgs₀ : g s₀ ≠ 0 := fun h0 => hs₀ (hginj (by rw [h0, map_zero]))
        obtain ⟨c, hc⟩ := ValuationRing.cond (algebraMap ↥𝒩₀ (Localization.AtPrime 𝔭) r₀)
          (algebraMap ↥𝒩₀ (Localization.AtPrime 𝔭) s₀)
        rcases hc with hc | hc
        ·
          right
          have h1 : g r₀ * ψ c = g s₀ := by rw [← hψalg r₀, ← map_mul, hc, hψalg]
          have hgr₀ : g r₀ ≠ 0 := by
            intro h0; rw [h0, zero_mul] at h1; exact hgs₀ h1.symm
          refine ⟨c, ?_⟩
          show ψ c = x⁻¹
          have hx0 : x ≠ 0 := by intro h0; rw [h0, zero_mul] at hxF; exact hgr₀ hxF.symm
          have h2 : x * (g r₀ * ψ c) = g r₀ := by rw [h1, hxF]
          have h3 : x * ψ c = 1 := by
            apply mul_right_cancel₀ hgr₀
            rw [one_mul, mul_assoc, mul_comm (ψ c), h2]
          exact (eq_inv_of_mul_eq_one_right h3)
        ·
          left
          refine ⟨c, ?_⟩
          show ψ c = x
          have h1 : g s₀ * ψ c = g r₀ := by rw [← hψalg s₀, ← map_mul, hc, hψalg]
          apply mul_right_cancel₀ hgs₀
          rw [hxF, ← h1, mul_comm] }
  have hO₀mem : ∀ x : ↥(FN 𝒩₀), x ∈ O₀ ↔ x ∈ ψ.range := fun x => Iff.rfl

  have hsurjR : Function.Surjective (ψ.rangeRestrict) := ψ.rangeRestrict_surjective
  have hbijR : Function.Bijective (ψ.rangeRestrict) :=
    ⟨fun a b h => hψinj (congrArg Subtype.val h), hsurjR⟩
  refine ⟨{ toValuationSubring := O₀, algebraMap_mem' := ?_, ne_top' := ?_, isPrincipalIdealRing' := ?_ },
    fun x => (hO₀mem x).trans (hrange x), RingEquiv.ofBijective ψ.rangeRestrict hbijR, fun r => ?_⟩

  ·
    intro k
    rw [hO₀mem, hrange]
    obtain ⟨y, hy, w, hw, hyw⟩ := Subfield.mem_closure_iff.mp k.2
    rw [Subring.closure_eq] at hy hw
    by_cases hw0 : w = 0
    · refine ⟨0, 1, fun h1 => (Ideal.ne_top_iff_one 𝔭).mp (Ideal.IsPrime.ne_top inferInstance) h1, ?_⟩
      have hk0 : (k : L) = 0 := by rw [← hyw, hw0, div_zero]
      show algebraMap L F (k : L) * ((1 : ↥𝒩₀) : F) = ((0 : ↥𝒩₀) : F)
      rw [hk0, map_zero, zero_mul]; rfl
    · refine ⟨⟨algebraMap L F y, hCmem y hy⟩, ⟨algebraMap L F w, hCmem w hw⟩,
        hC𝔭 ⟨w, hw⟩ (fun h => hw0 (congrArg Subtype.val h)), ?_⟩
      show algebraMap L F (k : L) * algebraMap L F w = algebraMap L F y
      rw [← map_mul, ← hyw, div_mul_cancel₀ y hw0]
  ·
    obtain ⟨p, hp𝔭, hp0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot h𝔭0
    intro htop
    have hmem : (g p)⁻¹ ∈ O₀ := htop.symm ▸ ValuationSubring.mem_top _
    rw [hO₀mem, hrange] at hmem
    obtain ⟨r, s, hs, hrs⟩ := hmem
    apply hs
    have hpF : ((p : ↥𝒩₀) : F) ≠ 0 := fun h => hp0 (Subtype.ext h)
    have hsr : (s : F) = (p : F) * (r : F) := by
      have h1 : (((g p)⁻¹ : ↥(FN 𝒩₀)) : F) = ((p : ↥𝒩₀) : F)⁻¹ := rfl
      rw [h1] at hrs
      field_simp at hrs
      linear_combination hrs
    have : s = p * r := Subtype.ext (by push_cast; exact hsr)
    rw [this]
    exact Ideal.mul_mem_right _ _ hp𝔭
  ·
    exact IsPrincipalIdealRing.of_surjective ψ.rangeRestrict hsurjR
  ·
    show ((ψ (algebraMap ↥𝒩₀ (Localization.AtPrime 𝔭) r) : ↥(FN 𝒩₀)) : F) = (r : F)
    rw [hψalg]
    exact hg r

end SurjAux

open AlgebraicCurve IsLocalRing ModularCurve ModularCurve.UVCrossingModel R1AF8D2b InjAux AlgebraicCurve.GaussReduction
open scoped IntermediateField

set_option maxHeartbeats 6400000 in
set_option synthInstance.maxHeartbeats 320000 in

theorem solution
    {L : Type*} [Field L] [IsAlgClosed L] [CharZero L] (A : ValuationSubring L) {F : Type*} [Field F] [Algebra L F]
    [IsCurveOver L F] [Algebra.EssFiniteType L F]

    (S : Set (Place L F))
    (hrat : ∀ P ∈ S, P.IsRational)
    (𝒩₀ : Subring F) [IsLocalRing ↥𝒩₀] [IsNoetherianRing ↥𝒩₀]

    (hS : ∀ P : Place L F, P ∈ S ↔
      (∀ f : F, f ∈ 𝒩₀ → f ∈ P.toValuationSubring) ∧
      (∀ f : ↥𝒩₀, ¬ IsUnit f → ∃ h : P.evalAt (f : F) ∈ A, (⟨_, h⟩ : ↥A) ∈ maximalIdeal ↥A))

    (hgen : ∀ f : F, ∃ (n : ℕ) (c : Fin n → L) (a : Fin n → ↥𝒩₀) (b : ↥𝒩₀),
      (b : F) ≠ 0 ∧ f * (b : F) = ∑ i, c i • ((a i : ↥𝒩₀) : F))

    (C : Subring L) (hC : ∀ c : L, c ∈ C → c ∈ A)
    (hCmem : ∀ c : L, c ∈ C → algebraMap L F c ∈ 𝒩₀)
    (ϖ : ↥C)
    (hϖ : ∀ d : ↥C, IsLocalRing.residue A ⟨(d : L), hC d d.2⟩ = 0 ↔ ∃ d' : ↥C, d = ϖ * d')
    (hϖ0 : ((ϖ : ↥C) : L) ≠ 0)
    [IsDomain ↥C] [IsDiscreteValuationRing ↥C]
    (halg : ∀ a : L, a ∈ A → IsAlgebraic ↥C a)

    (hld : ∀ (n : ℕ) (c : Fin n → L) (a : Fin n → ↥𝒩₀), LinearIndependent ↥C c →
      ∑ i, c i • ((a i : ↥𝒩₀) : F) = 0 → ∀ i, a i = 0)
    (hrk : ∀ a b : ↥A, a ∈ maximalIdeal ↥A → b ≠ 0 → ∃ n : ℕ, b ∣ a ^ n)
    (hres : ∀ g : ↥𝒩₀, ∃ o : ↥C, ¬ IsUnit (g - ⟨algebraMap L F (o : L), hCmem o o.2⟩))

    {W : Type*} [CommRing W] [IsDomain W] [IsDiscreteValuationRing W] [IsAdicComplete (maximalIdeal W) W]
    (π : W) (hπ : Irreducible π)
    (σ : W →+* AdicCompletion (maximalIdeal ↥𝒩₀) ↥𝒩₀)
    (hσπ : σ π = algebraMap ↥𝒩₀ (AdicCompletion (maximalIdeal ↥𝒩₀) ↥𝒩₀) ⟨algebraMap L F (ϖ : L), hCmem ϖ ϖ.2⟩)
    (E : ℕ) (hE : 1 ≤ E)
    (ι : AdicCompletion (maximalIdeal ↥𝒩₀) ↥𝒩₀ ≃+* UVCrossingModel W (π ^ E))
    (hconst : ∀ o : W, ι (σ o) = const (π ^ E) o)
    (𝔭 : Ideal ↥𝒩₀) [𝔭.IsPrime] (h𝔭0 : 𝔭 ≠ ⊥) (h𝔭ϖ : (⟨algebraMap L F (ϖ : L), hCmem ϖ ϖ.2⟩ : ↥𝒩₀) ∉ 𝔭)
    (φ : (↥𝒩₀ ⧸ 𝔭) →+* ↥A)
    (hφ : ∀ c : ↥C, φ (Ideal.Quotient.mk 𝔭 ⟨algebraMap L F (c : L), hCmem c c.2⟩) = ⟨(c : L), hC c c.2⟩) :
    ∃ P : Place L F, P ∈ S ∧ (∀ g : ↥𝒩₀, P.evalAt (g : F) = 0 ↔ g ∈ 𝔭) ∧
      ∀ g : ↥𝒩₀, P.evalAt (g : F) = ((φ (Ideal.Quotient.mk 𝔭 g) : ↥A) : L) := by
  classical
  letI := algKFN C 𝒩₀ hCmem
  haveI := isScalarTower_KFN C 𝒩₀ hCmem

  obtain ⟨hRdom, hRloc, -⟩ :=
    ModularCurve.UVCrossingModel.isIntegrallyClosed_of_uniformizer_pow_of_isAdicComplete π hπ E hE
  haveI := hRdom
  haveI := hRloc

  have hjϖ : jmap ι ⟨algebraMap L F (ϖ : L), hCmem ϖ ϖ.2⟩ = const (π ^ E) π := by rw [jmap_apply, ← hσπ, hconst]
  have hϖmax : (⟨algebraMap L F (ϖ : L), hCmem ϖ ϖ.2⟩ : ↥𝒩₀) ∈ maximalIdeal ↥𝒩₀ :=
    mem_maximalIdeal_of_not_isUnit_map 𝒩₀ (jmap ι) _ (by rw [hjϖ]; exact not_isUnit_const_pow π hπ.not_isUnit E hE)
  have h𝔭m : 𝔭 ≠ maximalIdeal ↥𝒩₀ := fun heq => h𝔭ϖ (heq ▸ hϖmax)

  have habove : ∀ Q : Ideal ↥𝒩₀, Q.IsPrime → 𝔭 ≤ Q → Q ≠ 𝔭 → Q = maximalIdeal ↥𝒩₀ := by
    intro Q hQ hle hne
    by_contra hQm
    exact h𝔭0 (IsLocalRing.eq_bot_of_lt_of_ne_maximalIdeal_of_ringKrullDim_le_two (B := ↥𝒩₀) ι
      (ModularCurve.UVCrossingModel.ringKrullDim_le_two π hπ E hE) 𝔭 Q inferInstance hQ hQm
      (lt_of_le_of_ne hle (Ne.symm hne)))

  let φC : ↥C →+* ↥𝒩₀ :=
    { toFun := fun c => ⟨algebraMap L F (c : L), hCmem c c.2⟩
      map_one' := Subtype.ext (by simp)
      map_mul' := fun a b => Subtype.ext (by simp)
      map_zero' := Subtype.ext (by simp)
      map_add' := fun a b => Subtype.ext (by simp) }
  have hφC : ∀ c : ↥C, φC c = ⟨algebraMap L F (c : L), hCmem c c.2⟩ := fun c => rfl
  have hresϖ : IsLocalRing.residue ↥A ⟨(ϖ : L), hC ϖ ϖ.2⟩ = 0 := (hϖ ϖ).mpr ⟨1, (mul_one ϖ).symm⟩
  have hϖmA : (⟨(ϖ : L), hC ϖ ϖ.2⟩ : ↥A) ∈ maximalIdeal ↥A := (IsLocalRing.residue_eq_zero_iff _).mp hresϖ

  have hkerφ : ∀ g : ↥𝒩₀, φ (Ideal.Quotient.mk 𝔭 g) = 0 ↔ g ∈ 𝔭 := by
    intro g
    constructor
    · intro hg
      by_contra hg𝔭

      set Q : Ideal ↥𝒩₀ := RingHom.ker (φ.comp (Ideal.Quotient.mk 𝔭)) with hQ
      have hQp : Q.IsPrime := RingHom.ker_isPrime _
      have h𝔭Q : 𝔭 ≤ Q := fun x hx => by
        rw [hQ, RingHom.mem_ker, RingHom.comp_apply, Ideal.Quotient.eq_zero_iff_mem.mpr hx, map_zero]
      have hgQ : g ∈ Q := by rw [hQ, RingHom.mem_ker, RingHom.comp_apply]; exact hg
      have hQne : Q ≠ 𝔭 := fun heq => hg𝔭 (heq ▸ hgQ)
      have hQm := habove Q hQp h𝔭Q hQne
      have hϖQ : (⟨algebraMap L F (ϖ : L), hCmem ϖ ϖ.2⟩ : ↥𝒩₀) ∈ Q := hQm ▸ hϖmax
      rw [hQ, RingHom.mem_ker, RingHom.comp_apply, hφ ϖ] at hϖQ
      exact hϖ0 (congrArg Subtype.val hϖQ)
    · intro hg
      rw [Ideal.Quotient.eq_zero_iff_mem.mpr hg, map_zero]
  have hlocφ : ∀ g : ↥𝒩₀, g ∈ maximalIdeal ↥𝒩₀ → φ (Ideal.Quotient.mk 𝔭 g) ∈ maximalIdeal ↥A := by
    intro g hg
    set Q : Ideal ↥𝒩₀ := (maximalIdeal ↥A).comap (φ.comp (Ideal.Quotient.mk 𝔭)) with hQ
    have hQp : Q.IsPrime := Ideal.comap_isPrime _ _
    have h𝔭Q : 𝔭 ≤ Q := fun x hx => by
      rw [hQ, Ideal.mem_comap, RingHom.comp_apply, Ideal.Quotient.eq_zero_iff_mem.mpr hx, map_zero]
      exact Ideal.zero_mem _
    have hϖQ : (⟨algebraMap L F (ϖ : L), hCmem ϖ ϖ.2⟩ : ↥𝒩₀) ∈ Q := by
      rw [hQ, Ideal.mem_comap, RingHom.comp_apply, hφ ϖ]; exact hϖmA
    have hQne : Q ≠ 𝔭 := fun heq => h𝔭ϖ (heq ▸ hϖQ)
    have hQm := habove Q hQp h𝔭Q hQne
    have : g ∈ Q := hQm ▸ hg
    rw [hQ, Ideal.mem_comap, RingHom.comp_apply] at this
    exact this
  have hC𝔭 : ∀ c : ↥C, c ≠ 0 → (⟨algebraMap L F (c : L), hCmem c c.2⟩ : ↥𝒩₀) ∉ 𝔭 := by
    intro c hc hmem
    have h0 := (hkerφ _).mpr hmem
    rw [hφ c] at h0
    have h1 : ((c : ↥C) : L) = 0 := congrArg Subtype.val h0
    exact hc (Subtype.ext (by rw [h1]; rfl))

  obtain ⟨v, hvmem, e, he⟩ := SurjAux.exists_place_of_prime 𝒩₀ C hCmem π hπ E hE ι 𝔭 h𝔭0 h𝔭m hC𝔭

  have hρmem : ∀ g : ↥𝒩₀, ((e (algebraMap ↥𝒩₀ (Localization.AtPrime 𝔭) g) : ↥v.toValuationSubring) : ↥(FN 𝒩₀)) =
      ⟨(g : F), Subfield.subset_closure g.2⟩ := fun g => Subtype.ext (he g)
  have hNO : ∀ g : ↥𝒩₀, (⟨(g : F), Subfield.subset_closure g.2⟩ : ↥(FN 𝒩₀)) ∈ v.toValuationSubring := by
    intro g
    have := (e (algebraMap ↥𝒩₀ (Localization.AtPrime 𝔭) g)).2
    rw [hρmem g] at this
    exact this

  let jφ : ↥𝒩₀ →+* L := (A.subtype).comp (φ.comp (Ideal.Quotient.mk 𝔭))
  have hjφ : ∀ g : ↥𝒩₀, jφ g = ((φ (Ideal.Quotient.mk 𝔭 g) : ↥A) : L) := fun g => rfl
  have hunits : ∀ s : 𝔭.primeCompl, IsUnit (jφ s) := by
    intro s
    apply isUnit_iff_ne_zero.mpr
    intro h0
    apply s.2
    apply (hkerφ s).mp
    apply Subtype.ext
    rw [hjφ] at h0
    exact h0
  let χ : Localization.AtPrime 𝔭 →+* L := IsLocalization.lift (M := 𝔭.primeCompl) hunits
  have hχalg : ∀ r : ↥𝒩₀, χ (algebraMap ↥𝒩₀ (Localization.AtPrime 𝔭) r) = jφ r :=
    fun r => IsLocalization.lift_eq (M := 𝔭.primeCompl) hunits r
  let σ₀ : ↥v.toValuationSubring →+* L := χ.comp e.symm.toRingHom
  have hσ₀e : ∀ d, σ₀ (e d) = χ d := fun d => by
    show χ (e.symm (e d)) = χ d
    rw [RingEquiv.symm_apply_apply]
  have hσ₀ρ : ∀ g : ↥𝒩₀, σ₀ (e (algebraMap ↥𝒩₀ (Localization.AtPrime 𝔭) g)) = ((φ (Ideal.Quotient.mk 𝔭 g) : ↥A) : L) :=
    fun g => by rw [hσ₀e, hχalg, hjφ]
  have hkill : ∀ x ∈ maximalIdeal ↥v.toValuationSubring, σ₀ x = 0 := by
    intro x hx
    have hd : e.symm x ∈ maximalIdeal (Localization.AtPrime 𝔭) := by
      rw [IsLocalRing.mem_maximalIdeal, mem_nonunits_iff] at hx ⊢
      intro hu
      apply hx
      have := hu.map e
      rwa [RingEquiv.apply_symm_apply] at this
    rw [← Localization.AtPrime.map_eq_maximalIdeal] at hd
    have h1 : χ (e.symm x) ∈ Ideal.map χ (Ideal.map (algebraMap ↥𝒩₀ (Localization.AtPrime 𝔭)) 𝔭) :=
      Ideal.mem_map_of_mem _ hd
    rw [Ideal.map_map] at h1
    have hbot : Ideal.map (χ.comp (algebraMap ↥𝒩₀ (Localization.AtPrime 𝔭))) 𝔭 = ⊥ := by
      rw [Ideal.map_eq_bot_iff_le_ker]
      intro g hg
      rw [RingHom.mem_ker, RingHom.comp_apply, hχalg, hjφ]
      have : φ (Ideal.Quotient.mk 𝔭 g) = 0 := (hkerφ g).mpr hg
      rw [this]; rfl
    rw [hbot, Ideal.mem_bot] at h1
    exact h1
  let σr : v.ResidueField →+* L := Ideal.Quotient.lift (maximalIdeal ↥v.toValuationSubring) σ₀ hkill
  have hσr : ∀ x : ↥v.toValuationSubring, σr (IsLocalRing.residue _ x) = σ₀ x :=
    fun x => Ideal.Quotient.lift_mk _ _ _

  have hσK : ∀ k : ↥(KC C), σr (algebraMap (↥(KC C)) v.ResidueField k) = (k : L) := by
    intro k
    have halg : algebraMap (↥(KC C)) v.ResidueField k =
        IsLocalRing.residue _ (algebraMap (↥(KC C)) (↥v.toValuationSubring) k) := rfl
    rw [halg, hσr]
    obtain ⟨y, hy, w, hw, hyw⟩ := Subfield.mem_closure_iff.mp k.2
    rw [Subring.closure_eq] at hy hw
    by_cases hw0 : w = 0
    · have hk0 : k = 0 := Subtype.ext (by rw [← hyw, hw0, div_zero]; rfl)
      rw [hk0, map_zero, map_zero]; rfl
    ·
      set ρy := e (algebraMap ↥𝒩₀ (Localization.AtPrime 𝔭) ⟨algebraMap L F y, hCmem y hy⟩) with hρy
      set ρw := e (algebraMap ↥𝒩₀ (Localization.AtPrime 𝔭) ⟨algebraMap L F w, hCmem w hw⟩) with hρw
      have hwunit : IsUnit ρw := by
        rw [hρw]
        refine (IsUnit.map e) ?_
        exact (IsLocalization.AtPrime.isUnit_to_map_iff (Localization.AtPrime 𝔭) 𝔭 _).mpr
          (hC𝔭 ⟨w, hw⟩ (fun h => hw0 (congrArg Subtype.val h)))
      obtain ⟨uw, huw⟩ := hwunit
      have hkeq : algebraMap (↥(KC C)) (↥v.toValuationSubring) k = ρy * ((uw⁻¹ : (↥v.toValuationSubring)ˣ) : ↥v.toValuationSubring) := by

        apply Subtype.ext; apply Subtype.ext
        have h1 : (((ρy : ↥v.toValuationSubring) : ↥(FN 𝒩₀)) : F) = algebraMap L F y := by rw [hρy, he]
        have h2 : (((ρw : ↥v.toValuationSubring) : ↥(FN 𝒩₀)) : F) = algebraMap L F w := by rw [hρw, he]
        have h3 : ((((uw⁻¹ : (↥v.toValuationSubring)ˣ) : ↥v.toValuationSubring) : ↥(FN 𝒩₀)) : F) = (algebraMap L F w)⁻¹ := by
          have h4 := congrArg (fun z : ↥v.toValuationSubring => ((z : ↥(FN 𝒩₀)) : F)) uw.inv_mul
          rw [huw] at h4
          simp only [MulMemClass.coe_mul, OneMemClass.coe_one, Subfield.coe_mul, Subfield.coe_one, h2] at h4
          exact eq_inv_of_mul_eq_one_left h4
        show algebraMap L F (k : L) = _
        rw [MulMemClass.coe_mul, Subfield.coe_mul, h1, h3, ← hyw, map_div₀, div_eq_mul_inv]
      rw [hkeq, map_mul, hρy, hσ₀ρ, hφ ⟨y, hy⟩]
      have hσw : σ₀ ρw = w := by rw [hρw, hσ₀ρ, hφ ⟨w, hw⟩]
      have hσinv : σ₀ ((uw⁻¹ : (↥v.toValuationSubring)ˣ) : ↥v.toValuationSubring) = w⁻¹ := by
        have h4 := congrArg σ₀ uw.inv_mul
        rw [map_mul, map_one, huw, hσw] at h4
        exact eq_inv_of_mul_eq_one_left h4
      rw [hσinv, ← hyw, div_eq_mul_inv]
  let σ : v.ResidueField →ₐ[↥(KC C)] L :=
    { toRingHom := σr, commutes' := fun k => hσK k }

  obtain ⟨t, htt, hfdt, hsept⟩ := IsCurveOver.exists_separating_transcendental (K := L) (F := F)
  have hsepx : ∃ x : F, FiniteDimensional (↥L⟮x⟯) F ∧ Algebra.IsSeparable (↥L⟮x⟯) F := ⟨t, hfdt, hsept⟩
  have hgenIF : IntermediateField.adjoin L (Set.range (algebraMap (↥(FN 𝒩₀)) F)) = ⊤ := by
    rw [eq_top_iff]
    intro f _
    obtain ⟨n, c, a, b, hb, hfb⟩ := hgen f
    have hmem : f * (b : F) ∈ IntermediateField.adjoin L (Set.range (algebraMap (↥(FN 𝒩₀)) F)) := by
      rw [hfb]
      refine sum_mem fun i _ => ?_
      rw [Algebra.smul_def]
      refine mul_mem (algebraMap_mem _ (c i)) ?_
      exact IntermediateField.subset_adjoin _ _ ⟨⟨(a i : F), Subfield.subset_closure (a i).2⟩, rfl⟩
    have hbmem : (b : F) ∈ IntermediateField.adjoin L (Set.range (algebraMap (↥(FN 𝒩₀)) F)) :=
      IntermediateField.subset_adjoin _ _ ⟨⟨(b : F), Subfield.subset_closure b.2⟩, rfl⟩
    have : f = f * (b : F) * ((b : F))⁻¹ := by rw [mul_inv_cancel_right₀ hb]
    rw [this]
    exact mul_mem hmem (inv_mem hbmem)
  have hLD : ∀ (n : ℕ) (f : Fin n → ↥(FN 𝒩₀)) (c : Fin n → L), LinearIndependent (↥(KC C)) f →
      ∑ i, algebraMap L F (c i) * algebraMap (↥(FN 𝒩₀)) F (f i) = 0 → ∀ i, c i = 0 := by
    intro n f c hf hsum i
    have hli := linearIndependent_coe_of_hld C 𝒩₀ hCmem hld f hf
    have := (Fintype.linearIndependent_iff.mp hli) c (by
      (simp only [Algebra.smul_def] at hsum ⊢; exact hsum)) i
    exact this

  obtain ⟨p, hp𝔭, hp0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot h𝔭0
  have hptr : Transcendental L ((p : ↥𝒩₀) : F) := by
    intro halgp
    obtain ⟨cst, hcst⟩ : ((p : ↥𝒩₀) : F) ∈ (algebraMap L F).range :=
      minpoly.mem_range_of_degree_eq_one L _
        (IsAlgClosed.degree_eq_one_of_irreducible L (minpoly.irreducible halgp.isIntegral))
    have hcst0 : cst ≠ 0 := by
      rintro rfl; apply hp0; apply Subtype.ext; rw [← hcst, map_zero]; rfl

    have hrel : ∑ i, (![cst, -1] : Fin 2 → L) i • (((![1, p] : Fin 2 → ↥𝒩₀) i : ↥𝒩₀) : F) = 0 := by
      rw [Fin.sum_univ_two]
      simp only [Matrix.cons_val_zero, Matrix.cons_val_one]
      rw [Algebra.smul_def, OneMemClass.coe_one, mul_one, hcst, neg_one_smul, add_neg_cancel]
    have hnotli : ¬ LinearIndependent ↥C (![cst, -1] : Fin 2 → L) := by
      intro hli
      have := hld 2 ![cst, -1] ![1, p] hli hrel 0
      exact (one_ne_zero (α := ↥𝒩₀)) (this)
    rw [LinearIndependent.pair_iff] at hnotli
    push Not at hnotli
    obtain ⟨s, t', hst, hst0⟩ := hnotli
    have hs0 : s ≠ 0 := by
      intro hs
      apply hst0 hs
      rw [hs, zero_smul, zero_add, smul_neg, neg_eq_zero, Subring.smul_def, smul_eq_mul, mul_one] at hst
      exact Subtype.ext hst

    have hst' : (s : L) * cst = (t' : L) := by
      rw [Subring.smul_def, Subring.smul_def, smul_eq_mul, smul_eq_mul, mul_neg, mul_one] at hst
      linear_combination hst
    have hpt : p * (⟨algebraMap L F (s : L), hCmem s s.2⟩ : ↥𝒩₀) = ⟨algebraMap L F (t' : L), hCmem t' t'.2⟩ := by
      apply Subtype.ext
      show (p : F) * algebraMap L F (s : L) = algebraMap L F (t' : L)
      rw [← hst', map_mul, ← hcst]; ring
    have ht'𝔭 : (⟨algebraMap L F (t' : L), hCmem t' t'.2⟩ : ↥𝒩₀) ∈ 𝔭 := hpt ▸ Ideal.mul_mem_right _ _ hp𝔭
    have ht'0 : t' = 0 := by
      by_contra h; exact hC𝔭 t' h ht'𝔭
    apply hcst0
    have : (s : L) * cst = 0 := by rw [hst', ht'0]; rfl
    exact (mul_eq_zero.mp this).resolve_left (fun h => hs0 (Subtype.ext h))
  haveI hκfin : Module.Finite (↥(KC C)) v.ResidueField := finite_residueField_place C 𝒩₀ hCmem hld p hptr v
  haveI : CharZero (↥(KC C)) := (algebraMap (↥(KC C)) L).charZero
  haveI : PerfectField (↥(KC C)) := PerfectField.ofCharZero
  haveI : Algebra.IsAlgebraic (↥(KC C)) v.ResidueField := Algebra.IsAlgebraic.of_finite _ _
  haveI : Algebra.IsSeparable (↥(KC C)) v.ResidueField := Algebra.IsAlgebraic.isSeparable_of_perfectField
  obtain ⟨hTfin, hTW, hTsum⟩ :=
    AlgebraicCurve.Place.ord_eq_and_sum_deg_eq_deg_of_comap_eq_of_linearDisjoint
      (k := ↥(KC C)) (K := L) (F₀ := ↥(FN 𝒩₀)) (F := F) hsepx hgenIF hLD v
  set T : Finset (Place L F) := hTfin.toFinset with hT
  have hTmem : ∀ W : Place L F, W ∈ T ↔ W.toValuationSubring.comap (algebraMap (↥(FN 𝒩₀)) F) = v.toValuationSubring :=
    fun W => by rw [hT, Set.Finite.mem_toFinset]; rfl
  have hcardT : T.card = v.deg := by
    rw [← hTsum T hTmem, Finset.card_eq_sum_ones]
    exact Finset.sum_congr rfl fun W _ => (IsCurveOver.deg_eq_one_of_isAlgClosed W).symm

  have hWrat : ∀ W : Place L F, W.IsRational := fun W =>
    (AlgebraicCurve.Place.isRational_iff_deg_eq_one W).mpr (IsCurveOver.deg_eq_one_of_isAlgClosed W)
  have hWO : ∀ W ∈ T, ∀ f : ↥v.toValuationSubring, ((f : ↥(FN 𝒩₀)) : F) ∈ W.toValuationSubring := by
    intro W hW f
    have h := (hTmem W).mp hW
    have : (f : ↥(FN 𝒩₀)) ∈ W.toValuationSubring.comap (algebraMap (↥(FN 𝒩₀)) F) := by rw [h]; exact f.2
    exact ValuationSubring.mem_comap.mp this
  have hWmax : ∀ W ∈ T, ∀ f : ↥v.toValuationSubring, f ∈ maximalIdeal ↥v.toValuationSubring →
      W.evalAt ((f : ↥(FN 𝒩₀)) : F) = 0 := by
    intro W hW f hf
    by_contra hne
    rw [IsLocalRing.mem_maximalIdeal, mem_nonunits_iff] at hf
    apply hf
    have hfF0 : ((f : ↥(FN 𝒩₀)) : F) ≠ 0 := by
      intro h0; apply hne; rw [h0]
      have := evalAt_algebraMap_const W (hWrat W) (0 : L); rwa [map_zero] at this
    have hf0 : (f : ↥(FN 𝒩₀)) ≠ 0 := fun h0 => hfF0 (by rw [h0]; rfl)
    have hinvW : (((f : ↥(FN 𝒩₀)) : F))⁻¹ ∈ W.toValuationSubring :=
      inv_mem_of_evalAt_ne_zero W (hWrat W) (hWO W hW f) hne
    have key : ∀ y : ↥(FN 𝒩₀), y ∈ W.toValuationSubring.comap (algebraMap (↥(FN 𝒩₀)) F) → y ∈ v.toValuationSubring := by
      intro y hy; rwa [(hTmem W).mp hW] at hy
    have hinvv : ((f : ↥(FN 𝒩₀)))⁻¹ ∈ v.toValuationSubring := by
      apply key
      rw [ValuationSubring.mem_comap, map_inv₀]
      exact hinvW
    exact IsUnit.of_mul_eq_one (b := ⟨_, hinvv⟩) (Subtype.ext (mul_inv_cancel₀ hf0))
  have hΘex : ∀ W ∈ T, ∃ θ : v.ResidueField →ₐ[↥(KC C)] L,
      ∀ f : ↥v.toValuationSubring, θ (IsLocalRing.residue _ f) = W.evalAt ((f : ↥(FN 𝒩₀)) : F) := by
    intro W hW
    have hrat := hWrat W
    let χW : ↥v.toValuationSubring →+* L :=
      { toFun := fun f => W.evalAt ((f : ↥(FN 𝒩₀)) : F)
        map_one' := by simp
        map_mul' := fun a b => by
          simp only [MulMemClass.coe_mul, Subfield.coe_mul]
          exact evalAt_mul_of_mem W hrat (hWO W hW a) (hWO W hW b)
        map_zero' := by
          simp only [ZeroMemClass.coe_zero]
          have := evalAt_algebraMap_const W hrat (0 : L); rwa [map_zero] at this
        map_add' := fun a b => by
          simp only [AddMemClass.coe_add, Subfield.coe_add]
          exact evalAt_add_of_mem W hrat (hWO W hW a) (hWO W hW b) }
    have hχW : ∀ f, χW f = W.evalAt ((f : ↥(FN 𝒩₀)) : F) := fun f => rfl
    let θr : v.ResidueField →+* L := Ideal.Quotient.lift (maximalIdeal ↥v.toValuationSubring) χW (hWmax W hW)
    refine ⟨{ toRingHom := θr, commutes' := fun k => ?_ }, fun f => Ideal.Quotient.lift_mk _ _ _⟩
    show θr (IsLocalRing.residue _ (algebraMap (↥(KC C)) (↥v.toValuationSubring) k)) = (k : L)
    show Ideal.Quotient.lift _ χW (hWmax W hW) (Ideal.Quotient.mk _ _) = (k : L)
    rw [Ideal.Quotient.lift_mk, hχW]
    exact evalAt_algebraMap_const W hrat (k : L)
  choose Θ hΘ using hΘex

  haveI : Algebra.IsAlgebraic (↥(KC C)) L := isAlgebraic_KC C A halg
  haveI : Algebra.IsSeparable (↥(KC C)) L := Algebra.IsAlgebraic.isSeparable_of_perfectField
  haveI : Algebra.IsIntegral (↥(FN 𝒩₀)) F := isIntegral_FN C 𝒩₀ hCmem hgen
  have hinj : ∀ W₁ (h₁ : W₁ ∈ T) W₂ (h₂ : W₂ ∈ T), Θ W₁ h₁ = Θ W₂ h₂ → W₁ = W₂ := by
    intro W₁ hW₁ W₂ hW₂ heq
    have hrat₁ := hWrat W₁
    have hrat₂ := hWrat W₂
    have hval : ∀ f : ↥v.toValuationSubring,
        W₁.evalAt ((f : ↥(FN 𝒩₀)) : F) = W₂.evalAt ((f : ↥(FN 𝒩₀)) : F) := fun f => by
      rw [← hΘ W₁ hW₁ f, ← hΘ W₂ hW₂ f, heq]
    have hagree : ∀ x ∈ Subring.closure
        ((algebraMap (↥(FN 𝒩₀)) F) '' (v.toValuationSubring : Set ↥(FN 𝒩₀)) ∪ Set.range (algebraMap L F)),
        x ∈ W₁.toValuationSubring ∧ x ∈ W₂.toValuationSubring ∧ W₁.evalAt x = W₂.evalAt x := by
      intro x hx
      induction hx using Subring.closure_induction with
      | mem y hy =>
        rcases hy with ⟨z, hz, rfl⟩ | ⟨l, rfl⟩
        · exact ⟨hWO W₁ hW₁ ⟨z, hz⟩, hWO W₂ hW₂ ⟨z, hz⟩, hval ⟨z, hz⟩⟩
        · exact ⟨W₁.algebraMap_mem' l, W₂.algebraMap_mem' l,
            by rw [evalAt_algebraMap_const W₁ hrat₁, evalAt_algebraMap_const W₂ hrat₂]⟩
      | zero => exact ⟨zero_mem _, zero_mem _, by
          have h0 := evalAt_algebraMap_const W₁ hrat₁ (0 : L); have h0' := evalAt_algebraMap_const W₂ hrat₂ (0 : L)
          rw [map_zero] at h0 h0'; rw [h0, h0']⟩
      | one => exact ⟨one_mem _, one_mem _, by rw [Place.evalAt_one, Place.evalAt_one]⟩
      | add a b _ _ ha hb => exact ⟨add_mem ha.1 hb.1, add_mem ha.2.1 hb.2.1, by
          rw [evalAt_add_of_mem W₁ hrat₁ ha.1 hb.1, evalAt_add_of_mem W₂ hrat₂ ha.2.1 hb.2.1, ha.2.2, hb.2.2]⟩
      | neg a _ ha => exact ⟨neg_mem ha.1, neg_mem ha.2.1, by
          rw [evalAt_neg_of_mem W₁ hrat₁ ha.1, evalAt_neg_of_mem W₂ hrat₂ ha.2.1, ha.2.2]⟩
      | mul a b _ _ ha hb => exact ⟨mul_mem ha.1 hb.1, mul_mem ha.2.1 hb.2.1, by
          rw [evalAt_mul_of_mem W₁ hrat₁ ha.1 hb.1, evalAt_mul_of_mem W₂ hrat₂ ha.2.1 hb.2.1, ha.2.2, hb.2.2]⟩
    have hc : ∀ x ∈ Subring.closure
        ((algebraMap (↥(FN 𝒩₀)) F) '' (v.toValuationSubring : Set ↥(FN 𝒩₀)) ∪ Set.range (algebraMap L F)),
        x ∈ W₁.toValuationSubring.nonunits ↔ x ∈ W₂.toValuationSubring.nonunits := by
      intro x hx
      obtain ⟨hx₁, hx₂, hvalx⟩ := hagree x hx
      rw [show x = ((⟨x, hx₁⟩ : W₁.toValuationSubring) : F) from rfl, ValuationSubring.coe_mem_nonunits_iff,
        ← evalAt_eq_zero_iff W₁ hrat₁ hx₁, hvalx, evalAt_eq_zero_iff W₂ hrat₂ hx₂,
        ← ValuationSubring.coe_mem_nonunits_iff]
    exact AlgebraicCurve.Place.eq_of_comap_eq_of_forall_mem_nonunits_iff (κ := ↥(KC C)) (F := ↥(FN 𝒩₀))
      (κ' := L) (F' := F) (adjoin_range_eq_top C 𝒩₀ hCmem hgen) v W₁ W₂ ((hTmem W₁).mp hW₁) ((hTmem W₂).mp hW₂) hc

  let Θ' : ↥T → (v.ResidueField →ₐ[↥(KC C)] L) := fun W => Θ W.1 W.2
  have hΘ'inj : Function.Injective Θ' := fun W₁ W₂ h => Subtype.ext (hinj W₁.1 W₁.2 W₂.1 W₂.2 h)
  have hcard : Fintype.card ↥T = Fintype.card (v.ResidueField →ₐ[↥(KC C)] L) := by
    rw [Fintype.card_coe, hcardT, AlgHom.card (↥(KC C)) v.ResidueField L]
    rfl
  have hbij := (Fintype.bijective_iff_injective_and_card Θ').mpr ⟨hΘ'inj, hcard⟩
  obtain ⟨⟨W, hW⟩, hWσ⟩ := hbij.2 σ

  have hvals : ∀ g : ↥𝒩₀, W.evalAt (g : F) = ((φ (Ideal.Quotient.mk 𝔭 g) : ↥A) : L) := by
    intro g
    have h1 := hΘ W hW (e (algebraMap ↥𝒩₀ (Localization.AtPrime 𝔭) g))
    rw [he g] at h1
    have h3 : Θ W hW = σ := hWσ
    rw [h3] at h1
    rw [← h1]
    show σr (IsLocalRing.residue _ (e (algebraMap ↥𝒩₀ (Localization.AtPrime 𝔭) g))) = _
    rw [hσr, hσ₀ρ]
  refine ⟨W, ?_, ?_, hvals⟩
  · rw [hS]
    refine ⟨fun f hf => hWO W hW ⟨⟨f, Subfield.subset_closure hf⟩, hNO ⟨f, hf⟩⟩, fun f hf => ?_⟩
    have hA : W.evalAt (f : F) ∈ A := by rw [hvals f]; exact (φ (Ideal.Quotient.mk 𝔭 f)).2
    refine ⟨hA, ?_⟩
    have : (⟨W.evalAt (f : F), hA⟩ : ↥A) = φ (Ideal.Quotient.mk 𝔭 f) := Subtype.ext (hvals f)
    rw [this]
    exact hlocφ f ((IsLocalRing.mem_maximalIdeal _).mpr hf)
  · intro g
    rw [hvals g]
    constructor
    · intro h0
      exact (hkerφ g).mp (Subtype.ext h0)
    · intro hg
      rw [(hkerφ g).mpr hg]; rfl
