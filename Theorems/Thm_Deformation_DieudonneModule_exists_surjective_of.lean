module
public import Mathlib
public import Definitions.Def_Dieudonne_DatumAndHonda
public import Definitions.Def_Dieudonne_WittVectorHom
public import Definitions.Def_Dieudonne_WittHomColimit
public import P2M.Util
public import P2M.Sol.S_Deformation_DieudonneModule_exists_surjective_of
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

universe u v

theorem Deformation.DieudonneModule.exists_surjective_of
    (k : Type u) [Field k] (p : ℕ) [Fact p.Prime] [CharP k p] [PerfectRing k p]
    (A : Type v) [CommRing A] [HopfAlgebra k A] [Coalgebra.IsCocomm k A] [Module.Finite k A] :
    ∃ N : ℕ, Function.Surjective (Deformation.DieudonneModule.of k p A N) := by p2m_exact_reverting @_root_.P2MW.S_Deformation_DieudonneModule_exists_surjective_of.solution
