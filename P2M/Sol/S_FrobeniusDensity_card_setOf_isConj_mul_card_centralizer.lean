module

public import Mathlib
public import P2M.Util
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.SetTheory.Cardinal.Finite

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_FrobeniusDensity_card_setOf_isConj_mul_card_centralizer

set_option autoImplicit false

open scoped Classical

namespace FltWs24
namespace RationalClass

variable {G : Type*} [Group G]

theorem setOf_isConj_eq_orbit_conjAct (σ : G) : {τ : G | IsConj σ τ} = MulAction.orbit (ConjAct G) σ := by
  ext τ
  rw [ConjAct.orbit_eq_carrier_conjClasses, Set.mem_setOf_eq, ConjClasses.mem_carrier_iff_mk_eq,
    ConjClasses.mk_eq_mk_iff_isConj]
  exact ⟨IsConj.symm, IsConj.symm⟩

theorem card_stabilizer_conjAct_eq_card_centralizer (σ : G) :
    Nat.card (MulAction.stabilizer (ConjAct G) σ) = Nat.card (Subgroup.centralizer ({σ} : Set G)) := by
  refine Nat.card_congr (Equiv.subtypeEquiv ConjAct.ofConjAct.toEquiv fun g => ?_)
  show g ∈ MulAction.stabilizer (ConjAct G) σ ↔ ConjAct.ofConjAct g ∈ Subgroup.centralizer ({σ} : Set G)
  rw [MulAction.mem_stabilizer_iff, Subgroup.mem_centralizer_singleton_iff, ConjAct.smul_def]
  rw [mul_inv_eq_iff_eq_mul]

theorem card_setOf_isConj_mul_card_centralizer (σ : G) :
    Nat.card {τ : G | IsConj σ τ} * Nat.card (Subgroup.centralizer ({σ} : Set G)) = Nat.card G := by
  rw [setOf_isConj_eq_orbit_conjAct, ← card_stabilizer_conjAct_eq_card_centralizer,
    Nat.card_congr (MulAction.orbitEquivQuotientStabilizer (ConjAct G) σ),
    ← Subgroup.card_eq_card_quotient_mul_card_subgroup]
  rfl

end FltWs24.RationalClass

theorem solution {G : Type*} [Group G] (σ : G) :
    Nat.card {τ : G | IsConj σ τ} * Nat.card (Subgroup.centralizer ({σ} : Set G)) = Nat.card G :=
  FltWs24.RationalClass.card_setOf_isConj_mul_card_centralizer σ

end S_FrobeniusDensity_card_setOf_isConj_mul_card_centralizer
end P2MW
end

-- merged from Theorems/Thm_FrobeniusDensity_card_setOf_isConj_mul_card_centralizer.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem FrobeniusDensity.card_setOf_isConj_mul_card_centralizer {G : Type*} [Group G] (σ : G) :
    Nat.card {τ : G | IsConj σ τ} * Nat.card (Subgroup.centralizer ({σ} : Set G)) = Nat.card G := by p2m_exact_reverting @_root_.P2MW.S_FrobeniusDensity_card_setOf_isConj_mul_card_centralizer.solution

end
