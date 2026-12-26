module
public import Definitions.Def_TaylorWiles_Primes
public import P2M.Util
public import P2M.Sol.S_Matrix_trace_pow_eq_of_trace_eq_of_det_eq
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem Matrix.trace_pow_eq_of_trace_eq_of_det_eq {R : Type*} [CommRing R]
    {M N : Matrix (Fin 2) (Fin 2) R} (htr : M.trace = N.trace) (hdet : M.det = N.det)
    (k : ℕ) : (M ^ k).trace = (N ^ k).trace := by p2m_exact_reverting @_root_.P2MW.S_Matrix_trace_pow_eq_of_trace_eq_of_det_eq.solution
