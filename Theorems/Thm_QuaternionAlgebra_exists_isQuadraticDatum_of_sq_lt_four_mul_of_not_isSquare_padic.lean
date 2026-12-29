module
public import Mathlib
public import Definitions.Def_QuaternionAlgebra_EichlerOrder
public import P2M.Util
public import P2M.Sol.S_QuaternionAlgebra_exists_isQuadraticDatum_of_sq_lt_four_mul_of_not_isSquare_padic
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open scoped Quaternion

theorem QuaternionAlgebra.exists_isQuadraticDatum_of_sq_lt_four_mul_of_not_isSquare_padic
    {a b : ℚ} (p : ℕ) [Fact p.Prime] (hdef : QuaternionAlgebra.IsDefiniteRamifiedExactlyAt a b p)
    (t n : ℤ) (hneg : t ^ 2 < 4 * n) (hp : ¬ IsSquare ((t ^ 2 - 4 * n : ℤ) : ℚ_[p])) :
    ∃ β : ℍ[ℚ, a, b], QuaternionAlgebra.IsQuadraticDatum t n β := by p2m_exact_reverting @_root_.P2MW.S_QuaternionAlgebra_exists_isQuadraticDatum_of_sq_lt_four_mul_of_not_isSquare_padic.solution
