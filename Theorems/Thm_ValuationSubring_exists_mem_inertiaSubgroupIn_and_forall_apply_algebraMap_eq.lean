module
public import Mathlib
public import Definitions.Def_FLTPrelim_Ramification
public import P2M.Util
public import P2M.Sol.S_ValuationSubring_exists_mem_inertiaSubgroupIn_and_forall_apply_algebraMap_eq
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

theorem ValuationSubring.exists_mem_inertiaSubgroupIn_and_forall_apply_algebraMap_eq
    (K : Type u) [Field K] {L : Type u} [Field L] [Algebra K L]
    {Ω : Type u} [Field Ω] [Algebra K Ω] [Algebra L Ω] [IsScalarTower K L Ω] [Normal K Ω]
    (A₀ : ValuationSubring L) (τ : L ≃ₐ[K] L) (hτ : τ ∈ A₀.inertiaSubgroupIn K) :
    ∃ (A : ValuationSubring Ω) (σ : Ω ≃ₐ[K] Ω),
      A.comap (algebraMap L Ω) = A₀ ∧ σ ∈ A.inertiaSubgroupIn K ∧
        ∀ x : L, σ (algebraMap L Ω x) = algebraMap L Ω (τ x) := by p2m_exact_reverting @_root_.P2MW.S_ValuationSubring_exists_mem_inertiaSubgroupIn_and_forall_apply_algebraMap_eq.solution
