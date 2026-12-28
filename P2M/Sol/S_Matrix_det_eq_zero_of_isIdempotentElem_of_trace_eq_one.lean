module

public import Mathlib
public import P2M.Util
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Matrix.Determinant.Basic

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Matrix_det_eq_zero_of_isIdempotentElem_of_trace_eq_one

theorem w2aux_mul_self_eq {A : Type*} [CommRing A] (M : Matrix (Fin 2) (Fin 2) A) :
    M * M = M.trace • M - M.det • (1 : Matrix (Fin 2) (Fin 2) A) := by
  rw [← Matrix.ext_iff]
  simp only [Fin.forall_fin_two, Matrix.trace_fin_two, Matrix.det_fin_two, Matrix.sub_apply,
    Matrix.smul_apply, smul_eq_mul, Matrix.mul_apply, Fin.sum_univ_two, Matrix.one_apply_eq,
    Matrix.one_apply_ne, ne_eq, Fin.zero_eq_one_iff, OfNat.ofNat_ne_one, not_false_eq_true,
    Fin.one_eq_zero_iff, mul_zero, mul_one]
  refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> ring

theorem solution {A : Type*} [CommRing A]
    {e : Matrix (Fin 2) (Fin 2) A} (he : IsIdempotentElem e) (htr : e.trace = 1) :
    e.det = 0 := by
  have hch := w2aux_mul_self_eq e
  rw [he.eq, htr, one_smul] at hch
  have h0 : e.det • (1 : Matrix (Fin 2) (Fin 2) A) = 0 := sub_eq_self.mp hch.symm
  have h00 := congrFun (congrFun h0 0) 0
  simpa using h00

end S_Matrix_det_eq_zero_of_isIdempotentElem_of_trace_eq_one
end P2MW
end

-- merged from Theorems/Thm_Matrix_det_eq_zero_of_isIdempotentElem_of_trace_eq_one.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem Matrix.det_eq_zero_of_isIdempotentElem_of_trace_eq_one {A : Type*} [CommRing A]
    {e : Matrix (Fin 2) (Fin 2) A} (he : IsIdempotentElem e) (htr : e.trace = 1) :
    e.det = 0 := by p2m_exact_reverting @_root_.P2MW.S_Matrix_det_eq_zero_of_isIdempotentElem_of_trace_eq_one.solution

end
