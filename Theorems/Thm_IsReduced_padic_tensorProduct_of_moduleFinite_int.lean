module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_IsReduced_padic_tensorProduct_of_moduleFinite_int
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
set_option autoImplicit false

theorem IsReduced.padic_tensorProduct_of_moduleFinite_int
    (S : Type*) [CommRing S] [Module.Finite ℤ S] [Module.Free ℤ S] [IsReduced S] (ℓ : ℕ) [Fact ℓ.Prime] :
    IsReduced (TensorProduct ℤ ℚ_[ℓ] S) := by p2m_exact_reverting @_root_.P2MW.S_IsReduced_padic_tensorProduct_of_moduleFinite_int.solution
