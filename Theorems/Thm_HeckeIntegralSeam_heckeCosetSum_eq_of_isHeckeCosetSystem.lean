module
public import Definitions.Def_LocalLanglands_HeckeCosetSystem
public import P2M.Util
public import P2M.Sol.S_HeckeIntegralSeam_heckeCosetSum_eq_of_isHeckeCosetSystem
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem HeckeIntegralSeam.heckeCosetSum_eq_of_isHeckeCosetSystem
    {G : Type*} [Group G] {n : ℕ} {U : Subgroup G} {gv : G}
    {reps reps' : Fin n → G}
    (hsys : HeckeIntegralSeam.IsHeckeCosetSystem U gv reps)
    (hsys' : HeckeIntegralSeam.IsHeckeCosetSystem U gv reps')
    {φ : G → ℂ} (hinv : ∀ g : G, ∀ u ∈ U, φ (g * u) = φ g) (g : G) :
    ∑ i, φ (g * reps' i) = ∑ i, φ (g * reps i) := by p2m_exact_reverting @_root_.P2MW.S_HeckeIntegralSeam_heckeCosetSum_eq_of_isHeckeCosetSystem.solution
