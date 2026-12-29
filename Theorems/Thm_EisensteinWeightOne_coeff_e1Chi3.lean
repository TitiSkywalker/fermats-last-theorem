module
public import Mathlib
public import Definitions.Def_ModularForm_EisensteinChiNegThree
public import P2M.Util
public import P2M.Sol.S_EisensteinWeightOne_coeff_e1Chi3
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open EisensteinWeightOne
theorem EisensteinWeightOne.coeff_e1Chi3 (n : ℕ) :
  (PowerSeries.coeff n) EisensteinWeightOne.e1Chi3 = if n = 0 then 1 else 6 * EisensteinWeightOne.sigmaChi n := by p2m_exact_reverting @_root_.P2MW.S_EisensteinWeightOne_coeff_e1Chi3.solution
