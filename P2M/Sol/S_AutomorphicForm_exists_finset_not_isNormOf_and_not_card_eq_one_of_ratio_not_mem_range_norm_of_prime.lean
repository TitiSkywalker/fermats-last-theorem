module
public import Definitions.Def_AutomorphicForm_TwistedOrbital
public import Definitions.Def_NumberField_TateGlobalZeta
public import Definitions.Def_NumberField_IdeleProductMeasure
public import Definitions.Def_LocalLanglands_HeckeCosetLocal
public import Definitions.Def_AutomorphicForm_SatakeCombinationCoeff
public import Definitions.Def_AutomorphicForm_WindingDatum
public import Definitions.Def_LanglandsTunnell_CubicInduction_TorusValues
public import Definitions.Def_AutomorphicForm_WeightedOrbitalRelation
public import Definitions.Def_AutomorphicForm_BaseChangePlaces
public import Definitions.Def_AutomorphicForm_WeylIntertwining
public import Theorems.Thm_NumberField_InfiniteAdeleRing_mem_range_norm_tensorProduct_iff_forall_infinitePlace
public import Theorems.Thm_NumberField_unitsMap_algebraMap_mem_range_idelicNorm_of_forall_exists_norm_eq
public import Theorems.Thm_NumberField_finite_and_ncard_places_not_mem_range_norm_add_ne_one_of_forall_mem_zpowers_of_prime
public import P2M.Sol.S_LanglandsTunnell_P2_Artin_exists_ne_bot_forall_inertia_ne_bot_dvd
public import Theorems.Thm_HeightOneSpectrum_adicCompletion_norm_tensorProduct_eq_finprod_norm_baseChangeAlgEquiv_and_norm_norm_eq_norm
public import Theorems.Thm_NumberField_PlaceDecomp_adicCompletionSemialgHom_norm_eq_finprod_smul
public import Theorems.Thm_NumberField_PlaceDecomp_exists_fin_forall_exists_finprod_smul_eq_mul_of_forall_smul_algebraMap_eq
public import Theorems.Thm_NumberField_PlaceDecomp_exists_fin_mul_forall_exists_finprod_smul_eq_of_tower
public import Theorems.Thm_NumberField_exists_isIdeleClassChar_ne_one_localChar_eq_one_of_mem_range_norm_of_finrank_eq_two
public import Theorems.Thm_NumberField_finite_and_even_ncard_places_not_mem_range_norm_of_finrank_eq_two
public import Theorems.Thm_NumberField_index_range_norm_dvd_two_of_finrank_eq_two
public import Theorems.Thm_AutomorphicForm_exists_isNormOf_diagUnits2_iff_mem_range_norm_of_isUnit_sub
public import Theorems.Thm_NumberField_exists_algebraNorm_eq_of_mem_range_idelicNorm_of_isCyclic
public import Theorems.Thm_M4aHerbrand_GenuineDescent_adelicNorm_genuineBaseChange_algebraMap
public import Theorems.Thm_M4aHerbrand_ideleClass_herbrandQuotient_eq_finrank
public import Theorems.Thm_M4aHerbrand_idelicNormCoset_index_eq_ideleClassTateCard
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AutomorphicForm_exists_finset_not_isNormOf_and_not_card_eq_one_of_ratio_not_mem_range_norm_of_prime
attribute [-instance] instHenselianLocalRingOfCompactSpaceOfIsNoetherianRing NumberField.instHenselianLocalRingAdicCompletionIntegers instIsAdicCompleteMaximalIdealOfCompactSpace NumberField.instIsAdicCompleteMaximalIdealAdicCompletionIntegers instFiniteResidueFieldAdicCompletionRingOfIntegersWithZeroMultiplicativeInt_definitions NumberField.instCompactSpaceAdicCompletionIntegers Rat.adicCompletion.locallyCompactSpace NumberField.instFiniteResidueFieldAdicCompletionIntegers instWeaklyLocallyCompactSpaceAdicCompletionRingOfIntegers_definitions instLocallyCompactSpaceAdicCompletionRingOfIntegers_definitions instCountableOfNumberField_definitions M4aHerbrand.isMulCommutative_ideleClassGroup M4aHerbrand.isMulCommutative_sIdeleClassGroup LanglandsTunnell.P2.Artin.ArtinPairCore.instNFN LanglandsTunnell.P2.Artin.ArtinFieldCore.instSTENΘ LanglandsTunnell.P2.Artin.ArtinFieldCore.instSTKLN LanglandsTunnell.P2.Artin.ArtinPairCore.instFE LanglandsTunnell.P2.Artin.ArtinPairCore.instAKE LanglandsTunnell.P2.Artin.ArtinFieldCore.instAKN LanglandsTunnell.P2.Artin.ArtinPairCore.instCN LanglandsTunnell.P2.Artin.ArtinFieldCore.instFΘ LanglandsTunnell.P2.Artin.ArtinFieldCore.instAEΘ LanglandsTunnell.P2.Artin.ArtinFieldCore.instNFΘ LanglandsTunnell.P2.Artin.ArtinPairCore.instAjE LanglandsTunnell.P2.Artin.ArtinFieldCore.instGEN LanglandsTunnell.P2.Artin.ArtinFieldCore.instCΘ LanglandsTunnell.P2.Artin.ArtinFieldCore.instFE LanglandsTunnell.P2.Artin.ArtinFieldCore.instNZq LanglandsTunnell.P2.Artin.ArtinPairCore.instAEN LanglandsTunnell.P2.Artin.ArtinPairCore.instSTKEN LanglandsTunnell.P2.Artin.ArtinPairCore.instSTKjE LanglandsTunnell.P2.Artin.ArtinFieldCore.instCN LanglandsTunnell.P2.Artin.ArtinFieldCore.instANΘ LanglandsTunnell.P2.Artin.ArtinPairCore.instSTKLN LanglandsTunnell.P2.Artin.ArtinPairCore.instGEN LanglandsTunnell.P2.Artin.ArtinPairCore.instAiE LanglandsTunnell.P2.Artin.instCommGroupIp LanglandsTunnell.P2.Artin.ArtinFieldCore.instNFE LanglandsTunnell.P2.Artin.ArtinFieldCore.instAEN LanglandsTunnell.P2.Artin.ArtinPairCore.instFN
attribute [-instance] LanglandsTunnell.P2.Artin.ArtinPairCore.instALN LanglandsTunnell.P2.Artin.ArtinFieldCore.instFN LanglandsTunnell.P2.Artin.ArtinPairCore.instAKN LanglandsTunnell.P2.Artin.ArtinFieldCore.instSTKEN LanglandsTunnell.P2.Artin.ArtinFieldCore.instGEΘ LanglandsTunnell.P2.Artin.ArtinPairCore.instSTKiE LanglandsTunnell.P2.Artin.ArtinFieldCore.instNFN LanglandsTunnell.P2.Artin.ArtinFieldCore.instAKE LanglandsTunnell.P2.Artin.ArtinPairCore.instNFE LanglandsTunnell.P2.Artin.ArtinFieldCore.instALN LanglandsTunnell.P2.Artin.primeAbove_liesOver LanglandsTunnell.P2.Artin.isGaloisGroup_ringOfIntegers LanglandsTunnell.P2.Artin.primeAbove_isMaximal LanglandsTunnell.P2.Artin.primeAbove_finite Deep.NTSupply.instNormalRayClassSubgroup LanglandsTunnell.Lift48.instDecidablePredMatIsProjOrder LanglandsTunnell.Lift48.instDecidablePredMatIsPM1 FrobeniusDensity.isMaximal_ratPrimeIdeal LanglandsTunnell.P2.primeOver_finite LanglandsTunnell.P2.primeOver_isMaximal ExtCitation.LocalLevel.compactGw ExtCitation.LocalLevel.isInvariant_gal ExtCitation.LocalLevel.algRwOO ExtCitation.LocalLevel.finiteIndex_fixingSubgroup_s17 ExtCitation.LocalLevel.smulCommOO ExtCitation.LocalLevel.continuousSMulDiscrete_gal ExtCitation.LocalLevel.charP_kbar ExtCitation.LocalLevel.algZModKbar ExtCitation.LocalLevel.smulCommRw ExtCitation.LocalLevel.isInvariantOO ExtCitation.LocalLevel.csdRw ExtCitation.LocalLevel.compactSpace_gal ExtCitation.LocalLevel.isInvariantRw ExtCitation.LocalLevel.actOO ExtCitation.LocalLevel.algOO ExtCitation.LocalLevel.finiteIndex_op_s17 ExtCitation.LocalLevel.csdOO ExtCitation.LocalLevel.smulOO ExtCitation.instGroupExtArithLocalGroups ExtCitation.instFintypeExtArithIndex
attribute [-instance] ExtCitation.instGroupPrimeLocalGaloisGroup groupCohomology.finiteDimensional_selmerAdm_of_adm instDecEqAlgebraicClosureRat WeierstrassCurve.Affine.Point.instDistribMulActionAlgEquiv WeierstrassCurve.Affine.Point.instModuleZModTorsionBy WeierstrassCurve.Affine.Point.instSMulTorsionBy WeierstrassCurve.Affine.Point.instDistribMulActionTorsionBy WeierstrassCurve.Affine.Point.instSMulAlgEquiv JacobiSumStickelberger.instModuleZModModP WeierstrassCurve.Affine.Point.instSMulCommClassAlgEquivZModTorsionBy ExtCitation.levelSubgroup_normal ExtCitation.levelSubgroup_finiteIndex ExtCitation.inertiaPullback_normal
attribute [-simp] M4aHerbrand.IdeleGaloisDescent.sClassAct_mk M4aHerbrand.SIdeleClassGroup.ofLE_mk M4aHerbrand.repHomOfMulEquivariant_hom_apply M4aHerbrand.coe_finPart_apply M4aHerbrand.SIdeleClassGroup.ofLE_toSIdeleClass M4aHerbrand.IdeleGaloisDescent.sClassAct_toSIdeleClass M4aHerbrand.coe_infPart_apply M4aHerbrand.toSIdeleClass_mk M4aHerbrand.IdeleGaloisDescent.classAct_mk LanglandsTunnell.P2.Artin.ArtinPairCore.mk.sizeOf_spec LanglandsTunnell.P2.Artin.ArtinFieldCore.mk.sizeOf_spec LanglandsTunnell.P2.Artin.ArtinFieldCore.mk.injEq LanglandsTunnell.P2.Artin.ArtinPairCore.mk.injEq TaylorWiles.Seed.mk.injEq TaylorWiles.Seed.mk.sizeOf_spec NumberField.FiniteSIdele.fibre_inr NumberField.FiniteSIdele.fibre_inl GroupCohomology.RepPi.proj_hom_apply GroupCohomology.RepPi.map_hom_apply GroupCohomology.RepPi.piRepresentation_apply GroupCohomology.RepPi.lift_hom_apply Rep.coe_invariantsMap_apply Rep.tateH0Map_mk Rep.coe_tateHneg1Map_apply Representation.coe_normToInvariants_apply Representation.normBar_mk IsLocalRing.principalUnits_zero ExtCitation.LocalLevel.coe_smul_OO ExtCitation.pPrime_coe ExtCitation.extArithLoc_inr ExtCitation.extArithLoc_inl groupCohomology.selmerAdm_top groupCohomology.selmerAdm_bot groupCohomology.mem_orthogonal_iff Representation.twist_one groupCohomology.orthogonal_bot FreyPackage.mk.sizeOf_spec FreyPackage.mk.injEq Stickelberger.mem_exponentSet ExtCitation.archimedeanLoc_archimedeanGen
attribute [-simp] complexConjAlgEquiv_apply galRestrictionDatum_apply Ideal.coe_mapNonZero algAutToRingAut_apply JacobiSumStickelberger.mem_nsmulRange JacobiSumStickelberger.ModP.mapEnd_proj JacobiSumStickelberger.clEnd_clProj JacobiSumStickelberger.ModP.proj_apply JacobiSumStickelberger.ModP.mapHom_proj WeierstrassCurve.Affine.Point.galoisRepModuleEnd_apply groupCohomology.Cores.Transversal.mk.sizeOf_spec groupCohomology.Cores.Transversal.mk.injEq NumberField.SIdele.fibre_inr NumberField.SIdele.toFinite_hom_apply NumberField.SIdele.fibre_inl NumberField.SIdele.toArch_hom_apply NumberField.SUnits.coe_unitOfValuedEqOne NumberField.SUnits.val_zsmul NumberField.SUnits.val_add LT.TwistedNorm.sigmaPartialNorm_zero LT.TwistedNorm.GL2.traceDetCompanion_apply_10 LT.TwistedNorm.GL2.traceDetCompanion_apply_00 LT.TwistedNorm.GL2.traceDetCompanion_apply_01 LT.TwistedNorm.GL2.traceDetCompanion_apply_11

