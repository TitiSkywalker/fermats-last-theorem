module
public import Mathlib
public import Definitions.Def_GaloisRep_Residual
public import P2M.Util
public import P2M.Sol.S_ResidualGaloisRep_exists_basis_monoidHom_toMatrix_eq_baseChangeAlong
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
theorem ResidualGaloisRep.exists_basis_monoidHom_toMatrix_eq_baseChangeAlong
    {k L : Type} [Field k] [Field L] (ψ : k →+* L) (R : ResidualGaloisRep k) :
    ∃ (b : Module.Basis (Fin 2) L (R.baseChangeAlong ψ).V)
      (ρM : (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) →* GL (Fin 2) L),
      GaloisFactorsThroughFiniteLevel ρM ∧
      (∀ σ, (ρM σ).val = LinearMap.toMatrix b b ((R.baseChangeAlong ψ).ρ σ)) ∧
      (∀ σ, (ρM σ).val.charpoly = (LinearMap.charpoly (R.ρ σ)).map ψ) := by p2m_exact_reverting @_root_.P2MW.S_ResidualGaloisRep_exists_basis_monoidHom_toMatrix_eq_baseChangeAlong.solution
