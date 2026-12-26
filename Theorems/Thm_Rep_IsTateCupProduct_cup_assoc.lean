module
public import Mathlib
public import Definitions.Def_GroupCohomology_TateCohomology
public import Definitions.Def_GroupCohomology_TateSeam
public import Definitions.Def_GroupCohomology_TateShiftMaps
public import Definitions.Def_GroupCohomology_CochainCup
public import Definitions.Def_GroupCohomology_IsGradedCupProduct
public import Definitions.Def_GroupCohomology_IsTateCupProduct
public import P2M.Util
public import P2M.Sol.S_Rep_IsTateCupProduct_cup_assoc
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
universe u
open CategoryTheory Rep MonoidalCategory
theorem Rep.IsTateCupProduct.cup_assoc {k G : Type u} [CommRing k] [Group G] [Fintype G]
    {cup : Rep.TateCupFamily k G} (hcup : Rep.IsTateCupProduct cup) (A B C : Rep.{u} k G)
    (p q r r₁₂ r₂₃ r₁₂₃ : ℤ) (h₁₂ : p + q = r₁₂) (h₂₃ : q + r = r₂₃) (h : r₁₂ + r = r₁₂₃)
    (x : A.tateCohomology p) (y : B.tateCohomology q) (z : C.tateCohomology r) :
    cup (A ⊗ B) C r₁₂ r r₁₂₃ h (cup A B p q r₁₂ h₁₂ x y) z
      = (Rep.tateMap (α_ A B C).inv r₁₂₃).hom (cup A (B ⊗ C) p r₂₃ r₁₂₃ (by omega) x (cup B C q r r₂₃ h₂₃ y z)) := by p2m_exact_reverting @_root_.P2MW.S_Rep_IsTateCupProduct_cup_assoc.solution
