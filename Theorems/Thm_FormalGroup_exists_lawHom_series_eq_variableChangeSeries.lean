module
public import Mathlib
public import Definitions.Def_FormalGroup_NSeries
public import Definitions.Def_FormalGroup_DrinfeldBasis
public import Definitions.Def_FormalGroup_PointTransport
public import Definitions.Def_WeierstrassCurve_FormalGroupLaw
public import Definitions.Def_WeierstrassCurve_VariableChangeSeries
public import P2M.Util
public import P2M.Sol.S_FormalGroup_exists_lawHom_series_eq_variableChangeSeries
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-instance] WeierstrassCurve.instIsCommFormalGroup
attribute [-simp] WeierstrassCurve.Affine.vcY_vcYInv WeierstrassCurve.Affine.vcXInv_vcX WeierstrassCurve.Affine.Point.vcFun_zero WeierstrassCurve.Affine.vcX_vcXInv WeierstrassCurve.Affine.vcYInv_vcY WeierstrassCurve.Affine.Point.vcInvFun_zero

set_option autoImplicit false

universe u

open FormalGroup IsLocalRing

theorem FormalGroup.exists_lawHom_series_eq_variableChangeSeries
    {R : Type u} [CommRing R] (W : WeierstrassCurve R) (C : WeierstrassCurve.VariableChange R)
    (F₁ F₂ : FormalGroup R) (h₁ : F₁.toPowerSeries = W.formalGroupLawFixed)
    (h₂ : F₂.toPowerSeries = (C • W).formalGroupLawFixed) :
    ∃ σ : FormalGroup.LawHom F₁ F₂, σ.series = W.variableChangeSeries C := by p2m_exact_reverting @_root_.P2MW.S_FormalGroup_exists_lawHom_series_eq_variableChangeSeries.solution
