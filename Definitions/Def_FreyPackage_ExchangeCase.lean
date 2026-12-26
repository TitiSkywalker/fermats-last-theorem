module
public import Definitions.Def_FLTPrelim_FreyPackage
public import Definitions.Def_FLTPrelim_GaloisRep
public import Definitions.Def_FLTPrelim_ModularRep
public import Definitions.Def_FLTPrelim_Ramification
public import Definitions.Def_FreyPackage_GaloisRep
public import Definitions.Def_FreyPackage_LevelRaising
public import Definitions.Def_GaloisRep_GlobalUnramifiedAt
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open WeierstrassCurve WeierstrassCurve.Affine.Point

open scoped CongruenceSubgroup

namespace FreyPackage

noncomputable local instance instDecEqQbarExchangeCase :
    DecidableEq (AlgebraicClosure ℚ) := Classical.decEq _

def ExchangeCongruence (P : FreyPackage) (q : ℕ) : Prop :=
  (P.p : ℤ) ∣ (q : ℤ) ^ 2 - 1

instance (P : FreyPackage) (q : ℕ) : Decidable (P.ExchangeCongruence q) :=
  Int.decidableDvd _ _

end FreyPackage
