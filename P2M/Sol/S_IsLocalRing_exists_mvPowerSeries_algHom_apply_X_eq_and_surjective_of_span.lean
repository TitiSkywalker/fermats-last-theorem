module

public import P2M.Sol.S_MvPowerSeries_exists_algHom_apply_X_eq
public import P2M.Sol.S_MvPowerSeries_algHom_surjective_of_apply_X_eq
public import Mathlib.RingTheory.AdicCompletion.Functoriality
public import Mathlib.RingTheory.Nakayama
public import Mathlib.RingTheory.Ideal.Quotient.Noetherian
public import P2M.Sol.S_IsLocalRing_mk_comp_algebraMap_surjective_of_maximalIdeal_le
public import Mathlib.RingTheory.MvPowerSeries.Inverse
public import Mathlib.RingTheory.AdicCompletion.Noetherian
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_IsLocalRing_exists_mvPowerSeries_algHom_apply_X_eq_and_surjective_of_span

universe u v

open IsLocalRing

theorem solution
    {𝒪 : Type u} {R : Type v} [CommRing 𝒪] [IsLocalRing 𝒪] [IsAdicComplete (maximalIdeal 𝒪) 𝒪]
    [CommRing R] [Algebra 𝒪 R] [IsLocalRing R] [IsNoetherianRing R] [IsAdicComplete (maximalIdeal R) R]
    (hres : Function.Surjective (⇑(residue R) ∘ ⇑(algebraMap 𝒪 R)))
    {r : ℕ} (a : Fin r → R) (ha : ∀ i, a i ∈ maximalIdeal R)
    (hgen : maximalIdeal R ≤
      Ideal.span (Set.range a) ⊔ maximalIdeal R ^ 2 ⊔ (maximalIdeal 𝒪).map (algebraMap 𝒪 R)) :
    ∃ ψ : MvPowerSeries (Fin r) 𝒪 →ₐ[𝒪] R, (∀ i, ψ (MvPowerSeries.X i) = a i) ∧ Function.Surjective ψ := by
  obtain ⟨ψ, hψ⟩ := MvPowerSeries.exists_algHom_apply_X_eq (𝒪 := 𝒪) (maximalIdeal R) a ha
  exact ⟨ψ, hψ, MvPowerSeries.algHom_surjective_of_apply_X_eq ψ a hψ ha
    (IsLocalRing.mk_comp_algebraMap_surjective_of_maximalIdeal_le hres hgen)⟩

end S_IsLocalRing_exists_mvPowerSeries_algHom_apply_X_eq_and_surjective_of_span
end P2MW
end

-- merged from Theorems/Thm_IsLocalRing_exists_mvPowerSeries_algHom_apply_X_eq_and_surjective_of_span.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

universe u v
open IsLocalRing
theorem IsLocalRing.exists_mvPowerSeries_algHom_apply_X_eq_and_surjective_of_span
    {𝒪 : Type u} {R : Type v} [CommRing 𝒪] [IsLocalRing 𝒪] [IsAdicComplete (maximalIdeal 𝒪) 𝒪]
    [CommRing R] [Algebra 𝒪 R] [IsLocalRing R] [IsNoetherianRing R] [IsAdicComplete (maximalIdeal R) R]
    (hres : Function.Surjective (⇑(residue R) ∘ ⇑(algebraMap 𝒪 R)))
    {r : ℕ} (a : Fin r → R) (ha : ∀ i, a i ∈ maximalIdeal R)
    (hgen : maximalIdeal R ≤
      Ideal.span (Set.range a) ⊔ maximalIdeal R ^ 2 ⊔ (maximalIdeal 𝒪).map (algebraMap 𝒪 R)) :
    ∃ ψ : MvPowerSeries (Fin r) 𝒪 →ₐ[𝒪] R, (∀ i, ψ (MvPowerSeries.X i) = a i) ∧ Function.Surjective ψ := by p2m_exact_reverting @_root_.P2MW.S_IsLocalRing_exists_mvPowerSeries_algHom_apply_X_eq_and_surjective_of_span.solution

end
