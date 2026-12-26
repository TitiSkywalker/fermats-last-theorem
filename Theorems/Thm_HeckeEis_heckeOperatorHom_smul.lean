module
public import Definitions.Def_Gamma0HeckeOperatorHom
public import P2M.Util
public import P2M.Sol.S_HeckeEis_heckeOperatorHom_smul
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open CongruenceSubgroup Subgroup
theorem HeckeEis.heckeOperatorHom_smul (N ℓ : ℕ) [NeZero ℓ] {A : Type*} [AddCommGroup A]
    {R : Type*} [Monoid R] [DistribMulAction R A] (r : R)
    (φ : Additive ↥(Gamma0 N) →+ A) :
    HeckeEis.heckeOperatorHom N ℓ A (r • φ) =
      r • HeckeEis.heckeOperatorHom N ℓ A φ := by p2m_exact_reverting @_root_.P2MW.S_HeckeEis_heckeOperatorHom_smul.solution
