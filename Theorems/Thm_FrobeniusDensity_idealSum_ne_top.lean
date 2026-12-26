module
public import Definitions.Def_FrobeniusDensity_PrimeSums
public import P2M.Util
public import P2M.Sol.S_FrobeniusDensity_idealSum_ne_top
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem FrobeniusDensity.idealSum_ne_top
    (K : Type*) [Field K] [NumberField K] {s : ℝ} (hs : 1 < s) :
    FrobeniusDensity.idealSum K s ≠ ⊤ := by p2m_exact_reverting @_root_.P2MW.S_FrobeniusDensity_idealSum_ne_top.solution
