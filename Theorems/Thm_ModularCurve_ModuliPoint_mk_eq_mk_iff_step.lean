module
public import Mathlib
public import Definitions.Def_ModularCurve_ModuliPoint
public import P2M.Util
public import P2M.Sol.S_ModularCurve_ModuliPoint_mk_eq_mk_iff_step
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem ModularCurve.ModuliPoint.mk_eq_mk_iff_step
    {N : ℕ} {L : Type*} [Field L] [DecidableEq L] (P Q : ModularCurve.Gamma0Pair N L) :
    (Quot.mk _ P : ModularCurve.ModuliPoint N L) = Quot.mk _ Q ↔ ModularCurve.Gamma0Pair.Step P Q := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_ModuliPoint_mk_eq_mk_iff_step.solution
