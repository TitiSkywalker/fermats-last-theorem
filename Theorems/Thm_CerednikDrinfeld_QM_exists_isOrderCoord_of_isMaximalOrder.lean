module
public import Definitions.Def_CerednikDrinfeld_QMFormalModuleOf
public import P2M.Util
public import P2M.Sol.S_CerednikDrinfeld_QM_exists_isOrderCoord_of_isMaximalOrder
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-simp] QuaternionAlgebra.ClassSet.map_mk QuaternionAlgebra.baseChangeRight_tmul QuaternionAlgebra.mapOfAlgebraMapEq_apply QuaternionAlgebra.baseChange_tmul

set_option autoImplicit false

open CategoryTheory AlgebraicGeometry NeronModelInfra GoodReductionJacobian QuaternionAlgebra CerednikDrinfeld CerednikDrinfeld.QM
  CerednikDrinfeld.SpecialFormal
open scoped Quaternion TensorProduct NumberField

theorem CerednikDrinfeld.QM.exists_isOrderCoord_of_isMaximalOrder
    {a b : ℚ} {q q' : ℕ} [Fact q.Prime] [Fact q'.Prime]
    (hB : IsIndefiniteRamifiedExactlyAt a b q q')
    (Λ : Submodule ℤ ℍ[ℚ, a, b]) (hΛ : IsMaximalOrder Λ) :
    ∃ coord : ↥Λ → Zp2 q × Zp2 q, IsOrderCoord Λ q coord := by p2m_exact_reverting @_root_.P2MW.S_CerednikDrinfeld_QM_exists_isOrderCoord_of_isMaximalOrder.solution
