module
public import Mathlib
public import Definitions.Def_ModularCurve_JZeroNeronAtPDataCore
public import P2M.Util
public import P2M.Sol.S_ModularCurve_hasJZeroNeronAtPDataCore_of_hasJZeroNeronAtPDataSameIdeal
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open ModularCurve

theorem ModularCurve.hasJZeroNeronAtPDataCore_of_hasJZeroNeronAtPDataSameIdeal (N q : ℕ) [NeZero N] [Fact q.Prime]
    (hqN : ¬ q ∣ N) (h : HasJZeroNeronAtPDataSameIdeal N q hqN) : HasJZeroNeronAtPDataCore N q hqN := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_hasJZeroNeronAtPDataCore_of_hasJZeroNeronAtPDataSameIdeal.solution
