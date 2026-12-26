module
public import Mathlib.GroupTheory.Finiteness
public import P2M.Util
public import P2M.Sol.S_AddSubgroup_addGroup_fg_of_le_of_addGroup_fg
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem AddSubgroup.addGroup_fg_of_le_of_addGroup_fg {A : Type} [AddCommGroup A] {H₁ H₂ : AddSubgroup A}
    (hle : H₁ ≤ H₂) (hfg : AddGroup.FG ↥H₂) : AddGroup.FG ↥H₁ := by p2m_exact_reverting @_root_.P2MW.S_AddSubgroup_addGroup_fg_of_le_of_addGroup_fg.solution
