module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Submodule_iInf_sup_pow_smul_top_eq_of_le_jacobson

set_option autoImplicit false

open scoped Pointwise

theorem solution
    {R : Type*} [CommRing R] [IsNoetherianRing R] (I : Ideal R) (hI : I ≤ Ideal.jacobson ⊥)
    {M : Type*} [AddCommGroup M] [Module R M] [Module.Finite R M] (N : Submodule R M) :
    ⨅ n : ℕ, N ⊔ I ^ n • (⊤ : Submodule R M) = N := by
  refine le_antisymm ?_ (le_iInf fun n => le_sup_left)
  intro x hx
  rw [Submodule.mem_iInf] at hx

  have hq : N.mkQ x ∈ (⨅ n : ℕ, I ^ n • (⊤ : Submodule R (M ⧸ N))) := by
    rw [Submodule.mem_iInf]
    intro n
    have h1 : N.mkQ x ∈ Submodule.map N.mkQ (N ⊔ I ^ n • ⊤) := Submodule.mem_map_of_mem (hx n)
    rwa [Submodule.map_sup, Submodule.mkQ_map_self, bot_sup_eq, Submodule.map_smul'', Submodule.map_top,
      Submodule.range_mkQ] at h1
  rw [Ideal.iInf_pow_smul_eq_bot_of_le_jacobson I hI, Submodule.mem_bot] at hq
  exact (Submodule.Quotient.mk_eq_zero N).mp hq

end S_Submodule_iInf_sup_pow_smul_top_eq_of_le_jacobson
end P2MW
end

-- merged from Theorems/Thm_Submodule_iInf_sup_pow_smul_top_eq_of_le_jacobson.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open scoped Pointwise

theorem Submodule.iInf_sup_pow_smul_top_eq_of_le_jacobson
    {R : Type*} [CommRing R] [IsNoetherianRing R] (I : Ideal R) (hI : I ≤ Ideal.jacobson ⊥)
    {M : Type*} [AddCommGroup M] [Module R M] [Module.Finite R M] (N : Submodule R M) :
    ⨅ n : ℕ, N ⊔ I ^ n • (⊤ : Submodule R M) = N := by p2m_exact_reverting @_root_.P2MW.S_Submodule_iInf_sup_pow_smul_top_eq_of_le_jacobson.solution

end
