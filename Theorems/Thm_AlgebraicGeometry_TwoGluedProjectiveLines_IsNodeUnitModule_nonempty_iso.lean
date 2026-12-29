module
public import Mathlib
public import Definitions.Def_AlgebraicCurve_CurveModel
public import Definitions.Def_AlgebraicCurve_RatFuncPlaces
public import Definitions.Def_AlgebraicGeometry_NeronModelPropertyBundleCarrier
public import Definitions.Def_AlgebraicGeometry_RelativePicardFunctor
public import Definitions.Def_AlgebraicGeometry_RelPicardPullback
public import Definitions.Def_AlgebraicGeometry_TwoGluedProjectiveLinesNodeUnitModule
public import P2M.Util
public import P2M.Sol.S_AlgebraicGeometry_TwoGluedProjectiveLines_IsNodeUnitModule_nonempty_iso
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry AlgebraicGeometry.RelPicard AlgebraicCurve
  NeronModelInfra AlgebraicGeometry.TwoGluedProjectiveLines

theorem AlgebraicGeometry.TwoGluedProjectiveLines.IsNodeUnitModule.nonempty_iso
    {κ : Type u} [Field κ] [IsAlgClosed κ]
    {X : Scheme.{u}} {x : X ⟶ Spec (.of κ)}
    {M₁ M₂ : CurveModel κ (RatFunc κ)} {i₁ : M₁.C ⟶ X} {i₂ : M₂.C ⟶ X}
    {hi₁ : i₁ ≫ x = M₁.toBase} {hi₂ : i₂ ≫ x = M₂.toBase}
    {s : ℕ} {a b : Fin s → κˣ}
    {T : Scheme.{u}} {h : T ⟶ Spec (.of κ)} {u : Fin s → Γ(T, ⊤)ˣ} {M M' : (pullback x h).Modules}
    (hM : IsNodeUnitModule x M₁ M₂ i₁ i₂ hi₁ hi₂ a b h u M)
    (hM' : IsNodeUnitModule x M₁ M₂ i₁ i₂ hi₁ hi₂ a b h u M') :
    Nonempty (M ≅ M') := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_TwoGluedProjectiveLines_IsNodeUnitModule_nonempty_iso.solution
