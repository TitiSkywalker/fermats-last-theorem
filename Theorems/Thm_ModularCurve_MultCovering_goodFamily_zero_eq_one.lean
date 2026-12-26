module
public import Definitions.Def_ModularCurve_MultCoveringFamily
public import P2M.Sol.S_ModularCurve_MultCovering_goodFamily_zero_eq_one
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open AlgebraicCurve IsLocalRing ModularCurve ModularCurve.MultCovering

theorem ModularCurve.MultCovering.goodFamily_zero_eq_one (p : ℕ) [Fact p.Prime] {r : ℕ} (Φ : FamCtx p r) :
    ∀ l : Fin r, (l : ℕ) = 0 → goodFamily Φ l = 1 := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_MultCovering_goodFamily_zero_eq_one.solution
