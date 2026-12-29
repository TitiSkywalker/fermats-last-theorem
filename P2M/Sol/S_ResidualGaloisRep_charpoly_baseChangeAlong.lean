module
public import Definitions.Def_GaloisRep_Residual
public import Mathlib.LinearAlgebra.Charpoly.BaseChange
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ResidualGaloisRep_charpoly_baseChangeAlong

theorem solution {k : Type} [Field k] {k' : Type} [Field k'] (ψ : k →+* k') (ρ : ResidualGaloisRep k) (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) : LinearMap.charpoly ((ρ.baseChangeAlong ψ).ρ σ) = (LinearMap.charpoly (ρ.ρ σ)).map ψ := by
  letI : Algebra k k' := ψ.toAlgebra
  exact LinearMap.charpoly_baseChange (ρ.ρ σ) (A := k')
