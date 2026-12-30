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
namespace P2MW.S_Matrix_sub_smul_one_mul_sub_smul_one_eq_zero

theorem w2aux_mul_self_eq {A : Type*} [CommRing A] (M : Matrix (Fin 2) (Fin 2) A) :
    M * M = M.trace • M - M.det • (1 : Matrix (Fin 2) (Fin 2) A) := by
  rw [← Matrix.ext_iff]
  simp only [Fin.forall_fin_two, Matrix.trace_fin_two, Matrix.det_fin_two, Matrix.sub_apply,
    Matrix.smul_apply, smul_eq_mul, Matrix.mul_apply, Fin.sum_univ_two, Matrix.one_apply_eq,
    Matrix.one_apply_ne, ne_eq, Fin.zero_eq_one_iff, OfNat.ofNat_ne_one, not_false_eq_true,
    Fin.one_eq_zero_iff, mul_zero]
  refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> ring

theorem solution {A : Type*} [CommRing A]
    {M : Matrix (Fin 2) (Fin 2) A} {a b : A}
    (htr : M.trace = a + b) (hdet : M.det = a * b) :
    (M - a • (1 : Matrix (Fin 2) (Fin 2) A)) * (M - b • (1 : Matrix (Fin 2) (Fin 2) A)) = 0 := by
  have h := w2aux_mul_self_eq M
  rw [htr, hdet] at h
  have e1 : M * (b • (1 : Matrix (Fin 2) (Fin 2) A)) = b • M := by rw [mul_smul_comm, mul_one]
  have e2 : (a • (1 : Matrix (Fin 2) (Fin 2) A)) * M = a • M := by rw [smul_mul_assoc, one_mul]
  have e3 : (a • (1 : Matrix (Fin 2) (Fin 2) A)) * (b • (1 : Matrix (Fin 2) (Fin 2) A)) =
      (a * b) • (1 : Matrix (Fin 2) (Fin 2) A) := by
    rw [smul_mul_assoc, mul_smul_comm, one_mul, smul_smul]
  rw [sub_mul, mul_sub, mul_sub, h, e1, e2, e3, add_smul]
  abel

end S_Matrix_sub_smul_one_mul_sub_smul_one_eq_zero
end P2MW
end

-- merged from Theorems/Thm_Matrix_sub_smul_one_mul_sub_smul_one_eq_zero.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem Matrix.sub_smul_one_mul_sub_smul_one_eq_zero {A : Type*} [CommRing A]
    {M : Matrix (Fin 2) (Fin 2) A} {a b : A}
    (htr : M.trace = a + b) (hdet : M.det = a * b) :
    (M - a • (1 : Matrix (Fin 2) (Fin 2) A)) * (M - b • (1 : Matrix (Fin 2) (Fin 2) A)) = 0 := by p2m_exact_reverting @_root_.P2MW.S_Matrix_sub_smul_one_mul_sub_smul_one_eq_zero.solution

end
