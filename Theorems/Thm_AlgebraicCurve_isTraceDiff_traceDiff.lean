module
public import Definitions.Def_ModularCurve_QExpansionDiff
public import P2M.Util
public import P2M.Sol.S_AlgebraicCurve_isTraceDiff_traceDiff
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem AlgebraicCurve.isTraceDiff_traceDiff (K F F' : Type*) [Field K] [Field F] [Field F'] [Algebra K F] [Algebra K F'] [Algebra F F'] [IsScalarTower K F F'] [Algebra.IsSeparable F F'] : IsTraceDiff K F F' (traceDiff K F F') := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicCurve_isTraceDiff_traceDiff.solution
