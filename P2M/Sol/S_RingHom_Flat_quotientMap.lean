module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_RingHom_Flat_quotientMap

set_option autoImplicit false

theorem solution
    {R S : Type} [CommRing R] [CommRing S] (f : R →+* S) (hf : f.Flat) (I : Ideal R) :
    (Ideal.quotientMap (I.map f) f Ideal.le_comap_map).Flat := by
  letI : Algebra R S := f.toAlgebra
  haveI : Module.Flat R S := hf
  have key : Module.Flat (R ⧸ I) (S ⧸ I.map (algebraMap R S)) :=
    Module.Flat.of_linearEquiv (Algebra.TensorProduct.quotIdealMapEquivQuotTensor S I).toLinearEquiv
  exact RingHom.flat_algebraMap_iff.mpr key

end S_RingHom_Flat_quotientMap
end P2MW
end

-- merged from Theorems/Thm_RingHom_Flat_quotientMap.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
theorem RingHom.Flat.quotientMap
    {R S : Type} [CommRing R] [CommRing S] (f : R →+* S) (hf : f.Flat) (I : Ideal R) :
    (Ideal.quotientMap (I.map f) f Ideal.le_comap_map).Flat := by p2m_exact_reverting @_root_.P2MW.S_RingHom_Flat_quotientMap.solution

end
