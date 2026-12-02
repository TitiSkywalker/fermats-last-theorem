import Theorems.Thm_flt_regular
import P2M.Sol.S_IsCyclotomicExtension_Rat_thirteen_pid
import Mathlib.NumberTheory.NumberField.ClassNumber
import Mathlib.NumberTheory.Cyclotomic.Basic
import P2M.Util
import Mathlib

namespace P2MW.S_fermatLastTheoremThirteen

open NumberField

set_option backward.isDefEq.respectTransparency false in
theorem solution : FermatLastTheoremFor 13 := by
  haveI : Fact (Nat.Prime 13) := ⟨by norm_num⟩
  refine flt_regular (p := 13) ?_ (by norm_num)
  convert Nat.coprime_one_right _
  exact classNumber_eq_one_iff.2 (IsCyclotomicExtension.Rat.thirteen_pid (CyclotomicField 13 ℚ))

end S_fermatLastTheoremThirteen
end P2MW

-- merged from Theorems/Thm_fermatLastTheoremThirteen.lean
section
theorem fermatLastTheoremThirteen : FermatLastTheoremFor 13 := by p2m_exact_reverting @_root_.P2MW.S_fermatLastTheoremThirteen.solution

end
