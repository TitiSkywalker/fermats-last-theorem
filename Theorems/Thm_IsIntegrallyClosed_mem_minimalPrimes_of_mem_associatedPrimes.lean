module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_IsIntegrallyClosed_mem_minimalPrimes_of_mem_associatedPrimes
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem IsIntegrallyClosed.mem_minimalPrimes_of_mem_associatedPrimes
    {A : Type*} [CommRing A] [IsDomain A] [IsNoetherianRing A] [IsIntegrallyClosed A]
    {x : A} (hx : x ≠ 0) (P : Ideal A) [P.IsPrime]
    (hP : P ∈ associatedPrimes A (A ⧸ Ideal.span {x})) :
    P ∈ (Ideal.span {x}).minimalPrimes := by p2m_exact_reverting @_root_.P2MW.S_IsIntegrallyClosed_mem_minimalPrimes_of_mem_associatedPrimes.solution
