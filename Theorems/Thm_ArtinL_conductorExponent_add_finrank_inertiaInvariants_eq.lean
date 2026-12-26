module
public import Mathlib
public import Definitions.Def_ArtinL_Conductor
public import Definitions.Def_GaloisRep_Residual
public import P2M.Util
public import P2M.Sol.S_ArtinL_conductorExponent_add_finrank_inertiaInvariants_eq
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open scoped MatrixGroups

local notation "Γℚ" => (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)

theorem ArtinL.conductorExponent_add_finrank_inertiaInvariants_eq {n : ℕ}
    (ρ : Γℚ →* GL (Fin n) ℂ) (hρ : GaloisFactorsThroughFiniteLevel ρ)
    {p : ℕ} (hp : p.Prime) (A : ValuationSubring (AlgebraicClosure ℚ)) (hA : A.LiesOverPrime p)
    (htame : (Nat.card ((A.inertiaSubgroupIn ℚ).map ρ)).Coprime p) :
    ArtinL.conductorExponent ρ p + Module.finrank ℂ (ArtinL.inertiaInvariants ρ A) = n := by p2m_exact_reverting @_root_.P2MW.S_ArtinL_conductorExponent_add_finrank_inertiaInvariants_eq.solution
