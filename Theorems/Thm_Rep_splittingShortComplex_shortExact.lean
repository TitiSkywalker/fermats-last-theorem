module
public import Mathlib
public import Definitions.Def_GroupCohomology_SplittingModule
public import P2M.Util
public import P2M.Sol.S_Rep_splittingShortComplex_shortExact
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
universe u
open CategoryTheory Rep
theorem Rep.splittingShortComplex_shortExact {k G : Type u} [CommRing k] [Group G]
    (C : Rep.{u} k G) (φ : groupCohomology.cocycles₂ C) :
    (Rep.splittingShortComplex C φ).ShortExact := by p2m_exact_reverting @_root_.P2MW.S_Rep_splittingShortComplex_shortExact.solution
