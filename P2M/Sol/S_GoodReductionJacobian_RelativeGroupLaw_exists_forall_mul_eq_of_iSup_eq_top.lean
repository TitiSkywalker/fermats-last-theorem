module
public import Mathlib
public import Definitions.Def_AlgebraicGeometry_RelativeGroupLaw
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_GoodReductionJacobian_RelativeGroupLaw_exists_forall_mul_eq_of_iSup_eq_top

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra GoodReductionJacobian

universe u

namespace G2RglGlue

variable {R : Type u} [CommRing R] {A : Scheme.{u}} (f : A ⟶ Spec (CommRingCat.of R))

section Lift

theorem range_subset {W : (Spec (CommRingCat.of R)).Opens} {T : Scheme.{u}} {t : T ⟶ Spec (CommRingCat.of R)}
    {a : T ⟶ A} (ha : a ≫ f = t) (hW : ∀ p : ↥T, t.base p ∈ W) :
    Set.range a.base ⊆ Set.range (f ⁻¹ᵁ W).ι.base := by
  rw [Scheme.Opens.range_ι]
  rintro _ ⟨p, rfl⟩
  show f.base (a.base p) ∈ W
  rw [← Scheme.Hom.comp_apply, ha]
  exact hW p

noncomputable def liftW (W : (Spec (CommRingCat.of R)).Opens) {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R))
    (a : T ⟶ A) (ha : a ≫ f = t) (hW : ∀ p : ↥T, t.base p ∈ W) : T ⟶ (f ⁻¹ᵁ W : Scheme.{u}) :=
  IsOpenImmersion.lift (f ⁻¹ᵁ W).ι a (range_subset f ha hW)

@[scoped simp]
theorem liftW_ι (W : (Spec (CommRingCat.of R)).Opens) {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R))
    (a : T ⟶ A) (ha : a ≫ f = t) (hW : ∀ p : ↥T, t.base p ∈ W) :
    liftW f W t a ha hW ≫ (f ⁻¹ᵁ W).ι = a :=
  IsOpenImmersion.lift_fac _ _ _

noncomputable def liftPt (W : (Spec (CommRingCat.of R)).Opens) {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R))
    (a : T ⟶ A) (ha : a ≫ f = t) (hW : ∀ p : ↥T, t.base p ∈ W) : SchemeHomOver t ((f ⁻¹ᵁ W).ι ≫ f) :=
  ⟨liftW f W t a ha hW, by rw [← Category.assoc, liftW_ι, ha]⟩

@[scoped simp]
theorem liftPt_coe (W : (Spec (CommRingCat.of R)).Opens) {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R))
    (a : T ⟶ A) (ha : a ≫ f = t) (hW : ∀ p : ↥T, t.base p ∈ W) :
    (liftPt f W t a ha hW).1 = liftW f W t a ha hW := rfl

end Lift

section Local

variable {ι : Type u} (U : ι → (Spec (CommRingCat.of R)).Opens)
  (L : ∀ i, RelativeGroupLaw R ((f ⁻¹ᵁ U i).ι ≫ f))

variable (hagree : ∀ (i j : ι) {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R))
      (x y : SchemeHomOver t ((f ⁻¹ᵁ (U i ⊓ U j)).ι ≫ f)),
      ((L i).mul t
          ⟨x.1 ≫ A.homOfLE (f.preimage_mono inf_le_left), by
            rw [Category.assoc, ← Category.assoc (A.homOfLE _), Scheme.homOfLE_ι]; exact x.2⟩
          ⟨y.1 ≫ A.homOfLE (f.preimage_mono inf_le_left), by
            rw [Category.assoc, ← Category.assoc (A.homOfLE _), Scheme.homOfLE_ι]; exact y.2⟩).1 ≫ (f ⁻¹ᵁ U i).ι =
      ((L j).mul t
          ⟨x.1 ≫ A.homOfLE (f.preimage_mono inf_le_right), by
            rw [Category.assoc, ← Category.assoc (A.homOfLE _), Scheme.homOfLE_ι]; exact x.2⟩
          ⟨y.1 ≫ A.homOfLE (f.preimage_mono inf_le_right), by
            rw [Category.assoc, ← Category.assoc (A.homOfLE _), Scheme.homOfLE_ι]; exact y.2⟩).1 ≫ (f ⁻¹ᵁ U j).ι)

end Local

section Glue

variable {ι : Type u} (U : ι → (Spec (CommRingCat.of R)).Opens) (hU : ⨆ i, U i = ⊤)
  (L : ∀ i, RelativeGroupLaw R ((f ⁻¹ᵁ U i).ι ≫ f))

variable (hagree : ∀ (i j : ι) {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R))
      (x y : SchemeHomOver t ((f ⁻¹ᵁ (U i ⊓ U j)).ι ≫ f)),
      ((L i).mul t
          ⟨x.1 ≫ A.homOfLE (f.preimage_mono inf_le_left), by
            rw [Category.assoc, ← Category.assoc (A.homOfLE _), Scheme.homOfLE_ι]; exact x.2⟩
          ⟨y.1 ≫ A.homOfLE (f.preimage_mono inf_le_left), by
            rw [Category.assoc, ← Category.assoc (A.homOfLE _), Scheme.homOfLE_ι]; exact y.2⟩).1 ≫ (f ⁻¹ᵁ U i).ι =
      ((L j).mul t
          ⟨x.1 ≫ A.homOfLE (f.preimage_mono inf_le_right), by
            rw [Category.assoc, ← Category.assoc (A.homOfLE _), Scheme.homOfLE_ι]; exact x.2⟩
          ⟨y.1 ≫ A.homOfLE (f.preimage_mono inf_le_right), by
            rw [Category.assoc, ← Category.assoc (A.homOfLE _), Scheme.homOfLE_ι]; exact y.2⟩).1 ≫ (f ⁻¹ᵁ U j).ι)

end Glue

section Law

variable {ι : Type u} (U : ι → (Spec (CommRingCat.of R)).Opens) (hU : ⨆ i, U i = ⊤)
  (L : ∀ i, RelativeGroupLaw R ((f ⁻¹ᵁ U i).ι ≫ f))
  (hagree : ∀ (i j : ι) {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R))
      (x y : SchemeHomOver t ((f ⁻¹ᵁ (U i ⊓ U j)).ι ≫ f)),
      ((L i).mul t
          ⟨x.1 ≫ A.homOfLE (f.preimage_mono inf_le_left), by
            rw [Category.assoc, ← Category.assoc (A.homOfLE _), Scheme.homOfLE_ι]; exact x.2⟩
          ⟨y.1 ≫ A.homOfLE (f.preimage_mono inf_le_left), by
            rw [Category.assoc, ← Category.assoc (A.homOfLE _), Scheme.homOfLE_ι]; exact y.2⟩).1 ≫ (f ⁻¹ᵁ U i).ι =
      ((L j).mul t
          ⟨x.1 ≫ A.homOfLE (f.preimage_mono inf_le_right), by
            rw [Category.assoc, ← Category.assoc (A.homOfLE _), Scheme.homOfLE_ι]; exact x.2⟩
          ⟨y.1 ≫ A.homOfLE (f.preimage_mono inf_le_right), by
            rw [Category.assoc, ← Category.assoc (A.homOfLE _), Scheme.homOfLE_ι]; exact y.2⟩).1 ≫ (f ⁻¹ᵁ U j).ι)

end Law

end G2RglGlue
p2m_reactivate "P2MW.S_GoodReductionJacobian_RelativeGroupLaw_exists_forall_mul_eq_of_iSup_eq_top.G2RglGlue"

