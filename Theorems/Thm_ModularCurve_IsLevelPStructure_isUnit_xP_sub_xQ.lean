module
public import Mathlib
public import Definitions.Def_ModularCurve_KatzLevelP
public import P2M.Util
public import P2M.Sol.S_ModularCurve_IsLevelPStructure_isUnit_xP_sub_xQ
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem ModularCurve.IsLevelPStructure.isUnit_xP_sub_xQ
    {T : Type*} [CommRing T] (ℓ : ℕ) [Fact ℓ.Prime] (hℓ3 : 3 ≤ ℓ)
    (W : WeierstrassCurve T) (D : ModularCurve.LevelPData T) (hD : ModularCurve.IsLevelPStructure W ℓ D) :
    IsUnit (D.xP - D.xQ) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_IsLevelPStructure_isUnit_xP_sub_xQ.solution
