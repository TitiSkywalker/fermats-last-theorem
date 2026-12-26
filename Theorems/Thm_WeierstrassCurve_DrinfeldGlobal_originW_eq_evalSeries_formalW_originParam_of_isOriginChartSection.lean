module
public import Mathlib
public import Definitions.Def_WeierstrassCurve_ProjModel
public import Definitions.Def_WeierstrassCurve_DrinfeldBasisGlobal
public import Definitions.Def_WeierstrassCurve_SectionAtOrigin
public import Definitions.Def_WeierstrassCurve_FormalGroupLaw
public import Definitions.Def_FormalGroup_NSeries
public import P2M.Util
public import P2M.Sol.S_WeierstrassCurve_DrinfeldGlobal_originW_eq_evalSeries_formalW_originParam_of_isOriginChartSection
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

open AlgebraicGeometry CategoryTheory WeierstrassProjModel WeierstrassCurve.DrinfeldGlobal IsLocalRing

attribute [local instance] MvPolynomial.gradedAlgebra

theorem WeierstrassCurve.DrinfeldGlobal.originW_eq_evalSeries_formalW_originParam_of_isOriginChartSection
    {T : Type u} [CommRing T] [IsLocalRing T] [IsAdicComplete (maximalIdeal T) T]
    (W : WeierstrassCurve T) (P : Section W) (χ : OriginChartRing W →+* T) (hPχ : IsOriginChartSection P χ)
    (hz : originParam χ ∈ maximalIdeal T) (hw : originW χ ∈ maximalIdeal T) :
    originW χ = (letI : WithIdeal T := ⟨maximalIdeal T⟩; FormalGroup.evalSeries W.formalW (originParam χ)) := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_DrinfeldGlobal_originW_eq_evalSeries_formalW_originParam_of_isOriginChartSection.solution
