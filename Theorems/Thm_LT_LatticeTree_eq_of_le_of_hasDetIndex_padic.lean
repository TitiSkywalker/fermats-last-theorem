module
public import Mathlib
public import Definitions.Def_CerednikDrinfeld_DrinfeldQuadruple
public import Definitions.Def_CerednikDrinfeld_DrinfeldQuadrupleRelations
public import P2M.Util
public import P2M.Sol.S_LT_LatticeTree_eq_of_le_of_hasDetIndex_padic
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CerednikDrinfeld CerednikDrinfeld.FormalOmega LT.LatticeTree

open scoped PadicInt Padic

theorem LT.LatticeTree.eq_of_le_of_hasDetIndex_padic
    (p : ℕ) [Fact p.Prime] (N N' : Submodule ℤ_[p] (Fin 2 → ℚ_[p])) (hle : N ≤ N') (e : ℤ)
    (hN : HasDetIndex (K := ℚ_[p]) (p : ℤ_[p]) N e) (hN' : HasDetIndex (K := ℚ_[p]) (p : ℤ_[p]) N' e) :
    N = N' := by p2m_exact_reverting @_root_.P2MW.S_LT_LatticeTree_eq_of_le_of_hasDetIndex_padic.solution
