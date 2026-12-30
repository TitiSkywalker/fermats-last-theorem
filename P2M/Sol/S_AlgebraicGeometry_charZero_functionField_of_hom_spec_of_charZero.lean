module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_charZero_functionField_of_hom_spec_of_charZero

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry TensorProduct

theorem solution
    (X : Scheme.{0}) [IsIntegral X]
    (C : Type) [Field C] [CharZero C] (f : Spec (CommRingCat.of C) ⟶ X) :
    CharZero X.functionField := by

  haveI : CharZero ↑Γ(Spec (CommRingCat.of C), ⊤) :=
    (RingHom.charZero_iff (ϕ := (Scheme.ΓSpecIso (CommRingCat.of C)).inv.hom)
      (Scheme.ΓSpecIso (CommRingCat.of C)).symm.commRingCatIsoToRingEquiv.injective).1 inferInstance

  haveI : CharZero ↑Γ(X, ⊤) := (f.appTop).hom.charZero

  haveI := (Scheme.Opens.nonempty_iff (⊤ : X.Opens)).2 ⟨(inferInstance : Nonempty X).some, trivial⟩
  exact (RingHom.charZero_iff (X.germToFunctionField_injective ⊤)).1 inferInstance

end S_AlgebraicGeometry_charZero_functionField_of_hom_spec_of_charZero
end P2MW
end

-- merged from Theorems/Thm_AlgebraicGeometry_charZero_functionField_of_hom_spec_of_charZero.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry TensorProduct

theorem AlgebraicGeometry.charZero_functionField_of_hom_spec_of_charZero
    (X : Scheme.{0}) [IsIntegral X]
    (C : Type) [Field C] [CharZero C] (f : Spec (CommRingCat.of C) ⟶ X) :
    CharZero X.functionField := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_charZero_functionField_of_hom_spec_of_charZero.solution

end
