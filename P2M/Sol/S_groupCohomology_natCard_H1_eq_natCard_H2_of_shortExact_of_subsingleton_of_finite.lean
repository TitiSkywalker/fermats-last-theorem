module

public import Mathlib
public import P2M.Sol.S_groupCohomology_natCard_H1_eq_natCard_H2_of_finite
public import P2M.Sol.S_groupCohomology_finite_H1_of_shortExact
public import P2M.Sol.S_groupCohomology_finite_H2_of_shortExact
public import P2M.Sol.S_groupCohomology_natCard_H2_mul_of_shortExact
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_groupCohomology_natCard_H1_eq_natCard_H2_of_shortExact_of_subsingleton_of_finite

set_option autoImplicit false

universe u

open CategoryTheory groupCohomology
open Rep.FiniteCyclicGroup

theorem solution
    {G : Type} [Group G] [Finite G] [IsCyclic G]
    {X : ShortComplex (Rep ℤ G)} (hX : X.ShortExact)
    [Subsingleton (H1 X.X₁)] [Subsingleton (H2 X.X₁)] [Finite X.X₃] :
    Finite (H1 X.X₂) ∧ Finite (H2 X.X₂) ∧ Nat.card (H1 X.X₂) = Nat.card (H2 X.X₂) := by
  obtain ⟨f1, f2, h3⟩ := natCard_H1_eq_natCard_H2_of_finite X.X₃
  haveI := f1
  haveI := f2
  haveI : Finite (H1 X.X₁) := Finite.of_subsingleton
  haveI : Finite (H2 X.X₁) := Finite.of_subsingleton
  haveI hF1 : Finite (H1 X.X₂) := finite_H1_of_shortExact hX
  haveI hF2 : Finite (H2 X.X₂) := finite_H2_of_shortExact hX
  refine ⟨hF1, hF2, ?_⟩
  have h := natCard_H2_mul_of_shortExact hX
  have h1 : Nat.card (H1 X.X₁) = 1 := Nat.card_eq_one_iff_unique.2 ⟨inferInstance, ⟨0⟩⟩
  have h2 : Nat.card (H2 X.X₁) = 1 := Nat.card_eq_one_iff_unique.2 ⟨inferInstance, ⟨0⟩⟩
  rw [h1, h2, mul_one, mul_one, h3] at h
  exact (Nat.eq_of_mul_eq_mul_right Nat.card_pos h).symm

end S_groupCohomology_natCard_H1_eq_natCard_H2_of_shortExact_of_subsingleton_of_finite
end P2MW
end

-- merged from Theorems/Thm_groupCohomology_natCard_H1_eq_natCard_H2_of_shortExact_of_subsingleton_of_finite.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

open CategoryTheory groupCohomology
theorem groupCohomology.natCard_H1_eq_natCard_H2_of_shortExact_of_subsingleton_of_finite
    {G : Type} [Group G] [Finite G] [IsCyclic G]
    {X : ShortComplex (Rep ℤ G)} (hX : X.ShortExact)
    [Subsingleton (H1 X.X₁)] [Subsingleton (H2 X.X₁)] [Finite X.X₃] :
    Finite (H1 X.X₂) ∧ Finite (H2 X.X₂) ∧ Nat.card (H1 X.X₂) = Nat.card (H2 X.X₂) := by p2m_exact_reverting @_root_.P2MW.S_groupCohomology_natCard_H1_eq_natCard_H2_of_shortExact_of_subsingleton_of_finite.solution

end
