module

public import Mathlib
public import Theorems.Thm_groupCohomology_injective_H1_restriction_of_isUnit_index
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_groupCohomology_subsingleton_H1_of_subsingleton_H1_res_of_isUnit_index

open CategoryTheory Module groupCohomology

universe u

theorem solution {k G : Type u} [CommRing k] [Group G] {A : Rep k G} {S : Subgroup G} [S.Normal]
    [Fintype (G ⧸ S)] (hindex : IsUnit ((Fintype.card (G ⧸ S) : k)))
    (hS : Subsingleton (H1 (Rep.res S.subtype A))) :
    Subsingleton (H1 A) := by
  haveI h₃ : Subsingleton ((H1InfRes A S).X₃ : Type u) := hS
  exact ⟨fun a b => injective_H1_restriction_of_isUnit_index hindex (Subsingleton.elim _ _)⟩

end S_groupCohomology_subsingleton_H1_of_subsingleton_H1_res_of_isUnit_index
end P2MW
end

-- merged from Theorems/Thm_groupCohomology_subsingleton_H1_of_subsingleton_H1_res_of_isUnit_index.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open CategoryTheory Module groupCohomology

universe u
theorem groupCohomology.subsingleton_H1_of_subsingleton_H1_res_of_isUnit_index {k G : Type u} [CommRing k] [Group G] {A : Rep k G} {S : Subgroup G} [S.Normal]
    [Fintype (G ⧸ S)] (hindex : IsUnit ((Fintype.card (G ⧸ S) : k)))
    (hS : Subsingleton (H1 (Rep.res S.subtype A))) :
    Subsingleton (H1 A) := by p2m_exact_reverting @_root_.P2MW.S_groupCohomology_subsingleton_H1_of_subsingleton_H1_res_of_isUnit_index.solution

end
