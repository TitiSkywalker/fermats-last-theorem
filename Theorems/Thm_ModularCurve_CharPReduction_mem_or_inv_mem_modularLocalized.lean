module
public import Definitions.Def_ModularCurve_CharPReduction
public import Mathlib.FieldTheory.Relrank
public import P2M.Util
public import P2M.Sol.S_ModularCurve_CharPReduction_mem_or_inv_mem_modularLocalized
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open ModularCurve CharPReduction
theorem ModularCurve.CharPReduction.mem_or_inv_mem_modularLocalized {L : Type*} [Field L] (A : ValuationSubring L)
    {k : Type*} [Field k] (red : A.toSubring →+* k) (N : ℕ) [NeZero N]
    (data : ModularPolynomialData N)
    (hdeg : (IntermediateField.adjoin k {(jqModC k : LaurentSeries k)}).relfinrank
      (modularFunctionFieldC k N) = dedekindPsi N)
    {f : LaurentSeries L}
    (hf : f ∈ IntermediateField.adjoin L {jqModC L, jqNModC L N}) :
    f ∈ modularLocalized N A.toSubring red ∨ f⁻¹ ∈ modularLocalized N A.toSubring red := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_CharPReduction_mem_or_inv_mem_modularLocalized.solution
