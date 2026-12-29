module
public import Theorems.Thm_flt_regular
public import Theorems.Thm_IsCyclotomicExtension_Rat_seven_pid
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_fermatLastTheoremSeven

open NumberField

set_option backward.isDefEq.respectTransparency false in
theorem solution : FermatLastTheoremFor 7 := by
  haveI : Fact (Nat.Prime 7) := ⟨by norm_num⟩
  refine flt_regular (p := 7) ?_ (by norm_num)
  convert Nat.coprime_one_right _
  exact classNumber_eq_one_iff.2 (IsCyclotomicExtension.Rat.seven_pid (CyclotomicField 7 ℚ))
