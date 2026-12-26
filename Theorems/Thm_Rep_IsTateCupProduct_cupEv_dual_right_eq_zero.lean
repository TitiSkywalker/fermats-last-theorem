module
public import Mathlib
public import Definitions.Def_GroupCohomology_TateCohomology
public import Definitions.Def_GroupCohomology_TateSeam
public import Definitions.Def_GroupCohomology_TateShiftMaps
public import Definitions.Def_GroupCohomology_CochainCup
public import Definitions.Def_GroupCohomology_IsGradedCupProduct
public import Definitions.Def_GroupCohomology_IsTateCupProduct
public import P2M.Util
public import P2M.Sol.S_Rep_IsTateCupProduct_cupEv_dual_right_eq_zero
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
open CategoryTheory Rep MonoidalCategory
theorem Rep.IsTateCupProduct.cupEv_dual_right_eq_zero {G : Type} [Group G] [Fintype G]
    {cup : Rep.TateCupFamily ℤ G} (hcup : Rep.IsTateCupProduct cup)
    (V : Type) [AddCommGroup V] [Module.Free ℤ V] (ρ : Representation ℤ G V)
    (p q : ℤ) (h : p + q = 0) (b : ((ihom (Rep.of ρ)).obj (Rep.trivial ℤ G ℤ)).tateCohomology q)
    (hb : ∀ x : (Rep.of ρ).tateCohomology p,
      (Rep.tateMap ((ihom.ev (Rep.of ρ)).app (Rep.trivial ℤ G ℤ)) 0).hom
        (cup (Rep.of ρ) ((ihom (Rep.of ρ)).obj (Rep.trivial ℤ G ℤ)) p q 0 h x b) = 0) :
    b = 0 := by p2m_exact_reverting @_root_.P2MW.S_Rep_IsTateCupProduct_cupEv_dual_right_eq_zero.solution
