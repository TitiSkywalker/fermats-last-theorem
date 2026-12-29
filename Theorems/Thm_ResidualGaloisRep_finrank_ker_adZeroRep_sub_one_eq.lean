module
public import Mathlib
public import Definitions.Def_GaloisRep_AdZeroMatrixGlue
public import P2M.Util
public import P2M.Sol.S_ResidualGaloisRep_finrank_ker_adZeroRep_sub_one_eq
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

universe u
theorem ResidualGaloisRep.finrank_ker_adZeroRep_sub_one_eq {k : Type} [Field k] (ρbar : ResidualGaloisRep k) (b : Module.Basis (Fin 2) k ρbar.V)
    (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) :
    Module.finrank k (LinearMap.ker (ρbar.adZeroRep σ - 1))
      = Module.finrank k ((LinearMap.ker (TaylorWiles.adAction (LinearMap.toMatrix b b (ρbar.ρ σ)))).comap (TaylorWiles.traceZero k).subtype) := by p2m_exact_reverting @_root_.P2MW.S_ResidualGaloisRep_finrank_ker_adZeroRep_sub_one_eq.solution
