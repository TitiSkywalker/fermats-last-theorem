module
public import Mathlib
public import Definitions.Def_PeriodPair_Uniformization
public import P2M.Util
public import P2M.Sol.S_PeriodPair_jLattice_ofTau
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open scoped UpperHalfPlane
theorem PeriodPair.jLattice_ofTau (τ : ℍ) :
    (PeriodPair.ofTau τ).jLattice = ModularForm.E₄ τ ^ 3 / ModularForm.discriminant τ := by p2m_exact_reverting @_root_.P2MW.S_PeriodPair_jLattice_ofTau.solution
