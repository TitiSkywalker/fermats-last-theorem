module
public import Definitions.Def_ModularCurve_EichlerShimuraData
public import Definitions.Def_ModularCurve_AttachmentConcrete
public import Definitions.Def_ModularCurve_HeckeModule
public import P2M.Util
public import P2M.Sol.S_W54_tateModule_adicContinuity
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open ModularCurve AlgebraicCurve
theorem W54.tateModule_adicContinuity (M p : ℕ) [NeZero M] :
    letI := ModularCurve.heckeModuleBar M
    ∀ (_h : ∀ n : ℕ, ∃ L : IntermediateField ℚ (AlgebraicClosure ℚ),
      FiniteDimensional ℚ L ∧
        ∀ σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ, (∀ x ∈ L, σ x = x) →
          ∀ v : JZero M,
            v ∈ Pic0.torsion (AlgebraicClosure ℚ) (modularFunctionFieldBar M) (p ^ n) →
            σ • v = v),
    ∀ n : ℕ, ∃ L : IntermediateField ℚ (AlgebraicClosure ℚ),
      FiniteDimensional ℚ L ∧
        ∀ σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ, (∀ x ∈ L, σ x = x) →
          ∀ x ∈ TateModule p (JZero M), ∃ y ∈ TateModule p (JZero M),
            (p ^ n : ℕ) • y = (fun m => σ • x m) - x := by p2m_exact_reverting @_root_.P2MW.S_W54_tateModule_adicContinuity.solution
