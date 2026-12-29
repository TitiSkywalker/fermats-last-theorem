module
public import Mathlib
public import Definitions.Def_GroupCohomology_TateCohomology
public import P2M.Util
public import P2M.Sol.S_Rep_exact_tateHneg1Map_tateHneg1Map
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
universe u v w
open CategoryTheory Rep
theorem Rep.exact_tateHneg1Map_tateHneg1Map {k G : Type*} [CommRing k] [Group G] [Fintype G]
    {X : ShortComplex (Rep k G)} (hX : X.ShortExact) :
    Function.Exact (Rep.tateHneg1Map X.f) (Rep.tateHneg1Map X.g) := by p2m_exact_reverting @_root_.P2MW.S_Rep_exact_tateHneg1Map_tateHneg1Map.solution
