module
public import Mathlib
public import Definitions.Def_SheafOfModules_MonoidalV2
public import Definitions.Def_AlgebraicGeometry_ModulesTensorPowV2
public import Definitions.Def_AlgebraicGeometry_ModulesSectionsTensorV2
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_Scheme_Modules_exists_hom_tensor_app_tensorSections_eq_of_bilinear

set_option autoImplicit false
set_option backward.isDefEq.respectTransparency false

universe u

p2m_open "CategoryTheory CategoryTheory.MonoidalCategory AlgebraicGeometry P2MW.S_AlgebraicGeometry_Scheme_Modules_exists_hom_tensor_app_tensorSections_eq_of_bilinear.AlgebraicGeometry Opposite TensorProduct"
p2m_open "CategoryTheory.Functor.LaxMonoidal CategoryTheory.Functor.OplaxMonoidal"

noncomputable section

namespace AlgebraicGeometry
p2m_export "AlgebraicGeometry" "Scheme.Modules.Hom.comp_app Scheme.Modules.Hom Scheme Scheme.Modules.Hom.app Scheme.Modules Scheme.Modules.tensorSections"
namespace Scheme
p2m_export "AlgebraicGeometry.Scheme" "ringCatSheaf Hom Γ Modules.Hom.comp_app Hom.app Modules.Hom Modules.Hom.app Hom.comp_app Modules Opens PresheafOfModules evaluation Modules.sheafify Modules.tensorSections"
namespace Modules
p2m_export "AlgebraicGeometry.Scheme.Modules" "presheaf Hom.comp_app Hom Hom.app tensor sheafify tensorIsoSheafify tensorSections"
p2m_open "AlgebraicGeometry.Scheme.Modules AlgebraicGeometry.Scheme AlgebraicGeometry"

namespace TensorDescV2

abbrev adj (Z : Scheme.{u}) := SheafOfModules.sheafifyAdj Z.sheaf.obj Z.ringCatSheaf.property

abbrev ι (Z : Scheme.{u}) := SheafOfModules.toPMod Z.sheaf.obj Z.ringCatSheaf.property

def shUnit {Z : Scheme.{u}} (A : Z.PresheafOfModules) (W : Z.Opens) (a : A.obj (op W)) :
    Γ((Modules.sheafify Z).obj A, W) :=
  ((adj Z).unit.app A).app (op W) a

lemma sheafify_map_app_shUnit {Z : Scheme.{u}} {A A' : Z.PresheafOfModules} (g : A ⟶ A') (W : Z.Opens)
    (z : A.obj (op W)) :
    Scheme.Modules.Hom.app ((Modules.sheafify Z).map g) W (shUnit A W z) = shUnit A' W (g.app (op W) z) := by
  have h := (adj Z).unit.naturality g
  exact (congr($(h.symm).app (op W) z) :)

variable {Y : Scheme.{u}}

lemma counit_app_shUnit (P : Y.Modules) (W : Y.Opens) (y : ((ι Y).obj P).obj (op W)) :
    Scheme.Modules.Hom.app ((adj Y).counit.app P) W (shUnit ((ι Y).obj P) W y) = y := by
  have h := (adj Y).right_triangle_components P
  exact (congr($(h).app (op W) y) :)

def cmpIso (L M : Y.Modules) : (Modules.sheafify Y).obj ((ι Y).obj L ⊗ (ι Y).obj M) ≅ L ⊗ M :=
  (Functor.Monoidal.μIso (Modules.sheafify Y) ((ι Y).obj L) ((ι Y).obj M)).symm ≪≫
    ((asIso (adj Y).counit).app L ⊗ᵢ (asIso (adj Y).counit).app M)

lemma tensorSections_eq (L M : Y.Modules) (V : Y.Opens) (s : Γ(L, V)) (t : Γ(M, V)) :
    Modules.tensorSections s t = Scheme.Modules.Hom.app (cmpIso L M).hom V
      (shUnit ((ι Y).obj L ⊗ (ι Y).obj M) V ((s : L.val.obj (op V)) ⊗ₜ[Γ(Y, V)] (t : M.val.obj (op V)))) := rfl

section Beta

variable (L M P : Y.Modules)
  (B : ∀ U : Y.Opens, Γ(L, U) →ₗ[Γ(Y, U)] Γ(M, U) →ₗ[Γ(Y, U)] Γ(P, U))

def Bι (V : (Y.Opens)ᵒᵖ) :
    ((ι Y).obj L).obj V →ₗ[((Y.sheaf.obj ⋙ forget₂ CommRingCat RingCat).obj V)]
      ((ι Y).obj M).obj V →ₗ[((Y.sheaf.obj ⋙ forget₂ CommRingCat RingCat).obj V)] ((ι Y).obj P).obj V :=
  B V.unop

