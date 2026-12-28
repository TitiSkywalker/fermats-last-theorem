module

public import Mathlib.Data.Complex.Basic
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_exists_integralClosure_coe_eq_of_isIntegral

theorem solution {z : ℂ} (hz : IsIntegral ℤ z) : ∃ a : integralClosure ℤ ℂ, (a : ℂ) = z :=
  ⟨⟨z, (mem_integralClosure_iff ℤ ℂ).mpr hz⟩, rfl⟩

end S_exists_integralClosure_coe_eq_of_isIntegral
end P2MW
end

-- merged from Theorems/Thm_exists_integralClosure_coe_eq_of_isIntegral.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem exists_integralClosure_coe_eq_of_isIntegral {z : ℂ} (hz : IsIntegral ℤ z) : ∃ a : integralClosure ℤ ℂ, (a : ℂ) = z := by p2m_exact_reverting @_root_.P2MW.S_exists_integralClosure_coe_eq_of_isIntegral.solution

end
