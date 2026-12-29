module
public import Mathlib
public import Definitions.Def_QuaternionAlgebra_Order
public import P2M.Util
public import P2M.Sol.S_QuaternionAlgebra_IsOrder_exists_basis_span_eq
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open scoped Quaternion

theorem QuaternionAlgebra.IsOrder.exists_basis_span_eq {a b : ℚ} {Λ : Submodule ℤ ℍ[ℚ, a, b]}
    (hΛ : QuaternionAlgebra.IsOrder Λ) :
    ∃ B : Module.Basis (Fin 4) ℚ ℍ[ℚ, a, b], (∀ i, B i ∈ Λ) ∧ Submodule.span ℤ (Set.range B) = Λ := by p2m_exact_reverting @_root_.P2MW.S_QuaternionAlgebra_IsOrder_exists_basis_span_eq.solution
