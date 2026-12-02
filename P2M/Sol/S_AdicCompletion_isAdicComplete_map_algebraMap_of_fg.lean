import Mathlib
import P2M.Util

namespace P2MW.S_AdicCompletion_isAdicComplete_map_algebraMap_of_fg

set_option autoImplicit false

universe u

theorem solution
    {B : Type u} [CommRing B] (I : Ideal B) (hI : I.FG) :
    IsAdicComplete (I.map (algebraMap B (AdicCompletion I B))) (AdicCompletion I B) := by
  rw [IsAdicComplete.map_algebraMap_iff]
  exact AdicCompletion.isAdicComplete hI

end S_AdicCompletion_isAdicComplete_map_algebraMap_of_fg
end P2MW

-- merged from Theorems/Thm_AdicCompletion_isAdicComplete_map_algebraMap_of_fg.lean
section
set_option autoImplicit false

universe u

theorem AdicCompletion.isAdicComplete_map_algebraMap_of_fg
    {B : Type u} [CommRing B] (I : Ideal B) (hI : I.FG) :
    IsAdicComplete (I.map (algebraMap B (AdicCompletion I B))) (AdicCompletion I B) := by p2m_exact_reverting @_root_.P2MW.S_AdicCompletion_isAdicComplete_map_algebraMap_of_fg.solution

end
