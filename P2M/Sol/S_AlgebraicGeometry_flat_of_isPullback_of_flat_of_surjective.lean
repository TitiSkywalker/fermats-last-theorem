module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_flat_of_isPullback_of_flat_of_surjective

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

theorem solution
    {X Y Y' X' : Scheme.{u}} (ψ : X ⟶ Y) (g : Y' ⟶ Y) [Flat g] [Surjective g] [LocallyOfFinitePresentation g]
    (ψ' : X' ⟶ Y') (π : X' ⟶ X) (h : IsPullback π ψ' ψ g) [Flat ψ'] : Flat ψ := by

  have hcod : RingHom.CodescendsAlong RingHom.Flat RingHom.FaithfullyFlat := by
    apply RingHom.CodescendsAlong.mk _ RingHom.Flat.respectsIso
    introv h H
    rw [RingHom.faithfullyFlat_algebraMap_iff] at h
    rw [RingHom.flat_algebraMap_iff] at H ⊢
    exact Module.Flat.of_flat_tensorProduct R T S
  haveI : MorphismProperty.DescendsAlong (@Flat : MorphismProperty Scheme.{u}) (@Surjective ⊓ @Flat ⊓ @QuasiCompact) :=
    HasRingHomProperty.descendsAlong_flat hcod
  haveI : MorphismProperty.DescendsAlong (@Flat : MorphismProperty Scheme.{u})
      (@Surjective ⊓ @Flat ⊓ @LocallyOfFinitePresentation) :=
    inferInstance
  exact MorphismProperty.of_isPullback_of_descendsAlong (P := @Flat)
    (Q := @Surjective ⊓ @Flat ⊓ @LocallyOfFinitePresentation) h.flip
    ⟨⟨‹Surjective g›, ‹Flat g›⟩, ‹LocallyOfFinitePresentation g›⟩ ‹Flat ψ'›

end S_AlgebraicGeometry_flat_of_isPullback_of_flat_of_surjective
end P2MW
end

-- merged from Theorems/Thm_AlgebraicGeometry_flat_of_isPullback_of_flat_of_surjective.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

theorem AlgebraicGeometry.flat_of_isPullback_of_flat_of_surjective
    {X Y Y' X' : Scheme.{u}} (ψ : X ⟶ Y) (g : Y' ⟶ Y) [Flat g] [Surjective g] [LocallyOfFinitePresentation g]
    (ψ' : X' ⟶ Y') (π : X' ⟶ X) (h : IsPullback π ψ' ψ g) [Flat ψ'] : Flat ψ := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_flat_of_isPullback_of_flat_of_surjective.solution

end
