module
public import Mathlib
public import Definitions.Def_HopfAlgebra_CartierDual
public import P2M.Util
public import P2M.Sol.S_CartierDual_nonempty_ringEquiv_baseChange
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open scoped TensorProduct

theorem CartierDual.nonempty_ringEquiv_baseChange
    (R : Type) [CommRing R] (S : Type) [CommRing S] [Algebra R S]
    (A : Type) [CommRing A] [HopfAlgebra R A] [Module.Finite R A] [Module.Free R A]
    [Coalgebra.IsCocomm R A] :
    Nonempty (CartierDual S (S ⊗[R] A) ≃+* S ⊗[R] CartierDual R A) := by p2m_exact_reverting @_root_.P2MW.S_CartierDual_nonempty_ringEquiv_baseChange.solution
