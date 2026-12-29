module
public import Definitions.Def_ModularCurve_JqCoeff
public import Definitions.Def_ModularCurve_LaurentCoeff
public import Mathlib.RingTheory.IntegralClosure.IsIntegral.Defs
public import Mathlib.Algebra.Polynomial.Lifts
public import P2M.Util
public import P2M.Sol.S_ModularCurve_isIntegralElem_coeffMap_of_isIntegral_adjoin_jq
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem ModularCurve.isIntegralElem_coeffMap_of_isIntegral_adjoin_jq (y : LaurentSeries ℚ)
    (hy : IsIntegral (Algebra.adjoin ℤ ({ModularCurve.jq} : Set (LaurentSeries ℚ))) y) :
    (ModularCurve.coeffMap (Int.castRingHom ℚ)).IsIntegralElem y := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_isIntegralElem_coeffMap_of_isIntegral_adjoin_jq.solution
