module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_ZMod_exists_surjective_units_to_multiplicative_padic_family
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
theorem ZMod.exists_surjective_units_to_multiplicative_padic_family (p : ℕ) [Fact p.Prime] :
    ∃ πΔ : (q : ℕ) → ((ZMod q)ˣ →* Multiplicative (ZMod (p ^ padicValNat p (q - 1)))),
      ∀ q : ℕ, q.Prime → q ≠ p → Function.Surjective (πΔ q) := by p2m_exact_reverting @_root_.P2MW.S_ZMod_exists_surjective_units_to_multiplicative_padic_family.solution
