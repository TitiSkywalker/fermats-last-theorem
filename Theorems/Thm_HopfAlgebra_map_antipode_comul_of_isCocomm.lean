module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_HopfAlgebra_map_antipode_comul_of_isCocomm
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open scoped TensorProduct in
theorem HopfAlgebra.map_antipode_comul_of_isCocomm {R : Type*} [CommSemiring R]
    {A : Type*} [Semiring A] [HopfAlgebra R A] (hcocomm : Coalgebra.IsCocomm R A) (a : A) :
    TensorProduct.map (HopfAlgebra.antipode R) (HopfAlgebra.antipode R) (Coalgebra.comul a)
      = Coalgebra.comul (HopfAlgebra.antipode R a) := by p2m_exact_reverting @_root_.P2MW.S_HopfAlgebra_map_antipode_comul_of_isCocomm.solution
