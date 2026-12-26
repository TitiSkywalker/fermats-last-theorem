module
public import Mathlib
public import Definitions.Def_GroupCohomology_TateCohomology
public import P2M.Util
public import P2M.Sol.S_AddCommGroup_natCard_addMonoidHom_eq_of_isAddCyclic
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CategoryTheory
theorem AddCommGroup.natCard_addMonoidHom_eq_of_isAddCyclic {X Y : Type} [AddCommGroup X] [Finite X] [AddCommGroup Y] [Finite Y]
    [IsAddCyclic Y] (hX : ∀ x : X, Nat.card Y • x = 0) :
    Nat.card (X →+ Y) = Nat.card X := by p2m_exact_reverting @_root_.P2MW.S_AddCommGroup_natCard_addMonoidHom_eq_of_isAddCyclic.solution
