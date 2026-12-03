import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib
import Definitions.Def_GroupCohomology_Kummer
import P2M.Util

namespace P2MW.S_IsAlgClosed_exists_units_pow_eq

set_option autoImplicit false

universe u v

open groupCohomology groupCohomology.Kummer

theorem solution
    {Ω : Type u} [Field Ω] [IsAlgClosed Ω] {n : ℕ} (hn : 0 < n) (x : Ωˣ) :
    ∃ y : Ωˣ, y ^ n = x := by
  obtain ⟨z, hz⟩ := IsAlgClosed.exists_pow_nat_eq (x : Ω) hn
  have hz0 : z ≠ 0 := by
    rintro rfl
    exact x.ne_zero (by rw [← hz, zero_pow hn.ne'])
  exact ⟨Units.mk0 z hz0, Units.ext (by rw [Units.val_pow_eq_pow_val, Units.val_mk0, hz])⟩

end S_IsAlgClosed_exists_units_pow_eq
end P2MW

-- merged from Theorems/Thm_IsAlgClosed_exists_units_pow_eq.lean
section
set_option autoImplicit false

universe u v

open groupCohomology groupCohomology.Kummer
theorem IsAlgClosed.exists_units_pow_eq
    {Ω : Type u} [Field Ω] [IsAlgClosed Ω] {n : ℕ} (hn : 0 < n) (x : Ωˣ) :
    ∃ y : Ωˣ, y ^ n = x := by p2m_exact_reverting @_root_.P2MW.S_IsAlgClosed_exists_units_pow_eq.solution

end
