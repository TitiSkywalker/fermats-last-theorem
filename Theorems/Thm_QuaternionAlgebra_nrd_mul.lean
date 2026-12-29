module
public import Mathlib
public import Definitions.Def_QuaternionAlgebra_ReducedNorm
public import P2M.Util
public import P2M.Sol.S_QuaternionAlgebra_nrd_mul
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
open Quaternion QuaternionAlgebra
theorem QuaternionAlgebra.nrd_mul {R : Type*} [CommRing R] {a b : R}
    (x y : ℍ[R, a, b]) : QuaternionAlgebra.nrd (x * y) = QuaternionAlgebra.nrd x * QuaternionAlgebra.nrd y := by p2m_exact_reverting @_root_.P2MW.S_QuaternionAlgebra_nrd_mul.solution
