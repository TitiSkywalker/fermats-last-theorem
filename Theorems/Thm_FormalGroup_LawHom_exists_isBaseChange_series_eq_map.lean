module
public import Mathlib
public import Definitions.Def_FormalGroup_NSeries
public import Definitions.Def_FormalGroup_DrinfeldBasis
public import Definitions.Def_FormalGroup_PointTransport
public import P2M.Util
public import P2M.Sol.S_FormalGroup_LawHom_exists_isBaseChange_series_eq_map
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open FormalGroup IsLocalRing

universe u

theorem FormalGroup.LawHom.exists_isBaseChange_series_eq_map
    {R S : Type u} [CommRing R] [CommRing S] (f : R →+* S) {F G : FormalGroup R}
    (θ : FormalGroup.LawHom F G) (F' G' : FormalGroup S)
    (hF : F.IsBaseChange f F') (hG : G.IsBaseChange f G') :
    ∃ θ' : FormalGroup.LawHom F' G', θ'.series = PowerSeries.map f θ.series := by p2m_exact_reverting @_root_.P2MW.S_FormalGroup_LawHom_exists_isBaseChange_series_eq_map.solution
