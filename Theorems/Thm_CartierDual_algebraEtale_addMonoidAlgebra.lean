module
public import Mathlib
public import Definitions.Def_HopfAlgebra_CartierDual
public import Definitions.Def_HopfAlgebra_CartierDualInstances
public import P2M.Util
public import P2M.Sol.S_CartierDual_algebraEtale_addMonoidAlgebra
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

universe u v

theorem CartierDual.algebraEtale_addMonoidAlgebra
    (R : Type u) [CommRing R] (M : Type v) [AddCommGroup M] [Finite M] :
    Algebra.Etale R (CartierDual R (AddMonoidAlgebra R M)) := by p2m_exact_reverting @_root_.P2MW.S_CartierDual_algebraEtale_addMonoidAlgebra.solution
