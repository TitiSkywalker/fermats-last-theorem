module
public import Mathlib
public import Definitions.Def_FLTPrelim_FreyPackage
public import Definitions.Def_FLTPrelim_Modularity
public import P2M.Util
public import P2M.Sol.S_FreyPackage_frey_isSemistableModel
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open WeierstrassCurve
theorem FreyPackage.frey_isSemistableModel (P : FreyPackage) : P.freyCurveInt.IsSemistableModel := by p2m_exact_reverting @_root_.P2MW.S_FreyPackage_frey_isSemistableModel.solution
