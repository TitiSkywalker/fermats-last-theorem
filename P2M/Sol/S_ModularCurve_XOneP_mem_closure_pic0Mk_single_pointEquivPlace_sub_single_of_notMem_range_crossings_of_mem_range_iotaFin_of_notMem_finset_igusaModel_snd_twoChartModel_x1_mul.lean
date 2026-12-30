module
public import Mathlib
public import Definitions.Def_FLTPrelim_Ramification
public import Definitions.Def_ModularCurve_X1PrimitiveSpecializationAtP
public import Definitions.Def_ModularCurve_TwoChartModel
public import Definitions.Def_ModularCurve_JOnePGeom
public import Definitions.Def_AlgebraicGeometry_NeronModelPropertyBundleCarrier
public import Definitions.Def_AlgebraicGeometry_RelativePicardFunctor
public import Definitions.Def_AlgebraicGeometry_RepresentsRelSubPic
public import Definitions.Def_AlgebraicGeometry_RelPicardAlgEquivZeroCut
public import Definitions.Def_SheafOfModules_Monoidal
public import Definitions.Def_AlgebraicGeometry_SmoothProperCurveBase
public import Definitions.Def_AlgebraicGeometry_RelativePic0DesignationBaseChange
public import Definitions.Def_AlgebraicGeometry_RelSubPicBaseChange
public import Definitions.Def_AlgebraicGeometry_RelPicardPullback
public import Definitions.Def_AlgebraicGeometry_ModulesRigidify
public import Definitions.Def_AlgebraicGeometry_NeronModelEndomorphismExtension
public import Definitions.Def_ModularCurve_JOnePOpsV2
public import Definitions.Def_AlgebraicGeometry_RelSubPicGroup
public import Theorems.Thm_AlgebraicGeometry_Scheme_Modules_IsInvertible_exists_tensor_inverse
public import Definitions.Def_AlgebraicGeometry_RelPicardAlgEquivZeroGroupCut
public import Definitions.Def_AlgebraicCurve_CurveModel
public import Definitions.Def_AlgebraicCurve_IsCurveOver
public import Definitions.Def_AlgebraicGeometry_IdealSheafModule
public import Definitions.Def_AlgebraicGeometry_RelEffCartierDivOfPoint
public import Definitions.Def_ModularCurve_IgusaFunctionFieldX1
public import Definitions.Def_AlgebraicCurve_GluedPic0

