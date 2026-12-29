module
public import Mathlib.RingTheory.Ideal.GoingUp
public import Mathlib.RingTheory.Jacobson.Ideal
public import Mathlib.RingTheory.LocalRing.MaximalIdeal.Basic
public import P2M.Util
public import P2M.Sol.S_IsLocalRing_isUnit_of_isUnit_mod_maximalIdeal_of_isIntegral
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem IsLocalRing.isUnit_of_isUnit_mod_maximalIdeal_of_isIntegral {R S : Type*} [CommRing R] [CommRing S] [Algebra R S] [IsLocalRing R] [Algebra.IsIntegral R S] {a : S} (h : IsUnit ((Ideal.Quotient.mk ((IsLocalRing.maximalIdeal R).map (algebraMap R S))) a)) :
    IsUnit a := by p2m_exact_reverting @_root_.P2MW.S_IsLocalRing_isUnit_of_isUnit_mod_maximalIdeal_of_isIntegral.solution
