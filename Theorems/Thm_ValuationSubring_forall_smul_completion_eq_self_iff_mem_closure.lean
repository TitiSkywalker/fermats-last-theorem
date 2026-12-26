module
public import Mathlib
public import Definitions.Def_FLTPrelim_Ramification
public import Definitions.Def_ValuationSubring_CompletionDecompositionAction
public import P2M.Util
public import P2M.Sol.S_ValuationSubring_forall_smul_completion_eq_self_iff_mem_closure
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem ValuationSubring.forall_smul_completion_eq_self_iff_mem_closure
    (p : ℕ) (hp : p.Prime)
    (A : ValuationSubring (AlgebraicClosure ℚ)) (hA : A.LiesOverPrime p)
    (H : Subgroup ↥(A.decompositionSubgroup ℚ)) (x : A.valuation.Completion) :
    (∀ σ : ↥(A.decompositionSubgroup ℚ), σ ∈ H → σ • x = x) ↔
      x ∈ closure (((↑) : AlgebraicClosure ℚ → A.valuation.Completion) ''
        (IntermediateField.fixedField (H.map (A.decompositionSubgroup ℚ).subtype) :
          Set (AlgebraicClosure ℚ))) := by p2m_exact_reverting @_root_.P2MW.S_ValuationSubring_forall_smul_completion_eq_self_iff_mem_closure.solution
