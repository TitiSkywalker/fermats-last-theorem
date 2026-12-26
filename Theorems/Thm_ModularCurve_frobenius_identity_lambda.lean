module
public import Mathlib
public import Definitions.Def_ModularCurve_LambdaSeries
public import P2M.Util
public import P2M.Sol.S_ModularCurve_frobenius_identity_lambda
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
set_option autoImplicit false

open ModularCurve

theorem ModularCurve.frobenius_identity_lambda (K : Type*) [CommRing K] {ℓ : ℕ} [Fact ℓ.Prime] [CharP K ℓ] :
    lambdaNModC K ℓ = (lambdaModC K) ^ ℓ := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_frobenius_identity_lambda.solution
