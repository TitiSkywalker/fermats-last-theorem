module
public import Mathlib
public import Definitions.Def_ValuationSubring_ReduceAt
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ValuationSubring_exists_pow_pow_eq_self_residueField_of_liesOverPrime
set_option autoImplicit false

theorem solution
    (A : ValuationSubring (AlgebraicClosure ℚ)) {q : ℕ} (hq : q.Prime) (hA : A.LiesOverPrime q)
    (a : IsLocalRing.ResidueField A) :
    ∃ r : ℕ, 0 < r ∧ a ^ q ^ r = a := by
  haveI : Fact q.Prime := ⟨hq⟩
  haveI : CharP (IsLocalRing.ResidueField A) q := ValuationSubring.charP_residueField_of_liesOverPrime_def hq hA
  letI : Algebra (ZMod q) (IsLocalRing.ResidueField A) := ZMod.algebra _ q
  haveI : Algebra.IsAlgebraic ℚ (AlgebraicClosure ℚ) := AlgebraicClosure.isAlgebraic ℚ
  obtain ⟨a₀, rfl⟩ := IsLocalRing.residue_surjective a
  have halg : IsAlgebraic (ZMod q) (IsLocalRing.residue A a₀) := ValuationSubring.isAlgebraic_residue A hq a₀
  have hint : IsIntegral (ZMod q) (IsLocalRing.residue A a₀) := halg.isIntegral
  set x : IsLocalRing.ResidueField A := IsLocalRing.residue A a₀ with hxdef
  haveI : FiniteDimensional (ZMod q) ↥(IntermediateField.adjoin (ZMod q) ({x} : Set (IsLocalRing.ResidueField A))) :=
    IntermediateField.adjoin.finiteDimensional hint
  haveI : Finite ↥(IntermediateField.adjoin (ZMod q) ({x} : Set (IsLocalRing.ResidueField A))) :=
    Module.finite_of_finite (ZMod q)
  letI : Fintype ↥(IntermediateField.adjoin (ZMod q) ({x} : Set (IsLocalRing.ResidueField A))) := Fintype.ofFinite _
  refine ⟨Module.finrank (ZMod q) ↥(IntermediateField.adjoin (ZMod q) ({x} : Set (IsLocalRing.ResidueField A))),
    Module.finrank_pos, ?_⟩
  have hmem : x ∈ IntermediateField.adjoin (ZMod q) ({x} : Set (IsLocalRing.ResidueField A)) :=
    IntermediateField.mem_adjoin_simple_self (ZMod q) x
  have h := FiniteField.pow_card (⟨x, hmem⟩ : ↥(IntermediateField.adjoin (ZMod q) ({x} : Set (IsLocalRing.ResidueField A))))
  rw [Module.card_eq_pow_finrank (K := ZMod q), ZMod.card] at h
  have h' := congrArg (fun z : ↥(IntermediateField.adjoin (ZMod q) ({x} : Set (IsLocalRing.ResidueField A))) =>
    (z : IsLocalRing.ResidueField A)) h
  simp only at h'
  exact h'
