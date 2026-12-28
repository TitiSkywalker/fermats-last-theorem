module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_isOpenImmersion_of_etale_of_universallyInjective

set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry

theorem solution
    {X Y : Scheme.{u}} (f : X ⟶ Y) [Etale f] [UniversallyInjective f] :
    IsOpenImmersion f := by
  have hsurj : Surjective (Limits.pullback.diagonal f) := (UniversallyInjective.iff_diagonal f).mp ‹_›
  have h1 : IsOpenImmersion (Limits.pullback.diagonal f) := inferInstance
  have h2 : IsIso (Limits.pullback.diagonal f) :=
    (isIso_iff_isOpenImmersion_and_surjective _).mpr ⟨h1, hsurj⟩
  have h3 : Mono f := (Limits.pullback.isIso_diagonal_iff f).mp h2
  exact IsOpenImmersion.of_flat_of_mono f

end S_AlgebraicGeometry_isOpenImmersion_of_etale_of_universallyInjective
end P2MW
end

-- merged from Theorems/Thm_AlgebraicGeometry_isOpenImmersion_of_etale_of_universallyInjective.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry

theorem AlgebraicGeometry.isOpenImmersion_of_etale_of_universallyInjective
    {X Y : Scheme.{u}} (f : X ⟶ Y) [Etale f] [UniversallyInjective f] :
    IsOpenImmersion f := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_isOpenImmersion_of_etale_of_universallyInjective.solution

end
