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
namespace P2MW.S_ModularCurve_XOneP_exists_lift_comp_crossingChart_eq_specMap_lift_of_base_closedPoint_eq_twoChartModel_x1_mul

set_option autoImplicit false

p2m_open "MvPolynomial CategoryTheory CategoryTheory.Limits CategoryTheory.MonoidalCategory AlgebraicGeometry AlgebraicGeometry.RelPicard NeronModelInfra GoodReductionJacobian AlgebraicGeometry.SmoothProperCurve AlgebraicCurve"

theorem sic_main {Pl : Type} [CommRing Pl] [IsLocalRing Pl]
    {X : Scheme.{0}} (sX : X ⟶ Spec (CommRingCat.of Pl)) (xn : X) (tt : Pl)
    (U : X.Opens) (hxU : xn ∈ U)
    (f : (U : Scheme.{0}) ⟶ CrossingQuotient.crossingScheme tt)
    (hf : f ≫ Spec.map (CommRingCat.ofHom (algebraMap Pl (CrossingQuotient Pl tt))) = U.ι ≫ sX)
    (hfib : ∀ y : ↥(U : Scheme.{0}),
      (CrossingQuotient.U tt ∈ (f.base y).asIdeal ∧ CrossingQuotient.V tt ∈ (f.base y).asIdeal) ↔ U.ι.base y = xn)
    (sA : Spec (CommRingCat.of Pl) ⟶ X) (hsA : sA ≫ sX = 𝟙 _)
    (hsn : sA.base (IsLocalRing.closedPoint Pl) = xn) :
    ∃ (x' y' : Pl) (hxy : x' * y' = algebraMap Pl Pl tt)
      (sU : Spec (CommRingCat.of Pl) ⟶ (U : Scheme.{0})),
      x' ∈ IsLocalRing.maximalIdeal Pl ∧ y' ∈ IsLocalRing.maximalIdeal Pl ∧
      sU ≫ U.ι = sA ∧
      sU ≫ f = Spec.map (CommRingCat.ofHom (CrossingQuotient.lift (t := tt) x' y' hxy).toRingHom) := by
  classical
  set Q := CrossingQuotient Pl tt with hQ

  have hrange : Set.range sA.base ⊆ Set.range U.ι.base := by
    rintro _ ⟨z, rfl⟩
    rw [Scheme.Opens.range_ι]
    have hz : z ⤳ IsLocalRing.closedPoint Pl := (IsLocalRing.specializes_closedPoint z)
    have hz' : sA.base z ⤳ sA.base (IsLocalRing.closedPoint Pl) := hz.map sA.base.hom.continuous
    rw [hsn] at hz'
    exact hz'.mem_open U.isOpen hxU
  let sU : Spec (CommRingCat.of Pl) ⟶ (U : Scheme.{0}) := IsOpenImmersion.lift U.ι sA hrange
  have hsU : sU ≫ U.ι = sA := IsOpenImmersion.lift_fac U.ι sA hrange

  have hover : (sU ≫ f) ≫ Spec.map (CommRingCat.ofHom (algebraMap Pl Q)) = 𝟙 _ := by
    rw [Category.assoc, hf, ← Category.assoc, hsU, hsA]
  obtain ⟨ψ', hψ'⟩ : ∃ ψ' : CommRingCat.of Q ⟶ CommRingCat.of Pl, Spec.map ψ' = sU ≫ f := ⟨Spec.preimage _, Spec.map_preimage _⟩
  have hret : CommRingCat.ofHom (algebraMap Pl Q) ≫ ψ' = 𝟙 _ := by
    apply Spec.map_injective
    rw [Spec.map_comp, Spec.map_id, hψ', hover]
  let ψ : Q →+* Pl := ψ'.hom
  have hψalg : ∀ a : Pl, ψ (algebraMap Pl Q a) = a := by
    intro a
    have := congrArg (fun g => g.hom a) hret
    exact this
  let ψa : Q →ₐ[Pl] Pl := { ψ with commutes' := fun a => hψalg a }

  refine ⟨ψ (CrossingQuotient.U _), ψ (CrossingQuotient.V _), ?_, sU, ?_, ?_, hsU, ?_⟩
  · rw [← map_mul, CrossingQuotient.mk_X_mul_mk_X, Algebra.algebraMap_self, RingHom.id_apply]
    exact hψalg _
  ·
    have hy0 : U.ι.base (sU.base (IsLocalRing.closedPoint Pl)) = xn := by
      rw [← Scheme.Hom.comp_apply, hsU, hsn]
    have hv := ((hfib (sU.base (IsLocalRing.closedPoint Pl))).2 hy0).1
    rw [← Scheme.Hom.comp_apply, ← hψ'] at hv
    exact hv
  · have hy0 : U.ι.base (sU.base (IsLocalRing.closedPoint Pl)) = xn := by
      rw [← Scheme.Hom.comp_apply, hsU, hsn]
    have hv := ((hfib (sU.base (IsLocalRing.closedPoint Pl))).2 hy0).2
    rw [← Scheme.Hom.comp_apply, ← hψ'] at hv
    exact hv
  · rw [← hψ']
    congr 1
    apply CommRingCat.hom_ext
    show ψa.toRingHom = _
    congr 1
    apply CrossingQuotient.algHom_ext_chart
    · rw [CrossingQuotient.lift_U]; rfl
    · rw [CrossingQuotient.lift_V]; rfl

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
    (ϖ : A) (hϖ : IsLocalRing.maximalIdeal A = Ideal.span {ϖ})

    [Algebra A (AlgebraicClosure ℚ)] [Algebra L (AlgebraicClosure ℚ)] [IsScalarTower A L (AlgebraicClosure ℚ)]

    (Pl : ValuationSubring (AlgebraicClosure ℚ)) (hPl : Pl.LiesOverPrime p)
    (ρ : A →+* ↥Pl) (hρ : Pl.subtype.comp ρ = algebraMap A (AlgebraicClosure ℚ))
    (πk : ↥Pl →+* k) (hAlgk : algebraMap A k = πk.comp ρ) (hπk : Function.Surjective πk)

    (bc : pullback (ModularCurve.TwoChart.modelTo A (↥K) j) (specMap A k) ⟶ pullback (ModularCurve.TwoChart.modelTo A (↥K) j) (Spec.map (CommRingCat.ofHom ρ)))
    (hbc₁ : bc ≫ pullback.fst _ _ = pullback.fst _ _)
    (hbc₂ : bc ≫ pullback.snd _ _ = pullback.snd _ _ ≫ Spec.map (CommRingCat.ofHom πk))

    (ν : ↥(pullback i₁.1 i₂.1))
    (e : ℕ)
    (U : (pullback (ModularCurve.TwoChart.modelTo A (↥K) j) (Spec.map (CommRingCat.ofHom ρ))).Opens)
    (hxU : (pullback.fst i₁.1 i₂.1 ≫ i₁.1 ≫ bc).base ν ∈ U)
    (f : (U : Scheme.{0}) ⟶ CrossingQuotient.crossingScheme ((ρ ϖ) ^ e))
    (hf : f ≫ Spec.map (CommRingCat.ofHom (algebraMap ↥Pl (CrossingQuotient ↥Pl ((ρ ϖ) ^ e)))) =
      U.ι ≫ pullback.snd _ _)
    (hfib : ∀ y : ↥(U : Scheme.{0}),
      (CrossingQuotient.U ((ρ ϖ) ^ e) ∈ (f.base y).asIdeal ∧
        CrossingQuotient.V ((ρ ϖ) ^ e) ∈ (f.base y).asIdeal) ↔
      U.ι.base y = (pullback.fst i₁.1 i₂.1 ≫ i₁.1 ≫ bc).base ν)

    (sA : Spec (CommRingCat.of ↥Pl) ⟶ pullback (ModularCurve.TwoChart.modelTo A (↥K) j) (Spec.map (CommRingCat.ofHom ρ)))
    (hsA : sA ≫ pullback.snd _ _ = 𝟙 _)
    (hsn : sA.base (IsLocalRing.closedPoint ↥Pl) =
      (pullback.fst i₁.1 i₂.1 ≫ i₁.1 ≫ bc).base ν) :
    ∃ (x' y' : ↥Pl) (hxy : x' * y' = algebraMap ↥Pl ↥Pl ((ρ ϖ) ^ e))
      (sU : Spec (CommRingCat.of ↥Pl) ⟶ (U : Scheme.{0})),
      x' ∈ IsLocalRing.maximalIdeal ↥Pl ∧ y' ∈ IsLocalRing.maximalIdeal ↥Pl ∧
      sU ≫ U.ι = sA ∧
      sU ≫ f = Spec.map (CommRingCat.ofHom (CrossingQuotient.lift (t := (ρ ϖ) ^ e) x' y' hxy).toRingHom) := by
  exact sic_main (pullback.snd (ModularCurve.TwoChart.modelTo A (↥K) j) (Spec.map (CommRingCat.ofHom ρ)))
    ((pullback.fst i₁.1 i₂.1 ≫ i₁.1 ≫ bc).base ν) ((ρ ϖ) ^ e) U hxU f hf hfib sA hsA hsn
