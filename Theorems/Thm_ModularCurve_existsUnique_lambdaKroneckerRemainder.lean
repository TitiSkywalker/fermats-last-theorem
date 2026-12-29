module
public import Mathlib
public import Definitions.Def_ModularCurve_LambdaSeries
public import Definitions.Def_ModularCurve_LambdaModularPolynomialData
public import P2M.Util
public import P2M.Sol.S_ModularCurve_existsUnique_lambdaKroneckerRemainder
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
set_option synthInstance.maxHeartbeats 400000
set_option autoImplicit false

open ModularCurve

theorem ModularCurve.existsUnique_lambdaKroneckerRemainder (q : ℕ) [Fact q.Prime]
    (data : LambdaModularPolynomialData q) (hK : reduceModBivar q data.Ψ = (Polynomial.C Polynomial.X ^ q - Polynomial.X) * (Polynomial.C Polynomial.X - Polynomial.X ^ q)) :
    ∃! R : Polynomial (Polynomial ℤ), data.Ψ = (Polynomial.C Polynomial.X ^ q - Polynomial.X) * (Polynomial.C Polynomial.X - Polynomial.X ^ q) + Polynomial.C (Polynomial.C (q : ℤ)) * R := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_existsUnique_lambdaKroneckerRemainder.solution
