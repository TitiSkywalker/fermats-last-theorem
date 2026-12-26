module
public import Definitions.Def_ModularCurve_TateSlots
public import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Basic
public import P2M.Util
public import P2M.Sol.S_ModularCurve_toricPoint_level_mul
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open HahnSeries
theorem ModularCurve.toricPoint_level_mul (K : Type*) [Field K] (p a : ℕ) [NeZero a] (c : K) :
    toricPoint K (a * p) c =
      (qExpand K a (toricPoint K p c).1, qExpand K a (toricPoint K p c).2) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_toricPoint_level_mul.solution
