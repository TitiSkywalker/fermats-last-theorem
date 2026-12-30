module
public import Definitions.Def_TateCurve_PointSeries
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_TateCurve_hasSum_yfun
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open TateCurve
open scoped NNReal
theorem TateCurve.hasSum_yfun {K : Type*} [NontriviallyNormedField K] [IsUltrametricDist K] {w : K} (hw : ‖w‖₊ < 1) : HasSum (fun m : ℕ => (((m + 2).choose 2 : ℕ) : K) * w ^ (m + 2)) (yfun w) := by p2m_exact_reverting @_root_.P2MW.S_TateCurve_hasSum_yfun.solution
