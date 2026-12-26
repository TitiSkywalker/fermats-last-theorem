module
public import Mathlib
public import Definitions.Def_ModularCurve_PeriodMapBundled
public import P2M.Util
public import P2M.Sol.S_ModularCurve_exists_hasEquivariantPrimitive
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem ModularCurve.exists_hasEquivariantPrimitive (N : ℕ) [NeZero N]
    (f : CuspForm (CongruenceSubgroup.Gamma0 N) 2) :
    ∃ F : UpperHalfPlane → ℂ, ModularCurve.HasEquivariantPrimitive N f F := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_exists_hasEquivariantPrimitive.solution
