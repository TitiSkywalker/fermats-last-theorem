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
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicCurve_NodeAnnulusEngine_eq_of_forall_evalAt_eq_of_forall_iff_evalAt_eq_zero
attribute [-instance] AlgebraicCurve.Place.instIsPrimeCenter AlgebraicCurve.Place.instIsFractionRingIntegralClosureAt AlgebraicCurve.Place.instIsTorsionFreeSubtypeMemValuationSubringToValuationSubringIntegralClosureAt AlgebraicCurve.Place.instIsDedekindDomainIntegralClosureAt AlgebraicCurve.Place.instFiniteSubtypeMemValuationSubringToValuationSubringIntegralClosureAt AlgebraicCurve.SemilinearAut.instDistribMulActionSubtypeProdRingAutMemSubgroupPic0 AlgebraicCurve.SemilinearAut.instDistribMulActionSubtypeProdRingAutMemSubgroupDivisor AlgebraicCurve.Pic0.instModuleZModTorsion AlgebraicCurve.SemilinearAut.instSMulSubtypeProdRingAutMemSubgroupPlace AlgebraicCurve.SemilinearAut.instDistribMulActionTorsion AlgebraicCurve.SemilinearAut.instSMulSubtypeProdRingAutMemSubgroupPic0 AlgebraicCurve.SemilinearAut.instSMulTorsion AlgebraicCurve.SemilinearAut.instMulActionSubtypeProdRingAutMemSubgroupPlace AlgebraicCurve.SemilinearAut.instSMulCommClassZModTorsion AlgebraicCurve.SemilinearAut.instMulSemiringActionSubtypeProdRingAutMemSubgroup instTopologicallyFGOfFiniteType
attribute [-simp] AlgebraicCurve.Place.placeOfPrime_toValuationSubring AlgebraicCurve.Place.mem_fiberOver AlgebraicCurve.Place.fiberEquiv_symm_apply AlgebraicCurve.Place.fiberEquiv_apply AlgebraicCurve.Place.centerHeightOneSpectrum_asIdeal AlgebraicCurve.IsFrobeniusEndo.frobNormRingHom_apply ModularCurve.frobeniusPushforwardGeomLevelPic0_mk ModularCurve.coe_frobeniusGeomLevelEquiv_apply ModularCurve.coe_frobeniusPushforwardGeomLevelDegZero ModularCurve.heckeFibreGeomLevelPic0OfIsCurveOver_mk ModularCurve.frobeniusGeomLevel_apply_coe ModularCurve.frobeniusPullbackGeomLevelPic0OfIsCurveOver_mk ModularCurve.coe_heckeFibreGeomLevelDegZero ModularCurve.coe_frobeniusPullbackGeomLevelDegZero ModularCurve.frobeniusPullbackGeomLevelPic0_mk ModularCurve.frobeniusPullbackGeomLevel_single ModularCurve.heckeFibreGeomLevelPic0_mk ModularCurve.frobeniusPushforwardGeomLevelPic0OfIsCurveOver_mk ModularCurve.frobeniusPushforwardGeomLevel_single ModularCurve.qExpandAlgC_apply AlgebraicCurve.Divisor.degree_pushforwardAlong AlgebraicCurve.Pic0.coe_degZeroCorrespondence AlgebraicCurve.Place.mem_fiberAlong AlgebraicCurve.SemilinearAut.toRingAut_inv AlgebraicCurve.SemilinearAut.smul_def AlgebraicCurve.SemilinearAut.smul_single AlgebraicCurve.SemilinearAut.smul_toValuationSubring AlgebraicCurve.SemilinearAut.baseAut_inv AlgebraicCurve.SemilinearAut.baseAut_ofAlgAut AlgebraicCurve.SemilinearAut.toRingAut_ofAlgAut AlgebraicCurve.SemilinearAut.torsionRep_apply AlgebraicCurve.SemilinearAut.toRingAut_one AlgebraicCurve.SemilinearAut.deg_smul AlgebraicCurve.SemilinearAut.degree_smul AlgebraicCurve.SemilinearAut.coe_degZeroSMulHom AlgebraicCurve.SemilinearAut.baseAut_mul AlgebraicCurve.SemilinearAut.coe_smulValuationSubringEquiv_apply AlgebraicCurve.SemilinearAut.baseAut_one AlgebraicCurve.SemilinearAut.ofAlgAut_smul AlgebraicCurve.SemilinearAut.coe_torsion_smul
attribute [-simp] AlgebraicCurve.SemilinearAut.toRingAut_mul AlgebraicCurve.coe_frobeniusPushforwardDegZero AlgebraicCurve.IsFrobeniusEndo.coe_frobeniusPullbackDegZero ModularCurve.jqNModC_one ModularCurve.qExpand_coeff_mul ModularCurve.qExpandₐ_apply ModularCurve.jqN_one ModularCurve.qExpand_single ModularCurve.dedekindPsi_one ModularCurve.ModularPolynomialData.mk.sizeOf_spec ModularCurve.evalAtJ_X ModularCurve.ModularPolynomialData.mk.injEq ModularCurve.constantCoeff_jNum ModularCurve.constantCoeff_eisenstein4 ModularCurve.qExpand_C ModularCurve.coeff_jq_neg_one ModularCurve.constantCoeff_jNumQ ModularCurve.reduceModBivar_C_X ModularCurve.laurentMap_coeff ModularCurve.reduceModBivar_X ModularCurve.laurentMap_single ModularCurve.evalAtJInt_X ModularCurve.evalAtJMod_X ModularCurve.jqNMod_one ModularCurve.aeval_heckeGen ModularCurve.coe_mTorsionGaloisRep_apply ModularCurve.eisensteinSystem_of_dvd ModularCurve.eisensteinSystem_of_not_dvd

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

