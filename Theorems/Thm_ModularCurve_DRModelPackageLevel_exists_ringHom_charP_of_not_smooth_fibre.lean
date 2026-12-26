module
public import Mathlib
public import Definitions.Def_AlgebraicGeometry_NeronModelPropertyBundleCarrier
public import Definitions.Def_AlgebraicGeometry_RelativePicardFunctor
public import Definitions.Def_AlgebraicGeometry_RepresentsRelSubPic
public import Definitions.Def_AlgebraicGeometry_RelPicardAlgEquivZeroCut
public import Definitions.Def_AlgebraicGeometry_RelPicardChartSections
public import Definitions.Def_AlgebraicGeometry_SmoothProperCurveBase
public import Definitions.Def_AlgebraicGeometry_TwoAffineOpenCover
public import Definitions.Def_AlgebraicGeometry_TwoChartCechSectionsOf
public import Definitions.Def_SheafOfModules_Monoidal
public import Definitions.Def_ModularCurve_DRModelPackageLevel
public import P2M.Sol.S_ModularCurve_DRModelPackageLevel_exists_ringHom_charP_of_not_smooth_fibre
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits MonoidalCategory AlgebraicGeometry AlgebraicGeometry.RelPicard
  AlgebraicGeometry.SmoothProperCurve NeronModelInfra GoodReductionJacobian ModularCurve

theorem ModularCurve.DRModelPackageLevel.exists_ringHom_charP_of_not_smooth_fibre
    (N₀ q : ℕ) [NeZero N₀] [Fact q.Prime] (hqN : ¬ q ∣ N₀) (𝔓 : DRModelPackageLevel N₀ q hqN)
    {k : Type} [Field k] [IsAlgClosed k] (s : Spec (CommRingCat.of k) ⟶ Spec (CommRingCat.of (DRLevel.R q)))
    (hns : ¬ Smooth (pullback.snd (DRLevel.toBase N₀ q) s)) :
    ∃ (toκ : DRLevel.R q →+* k) (_ : CharP k q), s = Spec.map (CommRingCat.ofHom toκ) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_DRModelPackageLevel_exists_ringHom_charP_of_not_smooth_fibre.solution
