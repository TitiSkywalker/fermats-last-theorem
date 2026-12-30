module

public import Mathlib
public import P2M.Sol.S_SchwartzMap_exists_seminorm_vectorFourierIntegral_le
public import P2M.Sol.S_NumberField_mixedEmbedding_exists_bound_tsum_norm_schwartzMap_mul_ringOfIntegers
public import P2M.Sol.S_NumberField_mixedEmbedding_traceForm_mixedSpace_nondegenerate
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_NumberField_mixedEmbedding_exists_bound_tsum_norm_vectorFourierIntegral_mul_ringOfIntegers

open scoped FourierTransform SchwartzMap NumberField Classical

theorem solution
    (K : Type*) [Field K] [NumberField K] (N : ℕ) :
    ∃ (s : Finset (ℕ × ℕ)) (C : ℝ), 0 ≤ C ∧
      ∀ (g : 𝓢(NumberField.mixedEmbedding.mixedSpace K, ℂ))
        (a : NumberField.mixedEmbedding.mixedSpace K),
        1 ≤ NumberField.mixedEmbedding.norm a →
          Summable (fun ξ : 𝓞 K ↦ ‖VectorFourier.fourierIntegral 𝐞 MeasureTheory.volume
              (Algebra.traceForm ℝ (NumberField.mixedEmbedding.mixedSpace K)) g
              (a * NumberField.mixedEmbedding K (ξ : K))‖) ∧
          ∑' ξ : {ξ : 𝓞 K // ξ ≠ 0}, ‖VectorFourier.fourierIntegral 𝐞 MeasureTheory.volume
              (Algebra.traceForm ℝ (NumberField.mixedEmbedding.mixedSpace K)) g
              (a * NumberField.mixedEmbedding K ((ξ : 𝓞 K) : K))‖
            ≤ C * (s.sup (schwartzSeminormFamily ℝ (NumberField.mixedEmbedding.mixedSpace K) ℂ)) g *
                (NumberField.mixedEmbedding.norm a)⁻¹ ^ N := by
  classical
  obtain ⟨M, C₀, hC₀, h68⟩ :=
    NumberField.mixedEmbedding.exists_bound_tsum_norm_schwartzMap_mul_ringOfIntegers K ℂ N
  obtain ⟨s, C₁, hC₁, hFS⟩ := SchwartzMap.exists_seminorm_vectorFourierIntegral_le
    (MeasureTheory.volume : MeasureTheory.Measure (NumberField.mixedEmbedding.mixedSpace K))
    (Algebra.traceForm ℝ (NumberField.mixedEmbedding.mixedSpace K))
    (NumberField.mixedEmbedding.traceForm_mixedSpace_nondegenerate K) M 0
  refine ⟨s, C₀ * C₁, mul_nonneg hC₀ hC₁, fun g a ha ↦ ?_⟩
  obtain ⟨G, hG, hsemi⟩ := hFS g
  obtain ⟨hsum, hbound⟩ := h68 G a ha
  rw [← hG]
  refine ⟨hsum, hbound.trans ?_⟩
  have hn : 0 ≤ (NumberField.mixedEmbedding.norm a)⁻¹ ^ N :=
    pow_nonneg (inv_nonneg.2 (NumberField.mixedEmbedding.norm_nonneg a)) N
  calc C₀ * SchwartzMap.seminorm ℝ M 0 G * (NumberField.mixedEmbedding.norm a)⁻¹ ^ N
      ≤ C₀ * (C₁ * (s.sup (schwartzSeminormFamily ℝ (NumberField.mixedEmbedding.mixedSpace K) ℂ)) g) *
          (NumberField.mixedEmbedding.norm a)⁻¹ ^ N := by gcongr
    _ = _ := by ring

end S_NumberField_mixedEmbedding_exists_bound_tsum_norm_vectorFourierIntegral_mul_ringOfIntegers
end P2MW
end

-- merged from Theorems/Thm_NumberField_mixedEmbedding_exists_bound_tsum_norm_vectorFourierIntegral_mul_ringOfIntegers.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open scoped FourierTransform SchwartzMap NumberField Classical
theorem NumberField.mixedEmbedding.exists_bound_tsum_norm_vectorFourierIntegral_mul_ringOfIntegers
    (K : Type*) [Field K] [NumberField K] (N : ℕ) :
    ∃ (s : Finset (ℕ × ℕ)) (C : ℝ), 0 ≤ C ∧
      ∀ (g : 𝓢(NumberField.mixedEmbedding.mixedSpace K, ℂ))
        (a : NumberField.mixedEmbedding.mixedSpace K),
        1 ≤ NumberField.mixedEmbedding.norm a →
          Summable (fun ξ : 𝓞 K ↦ ‖VectorFourier.fourierIntegral 𝐞 MeasureTheory.volume
              (Algebra.traceForm ℝ (NumberField.mixedEmbedding.mixedSpace K)) g
              (a * NumberField.mixedEmbedding K (ξ : K))‖) ∧
          ∑' ξ : {ξ : 𝓞 K // ξ ≠ 0}, ‖VectorFourier.fourierIntegral 𝐞 MeasureTheory.volume
              (Algebra.traceForm ℝ (NumberField.mixedEmbedding.mixedSpace K)) g
              (a * NumberField.mixedEmbedding K ((ξ : 𝓞 K) : K))‖
            ≤ C * (s.sup (schwartzSeminormFamily ℝ (NumberField.mixedEmbedding.mixedSpace K) ℂ)) g *
                (NumberField.mixedEmbedding.norm a)⁻¹ ^ N := by p2m_exact_reverting @_root_.P2MW.S_NumberField_mixedEmbedding_exists_bound_tsum_norm_vectorFourierIntegral_mul_ringOfIntegers.solution

end
