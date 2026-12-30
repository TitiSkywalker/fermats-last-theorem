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
public import P2M.Sol.S_AlgebraicGeometry_existsUnique_section_comp_eq_of_universallyClosed_of_isSeparated
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_XOneP_exists_sections_valuationSubring_extending_and_reduction_eq_of_mem_inertia_of_curveModel_twoChartModel_x1_mul

set_option autoImplicit false

attribute [-instance] IsScalarTower.of_algHom

p2m_open "CategoryTheory CategoryTheory.Limits CategoryTheory.MonoidalCategory AlgebraicGeometry AlgebraicGeometry.RelPicard NeronModelInfra GoodReductionJacobian AlgebraicGeometry.SmoothProperCurve AlgebraicCurve"

namespace PtExtAsm

theorem Spec_map_ofHom_comp {R S T : Type} [CommRing R] [CommRing S] [CommRing T] (f : R →+* S) (g : S →+* T) :
    Spec.map (CommRingCat.ofHom (g.comp f)) = Spec.map (CommRingCat.ofHom g) ≫ Spec.map (CommRingCat.ofHom f) := by
  rw [CommRingCat.ofHom_comp, Spec.map_comp]

theorem ker_eq_maximalIdeal_of_surjective {O k : Type} [CommRing O] [IsLocalRing O] [Field k] (f : O →+* k)
    (hf : Function.Surjective f) : RingHom.ker f = IsLocalRing.maximalIdeal O :=
  IsLocalRing.eq_maximalIdeal (RingHom.ker_isMaximal_of_surjective f hf)

