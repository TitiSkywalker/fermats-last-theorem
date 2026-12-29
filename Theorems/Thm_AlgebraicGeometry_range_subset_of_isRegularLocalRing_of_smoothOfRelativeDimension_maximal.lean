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
public import P2M.Sol.S_AlgebraicGeometry_range_subset_of_isRegularLocalRing_of_smoothOfRelativeDimension_maximal
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits MonoidalCategory AlgebraicGeometry AlgebraicGeometry.RelPicard
  AlgebraicGeometry.SmoothProperCurve NeronModelInfra GoodReductionJacobian

theorem AlgebraicGeometry.range_subset_of_isRegularLocalRing_of_smoothOfRelativeDimension_maximal
    (A : Type) [CommRing A] [IsDomain A] [IsDiscreteValuationRing A]
    {C : Scheme.{0}} [IsIntegral C] (c : C ⟶ Spec (CommRingCat.of A)) [IsProper c] [Flat c]
    (hreg : ∀ x : C, IsRegularLocalRing (C.presheaf.stalk x))
    (U : C.Opens) [SmoothOfRelativeDimension 1 (U.ι ≫ c)]
    (hUmax : ∀ W : C.Opens, SmoothOfRelativeDimension 1 (W.ι ≫ c) → W ≤ U) (hUne : (U : Set C).Nonempty)
    (ε : SchemeHomOver (𝟙 (Spec (CommRingCat.of A))) c) :
    Set.range ε.1.base ⊆ (U : Set C) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_range_subset_of_isRegularLocalRing_of_smoothOfRelativeDimension_maximal.solution
