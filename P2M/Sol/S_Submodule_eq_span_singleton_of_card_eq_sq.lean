module

public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.FieldTheory.Finiteness
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Algebra.Lie.OfAssociative
public import Mathlib.Algebra.Algebra.Rat
public import P2M.Util
public import Mathlib

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Submodule_eq_span_singleton_of_card_eq_sq

theorem solution {p : ℕ} [Fact p.Prime] {V : Type*} [AddCommGroup V] [Module (ZMod p) V]
    (hV : Nat.card V = p ^ 2) (N : Submodule (ZMod p) V) (htop : N ≠ ⊤)
    {v : V} (hv : v ∈ N) (hv0 : v ≠ 0) : N = Submodule.span (ZMod p) {v} := by
  have hp : p.Prime := Fact.out
  haveI : Finite V := Nat.finite_of_card_ne_zero (by rw [hV]; exact pow_ne_zero _ hp.ne_zero)
  haveI : Module.Finite (ZMod p) V := Module.Finite.of_finite

  have h2 : Module.finrank (ZMod p) V = 2 := by
    have h := Module.natCard_eq_pow_finrank (K := ZMod p) (V := V)
    rw [hV, Nat.card_zmod] at h
    exact (Nat.pow_right_injective hp.two_le h).symm

  have hlt : Module.finrank (ZMod p) N < 2 := h2 ▸ Submodule.finrank_lt htop
  have hbot : N ≠ ⊥ := fun h => hv0 ((Submodule.mem_bot (R := ZMod p)).mp (h ▸ hv))
  have hpos : 0 < Module.finrank (ZMod p) N := by
    rw [Module.finrank_pos_iff_exists_ne_zero]
    exact ⟨⟨v, hv⟩, fun h => hv0 (congrArg Subtype.val h)⟩
  have hN1 : Module.finrank (ZMod p) N = 1 := by omega

  symm
  refine Submodule.eq_of_le_of_finrank_eq ?_ ?_
  · rw [Submodule.span_le, Set.singleton_subset_iff]
    exact hv
  · rw [finrank_span_singleton hv0, hN1]

end S_Submodule_eq_span_singleton_of_card_eq_sq
end P2MW
end

-- merged from Theorems/Thm_Submodule_eq_span_singleton_of_card_eq_sq.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem Submodule.eq_span_singleton_of_card_eq_sq {p : ℕ} [Fact p.Prime] {V : Type*} [AddCommGroup V] [Module (ZMod p) V] (hV : Nat.card V = p ^ 2) (N : Submodule (ZMod p) V) (htop : N ≠ ⊤) {v : V} (hv : v ∈ N) (hv0 : v ≠ 0) : N = Submodule.span (ZMod p) {v} := by p2m_exact_reverting @_root_.P2MW.S_Submodule_eq_span_singleton_of_card_eq_sq.solution

end
