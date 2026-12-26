module
public import Mathlib
public import Definitions.Def_ModularCurve_JqCoeff
public import P2M.Util
public import P2M.Sol.S_ModularCurve_relfinrank_adjoin_jqModC_pow_adjoin_jqModC_eq
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem ModularCurve.relfinrank_adjoin_jqModC_pow_adjoin_jqModC_eq
    (κ : Type) [Field κ] (p : ℕ) [Fact p.Prime] [CharP κ p] :
    IntermediateField.relfinrank
        (IntermediateField.adjoin κ ({ModularCurve.jqModC κ ^ p} : Set (LaurentSeries κ)))
        (IntermediateField.adjoin κ ({ModularCurve.jqModC κ} : Set (LaurentSeries κ))) = p := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_relfinrank_adjoin_jqModC_pow_adjoin_jqModC_eq.solution
