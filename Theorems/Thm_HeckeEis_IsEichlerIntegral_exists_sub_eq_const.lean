module
public import Mathlib
public import Definitions.Def_HeckeEis_BinaryFormRep
public import Definitions.Def_Gamma0CoeffCohomology
public import Definitions.Def_HeckeEis_EichlerIntegral
public import P2M.Util
public import P2M.Sol.S_HeckeEis_IsEichlerIntegral_exists_sub_eq_const
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open scoped MatrixGroups ModularForm

theorem HeckeEis.IsEichlerIntegral.exists_sub_eq_const {n : ℕ} {f : UpperHalfPlane → ℂ}
    {F G : UpperHalfPlane → ↥(HeckeEis.BinaryForm ℂ n)}
    (hF : HeckeEis.IsEichlerIntegral n f F) (hG : HeckeEis.IsEichlerIntegral n f G) :
    ∃ v : ↥(HeckeEis.BinaryForm ℂ n), ∀ τ : UpperHalfPlane, F τ - G τ = v := by p2m_exact_reverting @_root_.P2MW.S_HeckeEis_IsEichlerIntegral_exists_sub_eq_const.solution
