module
public import Mathlib.RingTheory.Ideal.GoingUp
public import Mathlib.RingTheory.Jacobson.Ideal
public import Mathlib.RingTheory.LocalRing.MaximalIdeal.Basic
public import P2M.Util
public import P2M.Sol.S_IsLocalRing_map_maximalIdeal_le_jacobson_bot_of_isIntegral
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem IsLocalRing.map_maximalIdeal_le_jacobson_bot_of_isIntegral {R S : Type*} [CommRing R] [CommRing S] [Algebra R S] [IsLocalRing R] [Algebra.IsIntegral R S] :
    (IsLocalRing.maximalIdeal R).map (algebraMap R S) ≤ Ideal.jacobson (⊥ : Ideal S) := by p2m_exact_reverting @_root_.P2MW.S_IsLocalRing_map_maximalIdeal_le_jacobson_bot_of_isIntegral.solution
