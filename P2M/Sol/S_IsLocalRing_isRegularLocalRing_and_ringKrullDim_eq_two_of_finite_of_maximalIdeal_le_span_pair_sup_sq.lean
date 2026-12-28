module

public import Mathlib
public import P2M.Sol.S_Algebra_IsIntegral_ringKrullDim_le_of_injective
public import P2M.Sol.S_IsLocalRing_maximalIdeal_eq_of_le_sup_sq
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_IsLocalRing_isRegularLocalRing_and_ringKrullDim_eq_two_of_finite_of_maximalIdeal_le_span_pair_sup_sq

set_option autoImplicit false

open IsLocalRing

theorem solution
    (S₀ : Type) [CommRing S₀] [IsDomain S₀] [IsNoetherianRing S₀] [IsLocalRing S₀] (hdim₀ : ringKrullDim S₀ = 2)
    (S : Type) [CommRing S] [IsLocalRing S] [IsNoetherianRing S] [Algebra S₀ S] [Module.Finite S₀ S]
    (hinj : Function.Injective (algebraMap S₀ S))
    (ϖ y : S) (hgen : maximalIdeal S ≤ Ideal.span {ϖ, y} ⊔ maximalIdeal S ^ 2)
    (hϖ : ϖ ∈ maximalIdeal S) (hy : y ∈ maximalIdeal S) :
    IsRegularLocalRing S ∧ ringKrullDim S = 2 ∧ maximalIdeal S = Ideal.span {ϖ, y} := by
  classical
  haveI : Algebra.IsIntegral S₀ S := Algebra.IsIntegral.of_finite S₀ S
  have h2 : (2 : WithBot ℕ∞) ≤ ringKrullDim S := by
    rw [← hdim₀]; exact Algebra.IsIntegral.ringKrullDim_le_of_injective hinj
  have hN : Ideal.span {ϖ, y} ≤ maximalIdeal S := by
    rw [Ideal.span_le]
    intro z hz
    rcases hz with rfl | hz'
    · exact hϖ
    · rw [Set.mem_singleton_iff] at hz'; rw [hz']; exact hy
  have h𝔪 : maximalIdeal S = Ideal.span {ϖ, y} := IsLocalRing.maximalIdeal_eq_of_le_sup_sq _ hN hgen
  have hspan : (maximalIdeal S).spanFinrank ≤ 2 := by
    rw [h𝔪]
    refine le_trans (Submodule.spanFinrank_span_le_ncard_of_finite (Set.toFinite _)) ?_
    calc ({ϖ, y} : Set S).ncard ≤ ({y} : Set S).ncard + 1 := Set.ncard_insert_le ϖ {y}
      _ = 2 := by rw [Set.ncard_singleton]
  have hle : ((maximalIdeal S).spanFinrank : WithBot ℕ∞) ≤ ringKrullDim S :=
    le_trans (by exact_mod_cast hspan) h2
  haveI hreg : IsRegularLocalRing S := IsRegularLocalRing.of_spanFinrank_maximalIdeal_le S hle
  have hdim : ringKrullDim S = 2 := by
    have := (isRegularLocalRing_iff S).mp hreg
    refine le_antisymm ?_ h2
    rw [← this]; exact_mod_cast hspan
  exact ⟨hreg, hdim, h𝔪⟩

end S_IsLocalRing_isRegularLocalRing_and_ringKrullDim_eq_two_of_finite_of_maximalIdeal_le_span_pair_sup_sq
end P2MW
end

-- merged from Theorems/Thm_IsLocalRing_isRegularLocalRing_and_ringKrullDim_eq_two_of_finite_of_maximalIdeal_le_span_pair_sup_sq.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open IsLocalRing

theorem IsLocalRing.isRegularLocalRing_and_ringKrullDim_eq_two_of_finite_of_maximalIdeal_le_span_pair_sup_sq
    (S₀ : Type) [CommRing S₀] [IsDomain S₀] [IsNoetherianRing S₀] [IsLocalRing S₀] (hdim₀ : ringKrullDim S₀ = 2)
    (S : Type) [CommRing S] [IsLocalRing S] [IsNoetherianRing S] [Algebra S₀ S] [Module.Finite S₀ S]
    (hinj : Function.Injective (algebraMap S₀ S))
    (ϖ y : S) (hgen : maximalIdeal S ≤ Ideal.span {ϖ, y} ⊔ maximalIdeal S ^ 2)
    (hϖ : ϖ ∈ maximalIdeal S) (hy : y ∈ maximalIdeal S) :
    IsRegularLocalRing S ∧ ringKrullDim S = 2 ∧ maximalIdeal S = Ideal.span {ϖ, y} := by p2m_exact_reverting @_root_.P2MW.S_IsLocalRing_isRegularLocalRing_and_ringKrullDim_eq_two_of_finite_of_maximalIdeal_le_span_pair_sup_sq.solution

end
