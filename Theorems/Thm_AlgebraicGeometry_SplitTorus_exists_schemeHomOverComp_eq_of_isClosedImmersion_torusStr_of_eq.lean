module
public import Mathlib
public import Definitions.Def_AlgebraicGeometry_NeronModelPropertyBundleCarrier
public import Definitions.Def_AlgebraicGeometry_NeronModelEndomorphismExtension
public import Definitions.Def_AlgebraicGeometry_SplitTorusMu
public import P2M.Util
public import P2M.Sol.S_AlgebraicGeometry_SplitTorus_exists_schemeHomOverComp_eq_of_isClosedImmersion_torusStr_of_eq
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry AlgebraicGeometry.SplitTorus NeronModelInfra

theorem AlgebraicGeometry.SplitTorus.exists_schemeHomOverComp_eq_of_isClosedImmersion_torusStr_of_eq
    (κ : Type) [Field κ] [IsAlgClosed κ] (t t' : ℕ) (ht : t' = t)
    (F : SchemeHomOver (torusStr κ t') (torusStr κ t)) (hF : IsClosedImmersion F.1) :
    ∀ y : SchemeHomOver (𝟙 _) (torusStr κ t),
      ∃ z : SchemeHomOver (𝟙 _) (torusStr κ t'), NeronModelInfra.schemeHomOverComp z F = y := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_SplitTorus_exists_schemeHomOverComp_eq_of_isClosedImmersion_torusStr_of_eq.solution
