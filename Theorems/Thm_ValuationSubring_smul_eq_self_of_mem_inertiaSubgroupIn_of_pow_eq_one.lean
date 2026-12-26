module
public import Mathlib
public import Definitions.Def_EllipticCurve_FrobeniusTrace
public import P2M.Util
public import P2M.Sol.S_ValuationSubring_smul_eq_self_of_mem_inertiaSubgroupIn_of_pow_eq_one
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem ValuationSubring.smul_eq_self_of_mem_inertiaSubgroupIn_of_pow_eq_one
    {K L : Type*} [Field K] [Field L] [Algebra K L] (A : ValuationSubring L) {q : ℕ} (hq : q.Prime)
    (hA : A.LiesOverPrime q) {σ : L ≃ₐ[K] L} (hσ : σ ∈ A.inertiaSubgroupIn K)
    {ζ : L} {m : ℕ} (hm : ¬ q ∣ m) (hζ : ζ ^ m = 1) : σ ζ = ζ := by p2m_exact_reverting @_root_.P2MW.S_ValuationSubring_smul_eq_self_of_mem_inertiaSubgroupIn_of_pow_eq_one.solution
