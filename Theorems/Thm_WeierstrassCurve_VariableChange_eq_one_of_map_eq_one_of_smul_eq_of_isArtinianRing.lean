module
public import Mathlib
public import Definitions.Def_FormalGroup_NSeries
public import Definitions.Def_FormalGroup_DrinfeldBasis
public import Definitions.Def_FormalGroup_PointTransport
public import Definitions.Def_WeierstrassCurve_FormalGroupLaw
public import Definitions.Def_WeierstrassCurve_FormalGroup
public import P2M.Util
public import P2M.Sol.S_WeierstrassCurve_VariableChange_eq_one_of_map_eq_one_of_smul_eq_of_isArtinianRing
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open FormalGroup IsLocalRing

theorem WeierstrassCurve.VariableChange.eq_one_of_map_eq_one_of_smul_eq_of_isArtinianRing
    (k : Type) [Field k]
    (T : Type) [CommRing T] [IsLocalRing T] [IsArtinianRing T]
    (resT : T →+* k) (hresT : Function.Surjective resT) (hkerT : RingHom.ker resT = maximalIdeal T)
    (E : WeierstrassCurve T) (hE : IsUnit E.Δ)
    (C : WeierstrassCurve.VariableChange T) (hC : C.map resT = 1) (hCE : C • E = E) :
    C = 1 := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_VariableChange_eq_one_of_map_eq_one_of_smul_eq_of_isArtinianRing.solution
