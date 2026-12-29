module
public import Mathlib
public import Definitions.Def_ModularCurve_UVCrossingModel
public import Definitions.Def_ModularCurve_UVCrossingGaussOrder
public import Definitions.Def_ModularCurve_UVCrossingDominantIndices
public import P2M.Util
public import P2M.Sol.S_ModularCurve_UVCrossingModel_setOf_horizontal_mem_finite
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

open ModularCurve ModularCurve.UVCrossingModel IsLocalRing

theorem ModularCurve.UVCrossingModel.setOf_horizontal_mem_finite
    {W : Type u} [CommRing W] [IsDomain W] [IsDiscreteValuationRing W] [IsAdicComplete (maximalIdeal W) W]
    (ϖ : W) (hϖ : Irreducible ϖ) (e : ℕ) (he : 1 ≤ e)
    (x : UVCrossingModel W (ϖ ^ e)) (hx : x ≠ 0) :
    {P : PrimeSpectrum (UVCrossingModel W (ϖ ^ e)) | P.asIdeal ≠ ⊥ ∧ const (ϖ ^ e) ϖ ∉ P.asIdeal ∧ x ∈ P.asIdeal}.Finite := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_UVCrossingModel_setOf_horizontal_mem_finite.solution
