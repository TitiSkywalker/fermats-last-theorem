module
public import Definitions.Def_ModularCurve_HeckeOperator
public import P2M.Util
public import P2M.Sol.S_ModularCurve_arithmeticGalois_smul_heckeAlphaBar
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem ModularCurve.arithmeticGalois_smul_heckeAlphaBar {L : Type*} [Field L] [Algebra ℚ L] (N ℓ : ℕ) [NeZero N] [NeZero ℓ] (σ : L ≃ₐ[ℚ] L) (x : ModularCurve.laurentBaseChange L (ModularCurve.modularFunctionFieldFull N)) : ModularCurve.arithmeticGalois (ModularCurve.modularFunctionFieldFull (N * ℓ)) σ • (ModularCurve.heckeAlphaBar L N ℓ x) = ModularCurve.heckeAlphaBar L N ℓ (ModularCurve.arithmeticGalois (ModularCurve.modularFunctionFieldFull N) σ • x) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_arithmeticGalois_smul_heckeAlphaBar.solution
