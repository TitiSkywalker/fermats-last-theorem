module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_groupCohomology_subsingleton_H1_ofMulDistribMulAction

set_option autoImplicit false
open groupCohomology

set_option maxHeartbeats 1600000 in
theorem solution
    {G V : Type} [Group G] [CommGroup V] [MulDistribMulAction G V]
    (h : ∀ f : G → V, IsMulCocycle₁ f → IsMulCoboundary₁ f) :
    Subsingleton (H1 (Rep.ofMulDistribMulAction G V)) := by

  refine subsingleton_of_forall_eq 0 fun a => H1_induction_on a fun x => (H1π_eq_zero_iff x).2 ?_

  refine (coboundariesOfIsMulCoboundary₁ ?_).2
  exact h _ (isMulCocycle₁_of_mem_cocycles₁ _ x.2)

end S_groupCohomology_subsingleton_H1_ofMulDistribMulAction
end P2MW
end

-- merged from Theorems/Thm_groupCohomology_subsingleton_H1_ofMulDistribMulAction.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
open groupCohomology
theorem groupCohomology.subsingleton_H1_ofMulDistribMulAction
    {G V : Type} [Group G] [CommGroup V] [MulDistribMulAction G V]
    (h : ∀ f : G → V, IsMulCocycle₁ f → IsMulCoboundary₁ f) :
    Subsingleton (H1 (Rep.ofMulDistribMulAction G V)) := by p2m_exact_reverting @_root_.P2MW.S_groupCohomology_subsingleton_H1_ofMulDistribMulAction.solution

end