set_option autoImplicit false

open MeasureTheory NumberField NumberField.AdelicLevel NumberField.AdelicHaar IsDedekindDomain

attribute [local instance] NumberField.AdelicHaar.glBorel AutomorphicForm.centralizerBorel
  AutomorphicForm.twistedCentralizerBorel

open LanglandsTunnell.CubicInduction (diagUnits2)

namespace K56BPS

open scoped TensorProduct

section NBC

open scoped TensorProduct.RightActions

variable {K L : Type*} [Field K] [Field L] [Algebra K L]
variable {n : Type*} [Fintype n] [DecidableEq n]

theorem mem_normSet_mul {A : Type*} [CommRing A] [Algebra K A] {a b : A}
    (ha : a ∈ Set.range (fun t : (L ⊗[K] A)ˣ => Algebra.norm A (t : L ⊗[K] A)))
    (hb : b ∈ Set.range (fun t : (L ⊗[K] A)ˣ => Algebra.norm A (t : L ⊗[K] A))) :
    a * b ∈ Set.range (fun t : (L ⊗[K] A)ˣ => Algebra.norm A (t : L ⊗[K] A)) := by
  obtain ⟨s, rfl⟩ := ha
  obtain ⟨t, rfl⟩ := hb
  exact ⟨s * t, by simp⟩

