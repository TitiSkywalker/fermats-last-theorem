module
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
public import P2M.Util
public import P2M.Sol.S_Matrix_sub_smul_one_mul_sub_smul_one_eq_zero
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem Matrix.sub_smul_one_mul_sub_smul_one_eq_zero {A : Type*} [CommRing A]
    {M : Matrix (Fin 2) (Fin 2) A} {a b : A}
    (htr : M.trace = a + b) (hdet : M.det = a * b) :
    (M - a • (1 : Matrix (Fin 2) (Fin 2) A)) * (M - b • (1 : Matrix (Fin 2) (Fin 2) A)) = 0 := by p2m_exact_reverting @_root_.P2MW.S_Matrix_sub_smul_one_mul_sub_smul_one_eq_zero.solution
