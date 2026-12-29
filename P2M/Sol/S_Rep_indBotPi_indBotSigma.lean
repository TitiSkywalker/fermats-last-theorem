module
public import Mathlib
public import Definitions.Def_GroupCohomology_TateCohomology
public import Definitions.Def_GroupCohomology_TateDimensionShift
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Rep_indBotPi_indBotSigma

set_option autoImplicit false
universe u
open CategoryTheory Rep

set_option maxHeartbeats 1600000
set_option synthInstance.maxHeartbeats 1600000

theorem solution {k G : Type u} [CommRing k] [Group G] (A : Rep.{u} k G) (a : A) :
    (Rep.indBotπ A).hom (A.indBotσ a) = a := by
  show (Rep.indBotπ A).hom (A.indBotMk 1 a) = a
  simp [Rep.indBotπ, Rep.indBotMk]
