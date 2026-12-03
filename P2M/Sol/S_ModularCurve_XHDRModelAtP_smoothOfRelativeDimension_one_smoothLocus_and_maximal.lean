import Mathlib
import Definitions.Def_AlgebraicGeometry_NeronModelPropertyBundleCarrier
import Definitions.Def_AlgebraicCurve_CurveModel
import P2M.Util
import Definitions.Def_ModularCurve_XHDRModelAtP
namespace P2MW.S_ModularCurve_XHDRModelAtP_smoothOfRelativeDimension_one_smoothLocus_and_maximal

set_option autoImplicit false

p2m_open "CategoryTheory CategoryTheory.Limits CategoryTheory.MonoidalCategory AlgebraicGeometry AlgebraicGeometry.RelPicard AlgebraicGeometry.SmoothProperCurve NeronModelInfra GoodReductionJacobian ModularCurve ModularCurve.XHDRLevel"

open scoped MatrixGroups

theorem solution
    (p M : ℕ) [Fact p.Prime] [NeZero M] (H : Subgroup (ZMod M)ˣ) (hpM : p ∣ M) (hpM2 : ¬ p ^ 2 ∣ M)
    (hj : jqModC ℚ ∈ qExpFunctionFieldC ℚ (⊤ : Subgroup SL(2, ℤ)))
    (𝔛 : XHDRModelAtP p M H hpM hj) :
    SmoothOfRelativeDimension 1 (𝔛.smoothLocus.ι ≫ (toBase p (ΓM M H) hj)) ∧
    (∀ W : (X p (ΓM M H) hj).Opens, SmoothOfRelativeDimension 1 (W.ι ≫ (toBase p (ΓM M H) hj)) → W ≤ 𝔛.smoothLocus) := by
  exact ⟨𝔛.smoothLocus_relDim, fun W hW => 𝔛.smoothLocus_maximal W (SmoothOfRelativeDimension.smooth 1 _)⟩
