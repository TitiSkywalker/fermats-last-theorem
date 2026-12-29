module
public import Mathlib.LinearAlgebra.Charpoly.Basic
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.LinearAlgebra.Determinant
public import P2M.Util
public import P2M.Sol.S_LinearMap_trace_eq_of_sq_sub_smul_add_eq_zero_of_det_eq
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem LinearMap.trace_eq_of_sq_sub_smul_add_eq_zero_of_det_eq
    {R : Type*} {M : Type*} [CommRing R] [IsDomain R] [AddCommGroup M] [Module R M]
    [Module.Free R M] [Module.Finite R M] (h : Module.finrank R M = 2)
    (f : M →ₗ[R] M) (a d : R) (hf : f * f - a • f + d • (1 : M →ₗ[R] M) = 0)
    (hdet : LinearMap.det f = d) (hd : d ≠ 0) :
    LinearMap.trace R M f = a := by p2m_exact_reverting @_root_.P2MW.S_LinearMap_trace_eq_of_sq_sub_smul_add_eq_zero_of_det_eq.solution
