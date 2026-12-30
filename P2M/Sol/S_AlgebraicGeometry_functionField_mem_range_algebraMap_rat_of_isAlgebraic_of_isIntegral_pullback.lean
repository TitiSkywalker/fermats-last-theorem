module

public import Mathlib
public import P2M.Sol.S_IsAlgebraic_mem_range_algebraMap_rat_of_isDomain_tensorProduct_of_isAlgClosed
public import Theorems.Thm_AlgebraicGeometry_isDomain_functionField_tensorProduct_of_isIntegral_pullback
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_functionField_mem_range_algebraMap_rat_of_isAlgebraic_of_isIntegral_pullback

set_option autoImplicit false

open CategoryTheory AlgebraicGeometry

theorem solution
    (M : ℕ) [NeZero M]
    (X : Scheme.{0}) [IsIntegral X] (πX : X ⟶ Spec (CommRingCat.of (Localization.Away ((M : ℕ) : ℤ))))
    (C : Type) [Field C] [IsAlgClosed C] [CharZero C]
    (sC : Spec (CommRingCat.of C) ⟶ Spec (CommRingCat.of (Localization.Away ((M : ℕ) : ℤ))))
    (hC : IsIntegral (CategoryTheory.Limits.pullback πX sC)) :
    ∃ hchar : CharZero X.functionField, haveI := hchar;
      ∀ x : X.functionField, IsAlgebraic ℚ x → x ∈ Set.range (algebraMap ℚ X.functionField) := by
  obtain ⟨hchar, hdom⟩ := AlgebraicGeometry.isDomain_functionField_tensorProduct_of_isIntegral_pullback M X πX C sC hC
  refine ⟨hchar, ?_⟩
  intro x hx
  exact IsAlgebraic.mem_range_algebraMap_rat_of_isDomain_tensorProduct_of_isAlgClosed X.functionField C hdom x hx

end S_AlgebraicGeometry_functionField_mem_range_algebraMap_rat_of_isAlgebraic_of_isIntegral_pullback
end P2MW
end

-- merged from Theorems/Thm_AlgebraicGeometry_functionField_mem_range_algebraMap_rat_of_isAlgebraic_of_isIntegral_pullback.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CategoryTheory AlgebraicGeometry

theorem AlgebraicGeometry.functionField_mem_range_algebraMap_rat_of_isAlgebraic_of_isIntegral_pullback
    (M : ℕ) [NeZero M]
    (X : Scheme.{0}) [IsIntegral X] (πX : X ⟶ Spec (CommRingCat.of (Localization.Away ((M : ℕ) : ℤ))))
    (C : Type) [Field C] [IsAlgClosed C] [CharZero C]
    (sC : Spec (CommRingCat.of C) ⟶ Spec (CommRingCat.of (Localization.Away ((M : ℕ) : ℤ))))
    (hC : IsIntegral (CategoryTheory.Limits.pullback πX sC)) :
    ∃ hchar : CharZero X.functionField, haveI := hchar;
      ∀ x : X.functionField, IsAlgebraic ℚ x → x ∈ Set.range (algebraMap ℚ X.functionField) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_functionField_mem_range_algebraMap_rat_of_isAlgebraic_of_isIntegral_pullback.solution

end
