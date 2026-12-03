import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib
import P2M.Sol.S_Algebra_Smooth_isReduced_of_isReduced_of_isNoetherianRing

namespace P2MW.S_Algebra_Smooth_isReduced_of_field

set_option autoImplicit false

theorem solution
    (K R : Type) [Field K] [CommRing R] [Algebra K R] [Algebra.Smooth K R] :
    IsReduced R :=
  Algebra.Smooth.isReduced_of_isReduced_of_isNoetherianRing K R

end S_Algebra_Smooth_isReduced_of_field
end P2MW

-- merged from Theorems/Thm_Algebra_Smooth_isReduced_of_field.lean
section
set_option autoImplicit false

theorem Algebra.Smooth.isReduced_of_field
    (K R : Type) [Field K] [CommRing R] [Algebra K R] [Algebra.Smooth K R] :
    IsReduced R := by p2m_exact_reverting @_root_.P2MW.S_Algebra_Smooth_isReduced_of_field.solution

end
