module
public import Definitions.Def_ModularCurve_EichlerShimuraData
public import Definitions.Def_ModularCurve_AttachmentConcrete
public import Definitions.Def_ModularCurve_HeckeModule
public import P2M.Util
public import P2M.Sol.S_W54_tateModule_frobeniusQuadratic
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open ModularCurve AlgebraicCurve
theorem W54.tateModule_frobeniusQuadratic (M p : ℕ) [NeZero M] :
    letI := ModularCurve.heckeModuleBar M
    ∀ (_h : FrobeniusQuadraticConcrete M p)
    (ℓ : ℕ) (hℓ : ℓ.Prime) (_hℓMp : ¬ ℓ ∣ M * p)
    (A : ValuationSubring (AlgebraicClosure ℚ)) (_hA : A.LiesOverPrime ℓ)
    (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) (_hσ : A.IsFrobeniusAt σ ℓ)
    {x : ℕ → JZero M} (_hx : x ∈ TateModule p (JZero M)),
    (fun n => σ • σ • x n - heckeGen ⟨ℓ, hℓ⟩ • (σ • x n) + ℓ • x n) = (0 : ℕ → JZero M) := by p2m_exact_reverting @_root_.P2MW.S_W54_tateModule_frobeniusQuadratic.solution
