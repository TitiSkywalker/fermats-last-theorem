module
public import Mathlib
public import Definitions.Def_FrobeniusDensity_PrimeSums
public import P2M.Util
public import P2M.Sol.S_FrobeniusDensity_tailSum_le
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open NumberField
open scoped ENNReal

theorem FrobeniusDensity.tailSum_le
    (K : Type*) [Field K] [NumberField K] {s : ℝ} (hs : 1 ≤ s) :
    FrobeniusDensity.tailSum K s ≤ (Module.finrank ℚ K : ℝ≥0∞) * FrobeniusDensity.tailConst := by p2m_exact_reverting @_root_.P2MW.S_FrobeniusDensity_tailSum_le.solution