def βapp (V : (Y.Opens)ᵒᵖ) : ((ι Y).obj L ⊗ (ι Y).obj M).obj V ⟶ ((ι Y).obj P).obj V :=
  ModuleCat.ofHom (TensorProduct.lift (Bι L M P B V))

lemma βapp_tmul (V : (Y.Opens)ᵒᵖ) (s : ((ι Y).obj L).obj V) (t : ((ι Y).obj M).obj V) :
    (βapp L M P B V).hom (s ⊗ₜ t) = Bι L M P B V s t :=
  TensorProduct.lift.tmul s t

variable (hB : ∀ {U V : Y.Opens} (i : V ⟶ U) (s : Γ(L, U)) (t : Γ(M, U)),
      P.presheaf.map i.op (B U s t) = B V (L.presheaf.map i.op s) (M.presheaf.map i.op t))

include hB in
set_option maxHeartbeats 6400000 in

def β : (ι Y).obj L ⊗ (ι Y).obj M ⟶ (ι Y).obj P where
  app V := βapp L M P B V
  naturality {V W} i := by
    apply ModuleCat.MonoidalCategory.tensor_ext
    intro s t
    exact (hB i.unop s t).symm

lemma β_app_tmul (V : Y.Opens) (s : Γ(L, V)) (t : Γ(M, V)) :
    (β L M P B hB).app (op V) ((s : L.val.obj (op V)) ⊗ₜ[Γ(Y, V)] (t : M.val.obj (op V))) = B V s t :=
  βapp_tmul L M P B (op V) s t

def ν : L ⊗ M ⟶ P :=
  (cmpIso L M).inv ≫ ((adj Y).homEquiv _ _).symm (β L M P B hB)

lemma cmpIso_hom_ν : (cmpIso L M).hom ≫ ν L M P B hB = ((adj Y).homEquiv _ _).symm (β L M P B hB) := by
  rw [ν, Iso.hom_inv_id_assoc]

lemma ν_app_tensorSections (V : Y.Opens) (s : Γ(L, V)) (t : Γ(M, V)) :
    Scheme.Modules.Hom.app (ν L M P B hB) V (Modules.tensorSections s t) = B V s t := by
  rw [tensorSections_eq]
  change Scheme.Modules.Hom.app ((cmpIso L M).hom ≫ ν L M P B hB) V
      (shUnit ((ι Y).obj L ⊗ (ι Y).obj M) V ((s : L.val.obj (op V)) ⊗ₜ[Γ(Y, V)] (t : M.val.obj (op V)))) = B V s t
  rw [cmpIso_hom_ν, Adjunction.homEquiv_counit, Scheme.Modules.Hom.comp_app]
  change Scheme.Modules.Hom.app ((adj Y).counit.app P) V
      (Scheme.Modules.Hom.app ((Modules.sheafify Y).map (β L M P B hB)) V
        (shUnit ((ι Y).obj L ⊗ (ι Y).obj M) V ((s : L.val.obj (op V)) ⊗ₜ[Γ(Y, V)] (t : M.val.obj (op V))))) = B V s t
  rw [sheafify_map_app_shUnit]
  exact (congrArg (fun y => Scheme.Modules.Hom.app ((adj Y).counit.app P) V (shUnit ((ι Y).obj P) V y))
    (β_app_tmul L M P B hB V s t)).trans (counit_app_shUnit P V _)

end Beta

end TensorDescV2

end AlgebraicGeometry.Scheme.Modules

end

open _root_.AlgebraicGeometry.Scheme.Modules _root_.P2MW.S_AlgebraicGeometry_Scheme_Modules_exists_hom_tensor_app_tensorSections_eq_of_bilinear.AlgebraicGeometry.Scheme.Modules in
theorem solution
    {X : Scheme.{u}} (L M P : X.Modules)
    (B : ∀ U : X.Opens, Γ(L, U) →ₗ[Γ(X, U)] Γ(M, U) →ₗ[Γ(X, U)] Γ(P, U))
    (hB : ∀ {U V : X.Opens} (i : V ⟶ U) (s : Γ(L, U)) (t : Γ(M, U)),
      P.presheaf.map i.op (B U s t) = B V (L.presheaf.map i.op s) (M.presheaf.map i.op t)) :
    ∃ ν : L ⊗ M ⟶ P, ∀ (U : X.Opens) (s : Γ(L, U)) (t : Γ(M, U)),
      ν.app U (Scheme.Modules.tensorSections s t) = B U s t :=
  ⟨TensorDescV2.ν L M P B hB, fun U s t => TensorDescV2.ν_app_tensorSections L M P B hB U s t⟩
