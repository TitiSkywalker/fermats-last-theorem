module
public import Mathlib
public import Definitions.Def_Isogeny_ConditionalCurrency
public import Definitions.Def_WeierstrassCurve_GenusOnePlaceGateCentred
public import P2M.Util
public import P2M.Sol.S_WeierstrassCurve_Affine_IsogenyHomDatum_pointHom_apply_eq_pointEquivPlace_sub
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open WeierstrassCurve WeierstrassCurve.Affine AlgebraicCurve

universe u
theorem WeierstrassCurve.Affine.IsogenyHomDatum.pointHom_apply_eq_pointEquivPlace_sub
    {F : Type u} [Field F] [DecidableEq F] [IsAlgClosed F]
    {V₀ V₁ : WeierstrassCurve.Affine F} [V₀.IsElliptic] [GenusOnePlaceGate V₀] [AbelTheorem V₀]
    [V₁.IsElliptic] [GenusOnePlaceGate V₁] [AbelTheorem V₁]
    (φ : IsogenyHomDatum V₀ V₁) (hN : NormFormulaAlong F φ.ι φ.hfin) (P : V₀.Point) :
    φ.pointHom hN P
      = (pointEquivPlace (W := V₁)).symm ((placeOfPoint P).restrictAlong φ.ι φ.hι)
        - (pointEquivPlace (W := V₁)).symm ((placeOfPoint (0 : V₀.Point)).restrictAlong φ.ι φ.hι) := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_Affine_IsogenyHomDatum_pointHom_apply_eq_pointEquivPlace_sub.solution
