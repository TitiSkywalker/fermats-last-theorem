module
public import Mathlib.RingTheory.Valuation.ValuationSubring
public import Mathlib.RingTheory.DiscreteValuationRing.Basic
public import Mathlib.RingTheory.FiniteType
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.Noetherian.Basic
public import P2M.Util
public import P2M.Sol.S_Algebra_IsIntegral_of_forall_valuationSubring_isDiscreteValuationRing_apply_mem
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

theorem Algebra.IsIntegral.of_forall_valuationSubring_isDiscreteValuationRing_apply_mem
    (R B : Type u) [CommRing R] [IsNoetherianRing R] [CommRing B] [Algebra R B] [Algebra.FiniteType R B]
    (h : ∀ (K : Type u) [Field K] (V : ValuationSubring K), IsDiscreteValuationRing V →
      ∀ (φ : B →+* K), (∀ r : R, φ (algebraMap R B r) ∈ V) → ∀ b : B, φ b ∈ V) :
    Algebra.IsIntegral R B := by p2m_exact_reverting @_root_.P2MW.S_Algebra_IsIntegral_of_forall_valuationSubring_isDiscreteValuationRing_apply_mem.solution
