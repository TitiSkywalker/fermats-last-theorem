module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_KaehlerDifferential_D_ne_zero_of_forall_pow_ne
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

theorem KaehlerDifferential.D_ne_zero_of_forall_pow_ne
    {k : Type u} [Field k] (p : ℕ) (hp : p.Prime) [ExpChar k p]
    (c : k) (hc : ∀ b : k, b ^ p ≠ c) :
    KaehlerDifferential.D (⊥ : Subfield k) k c ≠ 0 := by p2m_exact_reverting @_root_.P2MW.S_KaehlerDifferential_D_ne_zero_of_forall_pow_ne.solution
