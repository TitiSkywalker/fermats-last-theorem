module
public import Mathlib
public import Definitions.Def_GroupCohomology_TateCohomology
public import Definitions.Def_GroupCohomology_TateSeam
public import P2M.Util
public import P2M.Sol.S_Rep_exact_tateDeltaNeg2_tateHneg1Map
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
universe u
open CategoryTheory Rep
theorem Rep.exact_tateDeltaNeg2_tateHneg1Map {k G : Type u} [CommRing k] [Group G] [Fintype G]
    {X : ShortComplex (Rep.{u} k G)} (hX : X.ShortExact) :
    Function.Exact (Rep.tateδneg2 hX) (Rep.tateHneg1Map X.f) := by p2m_exact_reverting @_root_.P2MW.S_Rep_exact_tateDeltaNeg2_tateHneg1Map.solution
