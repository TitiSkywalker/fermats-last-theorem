module
public import Mathlib
public import Definitions.Def_ModularCurve_TwoChartModel
public import Definitions.Def_ModularCurve_X1
public import Definitions.Def_ModularCurve_JOnePGeom
public import Definitions.Def_AlgebraicGeometry_NeronModelPropertyBundleCarrier
public import Definitions.Def_AlgebraicGeometry_RelativePicardFunctor
public import Definitions.Def_AlgebraicGeometry_RepresentsRelSubPic
public import Definitions.Def_AlgebraicGeometry_RelPicardAlgEquivZeroCut
public import Definitions.Def_SheafOfModules_Monoidal
public import P2M.Util
public import Definitions.Def_AlgebraicGeometry_SmoothProperCurveBase
public import Definitions.Def_AlgebraicGeometry_RelativePic0DesignationBaseChange
public import Definitions.Def_AlgebraicGeometry_RelSubPicBaseChange
public import Definitions.Def_AlgebraicGeometry_RelPicardPullback
public import Definitions.Def_AlgebraicGeometry_ModulesRigidify
public import Definitions.Def_AlgebraicGeometry_NeronModelEndomorphismExtension
public import Definitions.Def_ModularCurve_JOnePOpsV2
public import Definitions.Def_ModularCurve_X1HeckeModule
public import Definitions.Def_AlgebraicGeometry_RelSubPicGroup
public import Theorems.Thm_AlgebraicGeometry_Scheme_Modules_IsInvertible_exists_tensor_inverse
public import Definitions.Def_AlgebraicGeometry_RelPicardAlgEquivZeroGroupCut
public import Definitions.Def_AlgebraicCurve_CurveModel
public import Definitions.Def_AlgebraicCurve_IsCurveOver
public import Definitions.Def_AlgebraicGeometry_IdealSheafModule
public import Definitions.Def_AlgebraicGeometry_RelEffCartierDivOfPoint
public import Definitions.Def_ModularCurve_IgusaFunctionFieldX1
public import Definitions.Def_AlgebraicCurve_GluedPic0
public import Definitions.Def_AlgebraicCurve_WeilDatum
public import Definitions.Def_MvPolynomial_CrossingResolutionScheme
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_XOneP_forall_exists_spec_hom_pullback_comp_snd_eq_and_base_closedPoint_eq_of_surjective_twoChartModel_x1_mul

set_option autoImplicit false

