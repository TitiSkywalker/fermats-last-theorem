module
public import Mathlib
public import Definitions.Def_ArtinL_EulerFactor
public import Definitions.Def_GaloisRep_Residual
public import P2M.Util
public import P2M.Sol.S_ArtinL_LSeriesSummable_coeff_of_one_lt_re
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open scoped MatrixGroups

local notation "Γℚ" => (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)

theorem ArtinL.LSeriesSummable_coeff_of_one_lt_re {n : ℕ} (ρ : Γℚ →* GL (Fin n) ℂ)
    (hρ : GaloisFactorsThroughFiniteLevel ρ) {s : ℂ} (hs : 1 < s.re) :
    LSeriesSummable (ArtinL.coeff ρ) s := by p2m_exact_reverting @_root_.P2MW.S_ArtinL_LSeriesSummable_coeff_of_one_lt_re.solution
