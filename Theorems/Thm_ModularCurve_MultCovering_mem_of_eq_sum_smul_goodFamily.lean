module
public import Mathlib
public import Definitions.Def_ModularCurve_MultCoveringCharts
public import Definitions.Def_ModularCurve_MultCoveringFamily
public import P2M.Sol.S_ModularCurve_MultCovering_mem_of_eq_sum_smul_goodFamily
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open AlgebraicCurve IsLocalRing ModularCurve ModularCurve.MultCovering

theorem ModularCurve.MultCovering.mem_of_eq_sum_smul_goodFamily (p : ℕ) [Fact p.Prime]
    (A : ValuationSubring (AlgebraicClosure ℚ)) (hA : A.LiesOverPrime p)
    [DecidableEq (IsLocalRing.ResidueField ↥A)] [CharP (IsLocalRing.ResidueField ↥A) p] (Γ : ChartCtx p A)
    {r : ℕ} (Ψ : FamCtx p r) (c : Fin r → AlgebraicClosure ℚ) (x : ↥(modularFunctionFieldBar (1 * p)))
    (hx : x ∈ (infChart Γ).integers) (heq : x = ∑ j, c j • Ψ.t j) :
    ∀ j, c j ∈ A := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_MultCovering_mem_of_eq_sum_smul_goodFamily.solution
