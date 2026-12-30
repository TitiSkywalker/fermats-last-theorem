module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Algebra_IsIntegral_injective_of_injective_algebraMap

set_option autoImplicit false

theorem solution
    {A B C : Type*} [CommRing A] [CommRing B] [CommRing C] [IsDomain B] [IsDomain C]
    [Algebra A B] [Algebra A C] [Algebra.IsIntegral A B]
    (hinj : Function.Injective (algebraMap A C)) (φ : B →ₐ[A] C) :
    Function.Injective φ := by
  haveI : Nontrivial A := (algebraMap A C).domain_nontrivial
  rw [injective_iff_map_eq_zero]
  intro b hb
  have hker : RingHom.ker φ.toRingHom = ⊥ := by
    haveI : (RingHom.ker φ.toRingHom).IsPrime := RingHom.ker_isPrime _
    refine Ideal.eq_bot_of_comap_eq_bot (R := A) ?_
    refine (Submodule.eq_bot_iff _).mpr fun a ha => ?_
    rw [Ideal.mem_comap, RingHom.mem_ker] at ha
    apply hinj
    rw [map_zero, ← ha]
    exact (φ.commutes a).symm
  have : b ∈ RingHom.ker φ.toRingHom := hb
  rw [hker] at this
  exact this

end S_Algebra_IsIntegral_injective_of_injective_algebraMap
end P2MW
end

-- merged from Theorems/Thm_Algebra_IsIntegral_injective_of_injective_algebraMap.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem Algebra.IsIntegral.injective_of_injective_algebraMap
    {A B C : Type*} [CommRing A] [CommRing B] [CommRing C] [IsDomain B] [IsDomain C]
    [Algebra A B] [Algebra A C] [Algebra.IsIntegral A B]
    (hinj : Function.Injective (algebraMap A C)) (φ : B →ₐ[A] C) :
    Function.Injective φ := by p2m_exact_reverting @_root_.P2MW.S_Algebra_IsIntegral_injective_of_injective_algebraMap.solution

end
