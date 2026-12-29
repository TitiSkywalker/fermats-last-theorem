module
public import Mathlib
public import Definitions.Def_ModularCurve_NodeLocalized
public import Definitions.Def_ModularCurve_SupersingularNodes
public import Definitions.Def_ModularCurve_SupersingularModuli
public import Definitions.Def_ModularCurve_CuspidalClass
public import Definitions.Def_AlgebraicCurve_GluedPic0
public import Definitions.Def_ModularCurve_UVCrossingModel
public import P2M.Sol.S_ModularCurve_UVCrossingModel_isIntegrallyClosed_of_uniformizer_pow
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
set_option synthInstance.maxHeartbeats 400000
set_option maxHeartbeats 800000
set_option autoImplicit false

open AlgebraicCurve IsLocalRing ModularCurve
theorem ModularCurve.UVCrossingModel.isIntegrallyClosed_of_uniformizer_pow
    {W : Type*} [CommRing W] [IsDomain W] [IsDiscreteValuationRing W] (ϖ : W) (hϖ : Irreducible ϖ) (e : ℕ) (he : 1 ≤ e) :
    IsDomain (UVCrossingModel W (ϖ ^ e)) ∧ IsLocalRing (UVCrossingModel W (ϖ ^ e)) ∧ IsIntegrallyClosed (UVCrossingModel W (ϖ ^ e)) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_UVCrossingModel_isIntegrallyClosed_of_uniformizer_pow.solution
