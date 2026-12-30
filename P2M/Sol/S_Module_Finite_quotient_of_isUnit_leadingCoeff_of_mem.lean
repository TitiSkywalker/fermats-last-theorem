module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Module_Finite_quotient_of_isUnit_leadingCoeff_of_mem

set_option autoImplicit false

open Polynomial

universe u v

theorem solution
    (R : Type u) [CommRing R] (A : Type v) [CommRing A] [Algebra R A] [Algebra R[X] A]
    [IsScalarTower R R[X] A] [Module.Finite R[X] A]
    (N : R[X]) (hN : IsUnit N.leadingCoeff) (I : Ideal A) (hNI : algebraMap R[X] A N ∈ I) :
    Module.Finite R (A ⧸ I) := by

  obtain ⟨c, hc⟩ := hN
  set N' : R[X] := C (↑c⁻¹ : R) * N with hN'def
  have hN' : N'.Monic := by
    refine monic_C_mul_of_mul_leadingCoeff_eq_one ?_
    rw [← hc, Units.inv_mul]
  have hN'I : algebraMap R[X] A N' ∈ I := by
    rw [hN'def, map_mul]
    exact I.mul_mem_left _ hNI

  let P : Ideal R[X] := Ideal.span {N'}
  haveI : Module.Finite R (R[X] ⧸ P) := hN'.finite_quotient
  haveI : Module.Finite (R[X] ⧸ P) (TensorProduct R[X] (R[X] ⧸ P) A) := inferInstance
  haveI : Module.Finite R (TensorProduct R[X] (R[X] ⧸ P) A) := Module.Finite.trans (R[X] ⧸ P) _
  let J : Ideal A := P.map (algebraMap R[X] A)

  let e₁ : TensorProduct R[X] (R[X] ⧸ P) A ≃ₗ[R[X]] A ⧸ (P • (⊤ : Submodule R[X] A)) :=
    TensorProduct.quotTensorEquivQuotSMul A P
  let e₂ : (A ⧸ (P • (⊤ : Submodule R[X] A))) ≃ₗ[R[X]] A ⧸ (J.restrictScalars R[X]) :=
    Submodule.quotEquivOfEq _ _ (Ideal.smul_top_eq_map P)
  let e₃ : (A ⧸ (J.restrictScalars R[X])) ≃ₗ[R[X]] A ⧸ J := Submodule.Quotient.restrictScalarsEquiv R[X] J
  have hJ : Module.Finite R (A ⧸ J) :=
    Module.Finite.equiv ((e₁.trans (e₂.trans e₃)).restrictScalars R)

  have hJI : J ≤ I := by
    rw [Ideal.map_le_iff_le_comap, Ideal.span_singleton_le_iff_mem, Ideal.mem_comap]
    exact hN'I
  exact Module.Finite.of_surjective (Ideal.Quotient.factorₐ R hJI).toLinearMap (Ideal.Quotient.factor_surjective hJI)

end S_Module_Finite_quotient_of_isUnit_leadingCoeff_of_mem
end P2MW
end

-- merged from Theorems/Thm_Module_Finite_quotient_of_isUnit_leadingCoeff_of_mem.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open Polynomial

universe u v

theorem Module.Finite.quotient_of_isUnit_leadingCoeff_of_mem
    (R : Type u) [CommRing R] (A : Type v) [CommRing A] [Algebra R A] [Algebra R[X] A]
    [IsScalarTower R R[X] A] [Module.Finite R[X] A]
    (N : R[X]) (hN : IsUnit N.leadingCoeff) (I : Ideal A) (hNI : algebraMap R[X] A N ∈ I) :
    Module.Finite R (A ⧸ I) := by p2m_exact_reverting @_root_.P2MW.S_Module_Finite_quotient_of_isUnit_leadingCoeff_of_mem.solution

end
