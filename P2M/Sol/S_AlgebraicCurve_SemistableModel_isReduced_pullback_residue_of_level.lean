module
public import Definitions.Def_AlgebraicCurve_SemistableCharts
public import Definitions.Def_AlgebraicCurve_IsCurveOver
public import Definitions.Def_AlgebraicCurve_SemistableModel

public import Theorems.Thm_AlgebraicGeometry_isReduced_pullback_residue_of_forall_isReduced_stalk_quotient
public import Theorems.Thm_AlgebraicGeometry_exists_iso_pullback_residue_of_iso_pullback
public import Theorems.Thm_AlgebraicCurve_SemistableModel_isReduced_stalk_quotient_maximalIdeal_of_base_eq_closedPoint
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicCurve_SemistableModel_isReduced_pullback_residue_of_level

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry AlgebraicCurve

universe u u'

theorem solution
    {L : Type u} [Field L] [IsAlgClosed L] {A : ValuationSubring L}
    {F : Type u'} [Field F] [Algebra L F]
    {ιV ιE : Type*} {Fbar : ιV → Type*} [∀ i, Field (Fbar i)] [∀ i, Algebra (IsLocalRing.ResidueField A) (Fbar i)]
    {C : ∀ i, ComponentChart A F (Fbar i)} {An : ιE → Annulus A F} {src tgt : ιE → ιV}
    {xs : ∀ e, Place (IsLocalRing.ResidueField A) (Fbar (src e))}
    {xt : ∀ e, Place (IsLocalRing.ResidueField A) (Fbar (tgt e))}
    (M : SemistableModel A F Fbar C An src tgt xs xt)
    (A₁ : Type u) [CommRing A₁] [IsLocalRing A₁] (ι₁ : A₁ →+* A) [IsLocalHom ι₁]
    (hres₁ : Function.Surjective ((IsLocalRing.residue A).comp ι₁))
    (X₁ : Scheme.{u}) (f₁ : X₁ ⟶ Spec (CommRingCat.of A₁))
    (e₁ : M.X ≅ pullback f₁ (Spec.map (CommRingCat.ofHom ι₁)))
    (he₁ : e₁.hom ≫ pullback.snd f₁ (Spec.map (CommRingCat.ofHom ι₁)) = M.toBase) :
    IsReduced (pullback f₁ (Spec.map (CommRingCat.ofHom (IsLocalRing.residue A₁)))) := by
  have h1 : IsReduced (pullback M.toBase (Spec.map (CommRingCat.ofHom (IsLocalRing.residue ↥A)))) :=
    AlgebraicGeometry.isReduced_pullback_residue_of_forall_isReduced_stalk_quotient M.toBase
      (fun x hx => AlgebraicCurve.SemistableModel.isReduced_stalk_quotient_maximalIdeal_of_base_eq_closedPoint M x hx)
  obtain ⟨ρ, -⟩ := AlgebraicGeometry.exists_iso_pullback_residue_of_iso_pullback ι₁ hres₁ M.toBase f₁ e₁ he₁
  exact isReduced_of_isOpenImmersion ρ.inv
