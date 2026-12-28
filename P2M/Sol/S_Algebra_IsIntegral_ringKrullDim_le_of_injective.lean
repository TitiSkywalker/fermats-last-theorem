module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Algebra_IsIntegral_ringKrullDim_le_of_injective

set_option autoImplicit false

theorem solution
    {R S : Type*} [CommRing R] [CommRing S] [Algebra R S] [Algebra.IsIntegral R S]
    (hinj : Function.Injective (algebraMap R S)) :
    ringKrullDim R ≤ ringKrullDim S := by
  classical
  rcases subsingleton_or_nontrivial R with hR | hR
  · rw [ringKrullDim_eq_bot_of_subsingleton]; exact bot_le
  haveI : Nontrivial S := hinj.nontrivial

  have hbot : ∀ P : Ideal R, (⊥ : Ideal S).comap (algebraMap R S) ≤ P := by
    intro P x hx
    rw [Ideal.mem_comap, Ideal.mem_bot] at hx
    have : x = 0 := hinj (by rw [hx, map_zero])
    rw [this]; exact zero_mem _

  have key : ∀ n : ℕ, ∀ l : LTSeries (PrimeSpectrum R), l.length = n →
      ∃ l' : LTSeries (PrimeSpectrum S), l'.length = n ∧
        l'.last.asIdeal.comap (algebraMap R S) = l.last.asIdeal := by
    intro n
    induction n with
    | zero =>
      intro l hl
      obtain ⟨Q, -, hQ, hQc⟩ :=
        Ideal.exists_ideal_over_prime_of_isIntegral l.last.asIdeal (⊥ : Ideal S) (hbot _)
      exact ⟨RelSeries.singleton _ ⟨Q, hQ⟩, rfl, hQc⟩
    | succ n ih =>
      intro l hl
      have hne : l.length ≠ 0 := by omega
      obtain ⟨l'', hl'', hc⟩ := ih l.eraseLast (by simp [hl])
      have hrel : l.eraseLast.last < l.last := l.eraseLast_last_rel_last hne
      obtain ⟨Q, hQge, hQ, hQc⟩ :=
        Ideal.exists_ideal_over_prime_of_isIntegral l.last.asIdeal l''.last.asIdeal
          (by rw [hc]; exact (PrimeSpectrum.asIdeal_le_asIdeal _ _).mpr hrel.le)
      have hlt : l''.last < ⟨Q, hQ⟩ := by
        refine lt_of_le_of_ne ((PrimeSpectrum.asIdeal_le_asIdeal _ _).mp hQge) ?_
        intro heq
        have h1 : l''.last.asIdeal = Q := by rw [heq]
        have h2 : l.eraseLast.last.asIdeal = l.last.asIdeal := by rw [← hc, ← hQc, h1]
        exact (ne_of_lt hrel) (PrimeSpectrum.ext h2)
      refine ⟨l''.snoc ⟨Q, hQ⟩ hlt, by simp [hl''], ?_⟩
      simpa using hQc
  rw [ringKrullDim, ringKrullDim, Order.krullDim_eq_iSup_length, Order.krullDim_eq_iSup_length]
  refine WithBot.coe_le_coe.mpr (iSup_le fun l => ?_)
  obtain ⟨l', hl', -⟩ := key l.length l rfl
  exact le_iSup_of_le l' (by rw [hl'])

end S_Algebra_IsIntegral_ringKrullDim_le_of_injective
end P2MW
end

-- merged from Theorems/Thm_Algebra_IsIntegral_ringKrullDim_le_of_injective.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem Algebra.IsIntegral.ringKrullDim_le_of_injective
    {R S : Type*} [CommRing R] [CommRing S] [Algebra R S] [Algebra.IsIntegral R S]
    (hinj : Function.Injective (algebraMap R S)) :
    ringKrullDim R ≤ ringKrullDim S := by p2m_exact_reverting @_root_.P2MW.S_Algebra_IsIntegral_ringKrullDim_le_of_injective.solution

end
