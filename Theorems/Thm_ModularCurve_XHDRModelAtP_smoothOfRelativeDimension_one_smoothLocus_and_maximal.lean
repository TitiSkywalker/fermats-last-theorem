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
public import Definitions.Def_ModularCurve_XHDRModelAtP
public import P2M.Sol.S_ModularCurve_XHDRModelAtP_smoothOfRelativeDimension_one_smoothLocus_and_maximal
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits MonoidalCategory AlgebraicGeometry AlgebraicGeometry.RelPicard
  AlgebraicGeometry.SmoothProperCurve NeronModelInfra GoodReductionJacobian ModularCurve ModularCurve.XHDRLevel
open scoped MatrixGroups

theorem ModularCurve.XHDRModelAtP.smoothOfRelativeDimension_one_smoothLocus_and_maximal
    (p M : ℕ) [Fact p.Prime] [NeZero M] (H : Subgroup (ZMod M)ˣ) (hpM : p ∣ M) (hpM2 : ¬ p ^ 2 ∣ M)
    (hj : jqModC ℚ ∈ qExpFunctionFieldC ℚ (⊤ : Subgroup SL(2, ℤ)))
    (𝔛 : XHDRModelAtP p M H hpM hj) :
    SmoothOfRelativeDimension 1 (𝔛.smoothLocus.ι ≫ (toBase p (ΓM M H) hj)) ∧
    (∀ W : (X p (ΓM M H) hj).Opens, SmoothOfRelativeDimension 1 (W.ι ≫ (toBase p (ΓM M H) hj)) → W ≤ 𝔛.smoothLocus) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_XHDRModelAtP_smoothOfRelativeDimension_one_smoothLocus_and_maximal.solution
