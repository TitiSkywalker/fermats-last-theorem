module
public import Mathlib
public import Definitions.Def_GroupCohomology_TateCohomology
public import Definitions.Def_GroupCohomology_TateSeam
public import Definitions.Def_GroupCohomology_TateShiftMaps
public import Definitions.Def_GroupCohomology_CochainCup
public import Definitions.Def_GroupCohomology_IsGradedCupProduct
public import Definitions.Def_GroupCohomology_IsTateCupProduct
public import P2M.Util
public import P2M.Sol.S_Rep_IsTateCupProduct_cup_mk_right_eq_tateMap
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
universe u
open CategoryTheory Rep MonoidalCategory
theorem Rep.IsTateCupProduct.cup_mk_right_eq_tateMap {k G : Type u} [CommRing k] [Group G] [Fintype G]
    {cup : Rep.TateCupFamily k G} (hcup : Rep.IsTateCupProduct cup) (A B : Rep.{u} k G)
    (b : B.ρ.invariants) (ψ : A ⟶ A ⊗ B) (hψ : ∀ a : A, ψ.hom a = a ⊗ₜ[k] (b : B))
    (p : ℤ) (x : A.tateCohomology p) :
    cup A B p 0 p (add_zero p) x (Submodule.Quotient.mk b : B.tateH0) = (Rep.tateMap ψ p).hom x := by p2m_exact_reverting @_root_.P2MW.S_Rep_IsTateCupProduct_cup_mk_right_eq_tateMap.solution
