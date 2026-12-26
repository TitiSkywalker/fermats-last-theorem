module
public import Definitions.Def_ModularCurve_HeckeModule
public import P2M.Util
public import P2M.Sol.S_ModularCurve_smulCommClass_JZero_of_heckeOperatorsCommuteBar
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem ModularCurve.smulCommClass_JZero_of_heckeOperatorsCommuteBar (N : ℕ) [NeZero N] (hcomm : ModularCurve.HeckeOperatorsCommuteBar N) : letI := ModularCurve.heckeModuleBar N; SMulCommClass (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) ModularCurve.HeckeAlg (ModularCurve.JZero N) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_smulCommClass_JZero_of_heckeOperatorsCommuteBar.solution
