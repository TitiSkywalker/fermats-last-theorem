module
public import Mathlib
public import Definitions.Def_WeierstrassCurve_CyclicQuotientJ
public import Definitions.Def_WeierstrassCurve_MapPoint
public import P2M.Util
public import P2M.Sol.S_WeierstrassCurve_cyclicQuotientJ_map_eq_apply_cyclicQuotientJ_of_isAlgClosed
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-simp] WeierstrassCurve.map_veluU WeierstrassCurve.map_veluT WeierstrassCurve.map_veluW WeierstrassCurve.map_veluGy WeierstrassCurve.map_veluGx WeierstrassCurve.map_veluWSum_singleton WeierstrassCurve.map_veluTSum_singleton WeierstrassCurve.veluPointMap3_zero WeierstrassCurve.veluY_empty WeierstrassCurve.veluX_empty

set_option autoImplicit false

universe u v

theorem WeierstrassCurve.cyclicQuotientJ_map_eq_apply_cyclicQuotientJ_of_isAlgClosed
    {L : Type u} {L' : Type v} [Field L] [Field L'] [DecidableEq L] [DecidableEq L'] [IsAlgClosed L] (σ : L →+* L')
    (V : WeierstrassCurve L) (H : AddSubgroup V.toAffine.Point) (N : ℕ) :
    (V.map σ).cyclicQuotientJ (H.map (WeierstrassCurve.mapPointHom σ)) N = σ (V.cyclicQuotientJ H N) := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_cyclicQuotientJ_map_eq_apply_cyclicQuotientJ_of_isAlgClosed.solution
