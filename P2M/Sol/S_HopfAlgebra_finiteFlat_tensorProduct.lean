module
public import Mathlib
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_HopfAlgebra_finiteFlat_tensorProduct

open scoped TensorProduct

theorem solution {R A B : Type*} [CommRing R] [CommRing A] [CommRing B]
    [HopfAlgebra R A] [HopfAlgebra R B]
    [Module.Finite R A] [Module.Flat R A] [Module.Finite R B] [Module.Flat R B] :
    Module.Finite R (A ⊗[R] B) ∧ Module.Flat R (A ⊗[R] B) :=
  ⟨inferInstance, inferInstance⟩
