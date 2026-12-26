module
public import Mathlib
public import Definitions.Def_GroupCohomology_TateCohomology
public import Definitions.Def_GroupCohomology_TateDimensionShift
public import Definitions.Def_GroupCohomology_SplittingModule
public import P2M.Util
public import P2M.Sol.S_Rep_nonempty_augShortComplex_iso_dimShiftDown
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
universe u
open CategoryTheory Rep
theorem Rep.nonempty_augShortComplex_iso_dimShiftDown (k G : Type u) [CommRing k] [Group G] :
    Nonempty (Rep.augShortComplex k G ≅ (Rep.trivial k G k).dimShiftDown) := by p2m_exact_reverting @_root_.P2MW.S_Rep_nonempty_augShortComplex_iso_dimShiftDown.solution
