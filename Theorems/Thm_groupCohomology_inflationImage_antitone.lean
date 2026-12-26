module
public import Mathlib
public import Definitions.Def_GroupCohomology_LocallyConstantClasses
public import P2M.Util
public import P2M.Sol.S_groupCohomology_inflationImage_antitone
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open CategoryTheory Module groupCohomology

universe u
theorem groupCohomology.inflationImage_antitone {k : Type u} [CommRing k] {G : Type u} [Group G] (M : Rep k G) {S T : Subgroup G} [S.Normal] [T.Normal]
    (hST : S ≤ T) : inflationImage M T ≤ inflationImage M S := by p2m_exact_reverting @_root_.P2MW.S_groupCohomology_inflationImage_antitone.solution
