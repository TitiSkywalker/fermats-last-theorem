module
public import Mathlib
public import Definitions.Def_ModularCurve_NodeLocalized
public import Definitions.Def_ModularCurve_SupersingularNodes
public import Definitions.Def_ModularCurve_SupersingularModuli
public import Definitions.Def_ModularCurve_CuspidalClass
public import Definitions.Def_AlgebraicCurve_GluedPic0
public import P2M.Sol.S_ModularCurve_pointEval_kroneckerRemainder
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
set_option synthInstance.maxHeartbeats 400000
set_option maxHeartbeats 800000
set_option autoImplicit false

open AlgebraicCurve IsLocalRing ModularCurve
theorem ModularCurve.pointEval_kroneckerRemainder
    {q : ℕ} [Fact q.Prime] {A : ValuationSubring (AlgebraicClosure ℚ)}
    {k : Type*} [Field k] [CharP k q] (red : A →+* k) (R : Polynomial (Polynomial ℤ)) (a b : k) :
    NodeLocalized.pointEval A.toSubring red a b
        (Polynomial.eval₂ (Polynomial.eval₂RingHom (MvPolynomial.C.comp (Int.castRingHom ↥A.toSubring)) (MvPolynomial.X 0))
        (MvPolynomial.X 1) R : MvPolynomial (Fin 2) ↥A.toSubring)
      = ((R.map (Polynomial.mapRingHom (Int.castRingHom k))).eval (Polynomial.C b)).eval a := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_pointEval_kroneckerRemainder.solution
