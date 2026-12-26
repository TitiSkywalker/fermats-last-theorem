module
public import Mathlib
public import Definitions.Def_EllipticCurve_FrobeniusTrace
public import Theorems.Thm_ValuationSubring_exists_liesOverPrime_algebraicClosure_rat
public import Theorems.Thm_ValuationSubring_exists_isFrobeniusAt_of_liesOverPrime_algebraicClosure_rat
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ValuationSubring_exists_liesOverPrime_isFrobeniusAt_ratAlgClosure

open scoped MatrixGroups

theorem solution (p : Nat.Primes) :
    ∃ (A : ValuationSubring (AlgebraicClosure ℚ)) (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ),
      A.LiesOverPrime (p : ℕ) ∧ A.IsFrobeniusAt σ (p : ℕ) := by
  obtain ⟨A, hA⟩ := ValuationSubring.exists_liesOverPrime_algebraicClosure_rat p
  obtain ⟨σ, hσ⟩ :=
    ValuationSubring.exists_isFrobeniusAt_of_liesOverPrime_algebraicClosure_rat p.2 hA
  exact ⟨A, σ, hA, hσ⟩
