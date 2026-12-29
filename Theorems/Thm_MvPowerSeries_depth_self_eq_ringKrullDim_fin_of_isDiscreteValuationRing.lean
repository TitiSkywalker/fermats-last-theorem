module
public import Mathlib
public import Definitions.Def_Patching_SystemTypes
public import P2M.Util
public import P2M.Sol.S_MvPowerSeries_depth_self_eq_ringKrullDim_fin_of_isDiscreteValuationRing
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open IsLocalRing RingTheory
theorem MvPowerSeries.depth_self_eq_ringKrullDim_fin_of_isDiscreteValuationRing
    (𝓞 : Type*) [CommRing 𝓞] [IsDomain 𝓞] [IsDiscreteValuationRing 𝓞] (n : ℕ) :
    (Module.depth (MvPowerSeries (Fin n) 𝓞) (MvPowerSeries (Fin n) 𝓞) : WithBot ℕ∞)
      = ringKrullDim (MvPowerSeries (Fin n) 𝓞) := by p2m_exact_reverting @_root_.P2MW.S_MvPowerSeries_depth_self_eq_ringKrullDim_fin_of_isDiscreteValuationRing.solution