end Crossing

section Instance

variable {F : Type*} [Field F]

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

theorem mem_range_of_isAlgebraic [IsAlgClosed L] (hCmem : ∀ c : L, c ∈ C → algebraMap L F c ∈ N) (hld : ∀ (n : ℕ) (c : Fin n → L) (a : Fin n → N), LinearIndependent C c →
      ∑ i, c i • ((a i : N) : F) = 0 → ∀ i, a i = 0)
    (y : FN N) (hy : letI := algKFN C N hCmem; IsAlgebraic (KC C) y) :
    letI := algKFN C N hCmem; y ∈ (algebraMap (KC C) (FN N)).range := by
  letI := algKFN C N hCmem
  haveI := isScalarTower_KFN C N hCmem

  have hyF : IsAlgebraic (KC C) (y : F) := hy.algebraMap
  have hyL : IsAlgebraic L (y : F) :=
    hyF.extendScalars (R := KC C) (S := L) (A := F) (algebraMap (KC C) L).injective
  have hint : IsIntegral L (y : F) := hyL.isIntegral
  obtain ⟨c, hc⟩ : (y : F) ∈ (algebraMap L F).range :=
    minpoly.mem_range_of_degree_eq_one L (y : F)
      (IsAlgClosed.degree_eq_one_of_irreducible L (minpoly.irreducible hint))

  obtain ⟨a, b, hb, hab⟩ := exists_fraction_of_mem_FN N (y : F) y.2
  have hbF : ((b : N) : F) ≠ 0 := fun h => hb (Subtype.ext h)

  have hrel : ∑ i, (![c, -1] : Fin 2 → L) i • (((![b, a] : Fin 2 → N) i : N) : F) = 0 := by
    rw [Fin.sum_univ_two]
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one]
    rw [Algebra.smul_def, hc, hab, neg_one_smul, add_neg_cancel]
  have hnotli : ¬ LinearIndependent C (![c, -1] : Fin 2 → L) := by
    intro hli
    have := hld 2 ![c, -1] ![b, a] hli hrel 0
    exact hb (this)
  rw [LinearIndependent.pair_iff] at hnotli
  push Not at hnotli
  obtain ⟨s, t, hst, hst0⟩ := hnotli
  have hs0 : (s : L) ≠ 0 := by
    intro hs
    have hsz : s = 0 := Subtype.ext hs
    apply hst0 hsz
    rw [hsz, zero_smul, zero_add, smul_neg, neg_eq_zero, Subring.smul_def, smul_eq_mul, mul_one] at hst
    exact Subtype.ext hst
  have hcK : c ∈ KC C := by
    have hct : c = (t : L) / (s : L) := by
      rw [Subring.smul_def, Subring.smul_def, smul_eq_mul, smul_eq_mul, mul_neg, mul_one] at hst
      field_simp
      linear_combination hst
    rw [hct]
    exact div_mem (Subfield.subset_closure t.2) (Subfield.subset_closure s.2)
  refine ⟨⟨c, hcK⟩, Subtype.ext ?_⟩
  exact hc

