module
public import Mathlib
public import Definitions.Def_WeierstrassCurve_ProjModel
public import Definitions.Def_WeierstrassCurve_DrinfeldBasisGlobal
public import Definitions.Def_WeierstrassCurve_DrinfeldLevelFunctor
public import Definitions.Def_ModularCurve_LevelRelabelling
public import P2M.Util
public import P2M.Sol.S_ModularCurve_LevelRelabelling_RawDrinfeldPair_relabel_relabel
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

open AlgebraicGeometry CategoryTheory WeierstrassProjModel WeierstrassCurve.DrinfeldGlobal

theorem ModularCurve.LevelRelabelling.RawDrinfeldPair.relabel_relabel
    {A : Type u} [CommRing A] (𝒢 : GroupLaws A)
    {T : Type u} [CommRing T] [Algebra A T]
    (x : RawDrinfeldPair T) (hΔ : IsUnit x.curve.Δ)
    (hcomm : ∀ P Q : Section x.curve, (𝒢 T x.curve hΔ).mul _ P Q = (𝒢 T x.curve hΔ).mul _ Q P)
    (g g' : Matrix (Fin 2) (Fin 2) ℤ) :
    ModularCurve.LevelRelabelling.RawDrinfeldPair.relabel 𝒢 g'
        (ModularCurve.LevelRelabelling.RawDrinfeldPair.relabel 𝒢 g x hΔ) hΔ =
      ModularCurve.LevelRelabelling.RawDrinfeldPair.relabel 𝒢 (g * g') x hΔ := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_LevelRelabelling_RawDrinfeldPair_relabel_relabel.solution
