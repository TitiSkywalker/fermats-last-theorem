module
public import Mathlib
public import Definitions.Def_ModularCurve_UVCrossingModel
public import Definitions.Def_ModularCurve_UVCrossingChart
public import P2M.Util
public import P2M.Sol.S_ModularCurve_UVCrossingModel_exists_ringEquiv_adjoinRoot_of_isPrecomplete
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
set_option autoImplicit false

open ModularCurve
theorem ModularCurve.UVCrossingModel.exists_ringEquiv_adjoinRoot_of_isPrecomplete {W : Type*} [CommRing W]
    [IsNoetherianRing W] [IsLocalRing W] [IsDomain W]
    (c : W) (hc0 : c ≠ 0) (hcu : ¬IsUnit c) [IsPrecomplete (Ideal.span {c}) W] :
    ∃ e : UVCrossingModel W c ≃+*
        AdjoinRoot (Polynomial.X ^ 2 - Polynomial.C (PowerSeries.X : PowerSeries W) * Polynomial.X +
          Polynomial.C (PowerSeries.C c)),
      e (U c) = AdjoinRoot.root _ ∧
      ∀ f : PowerSeries W, e (chartHom c f) = AdjoinRoot.of _ f := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_UVCrossingModel_exists_ringEquiv_adjoinRoot_of_isPrecomplete.solution
