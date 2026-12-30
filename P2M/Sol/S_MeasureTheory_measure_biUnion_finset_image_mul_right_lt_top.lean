module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_MeasureTheory_measure_biUnion_finset_image_mul_right_lt_top

set_option autoImplicit false

open MeasureTheory

theorem solution
    {G : Type*} [Group G] [MeasurableSpace G] [MeasurableMul G] (μ : Measure G) [μ.IsMulRightInvariant]
    (s : Set G) (hs : μ s < ⊤) (T : Finset G) :
    μ (⋃ x ∈ T, (· * x) '' s) < ⊤ := by
  refine lt_of_le_of_lt (measure_biUnion_finset_le T _) ?_
  refine ENNReal.sum_lt_top.mpr fun x _ => ?_
  have : (· * x) '' s = (· * x⁻¹) ⁻¹' s := by
    ext g; simp
  rw [this, measure_preimage_mul_right]
  exact hs

end S_MeasureTheory_measure_biUnion_finset_image_mul_right_lt_top
end P2MW
end

-- merged from Theorems/Thm_MeasureTheory_measure_biUnion_finset_image_mul_right_lt_top.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open MeasureTheory

theorem MeasureTheory.measure_biUnion_finset_image_mul_right_lt_top
    {G : Type*} [Group G] [MeasurableSpace G] [MeasurableMul G] (μ : Measure G) [μ.IsMulRightInvariant]
    (s : Set G) (hs : μ s < ⊤) (T : Finset G) :
    μ (⋃ x ∈ T, (· * x) '' s) < ⊤ := by p2m_exact_reverting @_root_.P2MW.S_MeasureTheory_measure_biUnion_finset_image_mul_right_lt_top.solution

end
