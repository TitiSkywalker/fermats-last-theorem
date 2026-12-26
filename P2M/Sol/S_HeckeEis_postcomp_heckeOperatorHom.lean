module
public import Definitions.Def_Gamma0HeckeOperatorHom
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_HeckeEis_postcomp_heckeOperatorHom

open CongruenceSubgroup Subgroup

theorem solution (N ℓ : ℕ) [NeZero ℓ] {A B : Type*} [AddCommGroup A]
    [AddCommGroup B] (f : A →+ B) (φ : Additive ↥(Gamma0 N) →+ A) :
    f.comp (HeckeEis.heckeOperatorHom N ℓ A φ) =
      HeckeEis.heckeOperatorHom N ℓ B (f.comp φ) := by
  ext g
  letI := (HeckeEis.heckeUpper N ℓ).fintypeQuotientOfFiniteIndex
  exact map_sum f _ _
