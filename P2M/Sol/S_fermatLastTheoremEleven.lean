module

public import Theorems.Thm_flt_regular
public import P2M.Sol.S_IsCyclotomicExtension_Rat_eleven_pid
public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_fermatLastTheoremEleven

open NumberField

set_option backward.isDefEq.respectTransparency false in
theorem solution : FermatLastTheoremFor 11 := by
  haveI : Fact (Nat.Prime 11) := ⟨by norm_num⟩
  refine flt_regular (p := 11) ?_ (by norm_num)
  convert Nat.coprime_one_right _
  exact classNumber_eq_one_iff.2 (IsCyclotomicExtension.Rat.eleven_pid (CyclotomicField 11 ℚ))

end S_fermatLastTheoremEleven
end P2MW
end

-- merged from Theorems/Thm_fermatLastTheoremEleven.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem fermatLastTheoremEleven : FermatLastTheoremFor 11 := by p2m_exact_reverting @_root_.P2MW.S_fermatLastTheoremEleven.solution

end
