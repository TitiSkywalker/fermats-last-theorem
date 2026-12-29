module
public import Definitions.Def_ModularCurve_HeckeOperator
public import Definitions.Def_ModularCurve_CuspidalClass
public import Theorems.Thm_ModularCurve_heckePic0Bar_cuspidalClass_of_heckeDivBar
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_heckePic0Bar_cuspidalClass_self

open AlgebraicCurve ModularCurve

noncomputable section

theorem solution (p : ℕ) [NeZero p] (hα : HeckeAlphaBarIntegral (AlgebraicClosure ℚ) p p) (hβ : HeckeBetaBarIntegral (AlgebraicClosure ℚ) p p) [HasPrincipalDivisors (AlgebraicClosure ℚ) (modularFunctionFieldBar (p * p))] (hFI : FundamentalIdentityAlong (AlgebraicClosure ℚ) (heckeBetaBar (AlgebraicClosure ℚ) p p) hβ) (hfin : FiniteAlong (AlgebraicClosure ℚ) (heckeAlphaBar (AlgebraicClosure ℚ) p p)) (hN : NormFormulaAlong (AlgebraicClosure ℚ) (heckeAlphaBar (AlgebraicClosure ℚ) p p) hfin) (hdiv : heckeDivBar hα hβ (cuspidalDivisor p) = cuspidalDivisor p) : heckePic0Bar hα hβ hFI hfin hN (cuspidalClass p) = cuspidalClass p := by
  simpa using ModularCurve.heckePic0Bar_cuspidalClass_of_heckeDivBar p p hα hβ hFI hfin hN 1 (by simpa using hdiv)

end
