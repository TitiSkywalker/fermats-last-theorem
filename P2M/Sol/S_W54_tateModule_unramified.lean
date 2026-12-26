module
public import Definitions.Def_ModularCurve_EichlerShimuraData
public import Definitions.Def_ModularCurve_AttachmentConcrete
public import Definitions.Def_ModularCurve_HeckeModule
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_W54_tateModule_unramified

open ModularCurve AlgebraicCurve

theorem solution (M p : ℕ) [NeZero M] :
    letI := ModularCurve.heckeModuleBar M
    ∀ (_h : UnramifiedOutsideConcrete M p)
    (ℓ : ℕ) (_hℓ : ℓ.Prime) (_hℓMp : ¬ ℓ ∣ M * p)
    (A : ValuationSubring (AlgebraicClosure ℚ)) (_hA : A.LiesOverPrime ℓ)
    (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)
    (_hσ : σ ∈ A.inertiaSubgroupIn ℚ)
    {x : ℕ → JZero M} (_hx : x ∈ TateModule p (JZero M)),
    (fun n => σ • x n) = x := by
  letI := ModularCurve.heckeModuleBar M
  intro h ℓ hℓ hℓMp A hA σ hσ x hx
  funext n
  exact h ℓ hℓ hℓMp A hA σ hσ (x n) ⟨n, TateModule.pow_smul_apply hx n⟩
