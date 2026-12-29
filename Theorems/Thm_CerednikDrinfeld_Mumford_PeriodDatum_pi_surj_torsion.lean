module
public import Definitions.Def_CerednikDrinfeld_MumfordPeriod
public import P2M.Util
public import P2M.Sol.S_CerednikDrinfeld_Mumford_PeriodDatum_pi_surj_torsion
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open ModularCurve CerednikDrinfeld CerednikDrinfeld.Mumford

