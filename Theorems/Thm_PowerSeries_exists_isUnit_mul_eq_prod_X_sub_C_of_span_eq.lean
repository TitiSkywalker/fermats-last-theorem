module
public import Mathlib
public import Definitions.Def_AlgebraicGeometry_RelEffCartierDivSum
public import Definitions.Def_WeierstrassCurve_ProjModel
public import Definitions.Def_WeierstrassCurve_DrinfeldBasisGlobal
public import P2M.Util
public import P2M.Sol.S_PowerSeries_exists_isUnit_mul_eq_prod_X_sub_C_of_span_eq
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

open AlgebraicGeometry CategoryTheory CategoryTheory.Limits NeronModelInfra WeierstrassProjModel
  WeierstrassCurve.DrinfeldGlobal

theorem PowerSeries.exists_isUnit_mul_eq_prod_X_sub_C_of_span_eq
    {T : Type u} [CommRing T] [IsLocalRing T] [IsNoetherianRing T] {ι : Type*} (S : Finset ι) (z : ι → T)
    (hz : ∀ i ∈ S, z i ∈ IsLocalRing.maximalIdeal T) (x : PowerSeries T)
    (h : Ideal.span {x} = Ideal.span {∏ i ∈ S, (PowerSeries.X - PowerSeries.C (z i))}) :
    ∃ u : PowerSeries T, IsUnit u ∧ u * x = ∏ i ∈ S, (PowerSeries.X - PowerSeries.C (z i)) := by p2m_exact_reverting @_root_.P2MW.S_PowerSeries_exists_isUnit_mul_eq_prod_X_sub_C_of_span_eq.solution
