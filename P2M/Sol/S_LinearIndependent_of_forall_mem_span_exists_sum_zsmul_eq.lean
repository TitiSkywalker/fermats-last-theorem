module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_LinearIndependent_of_forall_mem_span_exists_sum_zsmul_eq

set_option autoImplicit false

theorem solution {V : Type*} [AddCommGroup V] [Module ℝ V]
    {k : ℕ} (b₀ : Module.Basis (Fin k) ℝ V) (v : Fin k → V)
    (hgen : ∀ x ∈ Submodule.span ℤ (Set.range b₀), ∃ n : Fin k → ℤ, (∑ i, n i • v i) = x) :
    LinearIndependent ℝ v := by
  classical
  haveI : FiniteDimensional ℝ V := Module.Finite.of_basis b₀

  have hspan : ⊤ ≤ Submodule.span ℝ (Set.range v) := by
    rw [← b₀.span_eq]
    refine Submodule.span_le.mpr ?_
    rintro x ⟨j, rfl⟩
    obtain ⟨n, hn⟩ := hgen (b₀ j) (Submodule.subset_span ⟨j, rfl⟩)
    rw [← hn]
    refine Submodule.sum_mem _ fun i _ => ?_
    rw [← Int.cast_smul_eq_zsmul ℝ]
    exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨i, rfl⟩)
  have hcard : Fintype.card (Fin k) = Module.finrank ℝ V := by
    rw [Module.finrank_eq_card_basis b₀]
  exact linearIndependent_of_top_le_span_of_card_eq_finrank hspan hcard

end S_LinearIndependent_of_forall_mem_span_exists_sum_zsmul_eq
end P2MW
end

-- merged from Theorems/Thm_LinearIndependent_of_forall_mem_span_exists_sum_zsmul_eq.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem LinearIndependent.of_forall_mem_span_exists_sum_zsmul_eq {V : Type*} [AddCommGroup V] [Module ℝ V]
    {k : ℕ} (b₀ : Module.Basis (Fin k) ℝ V) (v : Fin k → V)
    (hgen : ∀ x ∈ Submodule.span ℤ (Set.range b₀), ∃ n : Fin k → ℤ, (∑ i, n i • v i) = x) :
    LinearIndependent ℝ v := by p2m_exact_reverting @_root_.P2MW.S_LinearIndependent_of_forall_mem_span_exists_sum_zsmul_eq.solution

end
