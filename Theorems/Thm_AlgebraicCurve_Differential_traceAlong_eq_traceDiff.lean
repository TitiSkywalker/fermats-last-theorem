module
public import Mathlib
public import Definitions.Def_AlgebraicCurve_DifferentialPushPull
public import Definitions.Def_ModularCurve_QExpansionDiff
public import P2M.Util
public import P2M.Sol.S_AlgebraicCurve_Differential_traceAlong_eq_traceDiff
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
open AlgebraicCurve

theorem AlgebraicCurve.Differential.traceAlong_eq_traceDiff
    (K F F' : Type*) [Field K] [Field F] [Field F'] [Algebra K F] [Algebra K F']
    (φ : F →ₐ[K] F') (h : AlgebraicCurve.SeparableAlong K φ) (η : Ω[F'⁄K]) :
    AlgebraicCurve.Differential.traceAlong φ η =
      (letI := AlgebraicCurve.algebraAlong φ
       haveI := AlgebraicCurve.isScalarTower_along φ
       AlgebraicCurve.traceDiff K F F' η) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicCurve_Differential_traceAlong_eq_traceDiff.solution
