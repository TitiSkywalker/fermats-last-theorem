module
public import Mathlib
public import Definitions.Def_ModularCurve_TwoChartModel
public import Definitions.Def_ModularCurve_X1
public import Definitions.Def_AlgebraicGeometry_NeronModelPropertyBundleCarrier
public import Definitions.Def_AlgebraicGeometry_RelativePicardFunctor
public import Definitions.Def_AlgebraicGeometry_RepresentsRelSubPic
public import Definitions.Def_AlgebraicGeometry_RelPicardAlgEquivZeroCut
public import Definitions.Def_AlgebraicGeometry_RelPicardChartSections
public import Definitions.Def_AlgebraicGeometry_SmoothProperCurveBase
public import Definitions.Def_AlgebraicGeometry_TwoAffineOpenCover
public import Definitions.Def_AlgebraicGeometry_TwoChartCechSectionsOf
public import Definitions.Def_SheafOfModules_Monoidal

public import Theorems.Thm_AlgebraicGeometry_smoothOfRelativeDimension_of_irreducibleSpace
public import Theorems.Thm_AlgebraicGeometry_SchemeHomOver_apply_closedPoint_mem_smoothLocus_of_isRegularLocalRing_stalk
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_range_subset_of_isRegularLocalRing_of_smoothOfRelativeDimension_maximal

set_option autoImplicit false

p2m_open "CategoryTheory CategoryTheory.Limits CategoryTheory.MonoidalCategory AlgebraicGeometry AlgebraicGeometry.RelPicard AlgebraicGeometry.SmoothProperCurve NeronModelInfra GoodReductionJacobian"

theorem solution
    (A : Type) [CommRing A] [IsDomain A] [IsDiscreteValuationRing A]
    {C : Scheme.{0}} [IsIntegral C] (c : C ⟶ Spec (CommRingCat.of A)) [IsProper c] [Flat c]
    (hreg : ∀ x : C, IsRegularLocalRing (C.presheaf.stalk x))
    (U : C.Opens) [SmoothOfRelativeDimension 1 (U.ι ≫ c)]
    (hUmax : ∀ W : C.Opens, SmoothOfRelativeDimension 1 (W.ι ≫ c) → W ≤ U) (hUne : (U : Set C).Nonempty)
    (ε : SchemeHomOver (𝟙 (Spec (CommRingCat.of A))) c) :
    Set.range ε.1.base ⊆ (U : Set C) := by
  classical
  rintro _ ⟨t, rfl⟩

  have hspec : ε.1.base t ⤳ ε.1.base (IsLocalRing.closedPoint A) :=
    (IsLocalRing.specializes_closedPoint t).map ε.1.continuous
  suffices h0 : ε.1.base (IsLocalRing.closedPoint A) ∈ (U : Set C) from hspec.mem_open U.isOpen h0

  haveI : LocallyOfFinitePresentation c := inferInstance
  have hx0 : ε.1.base (IsLocalRing.closedPoint A) ∈ c.smoothLocus :=
    AlgebraicGeometry.SchemeHomOver.apply_closedPoint_mem_smoothLocus_of_isRegularLocalRing_stalk A c ε (hreg _)

  have hWsm : Smooth (c.smoothLocus.ι ≫ c) := by
    apply Scheme.Hom.smoothLocus_eq_top_iff.mp
    rw [← Scheme.Hom.preimage_smoothLocus_eq]
    exact c.smoothLocus.ι_preimage_self
  have hUW : U ≤ c.smoothLocus := by
    intro y hy
    haveI : Smooth (U.ι ≫ c) := SmoothOfRelativeDimension.smooth 1 _
    have h := (U.ι ≫ c).smoothLocus_eq_top
    rw [← Scheme.Hom.preimage_smoothLocus_eq] at h
    have hmem : (⟨y, hy⟩ : ↥U) ∈ U.ι ⁻¹ᵁ c.smoothLocus := by rw [h]; trivial
    exact hmem
  haveI : Nonempty (c.smoothLocus : Scheme.{0}) := ⟨⟨_, hx0⟩⟩
  haveI : IsIntegral (c.smoothLocus : Scheme.{0}) := inferInstance
  haveI := hWsm
  have hV : ((c.smoothLocus.ι ⁻¹ᵁ U : (c.smoothLocus : Scheme.{0}).Opens) : Set (c.smoothLocus : Scheme.{0})).Nonempty := by
    obtain ⟨x, hx⟩ := hUne
    exact ⟨⟨x, hUW hx⟩, hx⟩
  haveI : SmoothOfRelativeDimension 1 ((c.smoothLocus.ι ⁻¹ᵁ U).ι ≫ c.smoothLocus.ι ≫ c) := by
    rw [show (c.smoothLocus.ι ⁻¹ᵁ U).ι ≫ c.smoothLocus.ι ≫ c = (c.smoothLocus.ι ∣_ U) ≫ U.ι ≫ c from by
      rw [← Category.assoc, ← morphismRestrict_ι, Category.assoc]]
    have h : SmoothOfRelativeDimension (0 + 1) ((c.smoothLocus.ι ∣_ U) ≫ U.ι ≫ c) := inferInstance
    rwa [Nat.zero_add] at h
  exact hUmax c.smoothLocus
    (AlgebraicGeometry.smoothOfRelativeDimension_of_irreducibleSpace 1 (c.smoothLocus.ι ≫ c) (c.smoothLocus.ι ⁻¹ᵁ U) hV) hx0
