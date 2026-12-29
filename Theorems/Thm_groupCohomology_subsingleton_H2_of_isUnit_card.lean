module
public import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
public import P2M.Util
public import P2M.Sol.S_groupCohomology_subsingleton_H2_of_isUnit_card
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

universe u

open CategoryTheory
open CategoryTheory in
theorem groupCohomology.subsingleton_H2_of_isUnit_card
    {k G : Type u} [CommRing k] [Group G] [Fintype G] (A : Rep k G)
    (hG : IsUnit ((Fintype.card G : k))) :
    Subsingleton (groupCohomology.H2 A) := by p2m_exact_reverting @_root_.P2MW.S_groupCohomology_subsingleton_H2_of_isUnit_card.solution
