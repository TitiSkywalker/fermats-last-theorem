module
public import Definitions.Def_ModularCurve_JqCoeff
public import Definitions.Def_ModularCurve_PhiGen
public import P2M.Util
public import P2M.Sol.S_ModularCurve_isSeparable_jqNModC_of_modularPolynomialData
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open ModularCurve
theorem ModularCurve.isSeparable_jqNModC_of_modularPolynomialData (K : Type*) [Field K] {N : ℕ} [Fact N.Prime] (data : ModularPolynomialData N)
    (hsymm : EvalSymm data.Φ) (hNK : (N : K) ≠ 0) :
    IsSeparable (IntermediateField.adjoin K ({jqModC K} : Set (LaurentSeries K))) (jqNModC K N) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_isSeparable_jqNModC_of_modularPolynomialData.solution
