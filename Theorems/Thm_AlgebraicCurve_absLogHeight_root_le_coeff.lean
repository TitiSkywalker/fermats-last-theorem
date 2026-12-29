module
public import Definitions.Def_ModularCurve_JZeroHeightForm
public import P2M.Util
public import P2M.Sol.S_AlgebraicCurve_absLogHeight_root_le_coeff
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem AlgebraicCurve.absLogHeight_root_le_coeff {p : Polynomial (AlgebraicClosure ℚ)}
    (hmonic : p.Monic) {z : AlgebraicClosure ℚ} (hroot : p.eval z = 0) :
    absLogHeight ![z, 1]
      ≤ absLogHeight (fun k : Fin (p.natDegree + 1) => p.coeff k)
        + Real.log (Real.sqrt (p.natDegree + 1)) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicCurve_absLogHeight_root_le_coeff.solution
