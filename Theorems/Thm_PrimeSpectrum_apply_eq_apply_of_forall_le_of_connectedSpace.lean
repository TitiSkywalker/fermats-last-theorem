module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_PrimeSpectrum_apply_eq_apply_of_forall_le_of_connectedSpace
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

universe u v
theorem PrimeSpectrum.apply_eq_apply_of_forall_le_of_connectedSpace
    {R : Type u} [CommRing R] [IsNoetherianRing R] [ConnectedSpace (PrimeSpectrum R)]
    {α : Type v} (φ : PrimeSpectrum R → α)
    (h : ∀ p q : PrimeSpectrum R, p ≤ q → φ p = φ q) (p q : PrimeSpectrum R) :
    φ p = φ q := by p2m_exact_reverting @_root_.P2MW.S_PrimeSpectrum_apply_eq_apply_of_forall_le_of_connectedSpace.solution
