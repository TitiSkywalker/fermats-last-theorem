module
public import Mathlib
public import Definitions.Def_Dieudonne_DatumAndHonda
public import Definitions.Def_Dieudonne_WittVectorHom
public import Definitions.Def_Dieudonne_WittHomColimit
public import Definitions.Def_HopfAlgebra_HopfKer
public import Definitions.Def_HopfAlgebra_HopfKerHopf
public import P2M.Util
public import P2M.Sol.S_Deformation_DieudonneModule_exact_map_hopfKerVal_map
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

universe u v w

theorem Deformation.DieudonneModule.exact_map_hopfKerVal_map
    (k : Type u) [Field k] (p : ℕ) [Fact p.Prime]
    {A : Type v} [CommRing A] [HopfAlgebra k A] [Coalgebra.IsCocomm k A]
    {B : Type w} [CommRing B] [HopfAlgebra k B]
    (π : A →ₐc[k] B) :
    Function.Exact (Deformation.DieudonneModule.map k p (HopfAlgebra.hopfKerVal π))
      (Deformation.DieudonneModule.map k p π) := by p2m_exact_reverting @_root_.P2MW.S_Deformation_DieudonneModule_exact_map_hopfKerVal_map.solution
