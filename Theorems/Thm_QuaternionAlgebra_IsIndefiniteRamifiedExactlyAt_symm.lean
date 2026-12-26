module
public import Definitions.Def_CerednikDrinfeld_ShimuraCurve
public import P2M.Util
public import P2M.Sol.S_QuaternionAlgebra_IsIndefiniteRamifiedExactlyAt_symm
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open scoped Quaternion NumberField
open QuaternionAlgebra IsDedekindDomain

theorem QuaternionAlgebra.IsIndefiniteRamifiedExactlyAt.symm {a b : ℚ} {q q' : ℕ}
    (h : IsIndefiniteRamifiedExactlyAt a b q q') : IsIndefiniteRamifiedExactlyAt a b q' q := by p2m_exact_reverting @_root_.P2MW.S_QuaternionAlgebra_IsIndefiniteRamifiedExactlyAt_symm.solution
