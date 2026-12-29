module
public import Mathlib
public import Definitions.Def_ModularCurve_UVCrossingModel
public import Definitions.Def_ModularCurve_UVCrossingGaussOrder
public import Definitions.Def_ModularCurve_UVCrossingDominantIndices
public import Definitions.Def_ModularCurve_UVCrossingInitialForm
public import P2M.Util
public import P2M.Sol.S_ModularCurve_UVCrossingModel_leadingResidue_nfCoeff_sInf_dominantIndices_zero_mul_and_sSup_mul
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

p2m_open "ModularCurve ModularCurve.UVCrossingModel~sInf_dominantIndices_zero_mul_and_sSup_dominantIndices_mul IsLocalRing"

theorem ModularCurve.UVCrossingModel.leadingResidue_nfCoeff_sInf_dominantIndices_zero_mul_and_sSup_mul
    {W : Type u} [CommRing W] [IsDomain W] [IsDiscreteValuationRing W] [IsAdicComplete (maximalIdeal W) W]
    (ϖ : W) (hϖ : Irreducible ϖ) (e : ℕ) (he : 1 ≤ e)
    (x : UVCrossingModel W (ϖ ^ e)) (hx : x ≠ 0)
    (ab : PowerSeries W × PowerSeries W) (hb : PowerSeries.constantCoeff ab.2 = 0)
    (habx : mk (ϖ ^ e) (inU ab.1 + inV ab.2) = x)
    (y : UVCrossingModel W (ϖ ^ e)) (hy : y ≠ 0)
    (ab' : PowerSeries W × PowerSeries W) (hb' : PowerSeries.constantCoeff ab'.2 = 0)
    (haby : mk (ϖ ^ e) (inU ab'.1 + inV ab'.2) = y)
    (ab'' : PowerSeries W × PowerSeries W) (hb'' : PowerSeries.constantCoeff ab''.2 = 0)
    (habxy : mk (ϖ ^ e) (inU ab''.1 + inV ab''.2) = x * y) :
    leadingResidue ϖ (nfCoeff ab'' (sInf (dominantIndices (IsDiscreteValuationRing.addVal W) e 0 ab''))) =
        leadingResidue ϖ (nfCoeff ab (sInf (dominantIndices (IsDiscreteValuationRing.addVal W) e 0 ab))) *
          leadingResidue ϖ (nfCoeff ab' (sInf (dominantIndices (IsDiscreteValuationRing.addVal W) e 0 ab'))) ∧
      leadingResidue ϖ (nfCoeff ab'' (sSup (dominantIndices (IsDiscreteValuationRing.addVal W) e e ab''))) =
        leadingResidue ϖ (nfCoeff ab (sSup (dominantIndices (IsDiscreteValuationRing.addVal W) e e ab))) *
          leadingResidue ϖ (nfCoeff ab' (sSup (dominantIndices (IsDiscreteValuationRing.addVal W) e e ab'))) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_UVCrossingModel_leadingResidue_nfCoeff_sInf_dominantIndices_zero_mul_and_sSup_mul.solution
