module
public import Mathlib
public import Definitions.Def_HeckeEis_BinaryFormRep
public import Definitions.Def_Gamma0HeckeOperatorHom
public import Definitions.Def_Gamma0CoeffCohomology
public import Definitions.Def_HeckeEis_EichlerIntegral
public import Definitions.Def_ModularForm_HeckeOperatorForms
public import Definitions.Def_CuspForm_HeckeAlgebra
public import P2M.Sol.S_HeckeEis_finite_int_heckeAlgebra
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open scoped Manifold MatrixGroups

theorem HeckeEis.finite_int_heckeAlgebra (N : ℕ) [NeZero N] (n : ℕ) (S : Set ℕ)
    (hS : ∀ q : ℕ, q.Prime → q ∣ N → q ∈ S) :
    Module.Finite ℤ ↥(CuspForm.heckeAlgebra N ((n : ℤ) + 2) S) := by p2m_exact_reverting @_root_.P2MW.S_HeckeEis_finite_int_heckeAlgebra.solution
