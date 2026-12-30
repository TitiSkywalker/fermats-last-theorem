module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_surjective_and_generalizingMap_pullback_fst_of_flat

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

theorem solution
    {X S S' : Scheme.{u}} (f : X ⟶ S) (g : S' ⟶ S) [Flat g] [Surjective g] :
    Surjective (pullback.fst f g) ∧ GeneralizingMap (pullback.fst f g).base ∧
      ∀ η : ↥(pullback f g), (∀ η' : ↥(pullback f g), η' ⤳ η → η' = η) →
        ∀ y : ↥X, y ⤳ (pullback.fst f g).base η → y = (pullback.fst f g).base η := by
  have hs : Surjective (pullback.fst f g) := MorphismProperty.pullback_fst _ _ inferInstance
  have hf : Flat (pullback.fst f g) := MorphismProperty.pullback_fst _ _ inferInstance
  have hg : GeneralizingMap (pullback.fst f g).base := Flat.generalizingMap _
  refine ⟨hs, hg, fun η hη y hy => ?_⟩
  obtain ⟨η', hη', rfl⟩ := hg hy
  rw [hη η' hη']

end S_AlgebraicGeometry_surjective_and_generalizingMap_pullback_fst_of_flat
end P2MW
end

-- merged from Theorems/Thm_AlgebraicGeometry_surjective_and_generalizingMap_pullback_fst_of_flat.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

theorem AlgebraicGeometry.surjective_and_generalizingMap_pullback_fst_of_flat
    {X S S' : Scheme.{u}} (f : X ⟶ S) (g : S' ⟶ S) [Flat g] [Surjective g] :
    Surjective (pullback.fst f g) ∧ GeneralizingMap (pullback.fst f g).base ∧
      ∀ η : ↥(pullback f g), (∀ η' : ↥(pullback f g), η' ⤳ η → η' = η) →
        ∀ y : ↥X, y ⤳ (pullback.fst f g).base η → y = (pullback.fst f g).base η := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_surjective_and_generalizingMap_pullback_fst_of_flat.solution

end
