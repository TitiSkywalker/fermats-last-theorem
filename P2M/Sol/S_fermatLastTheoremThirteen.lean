module
public import Theorems.Thm_flt_regular
public import Theorems.Thm_IsCyclotomicExtension_Rat_thirteen_pid
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_fermatLastTheoremThirteen

open NumberField

set_option backward.isDefEq.respectTransparency false in
theorem solution : FermatLastTheoremFor 13 := by
  haveI : Fact (Nat.Prime 13) := ⟨by norm_num⟩
  refine flt_regular (p := 13) ?_ (by norm_num)
  convert Nat.coprime_one_right _
  exact classNumber_eq_one_iff.2 (IsCyclotomicExtension.Rat.thirteen_pid (CyclotomicField 13 ℚ))
