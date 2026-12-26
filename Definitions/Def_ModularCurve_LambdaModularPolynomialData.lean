module
public import Mathlib
public import Definitions.Def_ModularCurve_LambdaSeries
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

noncomputable section

namespace ModularCurve

structure LambdaModularPolynomialData (q : ℕ) [NeZero q] : Type where

  Ψ : Polynomial (Polynomial ℤ)
  monic : Ψ.Monic
  natDegree_eq : Ψ.natDegree = q + 1

  eval_eq_zero : Ψ.eval₂ ((laurentMap (Int.castRingHom ℚ)).comp evalAtLambdaInt) (lambdaNModC ℚ q) = 0

end ModularCurve

end
