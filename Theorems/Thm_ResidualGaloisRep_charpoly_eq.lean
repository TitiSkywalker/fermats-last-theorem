module
public import Definitions.Def_GaloisRep_Residual
public import P2M.Util
public import P2M.Sol.S_ResidualGaloisRep_charpoly_eq
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open Polynomial

theorem ResidualGaloisRep.charpoly_eq {k : Type} [Field k] (ρ : ResidualGaloisRep k) (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) : LinearMap.charpoly (ρ.ρ σ) = X ^ 2 - C (LinearMap.trace k ρ.V (ρ.ρ σ)) * X + C (LinearMap.det (ρ.ρ σ)) := by p2m_exact_reverting @_root_.P2MW.S_ResidualGaloisRep_charpoly_eq.solution
