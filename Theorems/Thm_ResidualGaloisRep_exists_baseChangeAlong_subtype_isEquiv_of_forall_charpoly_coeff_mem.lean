module
public import Definitions.Def_GaloisRep_ResidualEquiv
public import P2M.Util
public import P2M.Sol.S_ResidualGaloisRep_exists_baseChangeAlong_subtype_isEquiv_of_forall_charpoly_coeff_mem
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem ResidualGaloisRep.exists_baseChangeAlong_subtype_isEquiv_of_forall_charpoly_coeff_mem {k : Type} [Field k] (k₀ : Subfield k) [Finite ↥k₀]
    (ρbar : ResidualGaloisRep k) (habs : ρbar.IsAbsolutelyIrreducible)
    (hcoeff : ∀ σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ, ∀ i : ℕ,
      (LinearMap.charpoly (ρbar.ρ σ)).coeff i ∈ k₀) :
    ∃ ρ₀ : ResidualGaloisRep ↥k₀,
      (ρ₀.baseChangeAlong k₀.subtype).IsEquiv ρbar := by p2m_exact_reverting @_root_.P2MW.S_ResidualGaloisRep_exists_baseChangeAlong_subtype_isEquiv_of_forall_charpoly_coeff_mem.solution
