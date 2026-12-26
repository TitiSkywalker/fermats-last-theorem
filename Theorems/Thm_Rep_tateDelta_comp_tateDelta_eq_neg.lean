module
public import Mathlib
public import Definitions.Def_GroupCohomology_TateCohomology
public import Definitions.Def_GroupCohomology_TateSeam
public import Definitions.Def_GroupCohomology_TateDimensionShift
public import Definitions.Def_GroupCohomology_TateShiftMaps
public import P2M.Util
public import P2M.Sol.S_Rep_tateDelta_comp_tateDelta_eq_neg
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
universe u
open CategoryTheory Rep MonoidalCategory
theorem Rep.tateDelta_comp_tateDelta_eq_neg {k G : Type u} [CommRing k] [Group G] [Fintype G]
    {X Y : ShortComplex (Rep.{u} k G)}
    (hR₁ : (X.map (MonoidalCategory.tensorRight Y.X₁)).ShortExact)
    (hR₂ : (X.map (MonoidalCategory.tensorRight Y.X₂)).ShortExact)
    (hR₃ : (X.map (MonoidalCategory.tensorRight Y.X₃)).ShortExact)
    (hC₁ : (Y.map (MonoidalCategory.tensorLeft X.X₁)).ShortExact)
    (hC₂ : (Y.map (MonoidalCategory.tensorLeft X.X₂)).ShortExact)
    (hC₃ : (Y.map (MonoidalCategory.tensorLeft X.X₃)).ShortExact) (n : ℤ) :
    Rep.tateδ hR₃ n ≫ Rep.tateδ hC₁ (n + 1) = -(Rep.tateδ hC₃ n ≫ Rep.tateδ hR₁ (n + 1)) := by p2m_exact_reverting @_root_.P2MW.S_Rep_tateDelta_comp_tateDelta_eq_neg.solution
