module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Polynomial_aeval_pow_card_eq_pow_card

set_option autoImplicit false
set_option maxHeartbeats 1600000

open Polynomial

theorem solution
    (F : Type) [Field F] [Fintype F] (E : Type) [CommRing E] [Algebra F E] (p : F[X]) (x : E) :
    Polynomial.aeval (x ^ Fintype.card F) p = (Polynomial.aeval x p) ^ Fintype.card F := by
  rw [← Polynomial.expand_aeval (Fintype.card F) p x, FiniteField.expand_card, map_pow]

end S_Polynomial_aeval_pow_card_eq_pow_card
end P2MW
end

-- merged from Theorems/Thm_Polynomial_aeval_pow_card_eq_pow_card.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open Polynomial
theorem Polynomial.aeval_pow_card_eq_pow_card
    (F : Type) [Field F] [Fintype F] (E : Type) [CommRing E] [Algebra F E] (p : F[X]) (x : E) :
    Polynomial.aeval (x ^ Fintype.card F) p = (Polynomial.aeval x p) ^ Fintype.card F := by p2m_exact_reverting @_root_.P2MW.S_Polynomial_aeval_pow_card_eq_pow_card.solution

end
