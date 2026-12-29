module
public import Mathlib
public import Definitions.Def_FormalGroup_NSeries
public import Definitions.Def_FormalGroup_DrinfeldBasis
public import Definitions.Def_WeierstrassCurve_FormalGroupLaw
public import Definitions.Def_WeierstrassCurve_ProjModel
public import Definitions.Def_WeierstrassCurve_DrinfeldBasisGlobal
public import Definitions.Def_WeierstrassCurve_DrinfeldTransportPin
public import Definitions.Def_WeierstrassCurve_SectionAtOrigin
public import P2M.Util
public import P2M.Sol.S_FormalGroup_evalSeries_map_algebraMap_eq_subst
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

open AlgebraicGeometry CategoryTheory CategoryTheory.Limits NeronModelInfra WeierstrassProjModel
  WeierstrassCurve.DrinfeldGlobal IsLocalRing HomogeneousLocalization

attribute [local instance] MvPolynomial.gradedAlgebra

theorem FormalGroup.evalSeries_map_algebraMap_eq_subst
    {T : Type} [CommRing T] [IsLocalRing T] [IsNoetherianRing T] [IsAdicComplete (maximalIdeal T) T]
    (g s : PowerSeries T) (hs : PowerSeries.constantCoeff s = 0) :
    (letI : WithIdeal (PowerSeries T) := ⟨maximalIdeal (PowerSeries T)⟩;
      FormalGroup.evalSeries (PowerSeries.map (algebraMap T (PowerSeries T)) g) s) = PowerSeries.subst s g := by p2m_exact_reverting @_root_.P2MW.S_FormalGroup_evalSeries_map_algebraMap_eq_subst.solution
