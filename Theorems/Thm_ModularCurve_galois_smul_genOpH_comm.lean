module
public import Mathlib
public import Definitions.Def_ModularCurve_XHOperators
public import P2M.Util
public import P2M.Sol.S_ModularCurve_galois_smul_genOpH_comm
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem ModularCurve.galois_smul_genOpH_comm (M : ℕ) [NeZero M] (H : Subgroup (ZMod M)ˣ) (S : Set ℕ)
    (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) (g : CohCarrier.Gen M S)
    (P : ModularCurve.JH M H) :
    σ • (ModularCurve.genOpH M H S g P) = ModularCurve.genOpH M H S g (σ • P) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_galois_smul_genOpH_comm.solution
