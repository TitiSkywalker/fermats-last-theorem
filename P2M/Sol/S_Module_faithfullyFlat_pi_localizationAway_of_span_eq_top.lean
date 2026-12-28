module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Module_faithfullyFlat_pi_localizationAway_of_span_eq_top

set_option autoImplicit false

universe u

theorem solution
    {S : Type u} [CommRing S] {k : ℕ} (r : Fin k → S) (hr : Ideal.span (Set.range r) = ⊤) :
    Module.FaithfullyFlat S (∀ i : Fin k, Localization.Away (r i)) := by
  classical

  haveI : Module.Flat S (∀ i : Fin k, Localization.Away (r i)) :=
    Module.Flat.of_linearEquiv (DirectSum.linearEquivFunOnFintype S (Fin k) (fun i => Localization.Away (r i))).symm
  refine Module.FaithfullyFlat.of_comap_surjective fun p => ?_

  have hi : ∃ i, r i ∉ p.asIdeal := by
    by_contra hcon
    simp only [not_exists, not_not] at hcon
    have : Ideal.span (Set.range r) ≤ p.asIdeal := Ideal.span_le.mpr (by rintro _ ⟨i, rfl⟩; exact hcon i)
    rw [hr, top_le_iff] at this
    exact p.2.ne_top this
  obtain ⟨i, hi⟩ := hi

  have hp : p ∈ Set.range (PrimeSpectrum.comap (algebraMap S (Localization.Away (r i)))) := by
    rw [PrimeSpectrum.localization_away_comap_range (Localization.Away (r i)) (r i)]
    exact hi
  obtain ⟨q, hq⟩ := hp
  refine ⟨PrimeSpectrum.comap (Pi.evalRingHom (fun j : Fin k => Localization.Away (r j)) i) q, ?_⟩
  rw [← PrimeSpectrum.comap_comp_apply]
  have : (Pi.evalRingHom (fun j : Fin k => Localization.Away (r j)) i).comp
      (algebraMap S (∀ j : Fin k, Localization.Away (r j))) = algebraMap S (Localization.Away (r i)) :=
    RingHom.ext fun _ => rfl
  rw [this, hq]

end S_Module_faithfullyFlat_pi_localizationAway_of_span_eq_top
end P2MW
end

-- merged from Theorems/Thm_Module_faithfullyFlat_pi_localizationAway_of_span_eq_top.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

theorem Module.faithfullyFlat_pi_localizationAway_of_span_eq_top
    {S : Type u} [CommRing S] {k : ℕ} (r : Fin k → S) (hr : Ideal.span (Set.range r) = ⊤) :
    Module.FaithfullyFlat S (∀ i : Fin k, Localization.Away (r i)) := by p2m_exact_reverting @_root_.P2MW.S_Module_faithfullyFlat_pi_localizationAway_of_span_eq_top.solution

end
