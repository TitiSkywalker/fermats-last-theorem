module
public import Mathlib
public import Definitions.Def_GaloisRep_GlobalUnramifiedAt
public import Definitions.Def_EllipticCurve_FrobeniusTrace
public import P2M.Util
public import P2M.Sol.S_GlobalGaloisRep_exists_finset_forall_isUnramifiedAt_of_isOpen_ker
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem GlobalGaloisRep.exists_finset_forall_isUnramifiedAt_of_isOpen_ker
    {G : Type*} [Group G] (ρ : (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) →* G)
    (hker : IsOpen ((ρ.ker : Subgroup (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)) :
      Set (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ))) :
    ∃ S : Finset ℕ, ∀ p : ℕ, p.Prime → p ∉ S → GlobalGaloisRep.IsUnramifiedAt ρ p := by p2m_exact_reverting @_root_.P2MW.S_GlobalGaloisRep_exists_finset_forall_isUnramifiedAt_of_isOpen_ker.solution
