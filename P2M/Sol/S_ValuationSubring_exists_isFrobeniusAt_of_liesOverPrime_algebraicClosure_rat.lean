module
public import Mathlib
public import Definitions.Def_EllipticCurve_FrobeniusTrace
public import Theorems.Thm_ValuationSubring_exists_isFrobeniusAt_of_liesOverPrime
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ValuationSubring_exists_isFrobeniusAt_of_liesOverPrime_algebraicClosure_rat

set_option autoImplicit false

theorem solution
    {p : ℕ} (hp : p.Prime) {A : ValuationSubring (AlgebraicClosure ℚ)}
    (hA : A.LiesOverPrime p) :
    ∃ σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ, A.IsFrobeniusAt σ p :=
  ValuationSubring.exists_isFrobeniusAt_of_liesOverPrime hp A hA
