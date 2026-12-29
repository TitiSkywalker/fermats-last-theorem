module
public import Definitions.Def_FLTPrelim_Ramification
public import Theorems.Thm_AlgebraicClosure_subgroup_eq_top_of_inertiaSubgroupIn_le
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicClosure_monoidHom_eq_one_of_inertiaSubgroupIn_le_ker

theorem solution {Γ : Type*} [Group Γ]
    (χ : ((AlgebraicClosure ℚ) ≃ₐ[ℚ] (AlgebraicClosure ℚ)) →* Γ)
    (hopen : IsOpen (χ.ker : Set ((AlgebraicClosure ℚ) ≃ₐ[ℚ] (AlgebraicClosure ℚ))))
    (hunr : ∀ q : ℕ, q.Prime → ∀ A : ValuationSubring (AlgebraicClosure ℚ), A.LiesOverPrime q →
      A.inertiaSubgroupIn ℚ ≤ χ.ker) :
    χ = 1 := by
  have hker : χ.ker = ⊤ :=
    AlgebraicClosure.subgroup_eq_top_of_inertiaSubgroupIn_le χ.ker hopen hunr
  ext σ
  have hσ : σ ∈ χ.ker := hker ▸ Subgroup.mem_top σ
  simpa using hσ
