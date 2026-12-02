import Mathlib
import P2M.Sol.S_groupCohomology_finite_groupCohomology_of_shortExact
import P2M.Util

namespace P2MW.S_groupCohomology_finite_H1_of_shortExact

set_option autoImplicit false

universe u

open CategoryTheory groupCohomology
open Rep.FiniteCyclicGroup

theorem solution
    {k G : Type u} [CommRing k] [Group G] {X : ShortComplex (Rep k G)} (hX : X.ShortExact)
    [Finite (H1 X.X₁)] [Finite (H1 X.X₃)] :
    Finite (H1 X.X₂) := by
  exact finite_groupCohomology_of_shortExact hX 1

end S_groupCohomology_finite_H1_of_shortExact
end P2MW

-- merged from Theorems/Thm_groupCohomology_finite_H1_of_shortExact.lean
section
set_option autoImplicit false

universe u

open CategoryTheory groupCohomology
theorem groupCohomology.finite_H1_of_shortExact
    {k G : Type u} [CommRing k] [Group G] {X : ShortComplex (Rep k G)} (hX : X.ShortExact)
    [Finite (H1 X.X₁)] [Finite (H1 X.X₃)] :
    Finite (H1 X.X₂) := by p2m_exact_reverting @_root_.P2MW.S_groupCohomology_finite_H1_of_shortExact.solution

end
