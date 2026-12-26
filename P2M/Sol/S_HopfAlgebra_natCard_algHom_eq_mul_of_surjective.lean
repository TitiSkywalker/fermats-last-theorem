module
public import Mathlib
public import Definitions.Def_HopfAlgebra_HopfKer
public import Theorems.Thm_HopfAlgebra_isHopfGalois_of_surjective
public import Theorems.Thm_HopfAlgebra_natCard_algHom_eq_mul_of_isHopfGalois
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_HopfAlgebra_natCard_algHom_eq_mul_of_surjective

universe u v w x

theorem solution {R : Type u} [CommRing R] {A : Type v} [CommRing A] [HopfAlgebra R A]
    [Module.Finite R A] {B : Type w} [CommRing B] [HopfAlgebra R B] [Module.Finite R B] [Module.Free R B]
    (π : A →ₐc[R] B) (hπ : Function.Surjective π) (k : Type x) [Field k] [IsAlgClosed k] [Algebra R k] :
    Nat.card (A →ₐ[R] k) = Nat.card (B →ₐ[R] k) * Nat.card (↥(HopfAlgebra.hopfKer π) →ₐ[R] k) :=
  HopfAlgebra.natCard_algHom_eq_mul_of_isHopfGalois k π (HopfAlgebra.isHopfGalois_of_surjective π hπ)
