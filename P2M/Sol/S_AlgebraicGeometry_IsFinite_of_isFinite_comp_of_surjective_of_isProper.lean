module
public import Mathlib
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_IsFinite_of_isFinite_comp_of_surjective_of_isProper

set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry

theorem solution
    {X₀ X Y : Scheme.{u}} (i : X₀ ⟶ X) [Surjective i] (g : X ⟶ Y) [IsProper g] [IsFinite (i ≫ g)] :
    IsFinite g := by
  have hq : LocallyQuasiFinite g := by
    refine LocallyQuasiFinite.of_finite_preimage_singleton g fun y => ?_
    have hfin : ((i ≫ g) ⁻¹' {y}).Finite := (i ≫ g).finite_preimage_singleton y
    refine (hfin.image i).subset ?_
    intro x hx
    obtain ⟨x₀, rfl⟩ := ‹Surjective i›.surj x
    exact ⟨x₀, by simpa using hx, rfl⟩
  exact IsFinite.of_isProper_of_locallyQuasiFinite g
