import Mathlib.Algebra.Category.ModuleCat.Basic
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.NumberTheory.NumberField.CanonicalEmbedding.Basic
import Mathlib.Topology.Algebra.Valued.ValuationTopology
import Mathlib.Algebra.Category.ModuleCat.Semi
import Mathlib.Algebra.Module.ZLattice.Basic
import Mathlib.Analysis.Distribution.TemperateGrowth
import Mathlib.Analysis.Normed.Group.ZeroAtInfty
import Mathlib.CategoryTheory.Linear.Basic
import Mathlib.CategoryTheory.Preadditive.AdditiveFunctor
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.MeasureTheory.Measure.Haar.Unique
import Mathlib.NumberTheory.NumberField.FractionalIdeal
import Mathlib.NumberTheory.NumberField.Units.Basic
import Mathlib.RingTheory.Valuation.ValuationSubring
import Mathlib.Topology.Algebra.Nonarchimedean.Bases
import Mathlib.Topology.Algebra.UniformFilterBasis
import Mathlib.Algebra.Module.ZLattice.Summable
import P2M.Util
import Mathlib.Analysis.CStarAlgebra.Classes

namespace P2MW.S_NumberField_mixedEmbedding_summable_norm_schwartzMap_ringOfIntegers_translate

open NumberField NumberField.mixedEmbedding
open scoped SchwartzMap Classical

noncomputable section

theorem solution
    (F : Type*) [Field F] [NumberField F]
    (g : 𝓢(NumberField.mixedEmbedding.mixedSpace F, ℂ))
    (x : NumberField.mixedEmbedding.mixedSpace F) :
    Summable fun a : 𝓞 F => ‖g (x + NumberField.mixedEmbedding F (a : F))‖ := by
  classical

  let e : 𝓞 F ≃ mixedEmbedding.integerLattice F :=
    Equiv.ofBijective
      (fun a => ⟨mixedEmbedding F (a : F), LinearMap.mem_range.mpr ⟨a, rfl⟩⟩)
      ⟨fun a b hab => RingOfIntegers.coe_injective
          ((mixedEmbedding_injective F) (Subtype.ext_iff.mp hab)),
        fun z => by
          obtain ⟨a, ha⟩ := LinearMap.mem_range.mp z.2
          exact ⟨a, Subtype.ext ha⟩⟩
  have hes : ∀ lam : mixedEmbedding.integerLattice F,
      mixedEmbedding F ((e.symm lam : 𝓞 F) : F) = (lam : mixedSpace F) := fun lam =>
    Subtype.ext_iff.mp (e.apply_symm_apply lam)
  have hfunc : (fun a : 𝓞 F => ‖g (x + mixedEmbedding F (a : F))‖) ∘ e.symm
      = fun lam : mixedEmbedding.integerLattice F => ‖g (x + (lam : mixedSpace F))‖ := by
    funext lam; simp only [Function.comp_apply, hes]
  rw [← Equiv.summable_iff e.symm, hfunc]

  set d : ℕ := Module.finrank ℤ (mixedEmbedding.integerLattice F) + 1 with hd
  have hd_lt : Module.finrank ℤ (mixedEmbedding.integerLattice F) < d := Nat.lt_succ_self _

  have hsum : Summable fun lam : mixedEmbedding.integerLattice F =>
      ‖(lam : mixedSpace F) - (-x)‖⁻¹ ^ d := by
    have hr : (-(d : ℝ)) < -(Module.finrank ℤ (mixedEmbedding.integerLattice F) : ℝ) := by
      simp only [neg_lt_neg_iff]; exact_mod_cast hd_lt
    have hZ := ZLattice.summable_norm_sub_rpow (L := mixedEmbedding.integerLattice F)
      (r := -(d : ℝ)) hr (-x)
    refine hZ.congr fun lam => ?_
    rw [Real.rpow_neg (norm_nonneg _), Real.rpow_natCast, inv_pow]

  refine Summable.of_norm_bounded_eventually
    (g := fun lam : mixedEmbedding.integerLattice F =>
      SchwartzMap.seminorm ℝ d 0 g * ‖(lam : mixedSpace F) - (-x)‖⁻¹ ^ d)
    (hsum.mul_left _) ?_
  rw [Filter.eventually_cofinite]
  refine Set.Finite.subset
    (Set.Subsingleton.finite (s := {lam : mixedEmbedding.integerLattice F | (lam : mixedSpace F) = -x})
      fun a₁ h₁ a₂ h₂ => Subtype.coe_injective (h₁.trans h₂.symm)) ?_
  intro lam hlam
  simp only [Set.mem_setOf_eq] at hlam ⊢
  by_contra hne
  apply hlam

  have hne0 : x + (lam : mixedSpace F) ≠ 0 := by
    intro h0; exact hne ((neg_eq_of_add_eq_zero_right h0).symm)
  have hpos : (0 : ℝ) < ‖x + (lam : mixedSpace F)‖ ^ d := pow_pos (norm_pos_iff.mpr hne0) _
  have hdecay := SchwartzMap.norm_pow_mul_le_seminorm ℝ g d (x + (lam : mixedSpace F))

  have hnorm : ‖(lam : mixedSpace F) - (-x)‖ = ‖x + (lam : mixedSpace F)‖ := by
    rw [sub_neg_eq_add, add_comm]
  rw [norm_norm, hnorm, inv_pow, ← div_eq_mul_inv, le_div_iff₀ hpos, mul_comm]
  exact hdecay

end
end S_NumberField_mixedEmbedding_summable_norm_schwartzMap_ringOfIntegers_translate
end P2MW

-- merged from Theorems/Thm_NumberField_mixedEmbedding_summable_norm_schwartzMap_ringOfIntegers_translate.lean
section
open NumberField NumberField.mixedEmbedding
open scoped SchwartzMap Classical

noncomputable section
theorem NumberField.mixedEmbedding.summable_norm_schwartzMap_ringOfIntegers_translate
    (F : Type*) [Field F] [NumberField F]
    (g : 𝓢(NumberField.mixedEmbedding.mixedSpace F, ℂ))
    (x : NumberField.mixedEmbedding.mixedSpace F) :
    Summable fun a : 𝓞 F => ‖g (x + NumberField.mixedEmbedding F (a : F))‖ := by p2m_exact_reverting @_root_.P2MW.S_NumberField_mixedEmbedding_summable_norm_schwartzMap_ringOfIntegers_translate.solution

end
