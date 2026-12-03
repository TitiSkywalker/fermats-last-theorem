import Mathlib.Algebra.Azumaya.Basic
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.GroupTheory.MonoidLocalization.Order
import Mathlib.LinearAlgebra.Matrix.Nonsingular
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.NumberField.Cyclotomic.Ideal
import Mathlib.Order.Extension.Well
import Mathlib.Order.Grade
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.TotallySplit
import Mathlib
import Definitions.Def_AlgebraicCurve_SemistableModel
import Definitions.Def_AlgebraicCurve_RegularProlongation
import Definitions.Def_AlgebraicCurve_IsCurveOver
import P2M.Util
namespace P2MW.S_AlgebraicCurve_exists_formallySmooth_isLocalizationAtPrime_localRing_of_mem_smoothLocus

set_option autoImplicit false

open AlgebraicCurve IsLocalRing CategoryTheory AlgebraicGeometry

namespace M3aGlue

section Transport

variable {F : Type} [Field F] {X : Scheme.{0}} [IsIntegral X] (φ : F ≃+* X.functionField)

noncomputable def locHom (z : X) : X.presheaf.stalk z →+* F :=
  (φ.symm : X.functionField ≃+* F).toRingHom.comp (algebraMap (X.presheaf.stalk z) X.functionField)

theorem locHom_apply (z : X) (s : X.presheaf.stalk z) :
    locHom φ z s = φ.symm (algebraMap (X.presheaf.stalk z) X.functionField s) := rfl

theorem locHom_injective (z : X) : Function.Injective (locHom φ z) :=
  φ.symm.injective.comp (IsFractionRing.injective (X.presheaf.stalk z) X.functionField)

noncomputable def locEquiv (z : X) : X.presheaf.stalk z ≃+* ↥(SemistableModel.localRing X φ z) :=
  RingEquiv.ofBijective (locHom φ z).rangeRestrict
    ⟨fun a b h => locHom_injective φ z (congrArg Subtype.val h), (locHom φ z).rangeRestrict_surjective⟩

@[scoped simp] theorem coe_locEquiv (z : X) (s : X.presheaf.stalk z) :
    ((locEquiv φ z s : ↥(SemistableModel.localRing X φ z)) : F) = locHom φ z s := rfl

end Transport

end M3aGlue
p2m_reactivate "P2MW.S_AlgebraicCurve_exists_formallySmooth_isLocalizationAtPrime_localRing_of_mem_smoothLocus.M3aGlue"

namespace M3aGlue

theorem algebraMap_germ_appTop {R : Type} [CommRing R] {X : Scheme.{0}} [IsIntegral X]
    (f : X ⟶ Spec (CommRingCat.of R)) (y : X) (a : R) :
    algebraMap (X.presheaf.stalk y) X.functionField
      ((X.presheaf.germ ⊤ y trivial).hom (f.appTop.hom ((Scheme.ΓSpecIso (CommRingCat.of R)).inv a))) =
    SemistableModel.baseToFunctionField f a := by
  unfold SemistableModel.baseToFunctionField
  rw [RingHom.comp_apply, RingHom.comp_apply, RingHom.algebraMap_toAlgebra, ← CommRingCat.comp_apply,
    TopCat.Presheaf.germ_stalkSpecializes]

