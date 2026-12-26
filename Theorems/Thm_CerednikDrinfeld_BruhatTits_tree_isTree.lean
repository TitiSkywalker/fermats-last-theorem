module
public import Definitions.Def_CerednikDrinfeld_BruhatTitsTree
public import P2M.Util
public import P2M.Sol.S_CerednikDrinfeld_BruhatTits_tree_isTree
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CerednikDrinfeld.BruhatTits LT.LatticeTree

theorem CerednikDrinfeld.BruhatTits.tree_isTree
    (R : Type) [CommRing R] [IsDomain R] [IsDiscreteValuationRing R]
    (K : Type) [Field K] [Algebra R K] [IsFractionRing R K] :
    (tree R K).IsTree := by p2m_exact_reverting @_root_.P2MW.S_CerednikDrinfeld_BruhatTits_tree_isTree.solution