public import Theorems.Thm_AlgebraicCurve_Pic0_mem_closure_mk_single_sub_single_of_notMem
public import Theorems.Thm_AlgebraicCurve_CurveModel_infinite_place
public import P2M.Sol.S_AlgebraicCurve_kaehlerRankOne_of_transcendental
public import Theorems.Thm_AlgebraicCurve_Divisor_degree_eq_sum
public import Theorems.Thm_AlgebraicCurve_Place_adicValuation_isRankOneDiscrete
public import Theorems.Thm_AlgebraicCurve_Place_adicValuation_isTrivialOn
public import Theorems.Thm_AlgebraicCurve_Place_adicValuation_valuationSubring
public import Theorems.Thm_AlgebraicCurve_Place_finite_residueField_of_finiteDimensional
public import Theorems.Thm_AlgebraicCurve_Place_isEquiv_adicValuation_of_valuationSubring_eq
public import Theorems.Thm_AlgebraicCurve_Place_mem_iff_ord_nonneg
public import Theorems.Thm_AlgebraicCurve_Place_mem_of_ord_nonneg
public import Theorems.Thm_AlgebraicCurve_Place_ord_algebraMap
public import Theorems.Thm_AlgebraicCurve_Place_ord_nonneg_of_mem
public import Theorems.Thm_AlgebraicCurve_Place_ord_ofHeightOneSpectrum_ne_zero_iff
public import Theorems.Thm_AlgebraicCurve_Place_sum_ramificationIndex_mul_inertiaDeg_fiberOver
public import Theorems.Thm_AlgebraicCurve_RationalFunctionField_deg_ofHeightOneSpectrum
public import Theorems.Thm_AlgebraicCurve_RationalFunctionField_eq_ofHeightOneSpectrum_or_eq_placeInfty
public import Theorems.Thm_AlgebraicCurve_RationalFunctionField_exists_forall_ne_ofHeightOneSpectrum
public import Theorems.Thm_AlgebraicCurve_RationalFunctionField_finite_setOf_ord_ne_zero
public import Theorems.Thm_AlgebraicCurve_RationalFunctionField_ord_eq_neg_intDegree_of_forall_ne_ofHeightOneSpectrum
public import Theorems.Thm_AlgebraicCurve_RationalFunctionField_ord_ofHeightOneSpectrum_of_span
public import Theorems.Thm_AlgebraicCurve_instIsCurveOverRatFunc
public import P2M.Sol.S_AlgebraicCurve_finite_compl_of_isOpen
public import Theorems.Thm_AlgebraicCurve_essFiniteType_functionField
public import Theorems.Thm_AlgebraicCurve_isCurveOver_of_ringEquiv_functionField_of_isIntegral_of_smoothOfRelativeDimension_one
public import P2M.Sol.S_AlgebraicCurve_exists_transcendental_isSeparable_of_finrank_kaehlerDifferential_eq_one
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_XOneP_mem_closure_pic0Mk_single_pointEquivPlace_sub_single_of_notMem_range_crossings_of_mem_range_iotaFin_of_notMem_finset_igusaModel_snd_twoChartModel_x1_mul
attribute [-instance] AlgebraicCurve.Place.instIsPrimeCenter AlgebraicCurve.Place.instIsFractionRingIntegralClosureAt AlgebraicCurve.Place.instIsTorsionFreeSubtypeMemValuationSubringToValuationSubringIntegralClosureAt AlgebraicCurve.Place.instIsDedekindDomainIntegralClosureAt AlgebraicCurve.Place.instFiniteSubtypeMemValuationSubringToValuationSubringIntegralClosureAt AlgebraicCurve.Place.instIsRankOneDiscreteWithZeroMultiplicativeIntAdicValuation AlgebraicCurve.Place.instIsTrivialOnWithZeroMultiplicativeIntAdicValuation AlgebraicCurve.RationalFunctionField.instNontrivialSubtypeUnitsWithZeroMultiplicativeIntMemSubgroupValueGroupRatFuncValuationInftyValuation_definitions
attribute [-simp] AlgebraicCurve.Place.placeOfPrime_toValuationSubring AlgebraicCurve.Place.mem_fiberOver AlgebraicCurve.Place.fiberEquiv_symm_apply AlgebraicCurve.Place.fiberEquiv_apply AlgebraicCurve.Place.centerHeightOneSpectrum_asIdeal AlgebraicCurve.IsFrobeniusEndo.frobNormRingHom_apply ModularCurve.frobeniusPushforwardGeomLevelPic0_mk ModularCurve.coe_frobeniusGeomLevelEquiv_apply ModularCurve.coe_frobeniusPushforwardGeomLevelDegZero ModularCurve.heckeFibreGeomLevelPic0OfIsCurveOver_mk ModularCurve.frobeniusGeomLevel_apply_coe ModularCurve.frobeniusPullbackGeomLevelPic0OfIsCurveOver_mk ModularCurve.coe_heckeFibreGeomLevelDegZero ModularCurve.coe_frobeniusPullbackGeomLevelDegZero ModularCurve.frobeniusPullbackGeomLevelPic0_mk ModularCurve.frobeniusPullbackGeomLevel_single ModularCurve.heckeFibreGeomLevelPic0_mk ModularCurve.frobeniusPushforwardGeomLevelPic0OfIsCurveOver_mk ModularCurve.frobeniusPushforwardGeomLevel_single ModularCurve.qExpandAlgC_apply AlgebraicCurve.Place.congrEquiv_symm_apply AlgebraicCurve.RationalFunctionField.heightOneSpectrumOfIrreducible_asIdeal AlgebraicCurve.Place.congrRingEquiv_toValuationSubring AlgebraicCurve.Place.congrEquiv_apply AlgebraicCurve.Place.coe_comapSymmRingEquiv_apply AlgebraicCurve.RationalFunctionField.deg_placeOfPoint AlgebraicCurve.coe_frobeniusPushforwardDegZero AlgebraicCurve.IsFrobeniusEndo.coe_frobeniusPullbackDegZero ModularCurve.reduceModBivar_C_X ModularCurve.laurentMap_coeff ModularCurve.reduceModBivar_X ModularCurve.laurentMap_single ModularCurve.evalAtJInt_X ModularCurve.evalAtJMod_X ModularCurve.jqNMod_one AlgebraicCurve.RationalFunctionField.placeInfty_toValuationSubring AlgebraicCurve.RationalFunctionField.placeEquivOption_placeInfty AlgebraicCurve.RationalFunctionField.placeEquivOption_symm_some AlgebraicCurve.RationalFunctionField.placeEquivOption_placeOfPoint AlgebraicCurve.RationalFunctionField.placeEquivOption_symm_none
attribute [-simp] AlgebraicCurve.Divisor.evalFun_zero AlgebraicCurve.Place.evalAt_one