end ConstantField

section ResidualA

variable {L : Type*} [Field L] [CharZero L] [IsAlgClosed L] {F : Type*} [Field F] [Algebra L F]

theorem exists_place_restrict (A : ValuationSubring L) (C : Subring L) (N : Subring F)
    (hCmem : ∀ c : L, c ∈ C → algebraMap L F c ∈ N)
    (halg : ∀ a : L, a ∈ A → IsAlgebraic C a)
    (hgen : ∀ f : F, ∃ (n : ℕ) (c : Fin n → L) (a : Fin n → N) (b : N),
      (b : F) ≠ 0 ∧ f * (b : F) = ∑ i, c i • ((a i : N) : F))
    (hld : ∀ (n : ℕ) (c : Fin n → L) (a : Fin n → N), LinearIndependent C c →
      ∑ i, c i • ((a i : N) : F) = 0 → ∀ i, a i = 0)
    (P : Place L F) :
    letI := algKFN C N hCmem
    ∃ P₀ : Place (KC C) (FN N),
      (∀ x : FN N, x ∈ P₀.toValuationSubring ↔ (x : F) ∈ P.toValuationSubring) ∧
      ∀ f : N, P.ord (f : F) = P₀.ord ⟨(f : F), Subfield.subset_closure f.2⟩ := by
  letI := algKFN C N hCmem
  haveI := isScalarTower_KFN C N hCmem
  haveI : Algebra.IsAlgebraic (KC C) L := isAlgebraic_KC C A halg
  haveI : Algebra.IsIntegral (FN N) F := isIntegral_FN C N hCmem hgen
  have he := AlgebraicCurve.Place.ramificationIndex_forgetConstants_eq_one_of_isConstantFieldExtension
    (K := KC C) (K' := L) (F := FN N) (F' := F) (adjoin_range_eq_top C N hCmem hgen)
    (mem_range_of_isAlgebraic C N hCmem hld) P
  refine ⟨(P.forgetConstants (K := KC C)).restrict (FN N), fun x => Iff.rfl, fun f => ?_⟩
  have h1 := Place.ord_restrict (P.forgetConstants (K := KC C)) (⟨(f : F), Subfield.subset_closure f.2⟩ : FN N)
  rw [he, Nat.cast_one, one_mul] at h1
  exact h1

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

private noncomputable def jmap : N →+* R := ι.toRingHom.comp (algebraMap N (AdicCompletion (maximalIdeal N) N))

end Frame

section FrameLD

variable {L : Type*} [Field L] {F : Type*} [Field F] [Algebra L F]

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

