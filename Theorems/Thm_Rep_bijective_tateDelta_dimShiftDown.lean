module
public import Mathlib
public import Definitions.Def_GroupCohomology_TateCohomology
public import Definitions.Def_GroupCohomology_TateSeam
public import Definitions.Def_GroupCohomology_TateDimensionShift
public import Definitions.Def_GroupCohomology_TateShiftMaps
public import P2M.Util
public import P2M.Sol.S_Rep_bijective_tateDelta_dimShiftDown
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
universe u
open CategoryTheory Rep
theorem Rep.bijective_tateDelta_dimShiftDown {k G : Type u} [CommRing k] [Group G] [Fintype G]
    (A : Rep.{u} k G) (hA : A.dimShiftDown.ShortExact) (n : ℤ) :
    Function.Bijective (Rep.tateδ hA n).hom := by p2m_exact_reverting @_root_.P2MW.S_Rep_bijective_tateDelta_dimShiftDown.solution
