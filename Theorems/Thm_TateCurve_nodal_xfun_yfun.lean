module
public import Definitions.Def_TateCurve_PointSeries
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_TateCurve_nodal_xfun_yfun
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open TateCurve
open scoped NNReal
theorem TateCurve.nodal_xfun_yfun {K : Type*} [NontriviallyNormedField K] [IsUltrametricDist K] {w : K} (hw1 : w ≠ 1) : yfun w ^ 2 + xfun w * yfun w = xfun w ^ 3 := by p2m_exact_reverting @_root_.P2MW.S_TateCurve_nodal_xfun_yfun.solution
