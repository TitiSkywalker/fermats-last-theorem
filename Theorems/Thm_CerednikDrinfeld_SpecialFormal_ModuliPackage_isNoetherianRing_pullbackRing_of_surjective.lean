module
public import Mathlib
public import Definitions.Def_CerednikDrinfeld_SpecialFormalModule
public import Definitions.Def_CerednikDrinfeld_ModuliPackageDescent
public import Definitions.Def_CerednikDrinfeld_ModuliPackageDeformation
public import P2M.Util
public import P2M.Sol.S_CerednikDrinfeld_SpecialFormal_ModuliPackage_isNoetherianRing_pullbackRing_of_surjective
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
open CerednikDrinfeld CerednikDrinfeld.SpecialFormal in

theorem CerednikDrinfeld.SpecialFormal.ModuliPackage.isNoetherianRing_pullbackRing_of_surjective
    {B B' B'' : Type} [CommRing B] [CommRing B'] [CommRing B'']
    [IsNoetherianRing B'] [IsNoetherianRing B'']
    (φ' : B' →+* B) (φ'' : B'' →+* B) (hφ' : Function.Surjective φ') (hφ'' : Function.Surjective φ'') :
    IsNoetherianRing (ModuliPackage.pullbackRing φ' φ'') := by p2m_exact_reverting @_root_.P2MW.S_CerednikDrinfeld_SpecialFormal_ModuliPackage_isNoetherianRing_pullbackRing_of_surjective.solution
