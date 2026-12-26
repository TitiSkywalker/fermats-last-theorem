module
public import Mathlib
public import Definitions.Def_ExtCitation_KummerBridge
public import P2M.Util
public import P2M.Sol.S_ExtCitation_cycloChar_eq_one_of_apply_eq_self_of_isPrimitiveRoot
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
open ExtCitation
theorem ExtCitation.cycloChar_eq_one_of_apply_eq_self_of_isPrimitiveRoot
    (p : ℕ) [Fact p.Prime] (g : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)
    {ξ : AlgebraicClosure ℚ} (hξ : IsPrimitiveRoot ξ p) (hg : g ξ = ξ) :
    cycloChar p g = 1 := by p2m_exact_reverting @_root_.P2MW.S_ExtCitation_cycloChar_eq_one_of_apply_eq_self_of_isPrimitiveRoot.solution
