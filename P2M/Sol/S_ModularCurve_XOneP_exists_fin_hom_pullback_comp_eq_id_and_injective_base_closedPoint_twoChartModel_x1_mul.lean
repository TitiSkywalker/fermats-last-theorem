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
namespace P2MW.S_ModularCurve_XOneP_exists_fin_hom_pullback_comp_eq_id_and_injective_base_closedPoint_twoChartModel_x1_mul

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
    (hred : IsReduced (pullback i₁.1 i₂.1)) (n : ℕ) (hn : Nat.card ↥(pullback i₁.1 i₂.1) = n) (hn0 : 0 < n) :
    ∃ z : Fin n → (Spec (CommRingCat.of k) ⟶ pullback i₁.1 i₂.1),
      (∀ i, (z i ≫ pullback.fst i₁.1 i₂.1) ≫ c₁ = 𝟙 _) ∧ (∀ i, (z i ≫ pullback.snd i₁.1 i₂.1) ≫ c₂ = 𝟙 _) ∧
      Function.Injective fun i => (z i).base (IsLocalRing.closedPoint k) := by
  classical

  let g : pullback i₁.1 i₂.1 ⟶ Spec (CommRingCat.of k) := pullback.fst i₁.1 i₂.1 ≫ c₁
  haveI : LocallyOfFiniteType g := inferInstance
  haveI : JacobsonSpace ↥(pullback i₁.1 i₂.1) := LocallyOfFiniteType.jacobsonSpace g
  haveI : Finite ↥(pullback i₁.1 i₂.1) := Nat.finite_of_card_ne_zero (by rw [hn]; exact hn0.ne')
  have pt : ∀ x : ↥(pullback i₁.1 i₂.1), ∃ t : Spec (CommRingCat.of k) ⟶ pullback i₁.1 i₂.1,
      t ≫ g = 𝟙 _ ∧ t.base (IsLocalRing.closedPoint k) = x := fun x =>
    ⟨pointOfClosedPoint g x (isClosed_discrete _), pointOfClosedPoint_comp g x (isClosed_discrete _),
      pointOfClosedPoint_apply g x (isClosed_discrete _) _⟩
  choose t ht htx using pt

  have hi₁ : i₁.1 ≫ baseChange A (ModularCurve.TwoChart.modelTo A (↥K) j) k = c₁ := i₁.2
  have hi₂ : i₂.1 ≫ baseChange A (ModularCurve.TwoChart.modelTo A (↥K) j) k = c₂ := i₂.2
  have hg₂ : pullback.snd i₁.1 i₂.1 ≫ c₂ = g :=
    calc pullback.snd i₁.1 i₂.1 ≫ c₂ = pullback.snd i₁.1 i₂.1 ≫ i₂.1 ≫ baseChange A (ModularCurve.TwoChart.modelTo A (↥K) j) k := by rw [hi₂]
      _ = pullback.fst i₁.1 i₂.1 ≫ i₁.1 ≫ baseChange A (ModularCurve.TwoChart.modelTo A (↥K) j) k := by
          rw [← Category.assoc, ← pullback.condition, Category.assoc]
      _ = pullback.fst i₁.1 i₂.1 ≫ c₁ := by rw [hi₁]

  let e : ↥(pullback i₁.1 i₂.1) ≃ Fin n := (Finite.equivFin _).trans (finCongr hn)
  refine ⟨fun i => t (e.symm i), fun i => ?_, fun i => ?_, ?_⟩
  · rw [Category.assoc]; exact ht _
  · rw [Category.assoc, hg₂]; exact ht _
  · intro i i' h
    apply e.symm.injective
    simpa only [htx] using h
