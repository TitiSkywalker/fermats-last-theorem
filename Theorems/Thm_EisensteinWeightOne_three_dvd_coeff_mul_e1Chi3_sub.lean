module
public import Mathlib
public import Definitions.Def_ModularForm_EisensteinChiNegThree
public import P2M.Util
public import P2M.Sol.S_EisensteinWeightOne_three_dvd_coeff_mul_e1Chi3_sub
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open EisensteinWeightOne
theorem EisensteinWeightOne.three_dvd_coeff_mul_e1Chi3_sub (g : PowerSeries ℤ) (n : ℕ) :
  3 ∣ (PowerSeries.coeff n) (g * EisensteinWeightOne.e1Chi3) - (PowerSeries.coeff n) g := by p2m_exact_reverting @_root_.P2MW.S_EisensteinWeightOne_three_dvd_coeff_mul_e1Chi3_sub.solution