theorem isUnit_germ_appTop_iff {R : Type} [CommRing R] {X : Scheme.{0}}
    (f : X ⟶ Spec (CommRingCat.of R)) (y : X) (a : R) :
    IsUnit ((X.presheaf.germ ⊤ y trivial).hom (f.appTop.hom ((Scheme.ΓSpecIso (CommRingCat.of R)).inv a))) ↔
      a ∉ (f.base y).asIdeal := by

  have h1 : (X.presheaf.germ ⊤ y trivial).hom (f.appTop.hom ((Scheme.ΓSpecIso (CommRingCat.of R)).inv a)) =
      (f.stalkMap y).hom (((Spec (CommRingCat.of R)).presheaf.germ ⊤ (f.base y) trivial).hom
        ((Scheme.ΓSpecIso (CommRingCat.of R)).inv a)) := by
    have h := Scheme.Hom.germ_stalkMap f ⊤ y trivial
    have h' := congrArg (fun g => g.hom ((Scheme.ΓSpecIso (CommRingCat.of R)).inv a)) h
    simp only [CommRingCat.hom_comp, RingHom.comp_apply] at h'
    exact h'.symm
  have h2 : ((Spec (CommRingCat.of R)).presheaf.germ ⊤ (f.base y) trivial).hom
      ((Scheme.ΓSpecIso (CommRingCat.of R)).inv a) = (StructureSheaf.toStalk R (f.base y)).hom a := by
    have h := congrArg (fun g => g.hom a) (StructureSheaf.algebraMap_germ (R := R) ⊤ (f.base y) trivial)
    simp only [CommRingCat.hom_comp, RingHom.comp_apply] at h
    rw [Scheme.ΓSpecIso_inv]
    exact h
  rw [h1, h2]

  have hloc : IsLocalHom (f.stalkMap y).hom :=
    Scheme.Hom.instIsLocalHomCarrierStalkCommRingCatPresheafCoeContinuousMapCarrierCarrierHomTopCatBaseRingHomHomStalkMap f y
  have h3 : IsUnit ((f.stalkMap y).hom ((StructureSheaf.toStalk R (f.base y)).hom a)) ↔
      IsUnit ((StructureSheaf.toStalk R (f.base y)).hom a) :=
    ⟨fun hu => hloc.map_nonunit _ hu, fun hu => hu.map _⟩
  rw [h3, ← StructureSheaf.stalkAlgebra_map]

  have h4 : algebraMap R ((Spec.structureSheaf R).presheaf.stalk (f.base y)) a =
      StructureSheaf.stalkIso R (f.base y) (algebraMap R (Localization.AtPrime (f.base y).asIdeal) a) :=
    ((StructureSheaf.stalkIso R (f.base y)).commutes a).symm
  rw [h4]
  have h5 : IsUnit (StructureSheaf.stalkIso R (f.base y) (algebraMap R (Localization.AtPrime (f.base y).asIdeal) a)) ↔
      IsUnit (algebraMap R (Localization.AtPrime (f.base y).asIdeal) a) :=
    ⟨fun hu => by simpa using hu.map (StructureSheaf.stalkIso R (f.base y)).symm, fun hu => hu.map _⟩
  rw [h5, IsLocalization.AtPrime.isUnit_to_map_iff (Localization.AtPrime (f.base y).asIdeal) (f.base y).asIdeal]
  rfl

end M3aGlue
p2m_reactivate "P2MW.S_AlgebraicCurve_exists_formallySmooth_isLocalizationAtPrime_localRing_of_mem_smoothLocus.M3aGlue"

section MainBSM

open M3aGlue

