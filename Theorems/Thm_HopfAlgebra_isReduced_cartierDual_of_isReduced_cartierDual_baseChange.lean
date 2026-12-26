module
public import Mathlib
public import Definitions.Def_HopfAlgebra_CartierDual
public import Definitions.Def_HopfAlgebra_CartierDualMap
public import Definitions.Def_HopfAlgebra_CartierDualInstances
public import P2M.Util
public import P2M.Sol.S_HopfAlgebra_isReduced_cartierDual_of_isReduced_cartierDual_baseChange
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open scoped TensorProduct

theorem HopfAlgebra.isReduced_cartierDual_of_isReduced_cartierDual_baseChange
    (K : Type) [Field K] (A : Type) [CommRing A] [HopfAlgebra K A] [Coalgebra.IsCocomm K A]
    [Module.Finite K A] [Module.Free K A]
    (L : Type) [Field L] [Algebra K L]
    (hL : IsReduced (CartierDual L (L ⊗[K] A))) :
    IsReduced (CartierDual K A) := by p2m_exact_reverting @_root_.P2MW.S_HopfAlgebra_isReduced_cartierDual_of_isReduced_cartierDual_baseChange.solution
