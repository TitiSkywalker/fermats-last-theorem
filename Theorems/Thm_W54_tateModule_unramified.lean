module
public import Definitions.Def_ModularCurve_EichlerShimuraData
public import Definitions.Def_ModularCurve_AttachmentConcrete
public import Definitions.Def_ModularCurve_HeckeModule
public import P2M.Util
public import P2M.Sol.S_W54_tateModule_unramified
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open ModularCurve AlgebraicCurve
theorem W54.tateModule_unramified (M p : ℕ) [NeZero M] :
    letI := ModularCurve.heckeModuleBar M
    ∀ (_h : UnramifiedOutsideConcrete M p)
    (ℓ : ℕ) (_hℓ : ℓ.Prime) (_hℓMp : ¬ ℓ ∣ M * p)
    (A : ValuationSubring (AlgebraicClosure ℚ)) (_hA : A.LiesOverPrime ℓ)
    (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)
    (_hσ : σ ∈ A.inertiaSubgroupIn ℚ)
    {x : ℕ → JZero M} (_hx : x ∈ TateModule p (JZero M)),
    (fun n => σ • x n) = x := by p2m_exact_reverting @_root_.P2MW.S_W54_tateModule_unramified.solution
