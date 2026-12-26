module
public import Definitions.Def_ModularCurve_FullLevelJacobian
public import P2M.Util
public import P2M.Sol.S_ModularCurve_FullLevel_laurentBaseChange_gamma0_le_fieldBar
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open scoped MatrixGroups

theorem ModularCurve.FullLevel.laurentBaseChange_gamma0_le_fieldBar (q M' : ℕ) :
    ModularCurve.laurentBaseChange (AlgebraicClosure ℚ)
        (ModularCurve.qExpFunctionFieldC ℚ (CongruenceSubgroup.Gamma0 M')) ≤
      ModularCurve.FullLevel.fieldBar q M' := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_FullLevel_laurentBaseChange_gamma0_le_fieldBar.solution
