module
public import Mathlib
public import Definitions.Def_ModularCurve_MultCoveringLink
public import P2M.Sol.S_ModularCurve_MultCovering_eq_sum_linkMatrix_mul_goodFamily
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
set_option autoImplicit false

open AlgebraicCurve IsLocalRing ModularCurve ModularCurve.MultCovering

set_option synthInstance.maxHeartbeats 400000 in

theorem ModularCurve.MultCovering.eq_sum_linkMatrix_mul_goodFamily {p : ℕ} [Fact p.Prime] {r : ℕ} (Φ : FamCtx p r)
    (s : Fin r → ↥(modularFunctionFieldBar (1 * p))) (hs : IsEmbBasis (1 * p) s) :
    ∀ i, s i = ∑ j, algebraMap (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * p)) (linkMatrix Φ s hs i j)
      * goodFamily Φ j := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_MultCovering_eq_sum_linkMatrix_mul_goodFamily.solution
