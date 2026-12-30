module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_groupCohomology_subsingleton_H1_trivial_int

set_option autoImplicit false

universe u

open CategoryTheory groupCohomology
open Rep.FiniteCyclicGroup

theorem solution
    {G : Type} [Group G] [Finite G] :
    Subsingleton (H1 (Rep.trivial ℤ G ℤ)) := by
  haveI : Subsingleton (Additive G →+ ℤ) := by
    refine ⟨fun f₁ f₂ => AddMonoidHom.ext fun x => ?_⟩
    have h : ∀ f : Additive G →+ ℤ, f x = 0 := fun f => by
      have h1 : (Nat.card (Additive G)) • f x = 0 := by
        rw [← map_nsmul, card_nsmul_eq_zero', map_zero]
      rcases (by simpa using h1 : Nat.card (Additive G) = 0 ∨ f x = 0) with h2 | h2
      · exact absurd h2 Nat.card_pos.ne'
      · exact h2
    rw [h f₁, h f₂]
  exact (H1IsoOfIsTrivial (Rep.trivial ℤ G ℤ)).toLinearEquiv.toEquiv.subsingleton

end S_groupCohomology_subsingleton_H1_trivial_int
end P2MW
end

-- merged from Theorems/Thm_groupCohomology_subsingleton_H1_trivial_int.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

open CategoryTheory groupCohomology
theorem groupCohomology.subsingleton_H1_trivial_int
    {G : Type} [Group G] [Finite G] :
    Subsingleton (H1 (Rep.trivial ℤ G ℤ)) := by p2m_exact_reverting @_root_.P2MW.S_groupCohomology_subsingleton_H1_trivial_int.solution

end