end PtExtAsm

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

    [IsProper (ModularCurve.TwoChart.modelTo A (↥K) j)]

    [Algebra A (AlgebraicClosure ℚ)] [Algebra L (AlgebraicClosure ℚ)] [IsScalarTower A L (AlgebraicClosure ℚ)]

    (Mη : CurveModel (AlgebraicClosure ℚ) (ModularCurve.x1FunctionFieldBar (M * p)))
    (eη : Mη.C ⟶ pullback (ModularCurve.TwoChart.modelTo A (↥K) j) (specMap A (AlgebraicClosure ℚ))) [IsIso eη]
    (heη : eη ≫ pullback.snd (ModularCurve.TwoChart.modelTo A (↥K) j) (specMap A (AlgebraicClosure ℚ)) = Mη.toBase)

    (Pl : ValuationSubring (AlgebraicClosure ℚ)) (hPl : Pl.LiesOverPrime p)
    (ρ : A →+* ↥Pl) (hρ : Pl.subtype.comp ρ = algebraMap A (AlgebraicClosure ℚ))
    (πk : ↥Pl →+* k) (hAlgk : algebraMap A k = πk.comp ρ) (hπk : Function.Surjective πk)
    (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) (hσI : σ ∈ Pl.inertiaSubgroupIn ℚ)
    (hσL : ∀ l : L, σ (algebraMap L (AlgebraicClosure ℚ) l) = algebraMap L (AlgebraicClosure ℚ) l)
    (P P' : {q : Spec (CommRingCat.of (AlgebraicClosure ℚ)) ⟶ Mη.C // q ≫ Mη.toBase = 𝟙 _})
    (hP' : P'.1 ≫ eη ≫ pullback.fst (ModularCurve.TwoChart.modelTo A (↥K) j) (specMap A (AlgebraicClosure ℚ)) =
      Spec.map (CommRingCat.ofHom (σ : (AlgebraicClosure ℚ) →+* (AlgebraicClosure ℚ))) ≫ P.1 ≫ eη ≫ pullback.fst (ModularCurve.TwoChart.modelTo A (↥K) j) (specMap A (AlgebraicClosure ℚ))) :
    ∃ (Pt Pt' : SchemeHomOver (Spec.map (CommRingCat.ofHom ρ)) (ModularCurve.TwoChart.modelTo A (↥K) j))
      (uκ : Spec (CommRingCat.of k) ⟶ pullback (ModularCurve.TwoChart.modelTo A (↥K) j) (specMap A k))
      (σPl : ↥Pl →+* ↥Pl),
      P.1 ≫ eη ≫ pullback.fst (ModularCurve.TwoChart.modelTo A (↥K) j) (specMap A (AlgebraicClosure ℚ)) = Spec.map (CommRingCat.ofHom Pl.subtype) ≫ Pt.1 ∧
      P'.1 ≫ eη ≫ pullback.fst (ModularCurve.TwoChart.modelTo A (↥K) j) (specMap A (AlgebraicClosure ℚ)) = Spec.map (CommRingCat.ofHom Pl.subtype) ≫ Pt'.1 ∧
      uκ ≫ pullback.fst _ _ = Spec.map (CommRingCat.ofHom πk) ≫ Pt.1 ∧
      uκ ≫ pullback.fst _ _ = Spec.map (CommRingCat.ofHom πk) ≫ Pt'.1 ∧
      uκ ≫ pullback.snd _ _ = 𝟙 _ ∧
      Pl.subtype.comp σPl = (σ : (AlgebraicClosure ℚ) →+* (AlgebraicClosure ℚ)).comp Pl.subtype ∧
      πk.comp σPl = πk ∧
      Pt'.1 = Spec.map (CommRingCat.ofHom σPl) ≫ Pt.1 := by
  classical

  obtain ⟨τ, hτI, hτσ⟩ := Subgroup.mem_map.mp hσI
  have hτσ' : (τ : (AlgebraicClosure ℚ) ≃ₐ[ℚ] (AlgebraicClosure ℚ)) = σ := hτσ
  let σPl : ↥Pl →+* ↥Pl := MulSemiringAction.toRingHom (↥(Pl.decompositionSubgroup ℚ)) ↥Pl τ
  have hσPl : ∀ x : ↥Pl, ((σPl x : ↥Pl) : AlgebraicClosure ℚ) = σ (x : AlgebraicClosure ℚ) := by
    intro x
    show (((τ • x : ↥Pl)) : AlgebraicClosure ℚ) = σ (x : AlgebraicClosure ℚ)
    rw [← hτσ']
    rfl
  have h6 : Pl.subtype.comp σPl = (σ : (AlgebraicClosure ℚ) →+* (AlgebraicClosure ℚ)).comp Pl.subtype := by
    ext x
    exact hσPl x

  have hkerπ : RingHom.ker πk = IsLocalRing.maximalIdeal ↥Pl := PtExtAsm.ker_eq_maximalIdeal_of_surjective πk hπk
  have h7 : πk.comp σPl = πk := by
    ext x
    show πk (σPl x) = πk x
    rw [← sub_eq_zero, ← map_sub, ← RingHom.mem_ker, hkerπ, ← IsLocalRing.residue_eq_zero_iff, map_sub, sub_eq_zero]
    show IsLocalRing.residue ↥Pl (τ • x) = IsLocalRing.residue ↥Pl x
    rw [IsLocalRing.ResidueField.residue_smul]
    have hτ1 := MonoidHom.mem_ker.mp hτI
    have := congrArg (fun e : IsLocalRing.ResidueField ↥Pl ≃+* IsLocalRing.ResidueField ↥Pl => e (IsLocalRing.residue ↥Pl x)) hτ1
    exact this

  have hσρ : σPl.comp ρ = ρ := by
    ext a
    show ((σPl (ρ a) : ↥Pl) : AlgebraicClosure ℚ) = (ρ a : AlgebraicClosure ℚ)
    rw [hσPl]
    have hρa : ((ρ a : ↥Pl) : AlgebraicClosure ℚ) = algebraMap A (AlgebraicClosure ℚ) a := congrArg (fun f : A →+* AlgebraicClosure ℚ => f a) hρ
    rw [hρa, IsScalarTower.algebraMap_apply A L (AlgebraicClosure ℚ), hσL]

  let f := pullback.snd (ModularCurve.TwoChart.modelTo A (↥K) j) (Spec.map (CommRingCat.ofHom ρ))
  have hPA : (P.1 ≫ eη ≫ pullback.fst (ModularCurve.TwoChart.modelTo A (↥K) j) (specMap A (AlgebraicClosure ℚ))) ≫ ModularCurve.TwoChart.modelTo A (↥K) j =
      Spec.map (CommRingCat.ofHom Pl.subtype) ≫ Spec.map (CommRingCat.ofHom ρ) := by
    rw [Category.assoc, Category.assoc, pullback.condition, reassoc_of% heη, reassoc_of% P.2,
      ← PtExtAsm.Spec_map_ofHom_comp, hρ]
  let x : Spec (CommRingCat.of (AlgebraicClosure ℚ)) ⟶ pullback (ModularCurve.TwoChart.modelTo A (↥K) j) (Spec.map (CommRingCat.ofHom ρ)) :=
    pullback.lift (P.1 ≫ eη ≫ pullback.fst (ModularCurve.TwoChart.modelTo A (↥K) j) (specMap A (AlgebraicClosure ℚ))) (Spec.map (CommRingCat.ofHom Pl.subtype)) hPA
  have hxf : x ≫ f = Spec.map (CommRingCat.ofHom (algebraMap ↥Pl (AlgebraicClosure ℚ))) := by
    show x ≫ pullback.snd _ _ = _
    rw [pullback.lift_snd]
    rfl
  obtain ⟨s₀, ⟨hs₀f, hs₀x⟩, -⟩ :=
    AlgebraicGeometry.existsUnique_section_comp_eq_of_universallyClosed_of_isSeparated (R := ↥Pl) (K := AlgebraicClosure ℚ) f x hxf
  let Pt : SchemeHomOver (Spec.map (CommRingCat.ofHom ρ)) (ModularCurve.TwoChart.modelTo A (↥K) j) :=
    ⟨s₀ ≫ pullback.fst _ _, by rw [Category.assoc, pullback.condition, reassoc_of% hs₀f]⟩
  have hPt : P.1 ≫ eη ≫ pullback.fst (ModularCurve.TwoChart.modelTo A (↥K) j) (specMap A (AlgebraicClosure ℚ)) = Spec.map (CommRingCat.ofHom Pl.subtype) ≫ Pt.1 := by
    show _ = Spec.map (CommRingCat.ofHom Pl.subtype) ≫ s₀ ≫ pullback.fst _ _
    have : Spec.map (CommRingCat.ofHom Pl.subtype) = Spec.map (CommRingCat.ofHom (algebraMap ↥Pl (AlgebraicClosure ℚ))) := rfl
    rw [this, reassoc_of% hs₀x]
    exact (pullback.lift_fst _ _ _).symm

  let Pt' : SchemeHomOver (Spec.map (CommRingCat.ofHom ρ)) (ModularCurve.TwoChart.modelTo A (↥K) j) :=
    ⟨Spec.map (CommRingCat.ofHom σPl) ≫ Pt.1, by
      rw [Category.assoc, Pt.2, ← PtExtAsm.Spec_map_ofHom_comp, hσρ]⟩
  have huA : (Spec.map (CommRingCat.ofHom πk) ≫ Pt.1) ≫ ModularCurve.TwoChart.modelTo A (↥K) j = 𝟙 _ ≫ specMap A k := by
    rw [Category.assoc, Pt.2, ← PtExtAsm.Spec_map_ofHom_comp, ← hAlgk, Category.id_comp]
  let uκ : Spec (CommRingCat.of k) ⟶ pullback (ModularCurve.TwoChart.modelTo A (↥K) j) (specMap A k) :=
    pullback.lift (Spec.map (CommRingCat.ofHom πk) ≫ Pt.1) (𝟙 _) huA
  refine ⟨Pt, Pt', uκ, σPl, hPt, ?_, pullback.lift_fst _ _ _, ?_, pullback.lift_snd _ _ _, h6, h7, rfl⟩
  ·
    rw [hP', hPt]
    show Spec.map (CommRingCat.ofHom (σ : (AlgebraicClosure ℚ) →+* (AlgebraicClosure ℚ))) ≫ Spec.map (CommRingCat.ofHom Pl.subtype) ≫ Pt.1 =
      Spec.map (CommRingCat.ofHom Pl.subtype) ≫ Spec.map (CommRingCat.ofHom σPl) ≫ Pt.1
    rw [← Category.assoc (Spec.map (CommRingCat.ofHom (σ : (AlgebraicClosure ℚ) →+* (AlgebraicClosure ℚ)))),
      ← PtExtAsm.Spec_map_ofHom_comp Pl.subtype (σ : (AlgebraicClosure ℚ) →+* (AlgebraicClosure ℚ)), ← h6,
      PtExtAsm.Spec_map_ofHom_comp σPl Pl.subtype, Category.assoc]
  ·
    show uκ ≫ pullback.fst _ _ = Spec.map (CommRingCat.ofHom πk) ≫ Spec.map (CommRingCat.ofHom σPl) ≫ Pt.1
    rw [← Category.assoc (Spec.map (CommRingCat.ofHom πk)) (Spec.map (CommRingCat.ofHom σPl)), ← PtExtAsm.Spec_map_ofHom_comp σPl πk, h7]
    exact pullback.lift_fst _ _ _
