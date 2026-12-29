module
public import Mathlib.FieldTheory.Perfect
public import Definitions.Def_ModularCurve_SupersingularModuli
public import P2M.Util
public import P2M.Sol.S_ModularCurve_pow_mem_ssJSet_iff_of_perfectField
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open ModularCurve
theorem ModularCurve.pow_mem_ssJSet_iff_of_perfectField {K : Type*} [Field K] [DecidableEq K]
    (q : ℕ) [Fact q.Prime] [CharP K q] [PerfectField K] (a : K) :
    a ^ q ∈ ModularCurve.ssJSet q K ↔ a ∈ ModularCurve.ssJSet q K := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_pow_mem_ssJSet_iff_of_perfectField.solution
