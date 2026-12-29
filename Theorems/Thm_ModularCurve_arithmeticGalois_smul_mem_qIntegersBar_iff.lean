module
public import Definitions.Def_ModularCurve_AtkinLehner
public import P2M.Util
public import P2M.Sol.S_ModularCurve_arithmeticGalois_smul_mem_qIntegersBar_iff
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open ModularCurve AlgebraicCurve

theorem ModularCurve.arithmeticGalois_smul_mem_qIntegersBar_iff (N : ℕ) (τ : (AlgebraicClosure ℚ) ≃ₐ[ℚ] (AlgebraicClosure ℚ)) (x : modularFunctionFieldBar N) : arithmeticGalois (modularFunctionFieldFull N) τ • x ∈ qIntegersBar (AlgebraicClosure ℚ) (modularFunctionFieldBar N) ↔ x ∈ qIntegersBar (AlgebraicClosure ℚ) (modularFunctionFieldBar N) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_arithmeticGalois_smul_mem_qIntegersBar_iff.solution
