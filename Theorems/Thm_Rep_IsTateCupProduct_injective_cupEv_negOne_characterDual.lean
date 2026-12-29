module
public import Mathlib
public import Definitions.Def_GroupCohomology_TateCohomology
public import Definitions.Def_GroupCohomology_TateSeam
public import Definitions.Def_GroupCohomology_TateShiftMaps
public import Definitions.Def_GroupCohomology_CochainCup
public import Definitions.Def_GroupCohomology_IsGradedCupProduct
public import Definitions.Def_GroupCohomology_IsTateCupProduct
public import P2M.Util
public import P2M.Sol.S_Rep_IsTateCupProduct_injective_cupEv_negOne_characterDual
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
open CategoryTheory Rep MonoidalCategory
theorem Rep.IsTateCupProduct.injective_cupEv_negOne_characterDual {G : Type} [Group G] [Fintype G]
    {cup : Rep.TateCupFamily ℤ G} (hcup : Rep.IsTateCupProduct cup) (M : Rep ℤ G) :
    Function.Injective (fun x : M.tateCohomology (-1) =>
      ((Rep.tateMap ((ihom.ev M).app (Rep.trivial ℤ G (AddCircle (1 : ℚ)))) (-1)).hom ∘ₗ
        cup M ((ihom M).obj (Rep.trivial ℤ G (AddCircle (1 : ℚ)))) (-1) 0 (-1) (add_zero (-1)) x :
          ((ihom M).obj (Rep.trivial ℤ G (AddCircle (1 : ℚ)))).tateCohomology 0 →ₗ[ℤ]
            (Rep.trivial ℤ G (AddCircle (1 : ℚ))).tateCohomology (-1))) := by p2m_exact_reverting @_root_.P2MW.S_Rep_IsTateCupProduct_injective_cupEv_negOne_characterDual.solution
