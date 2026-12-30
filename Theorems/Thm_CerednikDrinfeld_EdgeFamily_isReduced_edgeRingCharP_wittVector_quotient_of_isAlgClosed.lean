module
public import Mathlib
public import Definitions.Def_CerednikDrinfeld_FormalUpperHalfPlaneChartRings
public import Definitions.Def_CerednikDrinfeld_BruhatTitsTree
public import Definitions.Def_CerednikDrinfeld_EdgeFamilyConstants
public import Definitions.Def_CerednikDrinfeld_SpecialFormalModule
public import P2M.Util
public import P2M.Sol.S_CerednikDrinfeld_EdgeFamily_isReduced_edgeRingCharP_wittVector_quotient_of_isAlgClosed
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CerednikDrinfeld CerednikDrinfeld.SpecialFormal

theorem CerednikDrinfeld.EdgeFamily.isReduced_edgeRingCharP_wittVector_quotient_of_isAlgClosed
    (p : ℕ) [Fact p.Prime] (k : Type) [Field k] [CharP k p] [IsAlgClosed k] :
    IsReduced (EdgeFamily.edgeRingCharP p (WittVector p k ⧸ pIdeal p (WittVector p k))) := by p2m_exact_reverting @_root_.P2MW.S_CerednikDrinfeld_EdgeFamily_isReduced_edgeRingCharP_wittVector_quotient_of_isAlgClosed.solution
