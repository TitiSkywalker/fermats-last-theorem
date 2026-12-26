module
public import Mathlib
public import Definitions.Def_GroupCohomology_LocallyConstantClasses
public import Theorems.Thm_groupCohomology_map_inflationImage_le
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_groupCohomology_inflationImage_antitone

open CategoryTheory Module groupCohomology

universe u

theorem solution {k : Type u} [CommRing k] {G : Type u} [Group G] (M : Rep k G) {S T : Subgroup G} [S.Normal] [T.Normal]
    (hST : S ≤ T) : inflationImage M T ≤ inflationImage M S := by
  have h := map_inflationImage_le (MonoidHom.id G) (𝟙 M) T S
    (hST)
  rw [groupCohomology.map_id] at h
  simpa using h
