module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_PeriodPair_lattice_eq_of_g2_eq_of_g3_eq
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem PeriodPair.lattice_eq_of_g2_eq_of_g3_eq (L L' : PeriodPair)
    (h₂ : L.g₂ = L'.g₂) (h₃ : L.g₃ = L'.g₃) : L.lattice = L'.lattice := by p2m_exact_reverting @_root_.P2MW.S_PeriodPair_lattice_eq_of_g2_eq_of_g3_eq.solution
