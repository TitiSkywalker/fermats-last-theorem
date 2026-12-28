module

public import Mathlib.RingTheory.Ideal.GoingUp
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import P2M.Util
public import Mathlib.RingTheory.IntegralClosure.IsIntegralClosure.Basic

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_RingHom_exists_comp_algebraMap_eq_of_isIntegral_of_isAlgClosed

theorem solution {A B K : Type*} [CommRing A] [CommRing B] [Algebra A B] [Algebra.IsIntegral A B] [Field K] [IsAlgClosed K] (χ : A →+* K) (hker : RingHom.ker (algebraMap A B) ≤ RingHom.ker χ) : ∃ ψ : B →+* K, ψ.comp (algebraMap A B) = χ := by
  haveI : (RingHom.ker χ).IsPrime := RingHom.ker_isPrime χ
  obtain ⟨Q, -, hQ, hQP⟩ :=
    Ideal.exists_ideal_over_prime_of_isIntegral (RingHom.ker χ) (⊥ : Ideal B) hker
  haveI := hQ
  have hPker : ∀ a : A, a ∈ Q.comap (algebraMap A B) → χ a = 0 := fun a ha => by
    rw [hQP] at ha
    exact RingHom.mem_ker.mp ha
  let χbar : A ⧸ Q.comap (algebraMap A B) →+* K := Ideal.Quotient.lift _ χ hPker
  have hχbar_inj : Function.Injective χbar :=
    RingHom.lift_injective_of_ker_le_ideal _ hPker (le_of_eq hQP.symm)
  letI : Algebra (A ⧸ Q.comap (algebraMap A B)) K := χbar.toAlgebra
  haveI : IsDomain (B ⧸ Q) := Ideal.Quotient.isDomain Q
  haveI : IsDomain (A ⧸ Q.comap (algebraMap A B)) := Ideal.Quotient.isDomain _
  haveI : Module.IsTorsionFree (A ⧸ Q.comap (algebraMap A B)) (B ⧸ Q) :=
    Module.isTorsionFree_iff_algebraMap_injective.mpr Ideal.algebraMap_quotient_injective
  haveI : Module.IsTorsionFree (A ⧸ Q.comap (algebraMap A B)) K :=
    Module.isTorsionFree_iff_algebraMap_injective.mpr hχbar_inj
  let ψbar : (B ⧸ Q) →ₐ[A ⧸ Q.comap (algebraMap A B)] K := IsAlgClosed.lift
  refine ⟨ψbar.toRingHom.comp (Ideal.Quotient.mk Q), RingHom.ext fun a => ?_⟩
  have h1 : Ideal.Quotient.mk Q (algebraMap A B a) =
      algebraMap (A ⧸ Q.comap (algebraMap A B)) (B ⧸ Q) (Ideal.Quotient.mk _ a) := rfl
  show ψbar (Ideal.Quotient.mk Q (algebraMap A B a)) = χ a
  rw [h1, ψbar.commutes]
  rfl

end S_RingHom_exists_comp_algebraMap_eq_of_isIntegral_of_isAlgClosed
end P2MW
end

-- merged from Theorems/Thm_RingHom_exists_comp_algebraMap_eq_of_isIntegral_of_isAlgClosed.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem RingHom.exists_comp_algebraMap_eq_of_isIntegral_of_isAlgClosed {A B K : Type*} [CommRing A] [CommRing B] [Algebra A B] [Algebra.IsIntegral A B] [Field K] [IsAlgClosed K] (χ : A →+* K) (hker : RingHom.ker (algebraMap A B) ≤ RingHom.ker χ) : ∃ ψ : B →+* K, ψ.comp (algebraMap A B) = χ := by p2m_exact_reverting @_root_.P2MW.S_RingHom_exists_comp_algebraMap_eq_of_isIntegral_of_isAlgClosed.solution

end
