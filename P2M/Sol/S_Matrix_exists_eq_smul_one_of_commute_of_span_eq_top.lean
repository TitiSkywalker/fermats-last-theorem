module

public import Mathlib
public import P2M.Util
public import Mathlib.Data.Matrix.Basic
public import Mathlib.Data.Matrix.Basis
public import Mathlib.RingTheory.Ideal.Operations
public import Mathlib.RingTheory.LocalRing.Basic

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Matrix_exists_eq_smul_one_of_commute_of_span_eq_top

theorem solution {n : Type*} [Fintype n] [DecidableEq n] {A : Type*} [CommRing A]
    {S : Set (Matrix n n A)} (hS : Submodule.span A S = ⊤)
    (M : Matrix n n A) (hM : ∀ X ∈ S, X * M = M * X) :
    ∃ a : A, M = a • 1 := by
  have hcomm : ∀ X : Matrix n n A, X * M = M * X := by
    have hle : Submodule.span A S ≤
        { carrier := {X | X * M = M * X}
          add_mem' := fun {X} {Y} hX hY => by
            simp only [Set.mem_setOf_eq] at hX hY ⊢
            rw [add_mul, mul_add, hX, hY]
          zero_mem' := by simp
          smul_mem' := fun a X hX => by
            simp only [Set.mem_setOf_eq] at hX ⊢
            rw [smul_mul_assoc, mul_smul_comm, hX] } :=
      Submodule.span_le.mpr hM
    intro X
    exact hle (hS ▸ Submodule.mem_top)
  have hMc : M ∈ Set.center (Matrix n n A) := Semigroup.mem_center_iff.mpr hcomm
  rw [Matrix.center_eq_range] at hMc
  obtain ⟨a, ha⟩ := hMc
  refine ⟨a, ?_⟩
  rw [← ha, Matrix.scalar_apply]
  ext i j
  simp [Matrix.one_apply, Matrix.diagonal_apply, Matrix.smul_apply]

end S_Matrix_exists_eq_smul_one_of_commute_of_span_eq_top
end P2MW
end

-- merged from Theorems/Thm_Matrix_exists_eq_smul_one_of_commute_of_span_eq_top.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem Matrix.exists_eq_smul_one_of_commute_of_span_eq_top
    {n : Type*} [Fintype n] [DecidableEq n] {A : Type*} [CommRing A]
    {S : Set (Matrix n n A)} (hS : Submodule.span A S = ⊤)
    (M : Matrix n n A) (hM : ∀ X ∈ S, X * M = M * X) :
    ∃ a : A, M = a • 1 := by p2m_exact_reverting @_root_.P2MW.S_Matrix_exists_eq_smul_one_of_commute_of_span_eq_top.solution

end
