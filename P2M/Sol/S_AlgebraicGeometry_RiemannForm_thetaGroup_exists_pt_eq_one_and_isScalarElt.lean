module
public import Mathlib
public import Definitions.Def_AlgebraicGeometry_RiemannForm
public import Definitions.Def_JacJ1Iface
public import Definitions.Def_AlgebraicGeometry_RelativePicardFunctor
public import Definitions.Def_SheafOfModules_MonoidalV2
public import Definitions.Def_AlgebraicGeometry_ThetaGroup
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_RiemannForm_thetaGroup_exists_pt_eq_one_and_isScalarElt

set_option autoImplicit false

p2m_open "CategoryTheory CategoryTheory.Limits CategoryTheory.MonoidalCategory AlgebraicGeometry NeronModelInfra GoodReductionJacobian AlgebraicGeometry.RiemannForm"

noncomputable section

namespace ScalSec
set_option backward.isDefEq.respectTransparency false

section homothety
open Opposite
variable {X : Scheme.{0}}

def res (r : Γ(X, ⊤)) (U : (X.Opens)ᵒᵖ) : ↑(X.ringCatSheaf.obj.obj U) :=
  (X.ringCatSheaf.obj.map (homOfLE (le_top (a := U.unop))).op) (show ↑(X.ringCatSheaf.obj.obj (op ⊤)) from r)

theorem res_map (r : Γ(X, ⊤)) {U V : (X.Opens)ᵒᵖ} (i : U ⟶ V) :
    X.ringCatSheaf.obj.map i (res r U) = res r V := by
  change (X.ringCatSheaf.obj.map (homOfLE (le_top (a := U.unop))).op ≫ X.ringCatSheaf.obj.map i) _ = _
  rw [← Functor.map_comp]
  rfl

theorem res_comm (r : Γ(X, ⊤)) (U : (X.Opens)ᵒᵖ) (a : ↑(X.ringCatSheaf.obj.obj U)) :
    res r U * a = a * res r U := by
  change (res r U : Γ(X, U.unop)) * (a : Γ(X, U.unop)) = (a : Γ(X, U.unop)) * (res r U : Γ(X, U.unop))
  exact @mul_comm Γ(X, U.unop) _ _ _

def homothety (M : X.Modules) (r : Γ(X, ⊤)) : M ⟶ M :=
  ⟨{ app := fun U => ModuleCat.ofHom
        { toFun := fun s => (res r U) • s
          map_add' := fun a b => smul_add _ a b
          map_smul' := fun a s => by
            change res r U • (a • s) = a • (res r U • s)
            rw [smul_smul, smul_smul, res_comm] }
     naturality := fun {U V} i => by
        ext s
        change res r V • (M.val.map i s) = M.val.map i (res r U • s)
        rw [PresheafOfModules.map_smul, res_map] }⟩

def res' (r : Γ(X, ⊤)) (U : X.Opens) : Γ(X, U) := X.presheaf.map (homOfLE (le_top (a := U))).op r

theorem homothety_app (M : X.Modules) (r : Γ(X, ⊤)) (U : X.Opens) (s : Γ(M, U)) :
    (homothety M r).app U s = res' r U • s := rfl

theorem res'_mul (r s : Γ(X, ⊤)) (U : X.Opens) : res' (r * s) U = res' r U * res' s U := by
  simp only [res', map_mul]

theorem res'_one (U : X.Opens) : res' (1 : Γ(X, ⊤)) U = 1 := by
  simp only [res', map_one]

theorem homothety_comp (M : X.Modules) (r s : Γ(X, ⊤)) :
    homothety M r ≫ homothety M s = homothety M (s * r) := by
  apply Scheme.Modules.hom_ext
  intro U
  ext m
  change (homothety M s).app U ((homothety M r).app U m) = (homothety M (s * r)).app U m
  rw [homothety_app, homothety_app, homothety_app, smul_smul, res'_mul]

theorem homothety_one (M : X.Modules) : homothety M 1 = 𝟙 M := by
  apply Scheme.Modules.hom_ext
  intro U
  ext m
  change (homothety M 1).app U m = m
  rw [homothety_app, res'_one, one_smul]

def homothetyIso (M : X.Modules) (r s : Γ(X, ⊤)) (h : s * r = 1) : M ≅ M where
  hom := homothety M r
  inv := homothety M s
  hom_inv_id := by rw [homothety_comp, h, homothety_one]
  inv_hom_id := by rw [homothety_comp, mul_comm, h, homothety_one]

end homothety

section const
variable {k : Type} [Field k] {A : Scheme.{0}} (f : A ⟶ Spec (CommRingCat.of k))

def constFun (c : k) : Γ(A, ⊤) := f.appTop ((Scheme.ΓSpecIso (CommRingCat.of k)).inv c)

theorem constFun_mul (c d : k) : constFun f (c * d) = constFun f c * constFun f d := by
  simp only [constFun, map_mul]

theorem constFun_one : constFun f (1 : k) = 1 := by
  simp only [constFun, map_one]

theorem isConstScalar_homothety (M : A.Modules) (c : k) : IsConstScalar f (homothety M (constFun f c)) c :=
  fun U s => rfl

theorem isConstScalar_congr {M : A.Modules} {σ τ : M ⟶ M} {c : k} (h : σ = τ) (hσ : IsConstScalar f σ c) :
    IsConstScalar f τ c := h ▸ hσ

variable (L : RelativeGroupLaw k f) (hc : L.IsCommutative)

def scalarFiber (M : A.Modules) (c : k) (hc0 : c ≠ 0) :
    M ≅ (Scheme.Modules.pullback (translation f L (RelativeGroupLaw.AlgPoints.toPoint (0 : L.AlgPoints hc k)))).obj M :=
  homothetyIso M (constFun f c) (constFun f c⁻¹) (by rw [← constFun_mul, inv_mul_cancel₀ hc0, constFun_one]) ≪≫
    ((Scheme.Modules.pullbackId A).app M).symm ≪≫
      ((Scheme.Modules.pullbackCongr (translation_toPoint_zero f L hc)).app M).symm

theorem exists_isScalarElt (M : A.Modules) (c : k) (hc0 : c ≠ 0) :
    ∃ g : thetaGroup f L hc M, thetaGroup.pt f L hc M g = 1 ∧ thetaGroup.IsScalarElt f L hc M g c := by
  refine ⟨thetaGroup.liftOfIso f L hc M 0 (scalarFiber f L hc M c hc0).symm, rfl, ⟨rfl, ?_⟩⟩
  refine isConstScalar_congr f ?_ (isConstScalar_homothety f M c)
  simp only [thetaGroup.unitReading, thetaGroup.liftOfIso_hom_fiber, scalarFiber, homothetyIso, Iso.symm_inv,
    Iso.trans_hom, Iso.symm_hom, Iso.app_inv, Category.assoc]
  erw [Iso.inv_hom_id_app_assoc, Iso.inv_hom_id_app]
  erw [Category.comp_id]

end const
end ScalSec

end

theorem solution
    (k : Type) [Field k] {A : Scheme.{0}} (f : A ⟶ Spec (CommRingCat.of k))
    (L : RelativeGroupLaw k f) (hc : L.IsCommutative) (M : A.Modules) (c : k) (hc0 : c ≠ 0) :
    ∃ g : thetaGroup f L hc M, thetaGroup.pt f L hc M g = 1 ∧ thetaGroup.IsScalarElt f L hc M g c :=
  ScalSec.exists_isScalarElt f L hc M c hc0
