module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_groupCohomology_subsingleton_H1_ofMulDistribMulAction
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
