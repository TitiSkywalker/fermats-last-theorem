module
public import Mathlib
public import Definitions.Def_GroupCohomology_ContinuousUnramified
public import Definitions.Def_GroupCohomology_ContinuousUnramifiedLevel
public import Definitions.Def_GroupCohomology_ContinuousUnramifiedLevelMap
public import P2M.Util
public import P2M.Sol.S_Rep_nonempty_twist_iso_trivial_twist_tensor
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 400000

open CategoryTheory MonoidalCategory Module groupCohomology ExtCitation
open scoped Classical

theorem Rep.nonempty_twist_iso_trivial_twist_tensor
    {k : Type} [CommRing k] {G : Type} [Group G] (N : Rep.{0} k G) (χ : G →* kˣ) :
    Nonempty (N.twist χ ≅ (Rep.trivial k G k).twist χ ⊗ N) := by p2m_exact_reverting @_root_.P2MW.S_Rep_nonempty_twist_iso_trivial_twist_tensor.solution
