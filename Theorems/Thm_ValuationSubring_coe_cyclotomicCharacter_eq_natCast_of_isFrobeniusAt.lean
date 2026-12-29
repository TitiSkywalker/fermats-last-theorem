module
public import Mathlib.NumberTheory.Cyclotomic.CyclotomicCharacter
public import Definitions.Def_EllipticCurve_FrobeniusTrace
public import P2M.Util
public import P2M.Sol.S_ValuationSubring_coe_cyclotomicCharacter_eq_natCast_of_isFrobeniusAt
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem ValuationSubring.coe_cyclotomicCharacter_eq_natCast_of_isFrobeniusAt
    {p : ℕ} [Fact p.Prime] {ℓ : ℕ} (hℓ : ℓ.Prime) (hℓp : ℓ ≠ p)
    (A : ValuationSubring (AlgebraicClosure ℚ)) (hA : A.LiesOverPrime ℓ)
    (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) (hσ : A.IsFrobeniusAt σ ℓ) :
    ((cyclotomicCharacter (AlgebraicClosure ℚ) p σ.toRingEquiv : ℤ_[p]ˣ) : ℤ_[p]) = ℓ := by p2m_exact_reverting @_root_.P2MW.S_ValuationSubring_coe_cyclotomicCharacter_eq_natCast_of_isFrobeniusAt.solution
