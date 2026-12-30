module

public import P2M.Sol.S_LinearMap_charpoly_of_finrank_eq_two
public import Mathlib.Tactic.Module
public import Mathlib.Tactic.LinearCombination
public import Mathlib.LinearAlgebra.Charpoly.Basic
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.LinearAlgebra.Determinant
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_LinearMap_trace_eq_of_sq_sub_smul_add_eq_zero_of_det_eq

open Polynomial

theorem solution {R : Type*} {M : Type*} [CommRing R] [IsDomain R] [AddCommGroup M]
    [Module R M] [Module.Free R M] [Module.Finite R M] (h : Module.finrank R M = 2)
    (f : M →ₗ[R] M) (a d : R) (hf : f * f - a • f + d • (1 : M →ₗ[R] M) = 0)
    (hdet : LinearMap.det f = d) (hd : d ≠ 0) :
    LinearMap.trace R M f = a := by
  have hM : Nontrivial M := by
    have h2 : 0 < Module.finrank R M := by rw [h]; decide
    exact (Module.finrank_pos_iff_of_free R M).mp h2

  have hCH : f * f - (LinearMap.trace R M f) • f + d • (1 : M →ₗ[R] M) = 0 := by
    have h1 := LinearMap.aeval_self_charpoly f
    rw [LinearMap.charpoly_of_finrank_eq_two h f, hdet] at h1
    simpa [pow_two, map_add, map_mul, map_pow, aeval_X, aeval_C,
      Module.algebraMap_end_eq_smul_id, smul_mul_assoc, ← Module.End.one_eq_id] using h1
  have hf0 : f ≠ 0 := by
    intro hf'
    obtain ⟨v, hv⟩ := exists_ne (0 : M)
    have hdv : d • v = 0 := by simpa [hf'] using LinearMap.congr_fun hf v
    rcases smul_eq_zero.mp hdv with h' | h'
    · exact hd h'
    · exact hv h'
  have hsub : (a - LinearMap.trace R M f) • f = 0 := by
    linear_combination (norm := module) hCH - hf
  rcases smul_eq_zero.mp hsub with h' | h'
  · exact (sub_eq_zero.mp h').symm
  · exact absurd h' hf0

end S_LinearMap_trace_eq_of_sq_sub_smul_add_eq_zero_of_det_eq
end P2MW
end

-- merged from Theorems/Thm_LinearMap_trace_eq_of_sq_sub_smul_add_eq_zero_of_det_eq.lean
section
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

end
