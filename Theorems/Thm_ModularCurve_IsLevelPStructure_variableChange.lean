module
public import Mathlib
public import Definitions.Def_ModularCurve_KatzLevelP
public import P2M.Util
public import P2M.Sol.S_ModularCurve_IsLevelPStructure_variableChange
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem ModularCurve.IsLevelPStructure.variableChange {A : Type*} [CommRing A] {W : WeierstrassCurve A} {p : ℕ}
    {D : ModularCurve.LevelPData A} (h : ModularCurve.IsLevelPStructure W p D)
    (C : WeierstrassCurve.VariableChange A) :
    ModularCurve.IsLevelPStructure (C • W) p (D.variableChange C) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_IsLevelPStructure_variableChange.solution
