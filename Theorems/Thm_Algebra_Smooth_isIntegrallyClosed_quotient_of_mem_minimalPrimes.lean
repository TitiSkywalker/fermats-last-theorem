module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_Algebra_Smooth_isIntegrallyClosed_quotient_of_mem_minimalPrimes
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

universe u

theorem Algebra.Smooth.isIntegrallyClosed_quotient_of_mem_minimalPrimes
    (K : Type u) [Field K] (S : Type u) [CommRing S] [Algebra K S] [Algebra.Smooth K S]
    (𝔭 : Ideal S) (h𝔭 : 𝔭 ∈ minimalPrimes S) :
    IsIntegrallyClosed (S ⧸ 𝔭) := by p2m_exact_reverting @_root_.P2MW.S_Algebra_Smooth_isIntegrallyClosed_quotient_of_mem_minimalPrimes.solution
