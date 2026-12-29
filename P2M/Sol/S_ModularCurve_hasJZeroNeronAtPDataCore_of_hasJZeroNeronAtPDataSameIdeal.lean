module
public import Mathlib
public import Definitions.Def_ModularCurve_JZeroNeronAtPDataCore
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_hasJZeroNeronAtPDataCore_of_hasJZeroNeronAtPDataSameIdeal

open ModularCurve

theorem solution (N q : ℕ) [NeZero N] [Fact q.Prime]
    (hqN : ¬ q ∣ N) (h : HasJZeroNeronAtPDataSameIdeal N q hqN) : HasJZeroNeronAtPDataCore N q hqN := by
  exact fun A hA => (h A hA).map JZeroNeronAtPDataSameIdeal.toCore
