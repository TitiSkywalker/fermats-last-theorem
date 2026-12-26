module
public import Mathlib
public import Definitions.Def_QuaternionAlgebra_ReducedNorm
public import Definitions.Def_QuaternionAlgebra_Order
public import Definitions.Def_CerednikDrinfeld_ShimuraCurve
public import P2M.Util
public import P2M.Sol.S_QuaternionAlgebra_IsMaximalOrder_exists_eq_map_mulRight_of_isIndefiniteRamifiedExactlyAt
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-simp] QuaternionAlgebra.baseChangeRight_tmul QuaternionAlgebra.mapOfAlgebraMapEq_apply QuaternionAlgebra.baseChange_tmul

set_option autoImplicit false

open scoped MatrixGroups Quaternion
open QuaternionAlgebra CerednikDrinfeld
theorem QuaternionAlgebra.IsMaximalOrder.exists_eq_map_mulRight_of_isIndefiniteRamifiedExactlyAt
    {q q' : ℕ} [Fact q.Prime] [Fact q'.Prime] {a b : ℚ} (hB : IsIndefiniteRamifiedExactlyAt a b q q')
    (Λ : Submodule ℤ ℍ[ℚ, a, b]) (hΛ : IsMaximalOrder Λ)
    (I : Submodule ℤ ℍ[ℚ, a, b]) (hIfg : I.FG) (hIspan : Submodule.span ℚ (I : Set ℍ[ℚ, a, b]) = ⊤)
    (hIstab : ∀ x ∈ Λ, ∀ y ∈ I, x * y ∈ I) :
    ∃ x₀ : ℍ[ℚ, a, b], x₀ ≠ 0 ∧ ∀ y : ℍ[ℚ, a, b], y ∈ I ↔ ∃ z ∈ Λ, z * x₀ = y := by p2m_exact_reverting @_root_.P2MW.S_QuaternionAlgebra_IsMaximalOrder_exists_eq_map_mulRight_of_isIndefiniteRamifiedExactlyAt.solution
