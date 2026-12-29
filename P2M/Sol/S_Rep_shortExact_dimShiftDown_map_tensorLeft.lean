module
public import Mathlib
public import Definitions.Def_GroupCohomology_TateDimensionShift
public import Theorems.Thm_Rep_dimShiftDown_shortExact
public import Theorems.Thm_Rep_shortExact_map_tensorLeft_of_splitting
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Rep_shortExact_dimShiftDown_map_tensorLeft

set_option autoImplicit false
universe u
p2m_open "CategoryTheory Rep CategoryTheory.MonoidalCategory"

theorem solution {k G : Type u} [CommRing k] [Group G] (A B : Rep.{u} k G) :
    (B.dimShiftDown.map (MonoidalCategory.tensorLeft A)).ShortExact := by
  exact Rep.shortExact_map_tensorLeft_of_splitting (Rep.dimShiftDown_shortExact B) B.indBotσ
    (fun b => Rep.indBotPi_indBotSigma B b) A
