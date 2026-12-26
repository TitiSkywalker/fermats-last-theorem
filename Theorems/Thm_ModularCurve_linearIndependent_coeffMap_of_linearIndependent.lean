module
public import Mathlib
public import Definitions.Def_ModularCurve_LaurentCoeff
public import P2M.Util
public import P2M.Sol.S_ModularCurve_linearIndependent_coeffMap_of_linearIndependent
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem ModularCurve.linearIndependent_coeffMap_of_linearIndependent
    (κ₀ K : Type) [Field κ₀] [Field K] (φ : κ₀ →+* K)
    (ι : Type) [Fintype ι] (x : ι → LaurentSeries κ₀) (hx : LinearIndependent κ₀ x) :
    LinearIndependent K (fun i => ModularCurve.coeffMap φ (x i)) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_linearIndependent_coeffMap_of_linearIndependent.solution
