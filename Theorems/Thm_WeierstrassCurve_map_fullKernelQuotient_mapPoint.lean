module
public import Definitions.Def_WeierstrassCurve_FullKernelQuotient
public import Definitions.Def_WeierstrassCurve_MapPoint
public import P2M.Util
public import P2M.Sol.S_WeierstrassCurve_map_fullKernelQuotient_mapPoint
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem WeierstrassCurve.map_fullKernelQuotient_mapPoint {F K : Type*} [Field F] [Field K]
    [DecidableEq F] [DecidableEq K] (W : WeierstrassCurve F) (f : F →+* K) (Q : W.toAffine.Point)
    (N : ℕ) :
    (W.map f).fullKernelQuotient (mapPoint f Q) N = (W.fullKernelQuotient Q N).map f := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_map_fullKernelQuotient_mapPoint.solution
