module
public import Mathlib
public import Definitions.Def_Dieudonne_DatumAndHonda
public import Definitions.Def_Dieudonne_WittVectorHom
public import Definitions.Def_Dieudonne_WittHomColimit
public import Definitions.Def_PDivisibleGroup_Basic
public import P2M.Util
public import P2M.Sol.S_Deformation_DieudonneModule_exists_coe_eq_nsmulAlgHom_and_map_eq_nsmul
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

universe u v

theorem Deformation.DieudonneModule.exists_coe_eq_nsmulAlgHom_and_map_eq_nsmul
    (R : Type u) [CommRing R] (p : ℕ) [Fact p.Prime]
    (A : Type v) [CommRing A] [HopfAlgebra R A] [Coalgebra.IsCocomm R A] (n : ℕ) :
    ∃ φ : A →ₐc[R] A, (φ : A →ₐ[R] A) = PDivisibleGroup.Hopf.nsmulAlgHom R A n ∧
      ∀ z : Deformation.DieudonneModule R p A,
        Deformation.DieudonneModule.map R p φ z = n • z := by p2m_exact_reverting @_root_.P2MW.S_Deformation_DieudonneModule_exists_coe_eq_nsmulAlgHom_and_map_eq_nsmul.solution
