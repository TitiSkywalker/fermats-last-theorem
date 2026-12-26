module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_MvPowerSeries_ringKrullDim_fin_eq_of_isDiscreteValuationRing
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-instance] instTopologicallyFGOfFiniteType

theorem MvPowerSeries.ringKrullDim_fin_eq_of_isDiscreteValuationRing
    (𝓞 : Type*) [CommRing 𝓞] [IsDomain 𝓞] [IsDiscreteValuationRing 𝓞] (n : ℕ) :
    ringKrullDim (MvPowerSeries (Fin n) 𝓞) = ((n + 1 : ℕ) : WithBot ℕ∞) := by p2m_exact_reverting @_root_.P2MW.S_MvPowerSeries_ringKrullDim_fin_eq_of_isDiscreteValuationRing.solution
