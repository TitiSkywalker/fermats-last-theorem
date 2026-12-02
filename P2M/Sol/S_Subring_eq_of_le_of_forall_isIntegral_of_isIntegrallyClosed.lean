import Mathlib
import P2M.Util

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

-- merged from Theorems/Thm_Subring_eq_of_le_of_forall_isIntegral_of_isIntegrallyClosed.lean
section
set_option autoImplicit false

theorem Subring.eq_of_le_of_forall_isIntegral_of_isIntegrallyClosed
    {F : Type*} [Field F] (Bflat B : Subring F) (hle : Bflat ≤ B)
    [IsFractionRing ↥Bflat F] [IsIntegrallyClosed ↥Bflat]
    (hint : ∀ b ∈ B, IsIntegral ↥Bflat b) :
    B = Bflat := by p2m_exact_reverting @_root_.P2MW.S_Subring_eq_of_le_of_forall_isIntegral_of_isIntegrallyClosed.solution

end