theorem mem_normSet_inv {A : Type*} [CommRing A] [Algebra K A] (u : Aˣ)
    (hu : (u : A) ∈ Set.range (fun t : (L ⊗[K] A)ˣ => Algebra.norm A (t : L ⊗[K] A))) :
    ((u⁻¹ : Aˣ) : A) ∈ Set.range (fun t : (L ⊗[K] A)ˣ => Algebra.norm A (t : L ⊗[K] A)) := by
  obtain ⟨t, ht⟩ := hu
  refine ⟨t⁻¹, ?_⟩
  show Algebra.norm A ((t⁻¹ : (L ⊗[K] A)ˣ) : L ⊗[K] A) = ((u⁻¹ : Aˣ) : A)
  symm
  apply Units.inv_eq_of_mul_eq_one_left
  rw [← ht]
  show Algebra.norm A ((t⁻¹ : (L ⊗[K] A)ˣ) : L ⊗[K] A) * Algebra.norm A (t : L ⊗[K] A) = 1
  rw [← map_mul, Units.inv_mul, map_one]

theorem exists_norm_eq_of_mem_normSet [FiniteDimensional K L] {A : Type*} [CommRing A] [Algebra K A] {a : A}
    (ha : a ∈ Set.range (fun t : (L ⊗[K] A)ˣ => Algebra.norm A (t : L ⊗[K] A))) :
    ∃ z : A ⊗[K] L, Algebra.norm A z = a := by
  obtain ⟨t, rfl⟩ := ha
  refine ⟨(TensorProduct.RightActions.Algebra.TensorProduct.comm K A L).symm (t : L ⊗[K] A), ?_⟩
  show Algebra.norm A ((TensorProduct.RightActions.Algebra.TensorProduct.comm K A L).symm (t : L ⊗[K] A)) =
    Algebra.norm A (t : L ⊗[K] A)
  rw [← Algebra.norm_eq_of_algEquiv (TensorProduct.RightActions.Algebra.TensorProduct.comm K A L)
    ((TensorProduct.RightActions.Algebra.TensorProduct.comm K A L).symm (t : L ⊗[K] A)), AlgEquiv.apply_symm_apply]

