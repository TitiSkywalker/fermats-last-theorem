module
public import Mathlib.RingTheory.Finiteness.Defs
public import Mathlib.RingTheory.Ideal.Maximal
public import Mathlib.Data.Nat.Prime.Defs
public import P2M.Util
public import P2M.Sol.S_Ideal_exists_prime_natCast_mem_of_isMaximal
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem Ideal.exists_prime_natCast_mem_of_isMaximal {T : Type*} [CommRing T] [Module.Finite ℤ T] (𝔪 : Ideal T) (h𝔪 : 𝔪.IsMaximal) : ∃ p : ℕ, p.Prime ∧ (p : T) ∈ 𝔪 := by p2m_exact_reverting @_root_.P2MW.S_Ideal_exists_prime_natCast_mem_of_isMaximal.solution
