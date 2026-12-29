module
public import Mathlib
public import Definitions.Def_AlgebraicGeometry_TwoAffineOpenCover
public import P2M.Util
public import P2M.Sol.S_AlgebraicGeometry_Scheme_TwoAffineOpenCover_formallySmooth_cover_A0
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

universe u

open CategoryTheory

theorem AlgebraicGeometry.Scheme.TwoAffineOpenCover.formallySmooth_cover_A0 {R : Type u} [CommRing R] {X : AlgebraicGeometry.Scheme.{u}} (𝒱 : X.TwoAffineOpenCover)
    (c : X ⟶ AlgebraicGeometry.Spec (.of R)) [AlgebraicGeometry.Smooth c] :
    Algebra.FormallySmooth R (𝒱.cover c).A0 := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Scheme_TwoAffineOpenCover_formallySmooth_cover_A0.solution
