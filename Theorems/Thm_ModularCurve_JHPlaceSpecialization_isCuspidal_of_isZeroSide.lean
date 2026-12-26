module
public import Mathlib
public import Definitions.Def_ModularCurve_JHNeronObjectAtP
public import Definitions.Def_ModularCurve_JHPlaceSpecialization
public import P2M.Sol.S_ModularCurve_JHPlaceSpecialization_isCuspidal_of_isZeroSide
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open AlgebraicCurve IsLocalRing ModularCurve
open scoped MatrixGroups

theorem ModularCurve.JHPlaceSpecialization.isCuspidal_of_isZeroSide
    (p M : ℕ) [Fact p.Prime] [NeZero M] (H : Subgroup (ZMod M)ˣ)
    (A : ValuationSubring (AlgebraicClosure ℚ))
    (W : Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H))
    (hW : JHPlaceSpecialization.IsZeroSide (p := p) (M := M) (H := H) (A := A) W) :
    JHPlaceSpecialization.IsCuspidal (M := M) (H := H) (A := A) W := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_JHPlaceSpecialization_isCuspidal_of_isZeroSide.solution
