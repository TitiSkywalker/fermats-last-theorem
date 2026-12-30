module
public import Definitions.Def_CerednikDrinfeld_SpecialFormalFunctorG
public import Definitions.Def_CerednikDrinfeld_BruhatTitsTree
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_CerednikDrinfeld_FormalODModule_hasKernelOfDegree_id
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CerednikDrinfeld CerednikDrinfeld.SpecialFormal

theorem CerednikDrinfeld.FormalODModule.hasKernelOfDegree_id
    (B : Type) [CommRing B] :
    FormalODModule.HasKernelOfDegree (Series.id B) 1 := by p2m_exact_reverting @_root_.P2MW.S_CerednikDrinfeld_FormalODModule_hasKernelOfDegree_id.solution
