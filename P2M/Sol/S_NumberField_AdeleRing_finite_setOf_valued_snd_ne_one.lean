module

public import Mathlib
public import Definitions.Def_IsDedekindDomain_FiniteUnitIdelesOutside
public import Definitions.Def_M4aHerbrand_IdeleClassVocab
public import Definitions.Def_NumberField_PlaceTransport
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_NumberField_AdeleRing_finite_setOf_valued_snd_ne_one

set_option autoImplicit false
open IsDedekindDomain NumberField
open scoped NumberField.PlaceTransport

theorem solution
    (K : Type) [Field K] [NumberField K] (x : (AdeleRing (𝓞 K) K)ˣ) :
    {w : HeightOneSpectrum (𝓞 K) | Valued.v (((x : AdeleRing (𝓞 K) K).2 : FiniteAdeleRing (𝓞 K) K) w) ≠ 1}.Finite := by

  have h1 : ∀ᶠ w in Filter.cofinite, ((x : AdeleRing (𝓞 K) K).2 : FiniteAdeleRing (𝓞 K) K) w ∈ (w.adicCompletionIntegers K : Set (w.adicCompletion K)) :=
    ((x : AdeleRing (𝓞 K) K).2 : FiniteAdeleRing (𝓞 K) K).2
  have h2 : ∀ᶠ w in Filter.cofinite, (((x⁻¹ : (AdeleRing (𝓞 K) K)ˣ) : AdeleRing (𝓞 K) K).2 : FiniteAdeleRing (𝓞 K) K) w ∈ (w.adicCompletionIntegers K : Set (w.adicCompletion K)) :=
    (((x⁻¹ : (AdeleRing (𝓞 K) K)ˣ) : AdeleRing (𝓞 K) K).2 : FiniteAdeleRing (𝓞 K) K).2
  have h12 := h1.and h2
  rw [Filter.eventually_cofinite] at h12
  refine h12.subset fun w hw => ?_
  simp only [Set.mem_setOf_eq, not_and_or] at hw ⊢

  by_contra h
  push Not at h
  obtain ⟨hx, hxi⟩ := h
  rw [SetLike.mem_coe, HeightOneSpectrum.mem_adicCompletionIntegers] at hx hxi
  have hmul : ((x : AdeleRing (𝓞 K) K).2 : FiniteAdeleRing (𝓞 K) K) w * (((x⁻¹ : (AdeleRing (𝓞 K) K)ˣ) : AdeleRing (𝓞 K) K).2 : FiniteAdeleRing (𝓞 K) K) w = 1 := by
    have h : ((((x * x⁻¹ : (AdeleRing (𝓞 K) K)ˣ) : AdeleRing (𝓞 K) K).2 : FiniteAdeleRing (𝓞 K) K) w) = 1 := by rw [mul_inv_cancel]; rfl
    exact h
  have hv : Valued.v (((x : AdeleRing (𝓞 K) K).2 : FiniteAdeleRing (𝓞 K) K) w) * Valued.v ((((x⁻¹ : (AdeleRing (𝓞 K) K)ˣ) : AdeleRing (𝓞 K) K).2 : FiniteAdeleRing (𝓞 K) K) w) = 1 := by
    rw [← map_mul, hmul, map_one]
  apply hw
  apply le_antisymm hx

  calc (1 : WithZero (Multiplicative ℤ)) = Valued.v (((x : AdeleRing (𝓞 K) K).2 : FiniteAdeleRing (𝓞 K) K) w) * Valued.v ((((x⁻¹ : (AdeleRing (𝓞 K) K)ˣ) : AdeleRing (𝓞 K) K).2 : FiniteAdeleRing (𝓞 K) K) w) := hv.symm
    _ ≤ Valued.v (((x : AdeleRing (𝓞 K) K).2 : FiniteAdeleRing (𝓞 K) K) w) * 1 := mul_le_mul_right hxi _
    _ = _ := mul_one _

end S_NumberField_AdeleRing_finite_setOf_valued_snd_ne_one
end P2MW
end

-- merged from Theorems/Thm_NumberField_AdeleRing_finite_setOf_valued_snd_ne_one.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
open IsDedekindDomain NumberField
open scoped NumberField.PlaceTransport

theorem NumberField.AdeleRing.finite_setOf_valued_snd_ne_one
    (K : Type) [Field K] [NumberField K] (x : (AdeleRing (𝓞 K) K)ˣ) :
    {w : HeightOneSpectrum (𝓞 K) | Valued.v (((x : AdeleRing (𝓞 K) K).2 : FiniteAdeleRing (𝓞 K) K) w) ≠ 1}.Finite := by p2m_exact_reverting @_root_.P2MW.S_NumberField_AdeleRing_finite_setOf_valued_snd_ne_one.solution

end