set_option autoImplicit false

p2m_open "CategoryTheory CategoryTheory.Limits CategoryTheory.MonoidalCategory AlgebraicGeometry AlgebraicGeometry.RelPicard NeronModelInfra GoodReductionJacobian AlgebraicGeometry.SmoothProperCurve AlgebraicCurve"

namespace GenChartTools

theorem pointEquivPlace_symm_base {K : Type*} [Field K] [IsAlgClosed K] {L : Type*} [Field L] [Algebra K L]
    (M : AlgebraicCurve.CurveModel K L) (V : AlgebraicCurve.Place K L) :
    (M.pointEquivPlace.symm V).1.base (IsLocalRing.closedPoint K) = (M.placeEquiv.symm V).1 := by
  change (((pointEquivClosedPoint M.toBase).symm (M.placeEquiv.symm V)).1).base (IsLocalRing.closedPoint K) = _
  rw [pointEquivClosedPoint_symm_apply_coe]
  exact pointOfClosedPoint_apply M.toBase _ _ _

theorem essFiniteType_of_curveModel {K : Type*} [Field K] {L : Type*} [Field L] [Algebra K L]
    (M : AlgebraicCurve.CurveModel K L) : Algebra.EssFiniteType K L := by
  letI := M.functionFieldAlgebra
  haveI : Algebra.EssFiniteType K M.C.functionField := AlgebraicCurve.essFiniteType_functionField M.toBase
  exact (Algebra.EssFiniteType.iff_of_algEquiv M.ffAlgEquiv).mpr inferInstance

theorem good_point {K : Type} [Field K] [IsAlgClosed K] {F : Type} [Field F] [Algebra K F]
    (Mdl : AlgebraicCurve.CurveModel K F) {C Y : Scheme.{0}} (cb : C ⟶ Spec (CommRingCat.of K))
    (e : Mdl.C ≅ C) (he : e.hom ≫ cb = Mdl.toBase) (g : C ⟶ Y) (R : Set ↥C) (W : Set ↥Y)
    (V : AlgebraicCurve.Place K F)
    (hR : e.hom.base ((Mdl.pointEquivPlace.symm V).1.base (IsLocalRing.closedPoint K)) ∉ R)
    (hW : g.base (e.hom.base ((Mdl.pointEquivPlace.symm V).1.base (IsLocalRing.closedPoint K))) ∈ W) :
    ∃ c : SchemeHomOver (𝟙 (Spec (CommRingCat.of K))) cb,
      (∀ t, c.1.base t ∉ R) ∧ (∀ t, (c.1 ≫ g).base t ∈ W) ∧
      Mdl.pointEquivPlace ⟨c.1 ≫ e.inv, by rw [← he, Category.assoc, e.inv_hom_id_assoc]; exact c.2⟩ = V := by
  refine ⟨⟨(Mdl.pointEquivPlace.symm V).1 ≫ e.hom, by rw [Category.assoc, he]; exact (Mdl.pointEquivPlace.symm V).2⟩,
    ?_, ?_, ?_⟩
  · intro t
    obtain rfl : t = IsLocalRing.closedPoint K := Subsingleton.elim _ _
    change ((Mdl.pointEquivPlace.symm V).1 ≫ e.hom).base (IsLocalRing.closedPoint K) ∉ R
    exact hR
  · intro t
    obtain rfl : t = IsLocalRing.closedPoint K := Subsingleton.elim _ _
    change (((Mdl.pointEquivPlace.symm V).1 ≫ e.hom) ≫ g).base (IsLocalRing.closedPoint K) ∈ W
    exact hW
  · rw [Equiv.apply_eq_iff_eq_symm_apply]
    apply Subtype.ext
    change ((Mdl.pointEquivPlace.symm V).1 ≫ e.hom) ≫ e.inv = (Mdl.pointEquivPlace.symm V).1
    rw [Category.assoc, e.hom_inv_id, Category.comp_id]

