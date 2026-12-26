module
public import Definitions.Def_GaloisRep_Residual
public import P2M.Util
public import P2M.Sol.S_ResidualGaloisRep_charpoly_baseChangeAlong
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open Polynomial

theorem ResidualGaloisRep.charpoly_baseChangeAlong {k : Type} [Field k] {k' : Type} [Field k'] (ψ : k →+* k') (ρ : ResidualGaloisRep k) (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) : LinearMap.charpoly ((ρ.baseChangeAlong ψ).ρ σ) = (LinearMap.charpoly (ρ.ρ σ)).map ψ := by p2m_exact_reverting @_root_.P2MW.S_ResidualGaloisRep_charpoly_baseChangeAlong.solution
