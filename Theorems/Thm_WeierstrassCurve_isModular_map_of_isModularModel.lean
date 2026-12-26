module
public import Definitions.Def_WeierstrassCurve_ModularityProps
public import P2M.Util
public import P2M.Sol.S_WeierstrassCurve_isModular_map_of_isModularModel
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem WeierstrassCurve.isModular_map_of_isModularModel {W : WeierstrassCurve ℤ} (h : W.IsModularModel) :
    (W.map (Int.castRingHom ℚ)).IsModular := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_isModular_map_of_isModularModel.solution
