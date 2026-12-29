module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_IsLocalRing_of_isDomain_of_moduleFinite_of_isAdicComplete
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem IsLocalRing.of_isDomain_of_moduleFinite_of_isAdicComplete (R : Type*) [CommRing R] [IsLocalRing R] [IsNoetherianRing R] [IsAdicComplete (IsLocalRing.maximalIdeal R) R] (D : Type*) [CommRing D] [IsDomain D] [Algebra R D] [Module.Finite R D] : IsLocalRing D := by p2m_exact_reverting @_root_.P2MW.S_IsLocalRing_of_isDomain_of_moduleFinite_of_isAdicComplete.solution
