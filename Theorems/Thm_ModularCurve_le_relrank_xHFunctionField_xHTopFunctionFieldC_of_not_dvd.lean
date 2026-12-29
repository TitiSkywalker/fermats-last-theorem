module
public import Mathlib
public import Definitions.Def_ModularCurve_XH
public import P2M.Util
public import P2M.Sol.S_ModularCurve_le_relrank_xHFunctionField_xHTopFunctionFieldC_of_not_dvd
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-instance] ModularCurve.PhiGen.instNeZeroPhiGenCosetA
attribute [-simp] ModularForm.val_heckeDiagMatrix ModularForm.heckeU_zero ModularForm.heckeU_zero_left ModularForm.heckeT_zero ModularForm.val_heckeMatrix ModularForm.heckeMatrix_zero ModularForm.heckeT_zero_left ModularForm.heckeDiagMatrix_zero ModularForm.val_upperTriangularGL ModularCurve.evalAtJqN_X ModularCurve.qTwistFun_coeff ModularCurve.swapBivar_C_X ModularCurve.PhiGen.cosetA_succ ModularCurve.qTwist_coeff ModularCurve.PhiGen.cosetB_zero ModularCurve.PhiGen.cosetA_zero ModularCurve.qTwist_single ModularCurve.swapBivar_X ModularCurve.aeval_toRingHom_X ModularCurve.PhiGen.cosetB_succ

theorem ModularCurve.le_relrank_xHFunctionField_xHTopFunctionFieldC_of_not_dvd (M : ℕ) [NeZero M]
    (H : Subgroup (ZMod M)ˣ) {ℓ : ℕ} [Fact ℓ.Prime] (hℓM : ¬ ℓ ∣ M) :
    ((ℓ + 1 : ℕ) : Cardinal) ≤
      IntermediateField.relrank (ModularCurve.xHFunctionField M H)
        (ModularCurve.xHTopFunctionFieldC ℚ M H (M * ℓ)) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_le_relrank_xHFunctionField_xHTopFunctionFieldC_of_not_dvd.solution
