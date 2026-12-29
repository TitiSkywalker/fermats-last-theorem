module
public import Definitions.Def_FLTPrelim_FreyPackage
public import Definitions.Def_FLTPrelim_GaloisRep
public import Definitions.Def_FLTPrelim_Modularity
public import Definitions.Def_FLTPrelim_ModularRep
public import Definitions.Def_FLTPrelim_Ramification
public import Definitions.Def_FreyPackage_ExchangeCase
public import Definitions.Def_RibetLevelLowering_CharacterGroupApparatusV2
public import Definitions.Def_WeierstrassCurve_PeuRamifiee
public import Definitions.Def_FreyPackage_AtPNewLowering
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open WeierstrassCurve WeierstrassCurve.Affine.Point

set_option autoImplicit false

noncomputable section

namespace FreyPackage

noncomputable local instance instDecEqQbarDescentRepoint :
    DecidableEq (AlgebraicClosure ℚ) := Classical.decEq _

end FreyPackage

end
