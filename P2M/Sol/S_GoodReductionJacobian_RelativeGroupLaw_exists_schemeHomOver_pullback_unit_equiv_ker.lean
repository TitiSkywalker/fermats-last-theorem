module
public import Mathlib
public import Definitions.Def_JacJ1Iface
public import Definitions.Def_GoodReductionJacobian_RelativeGroupLawKernel
public import Definitions.Def_AlgebraicGeometry_NeronModelEndomorphismExtension
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_GoodReductionJacobian_RelativeGroupLaw_exists_schemeHomOver_pullback_unit_equiv_ker

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra GoodReductionJacobian

namespace S17Glue

section Hom
variable {R : Type u} [CommRing R]
    {B : Scheme.{u}} {g : B ⟶ Spec (CommRingCat.of R)} (LB : RelativeGroupLaw R g)
    {J : Scheme.{u}} {f : J ⟶ Spec (CommRingCat.of R)} (L : RelativeGroupLaw R f)
    (u : SchemeHomOver g f)
    (hu : ∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R)) (x y : SchemeHomOver t g),
      NeronModelInfra.schemeHomOverComp (LB.mul t x y) u =
        L.mul t (NeronModelInfra.schemeHomOverComp x u) (NeronModelInfra.schemeHomOverComp y u))

omit hu in
theorem one_coe_eq_comp_one {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R)) :
    (L.one t).1 = t ≫ (L.one (𝟙 (Spec (CommRingCat.of R)))).1 := by
  have h : GoodReductionJacobian.schemeHomOverComp t (Category.comp_id t) (L.one (𝟙 _)) = L.one t :=
    L.one_natural (𝟙 _) t t (Category.comp_id t)
  exact (congrArg Subtype.val h).symm

omit hu LB in
theorem exists_schemeHomOver_pullback_unit_equiv_ker :
    ∃ e : ∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R)),
        SchemeHomOver t (pullback.snd u.1 (L.one (𝟙 (Spec (CommRingCat.of R)))).1) ≃
          {x : SchemeHomOver t g // NeronModelInfra.schemeHomOverComp x u = L.one t},
      ∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R))
        (y : SchemeHomOver t (pullback.snd u.1 (L.one (𝟙 (Spec (CommRingCat.of R)))).1)),
        ((e t y : {x : SchemeHomOver t g // _}) : SchemeHomOver t g).1 =
          y.1 ≫ pullback.fst u.1 (L.one (𝟙 (Spec (CommRingCat.of R)))).1 := by
  refine ⟨fun {T} t =>
    { toFun := fun y => ⟨⟨y.1 ≫ pullback.fst u.1 (L.one (𝟙 (Spec (CommRingCat.of R)))).1, by
          have h1 : pullback.fst u.1 (L.one (𝟙 (Spec (CommRingCat.of R)))).1 ≫ g =
              pullback.fst u.1 (L.one (𝟙 (Spec (CommRingCat.of R)))).1 ≫ u.1 ≫ f := by rw [u.2]
          rw [Category.assoc, h1, ← Category.assoc (pullback.fst _ _), pullback.condition,
            Category.assoc, (L.one (𝟙 (Spec (CommRingCat.of R)))).2, Category.comp_id, y.2]⟩, by
          apply Subtype.ext
          rw [NeronModelInfra.schemeHomOverComp_coe, one_coe_eq_comp_one L t, Category.assoc,
            pullback.condition, ← Category.assoc, y.2]⟩
      invFun := fun x => ⟨pullback.lift x.1.1 t (by
          have hx := congrArg Subtype.val x.2
          rw [NeronModelInfra.schemeHomOverComp_coe, one_coe_eq_comp_one L t] at hx
          exact hx), pullback.lift_snd _ _ _⟩
      left_inv := fun y => by
        apply Subtype.ext
        apply pullback.hom_ext
        · exact pullback.lift_fst _ _ _
        · rw [pullback.lift_snd]; exact y.2.symm
      right_inv := fun x => by
        apply Subtype.ext; apply Subtype.ext
        exact pullback.lift_fst _ _ _ }, fun {T} t y => rfl⟩

end Hom

end S17Glue

theorem solution
    {R : Type u} [CommRing R]
    {B : Scheme.{u}} {g : B ⟶ Spec (CommRingCat.of R)}
    {J : Scheme.{u}} {f : J ⟶ Spec (CommRingCat.of R)} (L : RelativeGroupLaw R f)
    (u : SchemeHomOver g f) :
    ∃ e : ∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R)),
        SchemeHomOver t (pullback.snd u.1 (L.one (𝟙 (Spec (CommRingCat.of R)))).1) ≃
          {x : SchemeHomOver t g // NeronModelInfra.schemeHomOverComp x u = L.one t},
      ∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R))
        (y : SchemeHomOver t (pullback.snd u.1 (L.one (𝟙 (Spec (CommRingCat.of R)))).1)),
        ((e t y : {x : SchemeHomOver t g // _}) : SchemeHomOver t g).1 =
          y.1 ≫ pullback.fst u.1 (L.one (𝟙 (Spec (CommRingCat.of R)))).1 :=
  S17Glue.exists_schemeHomOver_pullback_unit_equiv_ker L u
