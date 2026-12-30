module

public import Mathlib
public import P2M.Sol.S_groupCohomology_finite_groupCohomology_of_shortExact
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_groupCohomology_finite_H2_of_shortExact

set_option autoImplicit false

universe u

open CategoryTheory groupCohomology
open Rep.FiniteCyclicGroup

theorem solution
    {k G : Type u} [CommRing k] [Group G] {X : ShortComplex (Rep k G)} (hX : X.ShortExact)
    [Finite (H2 X.X₁)] [Finite (H2 X.X₃)] :
    Finite (H2 X.X₂) := by
  exact finite_groupCohomology_of_shortExact hX 2

end S_groupCohomology_finite_H2_of_shortExact
end P2MW
end

-- merged from Theorems/Thm_groupCohomology_finite_H2_of_shortExact.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

open CategoryTheory groupCohomology
theorem groupCohomology.finite_H2_of_shortExact
    {k G : Type u} [CommRing k] [Group G] {X : ShortComplex (Rep k G)} (hX : X.ShortExact)
    [Finite (H2 X.X₁)] [Finite (H2 X.X₃)] :
    Finite (H2 X.X₂) := by p2m_exact_reverting @_root_.P2MW.S_groupCohomology_finite_H2_of_shortExact.solution

end
