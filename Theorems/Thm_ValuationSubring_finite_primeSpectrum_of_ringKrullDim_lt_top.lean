module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_ValuationSubring_finite_primeSpectrum_of_ringKrullDim_lt_top
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem ValuationSubring.finite_primeSpectrum_of_ringKrullDim_lt_top
    {L : Type*} [Field L] (A : ValuationSubring L) (h : ringKrullDim A < ⊤) :
    Finite (PrimeSpectrum A) := by p2m_exact_reverting @_root_.P2MW.S_ValuationSubring_finite_primeSpectrum_of_ringKrullDim_lt_top.solution
