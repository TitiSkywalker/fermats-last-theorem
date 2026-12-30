module
public import Definitions.Def_LatticeTreeBaseChange
public import Mathlib.Data.Complex.Basic
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import P2M.Util
public import P2M.Sol.S_LT_LatticeTree_exists_act_stdVertex_eq
public import Mathlib.LinearAlgebra.Matrix.Basis
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem LT.LatticeTree.exists_act_stdVertex_eq
    (R K : Type) [CommRing R] [IsDomain R] [IsDiscreteValuationRing R] [Field K] [Algebra R K]
    [IsFractionRing R K] (v : LT.LatticeTree.Vertex R K) :
    ∃ g : Matrix.GeneralLinearGroup (Fin 2) K,
      LT.LatticeTree.Vertex.act g (LT.LatticeTree.stdVertex R K) = v := by p2m_exact_reverting @_root_.P2MW.S_LT_LatticeTree_exists_act_stdVertex_eq.solution
