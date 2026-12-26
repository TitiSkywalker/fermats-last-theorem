module
public import Definitions.Def_FLTPrelim_Ramification
public import P2M.Util
public import P2M.Sol.S_ValuationSubring_mem_inertiaSubgroupIn_pointwise_smul_iff
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open scoped Pointwise

theorem ValuationSubring.mem_inertiaSubgroupIn_pointwise_smul_iff
    {K L : Type} [Field K] [Field L] [Algebra K L]
    (g σ : L ≃ₐ[K] L) (A : ValuationSubring L) :
    σ ∈ (g • A).inertiaSubgroupIn K ↔ g⁻¹ * σ * g ∈ A.inertiaSubgroupIn K := by p2m_exact_reverting @_root_.P2MW.S_ValuationSubring_mem_inertiaSubgroupIn_pointwise_smul_iff.solution
