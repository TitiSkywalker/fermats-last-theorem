module
public import Definitions.Def_ModularCurve_JqCoeff
public import Definitions.Def_ModularCurve_PhiGen
public import Mathlib.FieldTheory.Relrank
public import P2M.Util
public import P2M.Sol.S_ModularCurve_CharPModel_relfinrank_adjoin_jqNModC_eq_dedekindPsi_of_evalSymm
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open ModularCurve
theorem ModularCurve.CharPModel.relfinrank_adjoin_jqNModC_eq_dedekindPsi_of_evalSymm
    (N : ℕ) [NeZero N] (k : Type*) [Field k]
    (data : ModularPolynomialData N) (hsym : EvalSymm data.Φ)
    (hdeg : (IntermediateField.adjoin k {(jqModC k : LaurentSeries k)}).relfinrank
      (modularFunctionFieldC k N) = dedekindPsi N) :
    (IntermediateField.adjoin k {(jqNModC k N : LaurentSeries k)}).relfinrank
      (modularFunctionFieldC k N) = dedekindPsi N := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_CharPModel_relfinrank_adjoin_jqNModC_eq_dedekindPsi_of_evalSymm.solution
