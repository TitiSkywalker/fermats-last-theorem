module
public import Mathlib
public import Definitions.Def_QuaternionAlgebra_ReducedNorm
public import Definitions.Def_QuaternionAlgebra_Order
public import Definitions.Def_CerednikDrinfeld_ShimuraCurve
public import P2M.Util
public import P2M.Sol.S_QuaternionAlgebra_det_eq_nrd_of_injective
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open scoped MatrixGroups Quaternion
open QuaternionAlgebra CerednikDrinfeld
theorem QuaternionAlgebra.det_eq_nrd_of_injective
    {a b : ℚ} (ha : a ≠ 0) (hb : b ≠ 0)
    (ι : ℍ[ℚ, a, b] →ₐ[ℚ] Matrix (Fin 2) (Fin 2) ℝ) (hι : Function.Injective ι) (x : ℍ[ℚ, a, b]) :
    (ι x).det = ((nrd x : ℚ) : ℝ) := by p2m_exact_reverting @_root_.P2MW.S_QuaternionAlgebra_det_eq_nrd_of_injective.solution
