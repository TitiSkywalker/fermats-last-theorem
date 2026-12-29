module
public import Mathlib.RingTheory.AdicCompletion.Basic
public import Mathlib.RingTheory.LocalRing.MaximalIdeal.Defs
public import Mathlib.RingTheory.Noetherian.Defs
public import Mathlib.RingTheory.Finiteness.Defs
public import P2M.Util
public import P2M.Sol.S_IsLocalRing_of_isDomain_of_module_finite_of_isAdicComplete
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open IsLocalRing Polynomial
open scoped TensorProduct

theorem IsLocalRing.of_isDomain_of_module_finite_of_isAdicComplete
    {R S : Type} [CommRing R] [IsNoetherianRing R] [IsLocalRing R]
    [IsAdicComplete (IsLocalRing.maximalIdeal R) R]
    [CommRing S] [IsDomain S] [Algebra R S] [Module.Finite R S] : IsLocalRing S := by p2m_exact_reverting @_root_.P2MW.S_IsLocalRing_of_isDomain_of_module_finite_of_isAdicComplete.solution