end GenChartTools

theorem solution
    (p : ℕ) [Fact p.Prime] (M : ℕ) [NeZero M] (hM : 5 ≤ M) (hpM : ¬ p ∣ M)
    (L : Type) [Field L] [CharZero L] [IsCyclotomicExtension {p} ℚ L]
    (ζ : L) (hζ : IsPrimitiveRoot ζ p)
    (K : IntermediateField L (LaurentSeries L))
    (hK : K = ModularCurve.laurentBaseChange L (ModularCurve.x1FunctionField (M * p)))
    (A : Type) [CommRing A] [IsDomain A] [IsDiscreteValuationRing A] [Algebra A L] [IsFractionRing A L]
    (hAp : (p : A) ∈ IsLocalRing.maximalIdeal A) (hζA : ∃ z : A, algebraMap A L z = ζ)
    [Algebra A ↥K] [IsScalarTower A L ↥K]
    (j : ↥K) (hj : ((j : LaurentSeries L)) = ModularCurve.coeffEmb L ModularCurve.jq) [Fact (j ≠ 0)]

    (k : Type) [Field k] [IsAlgClosed k] [CharP k p] [Algebra A k]
    (C₁ C₂ : Scheme.{0}) (c₁ : C₁ ⟶ Spec (CommRingCat.of k)) (c₂ : C₂ ⟶ Spec (CommRingCat.of k))
    [IsProper c₁] [SmoothOfRelativeDimension 1 c₁] [GeometricallyIntegral c₁]
    [IsProper c₂] [SmoothOfRelativeDimension 1 c₂] [GeometricallyIntegral c₂]
    (i₁ : SchemeHomOver c₁ (baseChange A (ModularCurve.TwoChart.modelTo A (↥K) j) k)) (i₂ : SchemeHomOver c₂ (baseChange A (ModularCurve.TwoChart.modelTo A (↥K) j) k))
    [IsClosedImmersion i₁.1] [IsClosedImmersion i₂.1]
    (hcover : ∀ z : ↥(pullback (ModularCurve.TwoChart.modelTo A (↥K) j) (specMap A k)), z ∈ Set.range i₁.1.base ∨ z ∈ Set.range i₂.1.base)
    (hred : IsReduced (pullback i₁.1 i₂.1)) (n : ℕ) (hn : Nat.card ↥(pullback i₁.1 i₂.1) = n) (hn0 : 0 < n)

    (w : ModularCurve.IntegralWeightOneForm k M)
    (Mdl₂ : AlgebraicCurve.CurveModel k ↥(ModularCurve.igusaFunctionFieldX1C k M w)) (e₂ : Mdl₂.C ≅ C₂)
    (he₂ : e₂.hom ≫ c₂ = Mdl₂.toBase)
    [hne₂ : Nonempty (Scheme.Opens.toScheme ((e₂.hom ≫ i₂.1 ≫ pullback.fst (ModularCurve.TwoChart.modelTo A (↥K) j) (specMap A k)) ⁻¹ᵁ ((ModularCurve.TwoChart.ιFin A (↥K) j) ''ᵁ ⊤)))] :
    ∀ (S : Finset (AlgebraicCurve.Place k ↥(ModularCurve.igusaFunctionFieldX1C k M w)))
      (x : AlgebraicCurve.Pic0 k ↥(ModularCurve.igusaFunctionFieldX1C k M w)),
      x ∈ AddSubgroup.closure
        {y : AlgebraicCurve.Pic0 k ↥(ModularCurve.igusaFunctionFieldX1C k M w) |
          ∃ (c c' : SchemeHomOver (𝟙 (Spec (CommRingCat.of k))) c₂)
            (_ : (∀ t, c.1.base t ∉ Set.range (pullback.snd i₁.1 i₂.1).base))
            (_ : (∀ t, (c.1 ≫ i₂.1 ≫ pullback.fst (ModularCurve.TwoChart.modelTo A (↥K) j) (specMap A k)).base t ∈
          Set.range (ModularCurve.TwoChart.ιFin A (↥K) j).base))
            (_ : (∀ t, c'.1.base t ∉ Set.range (pullback.snd i₁.1 i₂.1).base))
            (_ : (∀ t, (c'.1 ≫ i₂.1 ≫ pullback.fst (ModularCurve.TwoChart.modelTo A (↥K) j) (specMap A k)).base t ∈
          Set.range (ModularCurve.TwoChart.ιFin A (↥K) j).base))
            (_ : Mdl₂.pointEquivPlace ⟨c.1 ≫ e₂.inv, by rw [← he₂, Category.assoc, e₂.inv_hom_id_assoc]; exact c.2⟩ ∉ S)
            (_ : Mdl₂.pointEquivPlace ⟨c'.1 ≫ e₂.inv, by rw [← he₂, Category.assoc, e₂.inv_hom_id_assoc]; exact c'.2⟩ ∉ S)
            (h : Finsupp.single (Mdl₂.pointEquivPlace ⟨c.1 ≫ e₂.inv, by rw [← he₂, Category.assoc, e₂.inv_hom_id_assoc]; exact c.2⟩) (1 : ℤ) -
                Finsupp.single (Mdl₂.pointEquivPlace ⟨c'.1 ≫ e₂.inv, by rw [← he₂, Category.assoc, e₂.inv_hom_id_assoc]; exact c'.2⟩) 1 ∈
              Divisor.degZero (K := k) (F := ↥(ModularCurve.igusaFunctionFieldX1C k M w))),
            y = Pic0.mk ⟨_, h⟩} := by
  intro S x
  classical

  let Φ : Mdl₂.C ⟶ ModularCurve.TwoChartModel A (↥K) j :=
    e₂.hom ≫ i₂.1 ≫ pullback.fst (ModularCurve.TwoChart.modelTo A (↥K) j) (specMap A k)
  let U : Mdl₂.C.Opens := Φ ⁻¹ᵁ ((ModularCurve.TwoChart.ιFin A (↥K) j) ''ᵁ ⊤)
  let R : Set ↥C₂ := Set.range (pullback.snd i₁.1 i₂.1).base
  let Bad : Set ↥Mdl₂.C := e₂.hom.base ⁻¹' R ∪ (U : Set ↥Mdl₂.C)ᶜ

  haveI : IsCurveOver k ↥(ModularCurve.igusaFunctionFieldX1C k M w) :=
    AlgebraicCurve.isCurveOver_of_ringEquiv_functionField_of_isIntegral_of_smoothOfRelativeDimension_one
      Mdl₂.toBase Mdl₂.ffEquiv Mdl₂.ffEquiv_algebraMap
  haveI : Algebra.EssFiniteType k ↥(ModularCurve.igusaFunctionFieldX1C k M w) := GenChartTools.essFiniteType_of_curveModel Mdl₂
  haveI : Infinite (AlgebraicCurve.Place k ↥(ModularCurve.igusaFunctionFieldX1C k M w)) := Mdl₂.infinite_place

  have he₂inj : Function.Injective e₂.hom.base := by
    intro a b hab
    have := congrArg e₂.inv.base hab
    change (e₂.hom ≫ e₂.inv).base a = (e₂.hom ≫ e₂.inv).base b at this
    rwa [e₂.hom_inv_id] at this
  haveI : Finite ↥(pullback i₁.1 i₂.1) := Nat.finite_of_card_ne_zero (by rw [hn]; exact hn0.ne')
  have hR : R.Finite := Set.finite_range _
  have hUne : (U : Set ↥Mdl₂.C).Nonempty := by
    obtain ⟨⟨u, hu⟩⟩ := hne₂
    exact ⟨u, hu⟩
  have hBad : Bad.Finite :=
    (hR.preimage he₂inj.injOn).union (AlgebraicCurve.finite_compl_of_isOpen Mdl₂.toBase U hUne)

  let pt : AlgebraicCurve.Place k ↥(ModularCurve.igusaFunctionFieldX1C k M w) → ↥Mdl₂.C :=
    fun V => (Mdl₂.pointEquivPlace.symm V).1.base (IsLocalRing.closedPoint k)
  have hpt : ∀ V, pt V = (Mdl₂.placeEquiv.symm V).1 := fun V => GenChartTools.pointEquivPlace_symm_base Mdl₂ V
  have hptinj : Function.Injective pt := by
    intro V W h
    rw [hpt, hpt] at h
    exact Mdl₂.placeEquiv.symm.injective (Subtype.ext h)
  let T : Set (AlgebraicCurve.Place k ↥(ModularCurve.igusaFunctionFieldX1C k M w)) := pt ⁻¹' Bad
  have hT : T.Finite := hBad.preimage hptinj.injOn

  obtain ⟨V₀, hV₀⟩ := Infinite.exists_notMem_finset (hT.toFinset ∪ S)

  have good : ∀ V, V ∉ hT.toFinset ∪ S →
      ∃ c : SchemeHomOver (𝟙 (Spec (CommRingCat.of k))) c₂,
        (∀ t, c.1.base t ∉ Set.range (pullback.snd i₁.1 i₂.1).base) ∧
        (∀ t, (c.1 ≫ i₂.1 ≫ pullback.fst (ModularCurve.TwoChart.modelTo A (↥K) j) (specMap A k)).base t ∈
          Set.range (ModularCurve.TwoChart.ιFin A (↥K) j).base) ∧
        Mdl₂.pointEquivPlace ⟨c.1 ≫ e₂.inv, by rw [← he₂, Category.assoc, e₂.inv_hom_id_assoc]; exact c.2⟩ = V := by
    intro V hV
    rw [Finset.mem_union, not_or, Set.Finite.mem_toFinset] at hV
    have hV' : pt V ∉ Bad := hV.1
    rw [Set.mem_union, not_or, Set.mem_preimage, Set.mem_compl_iff, not_not] at hV'
    obtain ⟨hVR, hVU⟩ := hV'
    have hVU' : Φ.base (pt V) ∈ ((ModularCurve.TwoChart.ιFin A (↥K) j) ''ᵁ ⊤ : Set _) := hVU
    obtain ⟨a, -, ha⟩ := hVU'
    refine GenChartTools.good_point Mdl₂ c₂ e₂ he₂
      (i₂.1 ≫ pullback.fst (ModularCurve.TwoChart.modelTo A (↥K) j) (specMap A k))
      (Set.range (pullback.snd i₁.1 i₂.1).base) (Set.range (ModularCurve.TwoChart.ιFin A (↥K) j).base) V hVR ⟨a, ?_⟩
    exact ha

  obtain ⟨c', hc'1, hc'2, hc'⟩ := good V₀ hV₀
  have hV₀S : V₀ ∉ S := fun hh => hV₀ (Finset.mem_union_right _ hh)
  have key := AlgebraicCurve.Pic0.mem_closure_mk_single_sub_single_of_notMem (hT.toFinset ∪ S) V₀ hV₀ x
  subst hc'
  refine AddSubgroup.closure_mono ?_ key
  rintro y ⟨V, hV, h, rfl⟩
  obtain ⟨c, hc1, hc2, hc⟩ := good V hV
  have hVS : V ∉ S := fun hh => hV (Finset.mem_union_right _ hh)
  subst hc
  exact ⟨c, c', hc1, hc2, hc'1, hc'2, hVS, hV₀S, h, rfl⟩
