module
public import Mathlib
public import Definitions.Def_GroupCohomology_TateCohomology
public import Definitions.Def_GroupCohomology_TateSeam
public import P2M.Util
public import P2M.Sol.S_Rep_exact_tateDeltaNeg1_tateH0Map
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
universe u v w
open CategoryTheory Rep
theorem Rep.exact_tateDeltaNeg1_tateH0Map {k : Type u} {G : Type v} [CommRing k] [Group G] [Fintype G]
    {X : ShortComplex (Rep.{w} k G)} (hX : X.ShortExact) :
    Function.Exact (Rep.tateδneg1 hX) (Rep.tateH0Map X.f) := by p2m_exact_reverting @_root_.P2MW.S_Rep_exact_tateDeltaNeg1_tateH0Map.solution
