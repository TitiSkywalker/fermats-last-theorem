module

public import Mathlib
public import Definitions.Def_AlgebraicGeometry_RelEffCartierDiv
public import P2M.Sol.S_AlgebraicGeometry_isIso_of_isClosedImmersion_of_finrank_comp_eq
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_Scheme_IdealSheafData_eq_of_le_of_forall_finrank_subschemeIota_comp_eq

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

theorem solution
    {X S : Scheme.{u}} (p : X ⟶ S) (I J : X.IdealSheafData) (hIJ : I ≤ J)
    [IsFinite (I.subschemeι ≫ p)] [Flat (I.subschemeι ≫ p)] [LocallyOfFinitePresentation (I.subschemeι ≫ p)]
    [Flat (J.subschemeι ≫ p)] [LocallyOfFinitePresentation (J.subschemeι ≫ p)]
    (h : ∀ s : S, (J.subschemeι ≫ p).finrank s = (I.subschemeι ≫ p).finrank s) :
    I = J := by
  have hi : Scheme.IdealSheafData.inclusion hIJ ≫ I.subschemeι = J.subschemeι :=
    Scheme.IdealSheafData.inclusion_subschemeι hIJ
  suffices IsIso (Scheme.IdealSheafData.inclusion hIJ) by
    rw [← I.ker_subschemeι, ← J.ker_subschemeι, ← hi, Scheme.Hom.ker_comp_of_isIso]
  have w : Scheme.IdealSheafData.inclusion hIJ ≫ (I.subschemeι ≫ p) = J.subschemeι ≫ p := by
    rw [← Category.assoc, hi]
  exact AlgebraicGeometry.isIso_of_isClosedImmersion_of_finrank_comp_eq
    (Scheme.IdealSheafData.inclusion hIJ) (I.subschemeι ≫ p) (J.subschemeι ≫ p) w h

end S_AlgebraicGeometry_Scheme_IdealSheafData_eq_of_le_of_forall_finrank_subschemeIota_comp_eq
end P2MW
end

-- merged from Theorems/Thm_AlgebraicGeometry_Scheme_IdealSheafData_eq_of_le_of_forall_finrank_subschemeIota_comp_eq.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

open AlgebraicGeometry CategoryTheory CategoryTheory.Limits

theorem AlgebraicGeometry.Scheme.IdealSheafData.eq_of_le_of_forall_finrank_subschemeIota_comp_eq
    {X S : Scheme.{u}} (p : X ⟶ S) (I J : X.IdealSheafData) (hIJ : I ≤ J)
    [IsFinite (I.subschemeι ≫ p)] [Flat (I.subschemeι ≫ p)] [LocallyOfFinitePresentation (I.subschemeι ≫ p)]
    [Flat (J.subschemeι ≫ p)] [LocallyOfFinitePresentation (J.subschemeι ≫ p)]
    (h : ∀ s : S, (J.subschemeι ≫ p).finrank s = (I.subschemeι ≫ p).finrank s) :
    I = J := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Scheme_IdealSheafData_eq_of_le_of_forall_finrank_subschemeIota_comp_eq.solution

end
