module
public import Definitions.Def_ModularCurve_ArithmeticGalois
public import Mathlib.Algebra.Ring.Action.Submonoid
public import Mathlib.FieldTheory.KrullTopology
public import P2M.Util
public import P2M.Sol.S_ModularCurve_JZero_invariants_le_invariants_of_le
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open ModularCurve AlgebraicCurve
theorem ModularCurve.JZero.invariants_le_invariants_of_le (N : ℕ) [NeZero N]
    (K L' : IntermediateField ℚ (AlgebraicClosure ℚ)) (hKL : K ≤ L') :
    JZero N ^+ ↥K.fixingSubgroup ≤ JZero N ^+ ↥L'.fixingSubgroup := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_JZero_invariants_le_invariants_of_le.solution
