module
public import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.Data.ZMod.Basic
public import P2M.Util
public import P2M.Sol.S_groupCohomology_H1_subsingleton_of_isUnit_card
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

universe u
open CategoryTheory in
theorem groupCohomology.H1.subsingleton_of_isUnit_card
    {k G : Type u} [CommRing k] [Group G] [Fintype G] (A : Rep k G)
    (hG : IsUnit ((Fintype.card G : k))) :
    Subsingleton (groupCohomology.H1 A) := by p2m_exact_reverting @_root_.P2MW.S_groupCohomology_H1_subsingleton_of_isUnit_card.solution
