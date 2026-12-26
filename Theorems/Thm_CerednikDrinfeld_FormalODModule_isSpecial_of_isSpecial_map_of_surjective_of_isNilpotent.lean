module
public import Mathlib
public import Definitions.Def_MvFormalGroup_NegV2
public import Definitions.Def_CerednikDrinfeld_SpecialFormalModule
public import P2M.Util
public import P2M.Sol.S_CerednikDrinfeld_FormalODModule_isSpecial_of_isSpecial_map_of_surjective_of_isNilpotent
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CerednikDrinfeld CerednikDrinfeld.SpecialFormal

theorem CerednikDrinfeld.FormalODModule.isSpecial_of_isSpecial_map_of_surjective_of_isNilpotent
    (p : ℕ) [Fact p.Prime] {R S : Type} [CommRing R] [CommRing S]
    (π : R →+* S) (hπ : Function.Surjective π) (hker : IsNilpotent (RingHom.ker π)) (hp : IsNilpotent (p : R))
    (j : Zp2 p →+* R) (X : FormalODModule p R) (h : (X.map π).IsSpecial (π.comp j)) :
    X.IsSpecial j := by p2m_exact_reverting @_root_.P2MW.S_CerednikDrinfeld_FormalODModule_isSpecial_of_isSpecial_map_of_surjective_of_isNilpotent.solution
