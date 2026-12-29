module
public import Mathlib
public import Definitions.Def_GroupCohomology_ContinuousUnramified
public import Theorems.Thm_groupCohomology_locRes_extArithLoc_apply_mem_continuousH1
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_groupCohomology_locRes_mem_continuousH1_of_mem_continuousH1S

set_option autoImplicit false
open CategoryTheory Module groupCohomology ExtCitation

theorem solution
    {p : ℕ} [Fact p.Prime] (S : Finset Nat.Primes)
    (M : Rep (ZMod p) (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ))
    (x : H1 M) (hx : x ∈ continuousH1S S M) (v : extArithIndex S) :
    (locRes (extArithLoc S) M v).hom x ∈ continuousH1 (extArithLoc S v) (Rep.res (extArithLoc S v) M) :=
  groupCohomology.locRes_extArithLoc_apply_mem_continuousH1 S M x (continuousH1S_le_continuousH1 S M hx) v
