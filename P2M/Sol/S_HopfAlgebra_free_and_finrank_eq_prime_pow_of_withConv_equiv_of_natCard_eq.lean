module

public import Mathlib
public import Definitions.Def_GaloisRep_CompletionBridge
public import Definitions.Def_FLTPrelim_Ramification
public import P2M.Sol.S_HopfAlgebra_natCard_algHom_eq_finrank_of_charZero
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_HopfAlgebra_free_and_finrank_eq_prime_pow_of_withConv_equiv_of_natCard_eq

set_option autoImplicit false

open scoped PadicInt

theorem solution
    (p : ℕ) [Fact p.Prime]
    (H : Type) [CommRing H] [HopfAlgebra ℤ_[p] H] [Module.Finite ℤ_[p] H] [Module.Flat ℤ_[p] H]
    [Coalgebra.IsCocomm ℤ_[p] H]
    {M : Type} [Finite M] (e : WithConv (H →ₐ[ℤ_[p]] PadicAlgCl p) ≃ M) (a : ℕ) (hM : Nat.card M = p ^ a) :
    Module.Free ℤ_[p] H ∧ Module.finrank ℤ_[p] H = p ^ a := by
  haveI : Module.Free ℤ_[p] H := Module.free_of_flat_of_isLocalRing
  refine ⟨this, ?_⟩
  have h1 := HopfAlgebra.natCard_algHom_eq_finrank_of_charZero ℤ_[p] H (PadicAlgCl p)
  have h2 : Nat.card (WithConv (H →ₐ[ℤ_[p]] PadicAlgCl p)) = Nat.card (H →ₐ[ℤ_[p]] PadicAlgCl p) :=
    Nat.card_congr ⟨WithConv.ofConv, WithConv.toConv, fun _ => rfl, fun _ => rfl⟩
  rw [← h1, ← h2, Nat.card_congr e, hM]

end S_HopfAlgebra_free_and_finrank_eq_prime_pow_of_withConv_equiv_of_natCard_eq
end P2MW
end

-- merged from Theorems/Thm_HopfAlgebra_free_and_finrank_eq_prime_pow_of_withConv_equiv_of_natCard_eq.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open scoped PadicInt

theorem HopfAlgebra.free_and_finrank_eq_prime_pow_of_withConv_equiv_of_natCard_eq
    (p : ℕ) [Fact p.Prime]
    (H : Type) [CommRing H] [HopfAlgebra ℤ_[p] H] [Module.Finite ℤ_[p] H] [Module.Flat ℤ_[p] H]
    [Coalgebra.IsCocomm ℤ_[p] H]
    {M : Type} [Finite M] (e : WithConv (H →ₐ[ℤ_[p]] PadicAlgCl p) ≃ M) (a : ℕ) (hM : Nat.card M = p ^ a) :
    Module.Free ℤ_[p] H ∧ Module.finrank ℤ_[p] H = p ^ a := by p2m_exact_reverting @_root_.P2MW.S_HopfAlgebra_free_and_finrank_eq_prime_pow_of_withConv_equiv_of_natCard_eq.solution

end
