module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Subring_eq_of_le_of_forall_isIntegral_of_isIntegrallyClosed

set_option autoImplicit false

theorem solution
    {F : Type*} [Field F] (Bflat B : Subring F) (hle : Bflat ≤ B)
    [IsFractionRing ↥Bflat F] [IsIntegrallyClosed ↥Bflat]
    (hint : ∀ b ∈ B, IsIntegral ↥Bflat b) :
    B = Bflat := by
  refine le_antisymm (fun b hb => ?_) hle
  obtain ⟨y, hy⟩ := (IsIntegrallyClosed.isIntegral_iff (R := ↥Bflat) (K := F)).mp (hint b hb)
  rw [← hy]
  exact y.2

end S_Subring_eq_of_le_of_forall_isIntegral_of_isIntegrallyClosed
end P2MW
end

-- merged from Theorems/Thm_Subring_eq_of_le_of_forall_isIntegral_of_isIntegrallyClosed.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem Subring.eq_of_le_of_forall_isIntegral_of_isIntegrallyClosed
    {F : Type*} [Field F] (Bflat B : Subring F) (hle : Bflat ≤ B)
    [IsFractionRing ↥Bflat F] [IsIntegrallyClosed ↥Bflat]
    (hint : ∀ b ∈ B, IsIntegral ↥Bflat b) :
    B = Bflat := by p2m_exact_reverting @_root_.P2MW.S_Subring_eq_of_le_of_forall_isIntegral_of_isIntegrallyClosed.solution

end
