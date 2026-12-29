module
public import Mathlib.Data.ZMod.Basic
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Definitions.Def_FLTPrelim_Ramification
public import Theorems.Thm_ValuationSubring_exists_mem_inertiaSubgroupIn_apply_eq_pow
public import Theorems.Thm_ValuationSubring_exists_mem_inertiaSubgroupIn_apply_eq_pow_of_pow_eight_eq_one
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ValuationSubring_exists_mem_inertiaSubgroupIn_cycloChar_ne_one

set_option autoImplicit false

private theorem cyc_eq_of_forall_pow_eq
    (m : ℕ) [NeZero m]
    (cyc : (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) →* (ZMod m)ˣ)
    (hcyc : ∀ σ (μ : AlgebraicClosure ℚ), μ ^ m = 1 → σ μ = μ ^ ((cyc σ : ZMod m)).val)
    (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) (u : (ZMod m)ˣ)
    (hσ : ∀ μ : AlgebraicClosure ℚ, μ ^ m = 1 → σ μ = μ ^ ((u : ZMod m)).val) :
    cyc σ = u := by
  haveI : NeZero ((m : AlgebraicClosure ℚ)) := ⟨Nat.cast_ne_zero.mpr (NeZero.ne m)⟩
  obtain ⟨ζ, hζ⟩ := HasEnoughRootsOfUnity.exists_primitiveRoot (AlgebraicClosure ℚ) m
  have hζm : ζ ^ m = 1 := hζ.pow_eq_one
  have h1 : ζ ^ ((cyc σ : ZMod m)).val = ζ ^ ((u : ZMod m)).val := by
    rw [← hcyc σ ζ hζm, hσ ζ hζm]
  exact Units.ext (ZMod.val_injective m (hζ.pow_inj (ZMod.val_lt _) (ZMod.val_lt _) h1))

theorem solution
    (q : ℕ) (hq : q.Prime) (m : ℕ) (hm : (Odd q ∧ m = q) ∨ (q = 2 ∧ m = 8))
    (cyc : (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) →* (ZMod m)ˣ)
    (hcyc : ∀ σ (μ : AlgebraicClosure ℚ), μ ^ m = 1 → σ μ = μ ^ ((cyc σ : ZMod m)).val)
    {K : Type} [Field K] (χ : (ZMod m)ˣ →* Kˣ) (hχ : χ ≠ 1) :
    ∀ A : ValuationSubring (AlgebraicClosure ℚ), A.LiesOverPrime q →
      ∃ σ ∈ A.inertiaSubgroupIn ℚ, χ (cyc σ) ≠ 1 := by
  haveI : NeZero m := by
    rcases hm with ⟨-, rfl⟩ | ⟨-, rfl⟩
    · exact ⟨hq.ne_zero⟩
    · exact ⟨by norm_num⟩
  intro A hA
  have hu : ∃ u : (ZMod m)ˣ, χ u ≠ 1 := by
    by_contra hall
    exact hχ (MonoidHom.ext fun u => not_not.mp (not_exists.mp hall u))
  obtain ⟨u, hu⟩ := hu
  have hatom : ∃ σ ∈ A.inertiaSubgroupIn ℚ, ∀ μ : AlgebraicClosure ℚ, μ ^ m = 1 →
      σ μ = μ ^ ((u : ZMod m)).val := by
    rcases hm with ⟨hodd, rfl⟩ | ⟨rfl, rfl⟩
    · exact ValuationSubring.exists_mem_inertiaSubgroupIn_apply_eq_pow A hq hA u
    · exact ValuationSubring.exists_mem_inertiaSubgroupIn_apply_eq_pow_of_pow_eight_eq_one A hA u
  obtain ⟨σ, hσI, hσact⟩ := hatom
  have hval : cyc σ = u := cyc_eq_of_forall_pow_eq m cyc hcyc σ u hσact
  exact ⟨σ, hσI, hval ▸ hu⟩

