module
public import Mathlib.RingTheory.PowerSeries.Basic
public import Definitions.Def_ModularForm_EisensteinChiNegThree
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_EisensteinWeightOne_coeff_e1Chi3

open EisensteinWeightOne

theorem solution (n : ℕ) :
    PowerSeries.coeff n e1Chi3 = if n = 0 then 1 else 6 * sigmaChi n := by
  rw [e1Chi3, PowerSeries.coeff_mk]
