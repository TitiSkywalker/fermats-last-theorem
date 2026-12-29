module
public import Definitions.Def_ModularCurve_ArithmeticGalois
public import Mathlib.Algebra.Ring.Action.Submonoid
public import Mathlib.FieldTheory.KrullTopology
public import P2M.Util
public import Definitions.Def_Compat_Mathlib430
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_JZero_invariants_le_invariants_of_le

open ModularCurve AlgebraicCurve

theorem solution (N : ℕ) [NeZero N]
    (K L' : IntermediateField ℚ (AlgebraicClosure ℚ)) (hKL : K ≤ L') :
    JZero N ^+ ↥K.fixingSubgroup ≤ JZero N ^+ ↥L'.fixingSubgroup := by
  intro x hx
  rw [FixedPoints.mem_addSubgroup] at hx ⊢
  intro σ
  exact hx ⟨σ.1, IntermediateField.fixingSubgroup_le hKL σ.2⟩
