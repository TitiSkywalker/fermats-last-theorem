module
public import Mathlib
public import Definitions.Def_ModularCurve_LevelOneProlongationPair
public import P2M.Sol.S_ModularCurve_isInftySide_cuspInftyBar
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open AlgebraicCurve IsLocalRing ModularCurve
theorem ModularCurve.isInftySide_cuspInftyBar {q : ℕ} [Fact q.Prime] {A : ValuationSubring (AlgebraicClosure ℚ)} {k : Type*} [Field k] [CharP k q] {red : A →+* k} {data : ModularPolynomialData q} {hKr : KroneckerCongruence q data} {hα : HeckeAlphaBarIntegral (AlgebraicClosure ℚ) 1 q} {hβ : HeckeBetaBarIntegral (AlgebraicClosure ℚ) 1 q} (P : PlaceSpecialization A q 1 data hKr k red hα hβ) : P.IsInftySide (cuspInftyBar (1 * q)) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_isInftySide_cuspInftyBar.solution
