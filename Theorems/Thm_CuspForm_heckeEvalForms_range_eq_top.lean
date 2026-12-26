module
public import Definitions.Def_CuspForm_HeckeEvalForms
public import P2M.Sol.S_CuspForm_heckeEvalForms_range_eq_top
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem CuspForm.heckeEvalForms_range_eq_top (N : ℕ) [NeZero N] (k : ℤ) : (CuspForm.heckeEvalForms N k).range = ⊤ := by p2m_exact_reverting @_root_.P2MW.S_CuspForm_heckeEvalForms_range_eq_top.solution
