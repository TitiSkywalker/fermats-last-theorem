module
public import Mathlib
public import Definitions.Def_ModularCurve_XH
public import Definitions.Def_ModularCurve_XHDiamondModL
public import P2M.Util
public import P2M.Sol.S_ModularCurve_IsDiamondPullbackModL_apply_eq_one_iff_gamma0Units_mem
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open scoped MatrixGroups in

theorem ModularCurve.IsDiamondPullbackModL.apply_eq_one_iff_gamma0Units_mem
    {K : Type*} [Field K] {M : ℕ} [NeZero M] {H : Subgroup (ZMod M)ˣ}
    {ρ : CongruenceSubgroup.Gamma0 M →*
      (ModularCurve.qExpFunctionFieldC K (CohCarrier.GammaH M H) ≃ₐ[K]
        ModularCurve.qExpFunctionFieldC K (CohCarrier.GammaH M H))}
    (hρ : ModularCurve.IsDiamondPullbackModL K M H ρ) (γ : CongruenceSubgroup.Gamma0 M) :
    ρ γ = 1 ↔ CohCarrier.gamma0Units M γ ∈ H ⊔ Subgroup.zpowers (-1 : (ZMod M)ˣ) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_IsDiamondPullbackModL_apply_eq_one_iff_gamma0Units_mem.solution