theorem solution
    {L : Type} [Field L] [IsAlgClosed L] (A : ValuationSubring L)
    (hrk : ∀ a b : ↥A, a ∈ maximalIdeal ↥A → b ≠ 0 → ∃ n : ℕ, b ∣ a ^ n)
    (hA : (A : Set L) ≠ Set.univ)
    [HenselianLocalRing ↥A]
    {F : Type} [Field F] [Algebra L F] [IsCurveOver L F] [Algebra.EssFiniteType L F]
    (X : Scheme.{0}) (toBase : X ⟶ Spec (CommRingCat.of ↥A))
    [IsIntegral X] [IsProper toBase] [Flat toBase] [LocallyOfFinitePresentation toBase]
    (φ : F ≃+* X.functionField)
    (hφ : ∀ a : ↥A, φ (algebraMap L F (a : L)) = SemistableModel.baseToFunctionField toBase a)
    (x : X) (hx : toBase.base x = closedPoint ↥A) (hxc : ∀ y : X, x ⤳ y → y = x) (hxs : x ∈ toBase.smoothLocus)
    (η : X) (hηx : η ⤳ x) (hne : η ≠ x) (hη : toBase.base η = closedPoint ↥A)
    {Fbar : Type} [Field Fbar] [Algebra (ResidueField ↥A) Fbar]
    (R : RegularProlongation A F Fbar)
    (hR : R.integers.toSubring = SemistableModel.localRing X φ η) :
    let S : Subring F := SemistableModel.localRing X φ x
    ∃ (ι : ↥A →+* ↥S) (_ : ∀ a : ↥A, ((ι a : ↥S) : F) = algebraMap L F (a : L))
      (B : Type) (_ : CommRing B) (_ : Algebra ↥A B) (_ : Algebra B ↥S) (𝔫 : Ideal B) (_ : 𝔫.IsPrime),
      letI : Algebra ↥A ↥S := ι.toAlgebra
      Algebra.FinitePresentation ↥A B ∧ Algebra.FormallySmooth ↥A B ∧ 𝔫.comap (algebraMap ↥A B) = maximalIdeal ↥A ∧
      IsScalarTower ↥A B ↥S ∧ IsLocalization.AtPrime ↥S 𝔫 ∧ Module.Flat ↥A ↥S := by
  intro S
  classical

  have hφ' : ∀ a : ↥A, φ.symm (SemistableModel.baseToFunctionField toBase a) = algebraMap L F (a : L) := fun a => by
    rw [← hφ, RingEquiv.symm_apply_apply]
  let cstHom : ∀ z : X, ↥A →+* X.presheaf.stalk z := fun z =>
    (X.presheaf.germ ⊤ z trivial).hom.comp (toBase.appTop.hom.comp (Scheme.ΓSpecIso (CommRingCat.of ↥A)).inv.hom)
  have hcst : ∀ (z : X) (a : ↥A), locHom φ z (cstHom z a) = algebraMap L F (a : L) := fun z a => by
    rw [locHom_apply]
    change φ.symm (algebraMap _ _ ((X.presheaf.germ ⊤ z trivial).hom
      (toBase.appTop.hom ((Scheme.ΓSpecIso (CommRingCat.of ↥A)).inv a)))) = _
    rw [algebraMap_germ_appTop toBase z a, hφ']
  have hcstU : ∀ (z : X) (a : ↥A), IsUnit (cstHom z a) ↔ a ∉ (toBase.base z).asIdeal := fun z a => by
    change IsUnit ((X.presheaf.germ ⊤ z trivial).hom
      (toBase.appTop.hom ((Scheme.ΓSpecIso (CommRingCat.of ↥A)).inv a))) ↔ _
    exact isUnit_germ_appTop_iff toBase z a

  let ι : ↥A →+* ↥S := (locEquiv φ x).toRingHom.comp (cstHom x)
  have hι : ∀ a : ↥A, ((ι a : ↥S) : F) = algebraMap L F (a : L) := fun a => hcst x a

  obtain ⟨U, hUaff, V, hV, hVU, hxV, hsmooth⟩ :=
    exists_smooth_of_formallySmooth_stalk toBase x (Scheme.Hom.mem_smoothLocus.1 hxs)

  have hUtop : U = ⊤ := by
    apply eq_top_iff.2
    intro p _
    have hxU : toBase.base x ∈ U := hVU hxV
    rw [hx] at hxU
    have hsp : p ⤳ closedPoint ↥A :=
      (PrimeSpectrum.le_iff_specializes p (closedPoint ↥A)).1 (IsLocalRing.le_maximalIdeal p.isPrime.ne_top)
    exact hsp.mem_open U.2 hxU
  subst hUtop
  let fAB : ↥A →+* Γ(X, V) := (toBase.appLE ⊤ V hVU).hom.comp (Scheme.ΓSpecIso (CommRingCat.of ↥A)).inv.hom
  letI algAB : Algebra ↥A Γ(X, V) := fAB.toAlgebra
  let gBS : Γ(X, V) →+* ↥S := (locEquiv φ x).toRingHom.comp (X.presheaf.germ V x hxV).hom
  letI algBS : Algebra Γ(X, V) ↥S := gBS.toAlgebra
  let 𝔫 : Ideal Γ(X, V) := (hV.primeIdealOf ⟨x, hxV⟩).asIdeal
  have hgerm : ∀ a : ↥A, (X.presheaf.germ V x hxV).hom (fAB a) = cstHom x a := by
    intro a
    change (X.presheaf.germ V x hxV).hom ((X.presheaf.map (homOfLE hVU).op).hom
      (toBase.app ⊤ ((Scheme.ΓSpecIso (CommRingCat.of ↥A)).inv a))) = _
    rw [← CommRingCat.comp_apply, TopCat.Presheaf.germ_res]
    rfl
  letI algBst : Algebra Γ(X, V) (X.presheaf.stalk x) := TopCat.Presheaf.algebra_section_stalk X.presheaf ⟨x, hxV⟩
  have hloc0 : IsLocalization.AtPrime (X.presheaf.stalk x) 𝔫 := hV.isLocalization_stalk ⟨x, hxV⟩
  let e : X.presheaf.stalk x ≃ₐ[Γ(X, V)] ↥S :=
    AlgEquiv.ofRingEquiv (f := locEquiv φ x) (fun b => rfl)
  have hloc : @IsLocalization.AtPrime _ _ ↥S _ algBS 𝔫 (hV.primeIdealOf ⟨x, hxV⟩).isPrime :=
    IsLocalization.isLocalization_of_algEquiv 𝔫.primeCompl e
  letI : Algebra ↥A ↥S := ι.toAlgebra
  have htower : IsScalarTower ↥A Γ(X, V) ↥S := by
    refine IsScalarTower.of_algebraMap_eq fun a => ?_
    change ι a = gBS (fAB a)
    change (locEquiv φ x) (cstHom x a) = (locEquiv φ x) ((X.presheaf.germ V x hxV).hom (fAB a))
    rw [hgerm]
  have hsm : fAB.Smooth :=
    RingHom.Smooth.comp (RingHom.Smooth.of_bijective (Scheme.ΓSpecIso (CommRingCat.of ↥A)).symm.commRingCatIsoToRingEquiv.bijective) hsmooth
  refine ⟨ι, hι, Γ(X, V), inferInstance, algAB, algBS, 𝔫, (hV.primeIdealOf ⟨x, hxV⟩).isPrime, ?_, ?_, ?_, htower, hloc, ?_⟩
  · exact hsm.finitePresentation
  · exact hsm.formallySmooth
  ·
    apply le_antisymm
    · exact IsLocalRing.le_maximalIdeal (Ideal.IsPrime.ne_top (Ideal.comap_isPrime _ _))
    · intro a ha
      rw [Ideal.mem_comap]
      change fAB a ∈ 𝔫
      rw [← IsLocalization.AtPrime.to_map_mem_maximal_iff (X.presheaf.stalk x) 𝔫 (fAB a)]
      change (X.presheaf.germ V x hxV).hom (fAB a) ∈ maximalIdeal _
      rw [hgerm]
      intro hu
      exact ((hcstU x a).1 hu) (by rw [hx]; exact ha)
  ·
    haveI : Module.Flat ↥A Γ(X, V) := by
      have h1 : (toBase.appLE ⊤ V hVU).hom.Flat :=
        HasRingHomProperty.appLE @Flat toBase inferInstance ⟨⊤, isAffineOpen_top _⟩ ⟨V, hV⟩ hVU
      have h2 : (Scheme.ΓSpecIso (CommRingCat.of ↥A)).inv.hom.Flat :=
        RingHom.Flat.of_bijective (Scheme.ΓSpecIso (CommRingCat.of ↥A)).symm.commRingCatIsoToRingEquiv.bijective
      exact h2.comp h1
    haveI : Module.Flat Γ(X, V) ↥S := IsLocalization.flat ↥S 𝔫.primeCompl
    exact Module.Flat.trans ↥A Γ(X, V) ↥S

end MainBSM
p2m_reactivate "P2MW.S_AlgebraicCurve_exists_formallySmooth_isLocalizationAtPrime_localRing_of_mem_smoothLocus.M3aGlue"
