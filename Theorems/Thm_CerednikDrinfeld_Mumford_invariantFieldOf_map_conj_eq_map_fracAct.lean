module
public import Definitions.Def_CerednikDrinfeld_MumfordQuotient
public import Definitions.Def_CerednikDrinfeld_MumfordVertexType
public import P2M.Util
public import P2M.Sol.S_CerednikDrinfeld_Mumford_invariantFieldOf_map_conj_eq_map_fracAct
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CerednikDrinfeld.Mumford

theorem CerednikDrinfeld.Mumford.invariantFieldOf_map_conj_eq_map_fracAct
    (K : Type) [Field K] (G : Type) [Group G] (M : Type) [CommRing M] [Algebra K M]
    [MulSemiringAction G M] [SMulCommClass G K M] [IsDomain M] (g : G) (Γ : Subgroup G) :
    invariantFieldOf K G M (Γ.map (MulAut.conj g).toMonoidHom) =
      (invariantFieldOf K G M Γ).map (fracAct G M g).toRingHom := by p2m_exact_reverting @_root_.P2MW.S_CerednikDrinfeld_Mumford_invariantFieldOf_map_conj_eq_map_fracAct.solution