end NBC

section Components

open AutomorphicForm NumberField.AdelicLevel
open LanglandsTunnell.CubicInduction (diagUnits2)

variable (K : Type) [Field K] [NumberField K]

noncomputable abbrev placeUnits (v : HeightOneSpectrum (𝓞 K)) : (AdeleRing (𝓞 K) K)ˣ →* (v.adicCompletion K)ˣ :=
  Units.map ((adelePlaceAlgHom K v).toRingHom : AdeleRing (𝓞 K) K →* v.adicCompletion K)

noncomputable abbrev archUnits : (AdeleRing (𝓞 K) K)ˣ →* (InfiniteAdeleRing K)ˣ :=
  Units.map ((adeleArchAlgHom K).toRingHom : AdeleRing (𝓞 K) K →* InfiniteAdeleRing K)

theorem finComponent_glFin_centralScalar_mul_diagUnits2 (Z U : (AdeleRing (𝓞 K) K)ˣ)
    (v : HeightOneSpectrum (𝓞 K)) :
    finComponent (𝓞 K) K v (glFin (𝓞 K) K (centralScalar (𝓞 K) K Z * diagUnits2 U 1)) =
      diagUnits2 (placeUnits K v (Z * U)) (placeUnits K v Z) := by
  ext i j
  rw [finComponent_apply]
  fin_cases i <;> fin_cases j <;>
    simp [glFin, centralScalar, Fin.sum_univ_two,
      LanglandsTunnell.CubicInduction.coe_diagUnits2, placeUnits] <;> rfl

