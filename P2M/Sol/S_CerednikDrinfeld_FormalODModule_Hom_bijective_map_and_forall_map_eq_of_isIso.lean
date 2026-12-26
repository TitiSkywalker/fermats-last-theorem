module
public import Mathlib
public import Definitions.Def_MvFormalGroup_NegV2
public import Definitions.Def_MvFormalGroup_CartierModule
public import Definitions.Def_MvFormalGroup_CartierModuleHomothety
public import Definitions.Def_MvFormalGroup_CartierModuleWittAction
public import Definitions.Def_MvFormalGroup_CartierModuleIntVerschiebung
public import Definitions.Def_MvFormalGroup_CartierModuleBaseChange
public import Definitions.Def_CerednikDrinfeld_SpecialFormalModule
public import Definitions.Def_CerednikDrinfeld_CartierGradedPiece
public import Definitions.Def_CerednikDrinfeld_CartierStructureConstants
public import Definitions.Def_CerednikDrinfeld_GradedCartierModuleData
public import Definitions.Def_CerednikDrinfeld_GradedCartierNModule
public import Definitions.Def_CerednikDrinfeld_CartierModuleModel
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CerednikDrinfeld_FormalODModule_Hom_bijective_map_and_forall_map_eq_of_isIso

set_option autoImplicit false

universe u

noncomputable section

namespace P2mIsoHomGraded

open CerednikDrinfeld CerednikDrinfeld.FormalODModule MvFormalGroup MvFormalGroup.CartierModule

variable {p : ℕ} [Fact p.Prime] {B : Type} [CommRing B]

theorem toLawHom_comp {X Y Z : FormalODModule p B} (g : Y.Hom Z) (f : X.Hom Y) :
    (g.comp f).toLawHom = g.toLawHom.comp f.toLawHom :=
  MvFormalGroup.Hom.ext (funext fun _ => rfl)

theorem toLawHom_id (X : FormalODModule p B) : (FormalODModule.Hom.id X).toLawHom = MvFormalGroup.Hom.id X.F :=
  MvFormalGroup.Hom.ext (funext fun _ => rfl)

theorem toLawHom_comp_varpiEnd {X Y : FormalODModule p B} (u : Y.Hom X) :
    u.toLawHom.comp Y.varpiEnd = (X.varpiEnd : MvFormalGroup.Hom X.F X.F).comp u.toLawHom :=
  MvFormalGroup.Hom.ext (funext fun i => congrFun u.isODHom.2.2 i)

theorem toLawHom_comp_actEnd {X Y : FormalODModule p B} (u : Y.Hom X) (a : Zp2 p) :
    u.toLawHom.comp (Y.actEnd a) = (X.actEnd a : MvFormalGroup.Hom X.F X.F).comp u.toLawHom :=
  MvFormalGroup.Hom.ext (funext fun i => congrFun (u.isODHom.2.1 a) i)

end P2mIsoHomGraded

end

open CerednikDrinfeld CerednikDrinfeld.FormalODModule MvFormalGroup MvFormalGroup.CartierModule P2mIsoHomGraded in
theorem solution
    (p : ℕ) [Fact p.Prime] {B : Type} [CommRing B] (j : CerednikDrinfeld.Zp2 p →+* B)
    (Y X : CerednikDrinfeld.FormalODModule p B) (u : Y.Hom X) (hu : u.IsIso)
    (g : MvFormalGroup.CartierModule p Y.F →+ MvFormalGroup.CartierModule p X.F)
    (hg : g = MvFormalGroup.CartierModule.map u.toLawHom) :
    Function.Bijective g ∧
    (∀ (w : WittVector p B) (m : MvFormalGroup.CartierModule p Y.F),
      g (w • m) = w • g m) ∧
    (∀ m : MvFormalGroup.CartierModule p Y.F,
      g (MvFormalGroup.CartierModule.frobenius m) =
        MvFormalGroup.CartierModule.frobenius (g m)) ∧
    (∀ m : MvFormalGroup.CartierModule p Y.F,
      g (MvFormalGroup.CartierModule.verschiebungInt m) =
        MvFormalGroup.CartierModule.verschiebungInt (g m)) ∧
    (∀ m : MvFormalGroup.CartierModule p Y.F,
      g (MvFormalGroup.CartierModule.endAct Y.varpiEnd m) =
        MvFormalGroup.CartierModule.endAct X.varpiEnd (g m)) ∧
    (∀ (i : ℕ) (m : MvFormalGroup.CartierModule p Y.F),
      m ∈ Y.gradedPiece j i → g m ∈ X.gradedPiece j i) := by
  subst hg
  obtain ⟨v, hvu, huv⟩ := hu
  have h1 : ∀ m : MvFormalGroup.CartierModule p Y.F, MvFormalGroup.CartierModule.map v.toLawHom (MvFormalGroup.CartierModule.map u.toLawHom m) = m := by
    intro m
    rw [← map_comp, ← toLawHom_comp, hvu, toLawHom_id, CartierModule.map_id]
  have h2 : ∀ m : MvFormalGroup.CartierModule p X.F, MvFormalGroup.CartierModule.map u.toLawHom (MvFormalGroup.CartierModule.map v.toLawHom m) = m := by
    intro m
    rw [← map_comp, ← toLawHom_comp, huv, toLawHom_id, CartierModule.map_id]
  refine ⟨Function.bijective_iff_has_inverse.mpr ⟨_, h1, h2⟩, fun w m => map_smul_witt _ w m,
    fun m => map_frobenius _ m, fun m => map_verschiebungInt _ m, fun m => ?_, fun i m hm => ?_⟩
  · show MvFormalGroup.CartierModule.map u.toLawHom (MvFormalGroup.CartierModule.map Y.varpiEnd m) =
      MvFormalGroup.CartierModule.map X.varpiEnd (MvFormalGroup.CartierModule.map u.toLawHom m)
    rw [← map_comp, ← map_comp, toLawHom_comp_varpiEnd]
  · intro c
    show MvFormalGroup.CartierModule.map (X.actEnd _) (MvFormalGroup.CartierModule.map u.toLawHom m) = _
    rw [← map_comp, ← toLawHom_comp_actEnd, map_comp]
    change MvFormalGroup.CartierModule.map u.toLawHom (endAct (Y.actEnd _) m) = _
    rw [hm c, map_homothety]
