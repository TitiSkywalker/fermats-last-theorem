module
public import Mathlib
public import Definitions.Def_PeriodPair_Uniformization
public import P2M.Util
public import P2M.Sol.S_PeriodPair_discriminant_ne_zero
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem PeriodPair.discriminant_ne_zero (L : PeriodPair) : L.DiscriminantNeZero := by p2m_exact_reverting @_root_.P2MW.S_PeriodPair_discriminant_ne_zero.solution
