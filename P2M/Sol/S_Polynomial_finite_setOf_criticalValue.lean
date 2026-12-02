import Mathlib
import P2M.Util

namespace P2MW.S_Polynomial_finite_setOf_criticalValue

set_option autoImplicit false

open Polynomial

universe u

theorem solution
    {k : Type u} [Field k] (P : k[X]) (hP : derivative P ≠ 0) :
    {c : k | ∃ x : k, P.eval x = c ∧ (derivative P).eval x = 0}.Finite := by
  have hfin : {x : k | (derivative P).eval x = 0}.Finite := (derivative P).finite_setOf_isRoot hP
  refine (hfin.image fun x => P.eval x).subset ?_
  rintro c ⟨x, rfl, hx⟩
  exact ⟨x, hx, rfl⟩

end S_Polynomial_finite_setOf_criticalValue
end P2MW

-- merged from Theorems/Thm_Polynomial_finite_setOf_criticalValue.lean
section
set_option autoImplicit false

open Polynomial

universe u

theorem Polynomial.finite_setOf_criticalValue
    {k : Type u} [Field k] (P : k[X]) (hP : derivative P ≠ 0) :
    {c : k | ∃ x : k, P.eval x = c ∧ (derivative P).eval x = 0}.Finite := by p2m_exact_reverting @_root_.P2MW.S_Polynomial_finite_setOf_criticalValue.solution

end
