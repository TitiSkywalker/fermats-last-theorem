module
public import Mathlib
public import Definitions.Def_Polynomial_DeuringPolynomial
public import P2M.Util
public import P2M.Sol.S_Polynomial_pow_mul_eval_inv_deuringPolynomial_map
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open Polynomial
theorem Polynomial.pow_mul_eval_inv_deuringPolynomial_map {F : Type*} [Field F] (q : ℕ) (t : F)
    (ht : t ≠ 0) :
    t ^ ((q - 1) / 2) * ((deuringPolynomial q).map (Int.castRingHom F)).eval t⁻¹
      = ((deuringPolynomial q).map (Int.castRingHom F)).eval t := by p2m_exact_reverting @_root_.P2MW.S_Polynomial_pow_mul_eval_inv_deuringPolynomial_map.solution
