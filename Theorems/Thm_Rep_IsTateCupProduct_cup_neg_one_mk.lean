module
public import Mathlib
public import Definitions.Def_GroupCohomology_TateCohomology
public import Definitions.Def_GroupCohomology_TateSeam
public import Definitions.Def_GroupCohomology_TateShiftMaps
public import Definitions.Def_GroupCohomology_CochainCup
public import Definitions.Def_GroupCohomology_IsGradedCupProduct
public import Definitions.Def_GroupCohomology_IsTateCupProduct
public import P2M.Util
public import P2M.Sol.S_Rep_IsTateCupProduct_cup_neg_one_mk
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
universe u
open CategoryTheory Rep MonoidalCategory
theorem Rep.IsTateCupProduct.cup_neg_one_mk {k G : Type u} [CommRing k] [Group G] [Fintype G]
    {cup : Rep.TateCupFamily k G} (hcup : Rep.IsTateCupProduct cup) (A B : Rep.{u} k G)
    (x : A.tateHneg1) (a₀ : A) (hx : (x : A.ρ.Coinvariants) = Representation.Coinvariants.mk A.ρ a₀)
    (b : B.ρ.invariants) (z : (A ⊗ B).tateHneg1)
    (hz : (z : (A ⊗ B).ρ.Coinvariants) = Representation.Coinvariants.mk (A ⊗ B).ρ (a₀ ⊗ₜ[k] (b : B))) :
    cup A B (-1) 0 (-1) (add_zero (-1)) x (Submodule.Quotient.mk b : B.tateH0) = z := by p2m_exact_reverting @_root_.P2MW.S_Rep_IsTateCupProduct_cup_neg_one_mk.solution
