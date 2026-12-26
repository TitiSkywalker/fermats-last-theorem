module
public import Mathlib
public import Definitions.Def_FLTPrelim_Ramification
public import P2M.Util
public import P2M.Sol.S_ValuationSubring_mem_inertiaSubgroupIn_of_valuation_sub_lt_one
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open scoped Pointwise
theorem ValuationSubring.mem_inertiaSubgroupIn_of_valuation_sub_lt_one {K L : Type*} [Field K] [Field L] [Algebra K L]
    (A : ValuationSubring L) {σ : L ≃ₐ[K] L} (hσA : σ • A = A)
    (h : ∀ a ∈ A, A.valuation (σ a - a) < 1) :
    σ ∈ A.inertiaSubgroupIn K := by p2m_exact_reverting @_root_.P2MW.S_ValuationSubring_mem_inertiaSubgroupIn_of_valuation_sub_lt_one.solution
