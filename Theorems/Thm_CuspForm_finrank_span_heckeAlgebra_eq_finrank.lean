module
public import Mathlib
public import Definitions.Def_CuspForm_HeckeAlgebra
public import P2M.Sol.S_CuspForm_finrank_span_heckeAlgebra_eq_finrank
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-simp] PowerSeries.coeff_heckeV PowerSeries.coeff_heckeU

theorem CuspForm.finrank_span_heckeAlgebra_eq_finrank (N : ℕ) [NeZero N] :
    Module.finrank ℂ (Submodule.span ℂ (CuspForm.heckeAlgebra N 2 (∅ : Set ℕ) : Set (Module.End ℂ (CuspForm (CongruenceSubgroup.Gamma0 N) 2)))) = Module.finrank ℂ (CuspForm (CongruenceSubgroup.Gamma0 N) 2) := by p2m_exact_reverting @_root_.P2MW.S_CuspForm_finrank_span_heckeAlgebra_eq_finrank.solution
