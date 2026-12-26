module
public import Mathlib
public import Definitions.Def_ModularCurve_X1HeckeModule
public import P2M.Util
public import P2M.Sol.S_ModularCurve_rep_tateModule_jOne_comm
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem ModularCurve.rep_tateModule_jOne_comm (M p : ℕ) [NeZero M] [Fact p.Prime]
    (hcomm : ModularCurve.HeckeDiamondCommuteBar M)
    (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) (T : ModularCurve.HeckeAlgOne)
    (x : TateModule p (ModularCurve.JOne M)) :
    letI := ModularCurve.heckeModuleOneBar M
    TateModule.rep p (ModularCurve.JOne M) (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) σ
        (TateModule.rep p (ModularCurve.JOne M) ModularCurve.HeckeAlgOne T x)
      = TateModule.rep p (ModularCurve.JOne M) ModularCurve.HeckeAlgOne T
        (TateModule.rep p (ModularCurve.JOne M) (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) σ x) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_rep_tateModule_jOne_comm.solution
