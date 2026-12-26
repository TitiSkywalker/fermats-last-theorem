module
public import Mathlib
public import Definitions.Def_QuaternionAlgebra_ReducedNorm
public import P2M.Util
public import P2M.Sol.S_QuaternionAlgebra_sq_sub_trd_mul_add_nrd
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
open Quaternion QuaternionAlgebra
theorem QuaternionAlgebra.sq_sub_trd_mul_add_nrd {R : Type*} [CommRing R] {a b : R}
    (x : ℍ[R, a, b]) :
    x * x - ((QuaternionAlgebra.trd x : R) : ℍ[R, a, b]) * x + ((QuaternionAlgebra.nrd x : R) : ℍ[R, a, b]) = 0 := by p2m_exact_reverting @_root_.P2MW.S_QuaternionAlgebra_sq_sub_trd_mul_add_nrd.solution
