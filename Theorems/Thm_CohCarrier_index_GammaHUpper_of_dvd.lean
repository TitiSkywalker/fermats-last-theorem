module
public import Definitions.Def_CohCarrier_Level
public import P2M.Util
public import P2M.Sol.S_CohCarrier_index_GammaHUpper_of_dvd
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem CohCarrier.index_GammaHUpper_of_dvd (M : ℕ) (H : Subgroup (ZMod M)ˣ) (ℓ : ℕ) [NeZero ℓ] (hℓM : ℓ ∣ M) :
    (CohCarrier.GammaHUpper M H ℓ).index = ℓ := by p2m_exact_reverting @_root_.P2MW.S_CohCarrier_index_GammaHUpper_of_dvd.solution
