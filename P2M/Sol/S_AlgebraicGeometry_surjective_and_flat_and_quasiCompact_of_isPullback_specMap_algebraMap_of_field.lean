module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_surjective_and_flat_and_quasiCompact_of_isPullback_specMap_algebraMap_of_field

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

namespace FFSquare

theorem specMap_algebraMap {F Ω : Type u} [Field F] [Field Ω] [Algebra F Ω] :
    Surjective (Spec.map (CommRingCat.ofHom (algebraMap F Ω))) ∧
      Flat (Spec.map (CommRingCat.ofHom (algebraMap F Ω))) ∧
      QuasiCompact (Spec.map (CommRingCat.ofHom (algebraMap F Ω))) := by
  refine ⟨⟨fun x => ?_⟩, ?_, inferInstance⟩
  · haveI : Subsingleton ↥(Spec (CommRingCat.of F)) := inferInstanceAs (Subsingleton (PrimeSpectrum F))
    haveI : Nonempty ↥(Spec (CommRingCat.of Ω)) := inferInstanceAs (Nonempty (PrimeSpectrum Ω))
    obtain ⟨y⟩ := (inferInstance : Nonempty ↥(Spec (CommRingCat.of Ω)))
    exact ⟨y, Subsingleton.elim _ _⟩
  · rw [HasRingHomProperty.Spec_iff (P := @Flat)]
    change (algebraMap F Ω).Flat
    rw [RingHom.Flat]
    exact inferInstance

theorem main {F Ω : Type u} [Field F] [Field Ω] [Algebra F Ω]
    {X X₀ : Scheme.{u}} {fX : X ⟶ Spec (CommRingCat.of Ω)} {f₀ : X₀ ⟶ Spec (CommRingCat.of F)} (r : X ⟶ X₀)
    (hr : IsPullback r fX f₀ (Spec.map (CommRingCat.ofHom (algebraMap F Ω)))) :
    Surjective r ∧ Flat r ∧ QuasiCompact r := by
  obtain ⟨h1, h2, h3⟩ := specMap_algebraMap (F := F) (Ω := Ω)
  exact ⟨MorphismProperty.of_isPullback (P := @Surjective) hr.flip h1,
    MorphismProperty.of_isPullback (P := @Flat) hr.flip h2,
    MorphismProperty.of_isPullback (P := @QuasiCompact) hr.flip h3⟩

end FFSquare

theorem solution
    {F Ω : Type u} [Field F] [Field Ω] [Algebra F Ω]
    {X X₀ : Scheme.{u}} {fX : X ⟶ Spec (CommRingCat.of Ω)} {f₀ : X₀ ⟶ Spec (CommRingCat.of F)} (r : X ⟶ X₀)
    (hr : IsPullback r fX f₀ (Spec.map (CommRingCat.ofHom (algebraMap F Ω)))) :
    Surjective r ∧ Flat r ∧ QuasiCompact r :=
  FFSquare.main r hr

end S_AlgebraicGeometry_surjective_and_flat_and_quasiCompact_of_isPullback_specMap_algebraMap_of_field
end P2MW
end

-- merged from Theorems/Thm_AlgebraicGeometry_surjective_and_flat_and_quasiCompact_of_isPullback_specMap_algebraMap_of_field.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

theorem AlgebraicGeometry.surjective_and_flat_and_quasiCompact_of_isPullback_specMap_algebraMap_of_field
    {F Ω : Type u} [Field F] [Field Ω] [Algebra F Ω]
    {X X₀ : Scheme.{u}} {fX : X ⟶ Spec (CommRingCat.of Ω)} {f₀ : X₀ ⟶ Spec (CommRingCat.of F)} (r : X ⟶ X₀)
    (hr : IsPullback r fX f₀ (Spec.map (CommRingCat.ofHom (algebraMap F Ω)))) :
    Surjective r ∧ Flat r ∧ QuasiCompact r := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_surjective_and_flat_and_quasiCompact_of_isPullback_specMap_algebraMap_of_field.solution

end
