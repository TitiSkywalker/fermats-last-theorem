module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_AlgebraicClosure_nonempty_algHom_rat_padicAlgClosure
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem AlgebraicClosure.nonempty_algHom_rat_padicAlgClosure (p : ℕ) [Fact p.Prime] :
    Nonempty (AlgebraicClosure ℚ →ₐ[ℚ] AlgebraicClosure ℚ_[p]) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicClosure_nonempty_algHom_rat_padicAlgClosure.solution
