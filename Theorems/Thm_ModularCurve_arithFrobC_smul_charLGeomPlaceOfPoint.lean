module
public import Definitions.Def_ModularCurve_CoeffSemilinearAut
public import Definitions.Def_ModularCurve_SpecializeModuli
public import P2M.Sol.S_ModularCurve_arithFrobC_smul_charLGeomPlaceOfPoint
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-instance] AlgebraicCurve.RationalFunctionField.instNontrivialSubtypeUnitsWithZeroMultiplicativeIntMemSubgroupValueGroupRatFuncValuationInftyValuation_definitions
attribute [-simp] AlgebraicCurve.RationalFunctionField.placeInfty_toValuationSubring AlgebraicCurve.RationalFunctionField.placeEquivOption_placeInfty AlgebraicCurve.RationalFunctionField.placeEquivOption_symm_some AlgebraicCurve.RationalFunctionField.placeEquivOption_placeOfPoint AlgebraicCurve.RationalFunctionField.placeEquivOption_symm_none AlgebraicCurve.Divisor.evalFun_zero AlgebraicCurve.Place.evalAt_one

open AlgebraicCurve ModularCurve
theorem ModularCurve.arithFrobC_smul_charLGeomPlaceOfPoint
    (q : ℕ) {K : Type*} [Field K] [Fact q.Prime] [CharP K q] [PerfectField K] (a : K) :
    ModularCurve.arithFrobC q K 1 • ModularCurve.charLGeomPlaceOfPoint K a
      = ModularCurve.charLGeomPlaceOfPoint K (a ^ q) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_arithFrobC_smul_charLGeomPlaceOfPoint.solution
