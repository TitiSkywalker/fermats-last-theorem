module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_exists_residueField_of_isMaximal_of_finiteDimensional

universe u v

theorem solution
    (F : Type u) [Field F] [CharZero F]
    (A : Type v) [CommRing A] [Algebra F A] [FiniteDimensional F A]
    (𝔪 : Ideal A) (h𝔪 : 𝔪.IsMaximal) :
    ∃ (K : Type v) (_ : Field K) (_ : Algebra F K) (_ : FiniteDimensional F K) (_ : Algebra.IsSeparable F K)
      (θ : A →ₐ[F] K), Function.Surjective θ ∧ ∀ a : A, θ a = 0 ↔ a ∈ 𝔪 := by
  haveI := h𝔪
  letI : Field (A ⧸ 𝔪) := Ideal.Quotient.field 𝔪
  haveI : FiniteDimensional F (A ⧸ 𝔪) := inferInstance
  haveI : Algebra.IsSeparable F (A ⧸ 𝔪) := Algebra.IsAlgebraic.isSeparable_of_perfectField
  exact ⟨A ⧸ 𝔪, inferInstance, inferInstance, inferInstance, inferInstance, Ideal.Quotient.mkₐ F 𝔪,
    Ideal.Quotient.mkₐ_surjective F 𝔪, fun a => Ideal.Quotient.eq_zero_iff_mem⟩

end S_exists_residueField_of_isMaximal_of_finiteDimensional
end P2MW
end

-- merged from Theorems/Thm_exists_residueField_of_isMaximal_of_finiteDimensional.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

universe u v

theorem exists_residueField_of_isMaximal_of_finiteDimensional
    (F : Type u) [Field F] [CharZero F]
    (A : Type v) [CommRing A] [Algebra F A] [FiniteDimensional F A]
    (𝔪 : Ideal A) (h𝔪 : 𝔪.IsMaximal) :
    ∃ (K : Type v) (_ : Field K) (_ : Algebra F K) (_ : FiniteDimensional F K) (_ : Algebra.IsSeparable F K)
      (θ : A →ₐ[F] K), Function.Surjective θ ∧ ∀ a : A, θ a = 0 ↔ a ∈ 𝔪 := by p2m_exact_reverting @_root_.P2MW.S_exists_residueField_of_isMaximal_of_finiteDimensional.solution

end
