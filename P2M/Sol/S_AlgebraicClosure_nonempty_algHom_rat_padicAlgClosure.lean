module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicClosure_nonempty_algHom_rat_padicAlgClosure

theorem solution (p : ℕ) [Fact p.Prime] :
    Nonempty (AlgebraicClosure ℚ →ₐ[ℚ] AlgebraicClosure ℚ_[p]) := by
  haveI : Algebra.IsAlgebraic ℚ (AlgebraicClosure ℚ) :=
    (AlgebraicClosure.instIsAlgClosure ℚ).isAlgebraic
  exact ⟨IsAlgClosed.lift⟩

end S_AlgebraicClosure_nonempty_algHom_rat_padicAlgClosure
end P2MW
end

-- merged from Theorems/Thm_AlgebraicClosure_nonempty_algHom_rat_padicAlgClosure.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem AlgebraicClosure.nonempty_algHom_rat_padicAlgClosure (p : ℕ) [Fact p.Prime] :
    Nonempty (AlgebraicClosure ℚ →ₐ[ℚ] AlgebraicClosure ℚ_[p]) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicClosure_nonempty_algHom_rat_padicAlgClosure.solution

end
