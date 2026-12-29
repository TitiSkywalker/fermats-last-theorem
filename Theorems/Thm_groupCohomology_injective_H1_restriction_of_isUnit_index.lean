module
public import Mathlib.RepresentationTheory.Homological.GroupCohomology.Functoriality
public import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.Data.ZMod.Basic
public import P2M.Util
public import P2M.Sol.S_groupCohomology_injective_H1_restriction_of_isUnit_index
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

universe u

open CategoryTheory
theorem groupCohomology.injective_H1_restriction_of_isUnit_index
    {k G : Type u} [CommRing k] [Group G] {A : Rep k G} {S : Subgroup G} [S.Normal]
    [Fintype (G ⧸ S)] (hindex : IsUnit ((Fintype.card (G ⧸ S) : k))) :
    Function.Injective (ModuleCat.Hom.hom (groupCohomology.H1InfRes A S).g) := by p2m_exact_reverting @_root_.P2MW.S_groupCohomology_injective_H1_restriction_of_isUnit_index.solution
