module

public import Theorems.Thm_flt_regular
public import P2M.Sol.S_IsCyclotomicExtension_Rat_seven_pid
public import Mathlib
public import P2M.Util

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

end S_fermatLastTheoremSeven
end P2MW
end

-- merged from Theorems/Thm_fermatLastTheoremSeven.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem fermatLastTheoremSeven : FermatLastTheoremFor 7 := by p2m_exact_reverting @_root_.P2MW.S_fermatLastTheoremSeven.solution

end
