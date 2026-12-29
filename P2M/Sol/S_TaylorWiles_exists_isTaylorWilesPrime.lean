module
public import Definitions.Def_TaylorWiles_Primes
public import Theorems.Thm_FrobeniusDensity_statement
public import Theorems.Thm_TaylorWiles_exists_isTaylorWilesPrime_of_statement
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_TaylorWiles_exists_isTaylorWilesPrime
attribute [-instance] FrobeniusDensity.liesOver_ratBelow

open NumberField FrobeniusDensity

theorem solution {L : Type*} [Field L] [NumberField L] [IsGalois ℚ L] {𝕜 : Type*} [Field 𝕜]
    (ρ : TaylorWiles.ResidualRep L 𝕜) (p n : ℕ)
    {S : Finset ℕ} (seed : TaylorWiles.Seed ρ p n S) (T : Finset ℕ) :
    ∃ q : ℕ, q ∉ S ∧ q ∉ T ∧ TaylorWiles.IsTaylorWilesPrime ρ p n q :=
  TaylorWiles.exists_isTaylorWilesPrime_of_statement ρ p n (FrobeniusDensity.statement L) seed T