theorem evalAt_inv_of_evalAt_ne_zero (v : Place K' F') (hv : v.IsRational) {f : F'} (hf : f ∈ v.toValuationSubring)
    (h : v.evalAt f ≠ 0) : v.evalAt f⁻¹ = (v.evalAt f)⁻¹ := by
  have hf0 : f ≠ 0 := by
    intro h0; apply h; rw [h0]
    have := evalAt_algebraMap_const v hv (0 : K')
    rwa [map_zero] at this
  have hinv := inv_mem_of_evalAt_ne_zero v hv hf h
  have hmul : v.evalAt f⁻¹ * v.evalAt f = 1 := by
    rw [← evalAt_mul_of_mem v hv hinv hf, inv_mul_cancel₀ hf0, v.evalAt_one]
  exact eq_inv_of_mul_eq_one_left hmul

end InjAux

end

open AlgebraicCurve IsLocalRing ModularCurve ModularCurve.UVCrossingModel R1AF8D2b InjAux AlgebraicCurve.GaussReduction in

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
    (P P' : Place L F) (hP : P ∈ S) (hP' : P' ∈ S) (hP𝔭 : ∀ g : ↥𝒩₀, P.evalAt (g : F) = 0 ↔ g ∈ 𝔭)
    (h : ∀ g : ↥𝒩₀, P.evalAt (g : F) = P'.evalAt (g : F)) :
    P = P' := by
  classical
  have hSN : ∀ Q ∈ S, ∀ g : F, g ∈ 𝒩₀ → g ∈ Q.toValuationSubring := fun Q hQ => ((hS Q).mp hQ).1
  have hN := hSN P hP
  have hN' := hSN P' hP'
  have hratP := hrat P hP
  have hratP' := hrat P' hP'
  have hP'𝔭 : ∀ g : ↥𝒩₀, P'.evalAt (g : F) = 0 ↔ g ∈ 𝔭 := fun g => by rw [← h g]; exact hP𝔭 g

  have hPiff : ∀ b : ↥𝒩₀, b ∈ 𝔭 ↔ 𝒩₀.subtype b ∈ P.toValuationSubring.nonunits := by
    intro b
    rw [← hP𝔭 b, evalAt_eq_zero_iff P hratP (hN _ b.2), ← ValuationSubring.coe_mem_nonunits_iff]
    rfl
  have hPiff' : ∀ b : ↥𝒩₀, b ∈ 𝔭 ↔ 𝒩₀.subtype b ∈ P'.toValuationSubring.nonunits := by
    intro b
    rw [← hP'𝔭 b, evalAt_eq_zero_iff P' hratP' (hN' _ b.2), ← ValuationSubring.coe_mem_nonunits_iff]
    rfl

  have hϖN : ¬ IsUnit (⟨algebraMap L F (ϖ : L), hCmem ϖ ϖ.2⟩ : ↥𝒩₀) := by
    intro hu
    obtain ⟨w, hw⟩ := hu.exists_right_inv

    obtain ⟨o, ho⟩ := hres w
    obtain ⟨hwA, -⟩ := ((hS P).mp hP).2 _ ho
    have hsplit : (w : F) = ((w - ⟨algebraMap L F (o : L), hCmem o o.2⟩ : ↥𝒩₀) : F) + algebraMap L F (o : L) := by
      push_cast; ring
    have hwval : P.evalAt (w : F) ∈ A := by
      rw [hsplit, evalAt_add_of_mem P hratP (hN _ (w - _).2) (P.algebraMap_mem' _), evalAt_algebraMap_const P hratP]
      exact add_mem hwA (hC o o.2)
    have hprod : (ϖ : L) * P.evalAt (w : F) = 1 := by
      have h1 := congrArg (fun z : ↥𝒩₀ => P.evalAt (z : F)) hw
      simp only [Subring.coe_mul, OneMemClass.coe_one] at h1
      rw [evalAt_mul_of_mem P hratP (P.algebraMap_mem' _) (hN _ w.2), evalAt_algebraMap_const P hratP,
        Place.evalAt_one] at h1
      exact h1
    have hϖunit : IsUnit (⟨(ϖ : L), hC ϖ ϖ.2⟩ : ↥A) :=
      IsUnit.of_mul_eq_one (b := ⟨_, hwval⟩) (Subtype.ext hprod)
    have hres0 : IsLocalRing.residue ↥A ⟨(ϖ : L), hC ϖ ϖ.2⟩ = 0 := (hϖ ϖ).mpr ⟨1, (mul_one ϖ).symm⟩
    exact ((IsLocalRing.residue_ne_zero_iff_isUnit _).mpr hϖunit) hres0
  have hϖmax : (⟨algebraMap L F (ϖ : L), hCmem ϖ ϖ.2⟩ : ↥𝒩₀) ∈ maximalIdeal ↥𝒩₀ :=
    (IsLocalRing.mem_maximalIdeal _).mpr hϖN
  have hPm : 𝔭 ≠ maximalIdeal ↥𝒩₀ := fun heq => h𝔭ϖ (heq ▸ hϖmax)

  have hsurj := IsLocalRing.exists_notMem_and_mul_eq_of_mem_valuationSubring_of_ringEquiv_adicCompletion_uvCrossingModel
    π hπ E hE ι 𝒩₀.subtype Subtype.coe_injective P.toValuationSubring (fun b => hN b b.2) 𝔭 hPiff hPm
  have hsurj' := IsLocalRing.exists_notMem_and_mul_eq_of_mem_valuationSubring_of_ringEquiv_adicCompletion_uvCrossingModel
    π hπ E hE ι 𝒩₀.subtype Subtype.coe_injective P'.toValuationSubring (fun b => hN' b b.2) 𝔭 hPiff' hPm
  have htransfer : ∀ (Q Q' : Place L F), Q.IsRational → Q'.IsRational →
      (∀ g : F, g ∈ 𝒩₀ → g ∈ Q.toValuationSubring) → (∀ g : F, g ∈ 𝒩₀ → g ∈ Q'.toValuationSubring) →
      (∀ g : ↥𝒩₀, Q.evalAt (g : F) = Q'.evalAt (g : F)) → (∀ g : ↥𝒩₀, Q'.evalAt (g : F) = 0 ↔ g ∈ 𝔭) →
      (∀ x : F, x ∈ Q.toValuationSubring → (∃ r₀ s₀ : ↥𝒩₀, s₀ ≠ 0 ∧ x * 𝒩₀.subtype s₀ = 𝒩₀.subtype r₀) →
        ∃ r s : ↥𝒩₀, s ∉ 𝔭 ∧ x * 𝒩₀.subtype s = 𝒩₀.subtype r) →
      ∀ x : F, x ∈ FN 𝒩₀ → x ∈ Q.toValuationSubring → x ∈ Q'.toValuationSubring ∧ Q'.evalAt x = Q.evalAt x := by
    intro Q Q' hQ hQ' hQN hQ'N hQQ' hQ'𝔭 hQsurj x hx hxQ
    obtain ⟨r₀, s₀, hs₀, hxs₀⟩ := exists_fraction_of_mem_FN 𝒩₀ x hx
    obtain ⟨r, s, hs, hxs⟩ := hQsurj x hxQ ⟨r₀, s₀, hs₀, hxs₀⟩
    have hsQ' : Q'.evalAt (s : F) ≠ 0 := fun h0 => hs ((hQ'𝔭 s).mp h0)
    have hsQ : Q.evalAt (s : F) ≠ 0 := by rw [hQQ' s]; exact hsQ'
    have hs0 : (s : F) ≠ 0 := by
      intro h0; apply hsQ'
      rw [h0]; have := evalAt_algebraMap_const Q' hQ' (0 : L); rwa [map_zero] at this
    have hxeq : x = (r : F) * ((s : F))⁻¹ := by
      rw [← (show x * (s : F) = (r : F) from hxs), mul_inv_cancel_right₀ hs0]
    have hsinv' : ((s : F))⁻¹ ∈ Q'.toValuationSubring := inv_mem_of_evalAt_ne_zero Q' hQ' (hQ'N _ s.2) hsQ'
    have hsinv : ((s : F))⁻¹ ∈ Q.toValuationSubring := inv_mem_of_evalAt_ne_zero Q hQ (hQN _ s.2) hsQ
    refine ⟨hxeq ▸ mul_mem (hQ'N _ r.2) hsinv', ?_⟩
    rw [hxeq, evalAt_mul_of_mem Q' hQ' (hQ'N _ r.2) hsinv', evalAt_mul_of_mem Q hQ (hQN _ r.2) hsinv,
      evalAt_inv_of_evalAt_ne_zero Q' hQ' (hQ'N _ s.2) hsQ', evalAt_inv_of_evalAt_ne_zero Q hQ (hQN _ s.2) hsQ,
      hQQ' r, hQQ' s]
  have hF0 := htransfer P P' hratP hratP' hN hN' h hP'𝔭 hsurj
  have hF0' := htransfer P' P hratP' hratP hN' hN (fun g => (h g).symm) hP𝔭 hsurj'

  letI := algKFN C 𝒩₀ hCmem
  haveI := isScalarTower_KFN C 𝒩₀ hCmem
  obtain ⟨P₀, hP₀, -⟩ := exists_place_restrict A C 𝒩₀ hCmem halg hgen hld P
  have h₁ : P.toValuationSubring.comap (algebraMap (FN 𝒩₀) F) = P₀.toValuationSubring := by
    ext x; rw [ValuationSubring.mem_comap]; exact (hP₀ x).symm
  have h₂ : P'.toValuationSubring.comap (algebraMap (FN 𝒩₀) F) = P₀.toValuationSubring := by
    ext x; rw [ValuationSubring.mem_comap, hP₀]
    exact ⟨fun hx => (hF0' x x.2 hx).1, fun hx => (hF0 x x.2 hx).1⟩

  haveI : Algebra.IsAlgebraic (KC C) L := isAlgebraic_KC C A halg
  haveI : CharZero (KC C) := (algebraMap (KC C) L).charZero
  haveI : PerfectField (KC C) := PerfectField.ofCharZero
  haveI : Algebra.IsSeparable (KC C) L := Algebra.IsAlgebraic.isSeparable_of_perfectField
  haveI : Algebra.IsIntegral (FN 𝒩₀) F := isIntegral_FN C 𝒩₀ hCmem hgen

  have hagree : ∀ x ∈ Subring.closure
      ((algebraMap (FN 𝒩₀) F) '' (P₀.toValuationSubring : Set (FN 𝒩₀)) ∪ Set.range (algebraMap L F)),
      x ∈ P.toValuationSubring ∧ x ∈ P'.toValuationSubring ∧ P.evalAt x = P'.evalAt x := by
    intro x hx
    induction hx using Subring.closure_induction with
    | mem y hy =>
      rcases hy with ⟨z, hz, rfl⟩ | ⟨l, rfl⟩
      · have hzP : (z : F) ∈ P.toValuationSubring := (hP₀ z).mp hz
        obtain ⟨hzP', hval⟩ := hF0 z z.2 hzP
        exact ⟨hzP, hzP', hval.symm⟩
      · exact ⟨P.algebraMap_mem' l, P'.algebraMap_mem' l,
          by rw [evalAt_algebraMap_const P hratP, evalAt_algebraMap_const P' hratP']⟩
    | zero => exact ⟨zero_mem _, zero_mem _, by
        have h0 := evalAt_algebraMap_const P hratP (0 : L); have h0' := evalAt_algebraMap_const P' hratP' (0 : L)
        rw [map_zero] at h0 h0'; rw [h0, h0']⟩
    | one => exact ⟨one_mem _, one_mem _, by rw [Place.evalAt_one, Place.evalAt_one]⟩
    | add a b _ _ ha hb => exact ⟨add_mem ha.1 hb.1, add_mem ha.2.1 hb.2.1, by
        rw [evalAt_add_of_mem P hratP ha.1 hb.1, evalAt_add_of_mem P' hratP' ha.2.1 hb.2.1, ha.2.2, hb.2.2]⟩
    | neg a _ ha => exact ⟨neg_mem ha.1, neg_mem ha.2.1, by
        rw [evalAt_neg_of_mem P hratP ha.1, evalAt_neg_of_mem P' hratP' ha.2.1, ha.2.2]⟩
    | mul a b _ _ ha hb => exact ⟨mul_mem ha.1 hb.1, mul_mem ha.2.1 hb.2.1, by
        rw [evalAt_mul_of_mem P hratP ha.1 hb.1, evalAt_mul_of_mem P' hratP' ha.2.1 hb.2.1, ha.2.2, hb.2.2]⟩
  have hc : ∀ x ∈ Subring.closure
      ((algebraMap (FN 𝒩₀) F) '' (P₀.toValuationSubring : Set (FN 𝒩₀)) ∪ Set.range (algebraMap L F)),
      x ∈ P.toValuationSubring.nonunits ↔ x ∈ P'.toValuationSubring.nonunits := by
    intro x hx
    obtain ⟨hxP, hxP', hval⟩ := hagree x hx
    rw [show x = ((⟨x, hxP⟩ : P.toValuationSubring) : F) from rfl, ValuationSubring.coe_mem_nonunits_iff,
      ← evalAt_eq_zero_iff P hratP hxP, hval, evalAt_eq_zero_iff P' hratP' hxP',
      ← ValuationSubring.coe_mem_nonunits_iff]
  exact AlgebraicCurve.Place.eq_of_comap_eq_of_forall_mem_nonunits_iff (κ := KC C) (F := FN 𝒩₀) (κ' := L) (F' := F)
    (adjoin_range_eq_top C 𝒩₀ hCmem hgen) P₀ P P' h₁ h₂ hc
