import Mathlib
import P2M.Util

namespace P2MW.S_AlgebraicClosure_nonempty_algHom_rat_padicAlgClosure

theorem solution (p : ℕ) [Fact p.Prime] :
    Nonempty (AlgebraicClosure ℚ →ₐ[ℚ] AlgebraicClosure ℚ_[p]) := by
  haveI : Algebra.IsAlgebraic ℚ (AlgebraicClosure ℚ) :=
    (AlgebraicClosure.instIsAlgClosure ℚ).isAlgebraic
  exact ⟨IsAlgClosed.lift⟩

end S_AlgebraicClosure_nonempty_algHom_rat_padicAlgClosure
end P2MW

-- merged from Theorems/Thm_AlgebraicClosure_nonempty_algHom_rat_padicAlgClosure.lean
section
theorem AlgebraicClosure.nonempty_algHom_rat_padicAlgClosure (p : ℕ) [Fact p.Prime] :
    Nonempty (AlgebraicClosure ℚ →ₐ[ℚ] AlgebraicClosure ℚ_[p]) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicClosure_nonempty_algHom_rat_padicAlgClosure.solution

end
