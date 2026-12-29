module
public import Definitions.Def_ModularCurve_ArithmeticGalois
public import Mathlib.Algebra.Ring.Action.Submonoid
public import Mathlib.FieldTheory.KrullTopology
public import P2M.Util
public import P2M.Sol.S_MWFL_exists_finiteDimensional_fixingSubgroup_smul_eq_fun
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open ModularCurve AlgebraicCurve
theorem MWFL.exists_finiteDimensional_fixingSubgroup_smul_eq_fun (N : ℕ) [NeZero N]
    (z : modularFunctionFieldBar N) :
    ∃ L₀ : IntermediateField ℚ (AlgebraicClosure ℚ), FiniteDimensional ℚ L₀ ∧
      ∀ σ ∈ L₀.fixingSubgroup, arithmeticGalois (modularFunctionFieldFull N) σ • z = z := by p2m_exact_reverting @_root_.P2MW.S_MWFL_exists_finiteDimensional_fixingSubgroup_smul_eq_fun.solution
