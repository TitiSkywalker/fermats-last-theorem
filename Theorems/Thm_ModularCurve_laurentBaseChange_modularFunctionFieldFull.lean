module
public import Definitions.Def_ModularCurve_LaurentCoeff
public import Definitions.Def_ModularCurve_X0
public import Definitions.Def_ModularCurve_JqCoeff
public import P2M.Util
public import P2M.Sol.S_ModularCurve_laurentBaseChange_modularFunctionFieldFull
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem ModularCurve.laurentBaseChange_modularFunctionFieldFull (L : Type*) [Field L] [Algebra ℚ L] (N : ℕ) [NeZero N] : ModularCurve.laurentBaseChange L (ModularCurve.modularFunctionFieldFull N) = IntermediateField.adjoin L {x | ∃ (d : ℕ) (_ : NeZero d), d ∣ N ∧ x = ModularCurve.jqNModC L d} := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_laurentBaseChange_modularFunctionFieldFull.solution
