module
public import Mathlib
public import Definitions.Def_GroupCohomology_TateCohomology
public import Definitions.Def_GroupCohomology_TateSeam
public import Definitions.Def_GroupCohomology_TateDimensionShift
public import Definitions.Def_GroupCohomology_TateShiftMaps
public import Theorems.Thm_Rep_bijective_tateDelta_of_isZero
public import Theorems.Thm_Rep_isZero_tateCohomology_indBot
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Rep_bijective_tateDelta_dimShiftDown

set_option autoImplicit false
universe u
open CategoryTheory Rep

theorem solution {k G : Type u} [CommRing k] [Group G] [Fintype G]
    (A : Rep.{u} k G) (hA : A.dimShiftDown.ShortExact) (n : ℤ) :
    Function.Bijective (Rep.tateδ hA n).hom :=
  Rep.bijective_tateDelta_of_isZero hA n (Rep.isZero_tateCohomology_indBot A n) (Rep.isZero_tateCohomology_indBot A (n + 1))
