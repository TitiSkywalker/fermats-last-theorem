module
public import Definitions.Def_TaylorWiles_Primes
public import P2M.Util
public import P2M.Sol.S_TaylorWiles_exists_isTaylorWilesPrime
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-instance] FrobeniusDensity.liesOver_ratBelow

open NumberField FrobeniusDensity
theorem TaylorWiles.exists_isTaylorWilesPrime
    {L : Type*} [Field L] [NumberField L] [IsGalois ℚ L] {𝕜 : Type*} [Field 𝕜]
    (ρ : TaylorWiles.ResidualRep L 𝕜) (p n : ℕ)
    {S : Finset ℕ} (seed : TaylorWiles.Seed ρ p n S) (T : Finset ℕ) :
    ∃ q : ℕ, q ∉ S ∧ q ∉ T ∧ TaylorWiles.IsTaylorWilesPrime ρ p n q := by p2m_exact_reverting @_root_.P2MW.S_TaylorWiles_exists_isTaylorWilesPrime.solution
