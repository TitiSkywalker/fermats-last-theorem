module
public import Definitions.Def_ModularCurve_FullLevelJacobian
public import P2M.Util
public import P2M.Sol.S_ModularCurve_FullLevel_tateGal_mul_tateGL2_comm
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem ModularCurve.FullLevel.tateGal_mul_tateGL2_comm
    (q : ℕ) [Fact q.Prime] (M' : ℕ) [NeZero M'] (hqM' : ¬ q ∣ M') (lam : ℕ) [Fact lam.Prime] :
    ∀ (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) (x : CuspidalType.GL2 q),
      ModularCurve.FullLevel.tateGal q M' lam σ * ModularCurve.FullLevel.tateGL2 q M' lam x =
        ModularCurve.FullLevel.tateGL2 q M' lam x * ModularCurve.FullLevel.tateGal q M' lam σ := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_FullLevel_tateGal_mul_tateGL2_comm.solution
