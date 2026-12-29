module
public import Definitions.Def_CerednikDrinfeld_BruhatTitsTree
public import Mathlib.Algebra.Group.Action.Faithful
public import P2M.Util
public import P2M.Sol.S_CerednikDrinfeld_BruhatTits_faithfulSMul_projGenLinGroup_vertex
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CerednikDrinfeld.BruhatTits LT.LatticeTree

theorem CerednikDrinfeld.BruhatTits.faithfulSMul_projGenLinGroup_vertex
    (R : Type) [CommRing R] [IsDomain R] [IsDiscreteValuationRing R]
    (K : Type) [Field K] [Algebra R K] [IsFractionRing R K] :
    FaithfulSMul (Matrix.ProjGenLinGroup (Fin 2) K) (Vertex R K) := by p2m_exact_reverting @_root_.P2MW.S_CerednikDrinfeld_BruhatTits_faithfulSMul_projGenLinGroup_vertex.solution
