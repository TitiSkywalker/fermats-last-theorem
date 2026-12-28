module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_MeasureTheory_Measure_exists_ne_zero_map_mulEquiv_eq_smul_pi

set_option autoImplicit false

open MeasureTheory
open scoped NNReal

theorem solution
    {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [MeasurableSpace G] [BorelSpace G]
    {ι : Type*} [Fintype ι] {H : ι → Type*} [∀ i, Group (H i)] [∀ i, TopologicalSpace (H i)]
    [∀ i, IsTopologicalGroup (H i)] [∀ i, MeasurableSpace (H i)] [∀ i, BorelSpace (H i)]
    [∀ i, LocallyCompactSpace (H i)] [∀ i, SecondCountableTopology (H i)]
    (μ : Measure G) [μ.IsHaarMeasure] (ν : ∀ i, Measure (H i)) [∀ i, (ν i).IsHaarMeasure]
    (Θ : G ≃* (∀ i, H i)) (hΘ : Continuous Θ) (hΘs : Continuous Θ.symm) :
    ∃ c : ℝ≥0, c ≠ 0 ∧ Measure.map Θ μ = c • Measure.pi ν := by
  haveI : (Measure.map Θ μ).IsHaarMeasure :=
    (({ Θ with continuous_toFun := hΘ, continuous_invFun := hΘs } : G ≃ₜ* (∀ i, H i))).isHaarMeasure_map μ
  exact ⟨Measure.haarScalarFactor (Measure.map Θ μ) (Measure.pi ν),
    (Measure.haarScalarFactor_pos_of_isHaarMeasure _ _).ne',
    Measure.isMulLeftInvariant_eq_smul _ _⟩

end S_MeasureTheory_Measure_exists_ne_zero_map_mulEquiv_eq_smul_pi
end P2MW
end

-- merged from Theorems/Thm_MeasureTheory_Measure_exists_ne_zero_map_mulEquiv_eq_smul_pi.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open MeasureTheory
open scoped NNReal

theorem MeasureTheory.Measure.exists_ne_zero_map_mulEquiv_eq_smul_pi
    {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [MeasurableSpace G] [BorelSpace G]
    {ι : Type*} [Fintype ι] {H : ι → Type*} [∀ i, Group (H i)] [∀ i, TopologicalSpace (H i)]
    [∀ i, IsTopologicalGroup (H i)] [∀ i, MeasurableSpace (H i)] [∀ i, BorelSpace (H i)]
    [∀ i, LocallyCompactSpace (H i)] [∀ i, SecondCountableTopology (H i)]
    (μ : Measure G) [μ.IsHaarMeasure] (ν : ∀ i, Measure (H i)) [∀ i, (ν i).IsHaarMeasure]
    (Θ : G ≃* (∀ i, H i)) (hΘ : Continuous Θ) (hΘs : Continuous Θ.symm) :
    ∃ c : ℝ≥0, c ≠ 0 ∧ Measure.map Θ μ = c • Measure.pi ν := by p2m_exact_reverting @_root_.P2MW.S_MeasureTheory_Measure_exists_ne_zero_map_mulEquiv_eq_smul_pi.solution

end