theorem glArch_centralScalar_mul_diagUnits2 (Z U : (AdeleRing (𝓞 K) K)ˣ) :
    glArch (𝓞 K) K (centralScalar (𝓞 K) K Z * diagUnits2 U 1) =
      diagUnits2 (archUnits K (Z * U)) (archUnits K Z) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [glArch, centralScalar, Fin.sum_univ_two,
      LanglandsTunnell.CubicInduction.coe_diagUnits2, archUnits] <;> rfl

end Components

section Units

open AutomorphicForm

variable (K : Type) [Field K] [NumberField K]

theorem isUnit_sub_of_ne_one {A : Type} [CommRing A] [Algebra K A]
    (φ : AdeleRing (𝓞 K) K →ₐ[K] A) (Z : (AdeleRing (𝓞 K) K)ˣ) (u : Kˣ) (hu : (u : K) ≠ 1) :
    IsUnit (((Units.map (φ.toRingHom : AdeleRing (𝓞 K) K →* A)
        (Z * Units.map (algebraMap K (AdeleRing (𝓞 K) K) : K →* AdeleRing (𝓞 K) K) u) : Aˣ) : A) -
      ((Units.map (φ.toRingHom : AdeleRing (𝓞 K) K →* A) Z : Aˣ) : A)) := by
  have h : (((Units.map (φ.toRingHom : AdeleRing (𝓞 K) K →* A)
        (Z * Units.map (algebraMap K (AdeleRing (𝓞 K) K) : K →* AdeleRing (𝓞 K) K) u) : Aˣ) : A) -
      ((Units.map (φ.toRingHom : AdeleRing (𝓞 K) K →* A) Z : Aˣ) : A))
      = φ (Z : AdeleRing (𝓞 K) K) * algebraMap K A ((u : K) - 1) := by
    simp only [Units.coe_map, Units.val_mul, MonoidHom.coe_coe]
    rw [map_mul, map_sub, map_one, ← φ.commutes (u : K)]
    simp only [AlgHom.toRingHom_eq_coe, RingHom.coe_coe]
    ring
  rw [h]
  exact ((Units.isUnit Z).map φ).mul
    ((isUnit_iff_ne_zero.mpr (sub_ne_zero.mpr hu)).map (algebraMap K A))

end Units

end K56BPS

open scoped TensorProduct TensorProduct.RightActions in
open scoped Classical in

open AutomorphicForm in
open scoped TensorProduct.RightActions in

