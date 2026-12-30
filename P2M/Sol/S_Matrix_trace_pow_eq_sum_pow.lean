module

public import Definitions.Def_TaylorWiles_Primes
public import Mathlib.NumberTheory.RamificationInertia.Galois
public import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Matrix_trace_pow_eq_sum_pow

theorem solution {R : Type*} [CommRing R]
    {M : Matrix (Fin 2) (Fin 2) R} {α β : R}
    (htr : M.trace = α + β) (hdet : M.det = α * β) (k : ℕ) :
    (M ^ k).trace = α ^ k + β ^ k := by
  induction k using Nat.strong_induction_on with
  | _ k ih =>
    match k with
    | 0 => simp [one_add_one_eq_two]
    | 1 => simpa using htr
    | (k + 2) =>
      rw [Matrix.trace_pow_add_two, htr, hdet, ih (k + 1) (by omega), ih k (by omega)]
      ring

end S_Matrix_trace_pow_eq_sum_pow
end P2MW
end

-- merged from Theorems/Thm_Matrix_trace_pow_eq_sum_pow.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem Matrix.trace_pow_eq_sum_pow {R : Type*} [CommRing R]
    {M : Matrix (Fin 2) (Fin 2) R} {α β : R}
    (htr : M.trace = α + β) (hdet : M.det = α * β) (k : ℕ) :
    (M ^ k).trace = α ^ k + β ^ k := by p2m_exact_reverting @_root_.P2MW.S_Matrix_trace_pow_eq_sum_pow.solution

end
