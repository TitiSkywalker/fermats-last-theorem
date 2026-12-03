import Mathlib.Analysis.BoxIntegral.Box.Basic
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.RingTheory.DedekindDomain.AdicValuation
import Mathlib.RingTheory.Extension.Basic
import Mathlib.Algebra.Order.Ring.IsNonarchimedean
import Mathlib.Data.Int.WithZero
import Mathlib.MeasureTheory.Integral.Bochner.L1
import Mathlib.RingTheory.DedekindDomain.Dvr
import Mathlib.RingTheory.DedekindDomain.Ideal.Lemmas
import Mathlib.RingTheory.Valuation.Discrete.Basic
import Mathlib.RingTheory.Valuation.ExtendToLocalization
import Mathlib.Topology.Algebra.Valued.WithVal
import P2M.Util
import Mathlib.Analysis.CStarAlgebra.Classes

namespace P2MW.S_NumberField_AdelicFourier_setOf_forall_mem_adicCompletionIntegers_apply_mul_eq_one_eq_of_level_zero

set_option autoImplicit false

open NumberField IsDedekindDomain

theorem solution
    (F : Type) [Field F] [NumberField F]
    (v : HeightOneSpectrum (𝓞 F))
    (ψ : AddChar (v.adicCompletion F) ℂ)
    (h0 : ∀ z : v.adicCompletion F, z ∈ v.adicCompletionIntegers F → ψ z = 1)
    (h1 : ∃ x : v.adicCompletion F, Valued.v x ≤ WithZero.exp (1 : ℤ) ∧ ψ x ≠ 1) :
    {y : v.adicCompletion F | ∀ z : v.adicCompletion F, z ∈ v.adicCompletionIntegers F → ψ (z * y) = 1} =
      (v.adicCompletionIntegers F : Set (v.adicCompletion F)) := by
  obtain ⟨x, hx, hψx⟩ := h1
  ext y
  simp only [Set.mem_setOf_eq, SetLike.mem_coe]
  constructor
  · intro hy
    by_contra hyO
    rw [HeightOneSpectrum.mem_adicCompletionIntegers, not_le] at hyO
    have hy0 : y ≠ 0 := by
      rintro rfl
      rw [map_zero] at hyO
      exact not_lt_zero' hyO

    have hz : x / y ∈ v.adicCompletionIntegers F := by
      rw [HeightOneSpectrum.mem_adicCompletionIntegers, map_div₀]
      have hvy : (0 : WithZero (Multiplicative ℤ)) < Valued.v y := lt_trans zero_lt_one hyO
      rw [div_le_one₀ hvy]
      refine le_trans hx ?_

      have hvy0 : Valued.v y ≠ 0 := hvy.ne'
      rw [← WithZero.exp_log hvy0] at hyO ⊢
      rw [← WithZero.exp_zero, WithZero.exp_lt_exp] at hyO
      rw [WithZero.exp_le_exp]
      omega
    have := hy (x / y) hz
    rw [div_mul_cancel₀ x hy0] at this
    exact hψx this
  · intro hy z hz
    exact h0 _ (mul_mem hz hy)

end S_NumberField_AdelicFourier_setOf_forall_mem_adicCompletionIntegers_apply_mul_eq_one_eq_of_level_zero
end P2MW

-- merged from Theorems/Thm_NumberField_AdelicFourier_setOf_forall_mem_adicCompletionIntegers_apply_mul_eq_one_eq_of_level_zero.lean
section
set_option autoImplicit false

open NumberField IsDedekindDomain

theorem NumberField.AdelicFourier.setOf_forall_mem_adicCompletionIntegers_apply_mul_eq_one_eq_of_level_zero
    (F : Type) [Field F] [NumberField F]
    (v : HeightOneSpectrum (𝓞 F))
    (ψ : AddChar (v.adicCompletion F) ℂ)
    (h0 : ∀ z : v.adicCompletion F, z ∈ v.adicCompletionIntegers F → ψ z = 1)
    (h1 : ∃ x : v.adicCompletion F, Valued.v x ≤ WithZero.exp (1 : ℤ) ∧ ψ x ≠ 1) :
    {y : v.adicCompletion F | ∀ z : v.adicCompletion F, z ∈ v.adicCompletionIntegers F → ψ (z * y) = 1} =
      (v.adicCompletionIntegers F : Set (v.adicCompletion F)) := by p2m_exact_reverting @_root_.P2MW.S_NumberField_AdelicFourier_setOf_forall_mem_adicCompletionIntegers_apply_mul_eq_one_eq_of_level_zero.solution

end
