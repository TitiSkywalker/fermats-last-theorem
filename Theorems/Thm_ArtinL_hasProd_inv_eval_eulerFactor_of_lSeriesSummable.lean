module
public import Mathlib
public import Definitions.Def_ArtinL_EulerFactor
public import P2M.Util
public import P2M.Sol.S_ArtinL_hasProd_inv_eval_eulerFactor_of_lSeriesSummable
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open scoped MatrixGroups

local notation "Γℚ" => (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)

theorem ArtinL.hasProd_inv_eval_eulerFactor_of_lSeriesSummable {n : ℕ} (ρ : Γℚ →* GL (Fin n) ℂ)
    {s : ℂ} (hsum : LSeriesSummable (ArtinL.coeff ρ) s) :
    (∀ p : ℕ, p.Prime →
      HasSum (fun k : ℕ => ArtinL.coeffPrimePow ρ p k * ((p : ℂ) ^ (-s)) ^ k)
          (((ArtinL.eulerFactor ρ p).eval ((p : ℂ) ^ (-s)))⁻¹) ∧
        (ArtinL.eulerFactor ρ p).eval ((p : ℂ) ^ (-s)) ≠ 0) ∧
    HasProd (fun p : Nat.Primes => ((ArtinL.eulerFactor ρ p).eval ((p : ℂ) ^ (-s)))⁻¹)
      (ArtinL.LSeries ρ s) := by p2m_exact_reverting @_root_.P2MW.S_ArtinL_hasProd_inv_eval_eulerFactor_of_lSeriesSummable.solution
