module
public import Mathlib
public import Definitions.Def_GroupCohomology_TateCohomology
public import Definitions.Def_GroupCohomology_RepPi
public import P2M.Util
public import P2M.Sol.S_GroupCohomology_RepPi_nonempty_tateHneg1_obj_linearEquiv
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
universe u
open CategoryTheory Rep
theorem GroupCohomology.RepPi.nonempty_tateHneg1_obj_linearEquiv {k G ι : Type u} [CommRing k] [Group G] [Fintype G]
    (F : ι → Rep.{u} k G) :
    Nonempty ((GroupCohomology.RepPi.obj F).tateHneg1 ≃ₗ[k] ((i : ι) → (F i).tateHneg1)) := by p2m_exact_reverting @_root_.P2MW.S_GroupCohomology_RepPi_nonempty_tateHneg1_obj_linearEquiv.solution
