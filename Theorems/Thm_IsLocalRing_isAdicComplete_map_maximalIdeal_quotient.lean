module
public import Mathlib.RingTheory.MvPowerSeries.Inverse
public import Mathlib.RingTheory.AdicCompletion.Noetherian
public import P2M.Util
public import P2M.Sol.S_IsLocalRing_isAdicComplete_map_maximalIdeal_quotient
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

universe u v w
theorem IsLocalRing.isAdicComplete_map_maximalIdeal_quotient {R : Type u} [CommRing R] [IsLocalRing R] [IsNoetherianRing R] [IsAdicComplete (IsLocalRing.maximalIdeal R) R] (J : Ideal R) : IsAdicComplete ((IsLocalRing.maximalIdeal R).map (Ideal.Quotient.mk J)) (R ⧸ J) := by p2m_exact_reverting @_root_.P2MW.S_IsLocalRing_isAdicComplete_map_maximalIdeal_quotient.solution
