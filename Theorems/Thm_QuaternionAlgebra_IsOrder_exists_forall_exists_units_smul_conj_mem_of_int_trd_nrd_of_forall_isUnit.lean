module
public import Mathlib
public import Definitions.Def_QuaternionAlgebra_Order
public import Definitions.Def_QuaternionAlgebra_ReducedNorm
public import P2M.Util
public import P2M.Sol.S_QuaternionAlgebra_IsOrder_exists_forall_exists_units_smul_conj_mem_of_int_trd_nrd_of_forall_isUnit
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open scoped Quaternion

theorem QuaternionAlgebra.IsOrder.exists_forall_exists_units_smul_conj_mem_of_int_trd_nrd_of_forall_isUnit
    {a b : ℚ} (hD : ∀ x : ℍ[ℚ, a, b], x ≠ 0 → IsUnit x)
    {O : Submodule ℤ ℍ[ℚ, a, b]} (hO : QuaternionAlgebra.IsOrder O) :
    ∃ d : ℕ, d ≠ 0 ∧ ∀ α : ℍ[ℚ, a, b],
      (∃ t n : ℤ, QuaternionAlgebra.trd α = t ∧ QuaternionAlgebra.nrd α = n) →
      ∃ μ : (ℍ[ℚ, a, b])ˣ, (d : ℚ) • ((μ : ℍ[ℚ, a, b]) * α * ↑μ⁻¹) ∈ O := by p2m_exact_reverting @_root_.P2MW.S_QuaternionAlgebra_IsOrder_exists_forall_exists_units_smul_conj_mem_of_int_trd_nrd_of_forall_isUnit.solution
