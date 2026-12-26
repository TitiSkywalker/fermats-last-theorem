module
public import Mathlib
public import Definitions.Def_CerednikDrinfeld_SpecialFormalModule
public import Definitions.Def_CerednikDrinfeld_GradedCartierModuleData
public import Definitions.Def_CerednikDrinfeld_GradedCartierNModule
public import P2M.Util
public import P2M.Sol.S_CerednikDrinfeld_GradedCartierModuleData_frobenius_mem_range_lambda_of_isSpecialCartierModule
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem CerednikDrinfeld.GradedCartierModuleData.frobenius_mem_range_lambda_of_isSpecialCartierModule
    (p : ℕ) [Fact p.Prime] {B : Type} [CommRing B] (j : CerednikDrinfeld.Zp2 p →+* B)
    (D : CerednikDrinfeld.GradedCartierModuleData p B j) (hD : D.IsSpecialCartierModule) (x : D.M) :
    D.frobenius x ∈ LinearMap.range D.lambda := by p2m_exact_reverting @_root_.P2MW.S_CerednikDrinfeld_GradedCartierModuleData_frobenius_mem_range_lambda_of_isSpecialCartierModule.solution
