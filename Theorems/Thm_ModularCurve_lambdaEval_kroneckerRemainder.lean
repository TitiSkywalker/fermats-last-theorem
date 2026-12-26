module
public import Mathlib
public import Definitions.Def_ModularCurve_LambdaNodeLocalized
public import Definitions.Def_ModularCurve_LambdaModularPolynomialData
public import P2M.Util
public import P2M.Sol.S_ModularCurve_lambdaEval_kroneckerRemainder
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
set_option autoImplicit false

open ModularCurve ModularCurve.LambdaNodeLocalized

theorem ModularCurve.lambdaEval_kroneckerRemainder
    {q : ℕ} [Fact q.Prime] (data : LambdaModularPolynomialData q) (R : Polynomial (Polynomial ℤ))
    (hR : data.Ψ = (Polynomial.C Polynomial.X ^ q - Polynomial.X) * (Polynomial.C Polynomial.X - Polynomial.X ^ q)
      + Polynomial.C (Polynomial.C (q : ℤ)) * R)
    {L : Type*} [Field L] [Algebra ℚ L] (A : Subring L) :
    lambdaEval q A
        (Polynomial.eval₂ (Polynomial.eval₂RingHom (MvPolynomial.C.comp (Int.castRingHom A)) (MvPolynomial.X 0))
          (MvPolynomial.X 1) R : MvPolynomial (Fin 2) A)
      = (algebraMap L (LaurentSeries L) (q : L))⁻¹
        * ((lambdaNModC L q - lambdaModC L ^ q) * (lambdaModC L - lambdaNModC L q ^ q)) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_lambdaEval_kroneckerRemainder.solution
