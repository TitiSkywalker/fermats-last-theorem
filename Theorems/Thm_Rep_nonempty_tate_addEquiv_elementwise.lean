module
public import Mathlib
public import Definitions.Def_GroupCohomology_TateCohomology
public import P2M.Util
public import P2M.Sol.S_Rep_nonempty_tate_addEquiv_elementwise
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
universe u
open CategoryTheory Rep
theorem Rep.nonempty_tate_addEquiv_elementwise
    {G M : Type*} [Group G] [Fintype G] [CommGroup M] [MulDistribMulAction G M]
    (g : G) (hg : ∀ x, x ∈ Subgroup.zpowers g) (D N : M →* M)
    (hD : ∀ x, D x = g • x / x) (hN : ∀ x, N x = ∏ h : G, h • x) :
    Nonempty ((Rep.ofMulDistribMulAction G M).tateH0 ≃+ Additive (D.ker ⧸ N.range.subgroupOf D.ker)) ∧
    Nonempty ((Rep.ofMulDistribMulAction G M).tateHneg1 ≃+ Additive (N.ker ⧸ D.range.subgroupOf N.ker)) := by p2m_exact_reverting @_root_.P2MW.S_Rep_nonempty_tate_addEquiv_elementwise.solution
