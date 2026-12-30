module

public import Mathlib.RingTheory.Localization.AtPrime.Basic
public import Mathlib.RingTheory.Adjoin.FG
public import Mathlib.RingTheory.IntegralClosure.IsIntegral.Defs
public import Mathlib.RingTheory.LocalProperties.IntegrallyClosed
public import Mathlib.RingTheory.DiscreteValuationRing.TFAE
public import Mathlib.RingTheory.FiniteType
public import Mathlib.RingTheory.Localization.FractionRing
public import Mathlib.RingTheory.Localization.Submodule
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Subalgebra_mem_of_isIntegral_of_fg_of_forall_isPrincipal_maximalIdeal_localization_atPrime

set_option autoImplicit false

theorem solution
    {κ : Type*} [Field κ] {E : Type*} [Field E] [Algebra κ E]
    (M : Subalgebra κ E) (hfg : M.FG)
    (hfrac : ∀ u : E, ∃ d ∈ M, d ≠ 0 ∧ u * d ∈ M)
    (hprin : ∀ (𝔪 : Ideal M) [𝔪.IsMaximal],
      (IsLocalRing.maximalIdeal (Localization.AtPrime 𝔪)).IsPrincipal)
    (u : E) (hu : IsIntegral M u) : u ∈ M := by
  haveI : Algebra.FiniteType κ M := (Subalgebra.fg_iff_finiteType M).mp hfg
  haveI : IsNoetherianRing M := Algebra.FiniteType.isNoetherianRing κ M
  haveI : IsIntegrallyClosed M := by
    refine IsIntegrallyClosed.of_localization_maximal ?_
    intro p _ hp
    haveI : IsDomain (Localization.AtPrime p) :=
      IsLocalization.isDomain_of_local_atPrime (hp.isPrime)
    have h43 : (IsLocalRing.maximalIdeal (Localization.AtPrime p)).IsPrincipal ↔
        (IsIntegrallyClosed (Localization.AtPrime p) ∧
          ∀ P : Ideal (Localization.AtPrime p), P ≠ ⊥ → P.IsPrime →
            P = IsLocalRing.maximalIdeal (Localization.AtPrime p)) :=
      (tfae_of_isNoetherianRing_of_isLocalRing_of_isDomain (Localization.AtPrime p)).out 4 3
    exact (h43.mp (hprin p)).1
  haveI : IsFractionRing M E := by
    refine IsFractionRing.of_field M E ?_
    intro z
    obtain ⟨d, hdM, hd0, hzd⟩ := hfrac z
    refine ⟨⟨z * d, hzd⟩, ⟨d, hdM⟩, ?_⟩
    change z = (z * d) / d
    rw [mul_div_assoc, div_self hd0, mul_one]
  obtain ⟨m, hm⟩ := IsIntegrallyClosed.isIntegral_iff.mp hu
  rw [← hm]
  exact m.2

end S_Subalgebra_mem_of_isIntegral_of_fg_of_forall_isPrincipal_maximalIdeal_localization_atPrime
end P2MW
end

-- merged from Theorems/Thm_Subalgebra_mem_of_isIntegral_of_fg_of_forall_isPrincipal_maximalIdeal_localization_atPrime.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem Subalgebra.mem_of_isIntegral_of_fg_of_forall_isPrincipal_maximalIdeal_localization_atPrime
    {κ : Type*} [Field κ] {E : Type*} [Field E] [Algebra κ E]
    (M : Subalgebra κ E) (hfg : M.FG)
    (hfrac : ∀ u : E, ∃ d ∈ M, d ≠ 0 ∧ u * d ∈ M)
    (hprin : ∀ (𝔪 : Ideal M) [𝔪.IsMaximal],
      (IsLocalRing.maximalIdeal (Localization.AtPrime 𝔪)).IsPrincipal)
    (u : E) (hu : IsIntegral M u) : u ∈ M := by p2m_exact_reverting @_root_.P2MW.S_Subalgebra_mem_of_isIntegral_of_fg_of_forall_isPrincipal_maximalIdeal_localization_atPrime.solution

end
