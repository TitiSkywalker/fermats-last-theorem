module
public import Definitions.Def_TateCurve_PointSeries
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_TateCurve_pointX_q_mul
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open TateCurve
open scoped NNReal
theorem TateCurve.pointX_q_mul {K : Type*} [NontriviallyNormedField K] [IsUltrametricDist K] [CompleteSpace K] {q u : K} (hq0 : q ≠ 0) : pointX q (q * u) = pointX q u := by p2m_exact_reverting @_root_.P2MW.S_TateCurve_pointX_q_mul.solution
