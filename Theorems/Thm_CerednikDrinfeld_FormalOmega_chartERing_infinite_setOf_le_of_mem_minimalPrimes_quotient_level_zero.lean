module
public import Mathlib
public import Definitions.Def_CerednikDrinfeld_FormalUpperHalfPlaneChartRings
public import Definitions.Def_CerednikDrinfeld_BruhatTitsTree
public import P2M.Util
public import P2M.Sol.S_CerednikDrinfeld_FormalOmega_chartERing_infinite_setOf_le_of_mem_minimalPrimes_quotient_level_zero
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CerednikDrinfeld CerednikDrinfeld.FormalOmega

theorem CerednikDrinfeld.FormalOmega.chartERing.infinite_setOf_le_of_mem_minimalPrimes_quotient_level_zero
    (𝒪 : Type) [CommRing 𝒪] (π : 𝒪) (r : ℕ) (hπ : (Ideal.span ({π} : Set 𝒪)).IsMaximal)
    (p : Ideal ((chartERing 𝒪 π r) ⧸ (Ideal.span {(algebraMap 𝒪 (chartERing 𝒪 π r) π) ^ (0 + 1)}))) (hp : p ∈ minimalPrimes ((chartERing 𝒪 π r) ⧸ (Ideal.span {(algebraMap 𝒪 (chartERing 𝒪 π r) π) ^ (0 + 1)}))) :
    Set.Infinite {q : PrimeSpectrum ((chartERing 𝒪 π r) ⧸ (Ideal.span {(algebraMap 𝒪 (chartERing 𝒪 π r) π) ^ (0 + 1)})) | p ≤ q.asIdeal} := by p2m_exact_reverting @_root_.P2MW.S_CerednikDrinfeld_FormalOmega_chartERing_infinite_setOf_le_of_mem_minimalPrimes_quotient_level_zero.solution