p2m_open "MvPolynomial CategoryTheory CategoryTheory.Limits CategoryTheory.MonoidalCategory AlgebraicGeometry AlgebraicGeometry.RelPicard NeronModelInfra GoodReductionJacobian AlgebraicGeometry.SmoothProperCurve AlgebraicCurve"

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
    (O : Type) [CommRing O] [IsDomain O] [IsDiscreteValuationRing O]
    (ρO : A →+* O) (toκ : O →+* k) (htoκ : toκ.comp ρO = algebraMap A k) (hsurj : Function.Surjective toκ)
    (bc : pullback (ModularCurve.TwoChart.modelTo A (↥K) j) (specMap A k) ⟶ pullback (ModularCurve.TwoChart.modelTo A (↥K) j) (Spec.map (CommRingCat.ofHom ρO)))
    (hbc₁ : bc ≫ pullback.fst _ _ = pullback.fst _ _)
    (hbc₂ : bc ≫ pullback.snd _ _ = pullback.snd _ _ ≫ Spec.map (CommRingCat.ofHom toκ)) :
    ∀ x : ↥(pullback i₁.1 i₂.1),
      ∃ s : Spec (CommRingCat.of (IsLocalRing.ResidueField O)) ⟶ pullback (ModularCurve.TwoChart.modelTo A (↥K) j) (Spec.map (CommRingCat.ofHom ρO)),
        s ≫ pullback.snd _ _ = Spec.map (CommRingCat.ofHom (IsLocalRing.residue O)) ∧
        s.base (IsLocalRing.closedPoint (IsLocalRing.ResidueField O)) = (pullback.fst i₁.1 i₂.1 ≫ i₁.1 ≫ bc).base x := by
  intro x
  classical

  have hker : RingHom.ker toκ = IsLocalRing.maximalIdeal O :=
    IsLocalRing.eq_maximalIdeal (RingHom.ker_isMaximal_of_surjective toκ hsurj)
  let e : IsLocalRing.ResidueField O ≃+* k :=
    (Ideal.quotEquivOfEq hker.symm).trans (RingHom.quotientKerEquivOfSurjective hsurj)
  have he : ∀ o : O, e (IsLocalRing.residue O o) = toκ o := fun o => by
    show RingHom.quotientKerEquivOfSurjective hsurj (Ideal.quotEquivOfEq hker.symm (Ideal.Quotient.mk _ o)) = toκ o
    rw [Ideal.quotEquivOfEq_mk]
    exact RingHom.quotientKerEquivOfSurjective_apply_mk hsurj o
  have hcomp : (e.symm : k →+* IsLocalRing.ResidueField O).comp toκ = IsLocalRing.residue O := by
    ext o
    show e.symm (toκ o) = IsLocalRing.residue O o
    rw [← he, RingEquiv.symm_apply_apply]

  let g : pullback i₁.1 i₂.1 ⟶ Spec (CommRingCat.of k) := pullback.fst i₁.1 i₂.1 ≫ c₁
  haveI : LocallyOfFiniteType g := inferInstance
  haveI : JacobsonSpace ↥(pullback i₁.1 i₂.1) := LocallyOfFiniteType.jacobsonSpace g
  haveI : Finite ↥(pullback i₁.1 i₂.1) := Nat.finite_of_card_ne_zero (by rw [hn]; exact hn0.ne')
  have hx : IsClosed ({x} : Set ↥(pullback i₁.1 i₂.1)) := isClosed_discrete _
  let t : Spec (CommRingCat.of k) ⟶ pullback i₁.1 i₂.1 := pointOfClosedPoint g x hx
  have htg : t ≫ g = 𝟙 _ := pointOfClosedPoint_comp g x hx
  have htx : t.base (IsLocalRing.closedPoint k) = x := pointOfClosedPoint_apply g x hx _

  let u : Spec (CommRingCat.of k) ⟶ pullback (ModularCurve.TwoChart.modelTo A (↥K) j) (Spec.map (CommRingCat.ofHom ρO)) :=
    t ≫ pullback.fst i₁.1 i₂.1 ≫ i₁.1 ≫ bc
  have husnd : u ≫ pullback.snd _ _ = Spec.map (CommRingCat.ofHom toκ) := by
    show (t ≫ pullback.fst i₁.1 i₂.1 ≫ i₁.1 ≫ bc) ≫ pullback.snd _ _ = _
    rw [Category.assoc, Category.assoc, Category.assoc, hbc₂, ← Category.assoc i₁.1, i₁.2]
    show t ≫ (pullback.fst i₁.1 i₂.1 ≫ c₁) ≫ Spec.map (CommRingCat.ofHom toκ) = _
    rw [← Category.assoc, htg, Category.id_comp]

  refine ⟨Spec.map (CommRingCat.ofHom (e.symm : k →+* IsLocalRing.ResidueField O)) ≫ u, ?_, ?_⟩
  · rw [Category.assoc, husnd, ← Spec.map_comp, ← CommRingCat.ofHom_comp, hcomp]
  · rw [Scheme.Hom.comp_apply]
    have hpt : (Spec.map (CommRingCat.ofHom (e.symm : k →+* IsLocalRing.ResidueField O))).base
        (IsLocalRing.closedPoint (IsLocalRing.ResidueField O)) = IsLocalRing.closedPoint k := Subsingleton.elim _ _
    rw [hpt]
    show (t ≫ pullback.fst i₁.1 i₂.1 ≫ i₁.1 ≫ bc).base (IsLocalRing.closedPoint k) = _
    rw [Scheme.Hom.comp_apply, htx]
