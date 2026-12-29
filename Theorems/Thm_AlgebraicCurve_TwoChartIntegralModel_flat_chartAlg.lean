module
public import Mathlib
public import Definitions.Def_AlgebraicCurve_TwoChartIntegralModel
public import P2M.Util
public import P2M.Sol.S_AlgebraicCurve_TwoChartIntegralModel_flat_chartAlg
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

theorem AlgebraicCurve.TwoChartIntegralModel.flat_chartAlg
    {R F : Type u} [CommRing R] [IsDomain R] [IsBezout R] [Field F] [Algebra R F]
    (hRF : Function.Injective (algebraMap R F)) (S : Set F) :
    Module.Flat R ↥(AlgebraicCurve.TwoChartIntegralModel.chartAlg R F S) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicCurve_TwoChartIntegralModel_flat_chartAlg.solution