theorem solution
    (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
    [FiniteDimensional K L] [IsGalois K L] [DecidableEq (HeightOneSpectrum (𝓞 K))]
    (σ : L ≃ₐ[K] L) (hgen : ∀ τ : L ≃ₐ[K] L, τ ∈ Subgroup.zpowers σ)
    (hprime : (Module.finrank K L).Prime)
    (γ : GL (Fin 2) K)
    (hγ : (γ : Matrix (Fin 2) (Fin 2) K) 1 0 = 0 ∧ (γ : Matrix (Fin 2) (Fin 2) K) 0 1 = 0 ∧
      (γ : Matrix (Fin 2) (Fin 2) K) 0 0 / (γ : Matrix (Fin 2) (Fin 2) K) 1 1 ≠ 1)
    (uγ dγ : Kˣ)
    (huγ : (uγ : K) = (γ : Matrix (Fin 2) (Fin 2) K) 0 0 / (γ : Matrix (Fin 2) (Fin 2) K) 1 1)
    (hdγ : (dγ : K) = (γ : Matrix (Fin 2) (Fin 2) K) 1 1)
    (hγnn : (uγ : K) ∉ Set.range (Algebra.norm K : L → K))
    (z : (AdeleRing (𝓞 K) K)ˣ) :
    ∃ P : Finset (HeightOneSpectrum (𝓞 K)),
      (∀ v ∈ P, ¬ ∃ δ, AutomorphicForm.IsNormOf K L (v.adicCompletion K) σ
          (AdelicLevel.finComponent (𝓞 K) K v (AdelicLevel.glFin (𝓞 K) K
            (AutomorphicForm.centralScalar (𝓞 K) K (z * (Units.map (algebraMap K (AdeleRing (𝓞 K) K) : K →* AdeleRing (𝓞 K) K) dγ)) * diagUnits2 (Units.map (algebraMap K (AdeleRing (𝓞 K) K) : K →* AdeleRing (𝓞 K) K) uγ) 1))) δ) ∧
      (P.Nonempty ∨
        ¬ ∃ δ, AutomorphicForm.IsNormOf K L (InfiniteAdeleRing K) σ
          (AdelicLevel.glArch (𝓞 K) K
            (AutomorphicForm.centralScalar (𝓞 K) K (z * (Units.map (algebraMap K (AdeleRing (𝓞 K) K) : K →* AdeleRing (𝓞 K) K) dγ)) * diagUnits2 (Units.map (algebraMap K (AdeleRing (𝓞 K) K) : K →* AdeleRing (𝓞 K) K) uγ) 1)) δ) ∧
      ¬ (P.card = 1 ∧ ¬ (¬ ∃ δ, AutomorphicForm.IsNormOf K L (InfiniteAdeleRing K) σ
          (AdelicLevel.glArch (𝓞 K) K
            (AutomorphicForm.centralScalar (𝓞 K) K (z * (Units.map (algebraMap K (AdeleRing (𝓞 K) K) : K →* AdeleRing (𝓞 K) K) dγ)) * diagUnits2 (Units.map (algebraMap K (AdeleRing (𝓞 K) K) : K →* AdeleRing (𝓞 K) K) uγ) 1)) δ)) := by
  classical
  set ιK : K →* AdeleRing (𝓞 K) K := (algebraMap K (AdeleRing (𝓞 K) K) : K →* AdeleRing (𝓞 K) K) with hιK
  set Zd : (AdeleRing (𝓞 K) K)ˣ := z * Units.map ιK dγ with hZd
  set U : (AdeleRing (𝓞 K) K)ˣ := Units.map ιK uγ with hU
  by_cases hb : ∃ δ, AutomorphicForm.IsNormOf K L (InfiniteAdeleRing K) σ
      (AdelicLevel.glArch (𝓞 K) K (AutomorphicForm.centralScalar (𝓞 K) K Zd * diagUnits2 U 1)) δ
  swap
  · exact ⟨∅, by simp, Or.inr hb, by simp⟩
  have huγ1 : (uγ : K) ≠ 1 := by rw [huγ]; exact hγ.2.2
  haveI : IsCyclic (L ≃ₐ[K] L) := ⟨⟨σ, fun τ => Subgroup.mem_zpowers_iff.1 (hgen τ)⟩⟩

  have key : ∀ (A : Type) [CommRing A] [Algebra K A] (φ : AdeleRing (𝓞 K) K →ₐ[K] A),
      ((Units.map (φ.toRingHom : AdeleRing (𝓞 K) K →* A) (Zd * U) : Aˣ) : A) ∈
        Set.range (fun t : (L ⊗[K] A)ˣ => Algebra.norm A (t : L ⊗[K] A)) →
      ((Units.map (φ.toRingHom : AdeleRing (𝓞 K) K →* A) Zd : Aˣ) : A) ∈
        Set.range (fun t : (L ⊗[K] A)ˣ => Algebra.norm A (t : L ⊗[K] A)) →
      algebraMap K A (uγ : K) ∈ Set.range (fun t : (L ⊗[K] A)ˣ => Algebra.norm A (t : L ⊗[K] A)) := by
    intro A _ _ φ hZU hZ
    set φu : (AdeleRing (𝓞 K) K)ˣ →* Aˣ := Units.map (φ.toRingHom : AdeleRing (𝓞 K) K →* A) with hφu
    have hk : ((φu U : Aˣ) : A) = algebraMap K A (uγ : K) := by
      rw [hφu, hU, hιK]
      simp only [Units.coe_map]
      exact φ.commutes (uγ : K)
    rw [← hk, ← inv_mul_cancel_left (φu Zd) (φu U), ← map_mul, Units.val_mul]
    exact K56BPS.mem_normSet_mul (K56BPS.mem_normSet_inv _ hZ) hZU
  have hkinf : algebraMap K (InfiniteAdeleRing K) (uγ : K) ∈
      Set.range (fun t : (L ⊗[K] InfiniteAdeleRing K)ˣ =>
        Algebra.norm (InfiniteAdeleRing K) (t : L ⊗[K] InfiniteAdeleRing K)) := by
    rw [K56BPS.glArch_centralScalar_mul_diagUnits2] at hb
    have h := (AutomorphicForm.exists_isNormOf_diagUnits2_iff_mem_range_norm_of_isUnit_sub K L σ hgen
      (InfiniteAdeleRing K) _ _ (K56BPS.isUnit_sub_of_ne_one K (AutomorphicForm.adeleArchAlgHom K) Zd uγ huγ1)).1 hb
    exact key (InfiniteAdeleRing K) (AutomorphicForm.adeleArchAlgHom K) h.1 h.2
  have hkw : ∀ w : InfinitePlace K, algebraMap K w.Completion (uγ : K) ∈
      Set.range (fun t : (L ⊗[K] w.Completion)ˣ => Algebra.norm w.Completion (t : L ⊗[K] w.Completion)) := by
    intro w
    have h := (NumberField.InfiniteAdeleRing.mem_range_norm_tensorProduct_iff_forall_infinitePlace K L
      (Units.map (algebraMap K (InfiniteAdeleRing K) : K →* InfiniteAdeleRing K) uγ)).1
      (by simpa only [Units.coe_map, MonoidHom.coe_coe] using hkinf) w
    first | exact h | simpa only [Units.coe_map, MonoidHom.coe_coe] using h | (simp only [Units.coe_map, MonoidHom.coe_coe] at h; exact h) | (simp only [Units.coe_map, MonoidHom.coe_coe]; exact h) | (simp only [Units.coe_map, MonoidHom.coe_coe] at h ⊢; exact h)
  obtain ⟨hfin, hcount⟩ :=
    NumberField.finite_and_ncard_places_not_mem_range_norm_add_ne_one_of_forall_mem_zpowers_of_prime K L σ hgen hprime uγ
  have hSinf : {w : InfinitePlace K | algebraMap K w.Completion (uγ : K) ∉
      Set.range (fun x : (L ⊗[K] w.Completion)ˣ => Algebra.norm w.Completion (x : L ⊗[K] w.Completion))} = ∅ :=
    Set.eq_empty_of_forall_notMem fun w hw => hw (hkw w)
  rw [hSinf, Set.ncard_empty, add_zero, Set.ncard_eq_toFinset_card _ hfin] at hcount
  have hPne : hfin.toFinset.Nonempty := by
    rw [Finset.nonempty_iff_ne_empty]
    intro hP0
    apply hγnn
    have hall : ∀ v : HeightOneSpectrum (𝓞 K), algebraMap K (v.adicCompletion K) (uγ : K) ∈
        Set.range (fun x : (L ⊗[K] v.adicCompletion K)ˣ =>
          Algebra.norm (v.adicCompletion K) (x : L ⊗[K] v.adicCompletion K)) := by
      intro v
      by_contra hv
      have hmem : v ∈ hfin.toFinset := hfin.mem_toFinset.2 hv
      rw [hP0] at hmem
      exact absurd hmem (Finset.notMem_empty v)
    have hmem := NumberField.unitsMap_algebraMap_mem_range_idelicNorm_of_forall_exists_norm_eq K L uγ
      (fun v => K56BPS.exists_norm_eq_of_mem_normSet (hall v)) (K56BPS.exists_norm_eq_of_mem_normSet hkinf)
    obtain ⟨b, hb⟩ := NumberField.exists_algebraNorm_eq_of_mem_range_idelicNorm_of_isCyclic K L uγ hmem
    exact ⟨b, hb⟩
  refine ⟨hfin.toFinset, ?_, Or.inl hPne, fun h => hcount h.1⟩
  intro v hv hXv
  have hkv := (hfin.mem_toFinset.1 hv)
  apply hkv
  rw [K56BPS.finComponent_glFin_centralScalar_mul_diagUnits2] at hXv
  have h := (AutomorphicForm.exists_isNormOf_diagUnits2_iff_mem_range_norm_of_isUnit_sub K L σ hgen
    (v.adicCompletion K) _ _ (K56BPS.isUnit_sub_of_ne_one K (AutomorphicForm.adelePlaceAlgHom K v) Zd uγ huγ1)).1 hXv
  exact key (v.adicCompletion K) (AutomorphicForm.adelePlaceAlgHom K v) h.1 h.2
