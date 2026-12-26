module
public import Definitions.Def_ModularCurve_PhiGen
public import P2M.Util
public import P2M.Sol.S_ModularCurve_ModularPolynomialData_evalSymm_of_squarefree
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-simp] ModularForm.val_heckeDiagMatrix ModularForm.heckeU_zero ModularForm.heckeU_zero_left ModularForm.heckeT_zero ModularForm.val_heckeMatrix ModularForm.heckeMatrix_zero ModularForm.heckeT_zero_left ModularForm.heckeDiagMatrix_zero ModularForm.val_upperTriangularGL
open ModularCurve
set_option autoImplicit false
set_option synthInstance.maxHeartbeats 400000
set_option maxHeartbeats 1600000

theorem ModularCurve.ModularPolynomialData.evalSymm_of_squarefree
    (N : ℕ) [NeZero N] (hsq : Squarefree N) (hN : 1 < N) (data : ModularPolynomialData N) :
    EvalSymm data.Φ := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_ModularPolynomialData_evalSymm_of_squarefree.solution
