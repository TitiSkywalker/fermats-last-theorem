import Mathlib.Algebra.Azumaya.Basic
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.LinearAlgebra.Matrix.Nonsingular
import Mathlib.ModelTheory.Order
import Mathlib.Order.Extension.Well
import Mathlib.Order.Grade
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.Tactic.ENatToNat
import Mathlib
import Definitions.Def_AlgebraicCurve_SemistableModel
import Definitions.Def_FreyPackage_GaloisRep
import P2M.Sol.S_AlgebraicGeometry_Scheme_exists_specializes_isLocalization_atPrime_stalk
import P2M.Sol.S_AlgebraicGeometry_isReduced_of_smooth_of_field

namespace P2MW.S_AlgebraicGeometry_isDiscreteValuationRing_stalk_of_mem_smoothLocus_of_forall_specializes_eq

set_option autoImplicit false

open AlgebraicCurve IsLocalRing CategoryTheory AlgebraicGeometry TensorProduct

namespace M3aGlue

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

namespace GD0

theorem smooth_fibre {A : Type} [CommRing A] (𝔪 : Ideal A) [h𝔪 : 𝔪.IsMaximal]
    {C : Type} [CommRing C] [Algebra A C] [Algebra.Smooth A C] :
    letI : Field (A ⧸ 𝔪) := Ideal.Quotient.field 𝔪
    Algebra.Smooth (A ⧸ 𝔪) (C ⧸ 𝔪.map (algebraMap A C)) := by
  letI : Field (A ⧸ 𝔪) := Ideal.Quotient.field 𝔪
  let e1 : (A ⧸ 𝔪) ⊗[A] C ≃+* C ⧸ 𝔪.map (algebraMap A C) :=
    (Algebra.TensorProduct.comm A (A ⧸ 𝔪) C).toRingEquiv.trans
      (Algebra.TensorProduct.quotIdealMapEquivTensorQuot C 𝔪).symm.toRingEquiv
  have he1 : ∀ t : A ⧸ 𝔪, e1 (algebraMap (A ⧸ 𝔪) ((A ⧸ 𝔪) ⊗[A] C) t) = algebraMap (A ⧸ 𝔪) (C ⧸ 𝔪.map (algebraMap A C)) t := by
    intro t
    obtain ⟨a, rfl⟩ := Ideal.Quotient.mk_surjective t
    show ((Algebra.TensorProduct.quotIdealMapEquivTensorQuot C 𝔪).symm
      ((Algebra.TensorProduct.comm A (A ⧸ 𝔪) C) (Ideal.Quotient.mk 𝔪 a ⊗ₜ[A] (1 : C)))) = _
    rw [Algebra.TensorProduct.comm_tmul, Algebra.TensorProduct.quotIdealMapEquivTensorQuot_symm_tmul, Algebra.smul_def, mul_one]
    rfl
  exact Algebra.Smooth.of_equiv (AlgEquiv.ofRingEquiv (f := e1) he1)

end GD0

section MainGD0

open M3aGlue

theorem solution
    (A₀ : Type) [CommRing A₀] [IsDomain A₀] [IsDiscreteValuationRing A₀]
    (ϖ₀ : A₀) (hϖ₀ : maximalIdeal A₀ = Ideal.span {ϖ₀})
    (X₀ : Scheme.{0}) (toBase₀ : X₀ ⟶ Spec (CommRingCat.of A₀))
    [IsIntegral X₀] [Flat toBase₀] [LocallyOfFinitePresentation toBase₀]
    (η₀ : X₀) (hη₀ : toBase₀.base η₀ = closedPoint A₀) (hsm : η₀ ∈ toBase₀.smoothLocus)
    (hgen : ∀ ζ : X₀, ζ ⤳ η₀ → toBase₀.base ζ = closedPoint A₀ → ζ = η₀) :
    IsDiscreteValuationRing (X₀.presheaf.stalk η₀) ∧
      maximalIdeal (X₀.presheaf.stalk η₀) =
        Ideal.span {(X₀.presheaf.germ ⊤ η₀ trivial).hom (toBase₀.appTop.hom ((Scheme.ΓSpecIso (CommRingCat.of A₀)).inv.hom ϖ₀))} := by
  classical

  have hϖ₀0 : ϖ₀ ≠ 0 := by
    intro h; apply IsDiscreteValuationRing.not_a_field A₀; rw [hϖ₀, h, Ideal.span_singleton_eq_bot]
  have hϖ₀m : ϖ₀ ∈ maximalIdeal A₀ := by rw [hϖ₀]; exact Ideal.mem_span_singleton_self ϖ₀
  let cst : ∀ z : X₀, A₀ → X₀.presheaf.stalk z := fun z a =>
    (X₀.presheaf.germ ⊤ z trivial).hom (toBase₀.appTop.hom ((Scheme.ΓSpecIso (CommRingCat.of A₀)).inv a))
  have hcstU : ∀ (z : X₀) (a : A₀), IsUnit (cst z a) ↔ a ∉ (toBase₀.base z).asIdeal := fun z a =>
    isUnit_germ_appTop_iff toBase₀ z a

  obtain ⟨U, hUaff, V, hV, hVU, hηV, hsmooth⟩ :=
    exists_smooth_of_formallySmooth_stalk toBase₀ η₀ (Scheme.Hom.mem_smoothLocus.1 hsm)
  have hUtop : U = ⊤ := by
    apply eq_top_iff.2
    intro p _
    have hxU : toBase₀.base η₀ ∈ U := hVU hηV
    rw [hη₀] at hxU
    have hsp : p ⤳ closedPoint A₀ :=
      (PrimeSpectrum.le_iff_specializes p (closedPoint A₀)).1 (IsLocalRing.le_maximalIdeal p.isPrime.ne_top)
    exact hsp.mem_open U.2 hxU
  subst hUtop
  let C : Type := Γ(X₀, V)
  let fAC : A₀ →+* C := (toBase₀.appLE ⊤ V hVU).hom.comp (Scheme.ΓSpecIso (CommRingCat.of A₀)).inv.hom
  letI algAC : Algebra A₀ C := fAC.toAlgebra
  have hsmAC : fAC.Smooth :=
    RingHom.Smooth.comp (RingHom.Smooth.of_bijective (Scheme.ΓSpecIso (CommRingCat.of A₀)).symm.commRingCatIsoToRingEquiv.bijective) hsmooth
  haveI : Algebra.Smooth A₀ C := hsmAC
  haveI : Algebra.FinitePresentation A₀ C := Algebra.Smooth.finitePresentation
  haveI : IsNoetherianRing C := Algebra.FiniteType.isNoetherianRing A₀ C

  let B : Type := X₀.presheaf.stalk η₀
  letI algCB : Algebra C B := (X₀.presheaf.germ V η₀ hηV).hom.toAlgebra
  let 𝔭 : Ideal C := (hV.primeIdealOf ⟨η₀, hηV⟩).asIdeal
  haveI hlocB : IsLocalization.AtPrime B 𝔭 := hV.isLocalization_stalk ⟨η₀, hηV⟩
  haveI : IsNoetherianRing B := IsLocalization.isNoetherianRing 𝔭.primeCompl B inferInstance
  letI algAB : Algebra A₀ B := ((algebraMap C B).comp fAC).toAlgebra
  haveI : IsScalarTower A₀ C B := IsScalarTower.of_algebraMap_eq (fun a => rfl)
  have hcV : ∀ a : A₀, algebraMap A₀ B a = cst η₀ a := fun a => by
    change (X₀.presheaf.germ V η₀ hηV).hom ((X₀.presheaf.map (homOfLE hVU).op).hom
      (toBase₀.app ⊤ ((Scheme.ΓSpecIso (CommRingCat.of A₀)).inv a))) = _
    rw [← CommRingCat.comp_apply, TopCat.Presheaf.germ_res]
    rfl

  have hflatAC : Module.Flat A₀ C := by
    have h1 : (toBase₀.appLE ⊤ V hVU).hom.Flat :=
      HasRingHomProperty.appLE @Flat toBase₀ inferInstance ⟨⊤, isAffineOpen_top _⟩ ⟨V, hV⟩ hVU
    have h2 : (Scheme.ΓSpecIso (CommRingCat.of A₀)).inv.hom.Flat :=
      RingHom.Flat.of_bijective (Scheme.ΓSpecIso (CommRingCat.of A₀)).symm.commRingCatIsoToRingEquiv.bijective
    exact h2.comp h1
  have htors : Submodule.torsion A₀ C = ⊥ := (Module.Flat.flat_iff_torsion_eq_bot_of_isBezout).1 hflatAC
  have hϖB : cst η₀ ϖ₀ ≠ 0 := by
    rw [← hcV]
    change algebraMap C B (fAC ϖ₀) ≠ 0
    intro h0
    obtain ⟨⟨s, hs⟩, hs0⟩ := (IsLocalization.map_eq_zero_iff 𝔭.primeCompl B (fAC ϖ₀)).1 h0
    have hst : (s : C) ∈ Submodule.torsion A₀ C := by
      refine ⟨⟨ϖ₀, mem_nonZeroDivisors_of_ne_zero hϖ₀0⟩, ?_⟩
      change ϖ₀ • s = 0
      rw [Algebra.smul_def, mul_comm]; exact hs0
    rw [htors] at hst
    exact hs ((Submodule.mem_bot A₀).1 hst ▸ Submodule.zero_mem 𝔭)

  have hPrimes : ∀ P : Ideal B, P.IsPrime → cst η₀ ϖ₀ ∈ P → P = maximalIdeal B := by
    intro P hP hϖP
    haveI := hP
    obtain ⟨ζ, hζ, hloc⟩ := AlgebraicGeometry.Scheme.exists_specializes_isLocalization_atPrime_stalk η₀ P
    have hPeq : (maximalIdeal (X₀.presheaf.stalk ζ)).comap (X₀.presheaf.stalkSpecializes hζ).hom = P := by
      letI instAlg : Algebra B (X₀.presheaf.stalk ζ) := (X₀.presheaf.stalkSpecializes hζ).hom.toAlgebra
      haveI : IsLocalization.AtPrime (X₀.presheaf.stalk ζ) P := hloc
      exact IsLocalization.AtPrime.under_maximalIdeal (X₀.presheaf.stalk ζ) P
    have h2 : (X₀.presheaf.stalkSpecializes hζ).hom (cst η₀ ϖ₀) = cst ζ ϖ₀ := by
      change (X₀.presheaf.germ ⊤ η₀ trivial ≫ X₀.presheaf.stalkSpecializes hζ).hom _ = _
      rw [TopCat.Presheaf.germ_stalkSpecializes]
    have hζsp : toBase₀.base ζ = closedPoint A₀ := by
      have h1 : cst ζ ϖ₀ ∈ maximalIdeal (X₀.presheaf.stalk ζ) := by
        rw [← h2, ← Ideal.mem_comap, hPeq]; exact hϖP
      have h3 : ϖ₀ ∈ (toBase₀.base ζ).asIdeal := by
        by_contra hn; exact h1 ((hcstU ζ ϖ₀).2 hn)
      apply PrimeSpectrum.ext
      exact IsLocalRing.eq_maximalIdeal
        (Ideal.IsPrime.isMaximal (toBase₀.base ζ).isPrime (fun h0 => hϖ₀0 (by rw [h0] at h3; exact h3)))
    have hζη : ζ = η₀ := hgen ζ hζ hζsp
    have key : ∀ (ζ' : X₀) (hζ' : ζ' ⤳ η₀), ζ' = η₀ →
        (maximalIdeal (X₀.presheaf.stalk ζ')).comap (X₀.presheaf.stalkSpecializes hζ').hom = maximalIdeal B := by
      rintro ζ' hζ' rfl
      rw [TopCat.Presheaf.stalkSpecializes_refl]
      exact Ideal.comap_id _
    rw [← hPeq, key ζ hζ hζη]

  set I : Ideal C := (maximalIdeal A₀).map (algebraMap A₀ C) with hIdef
  set J : Ideal B := I.map (algebraMap C B) with hJdef
  have hJ : J = Ideal.span {cst η₀ ϖ₀} := by
    rw [hJdef, hIdef, Ideal.map_map, ← IsScalarTower.algebraMap_eq, hϖ₀, Ideal.map_span, Set.image_singleton, hcV]

  letI : Field (A₀ ⧸ maximalIdeal A₀) := Ideal.Quotient.field _
  haveI hsmI : Algebra.Smooth (A₀ ⧸ maximalIdeal A₀) (C ⧸ I) := GD0.smooth_fibre (maximalIdeal A₀)
  haveI : _root_.IsReduced (C ⧸ I) := by
    have hs : (CommRingCat.ofHom (algebraMap (A₀ ⧸ maximalIdeal A₀) (C ⧸ I))).hom.Smooth :=
      RingHom.smooth_algebraMap.2 hsmI
    haveI : Smooth (Spec.map (CommRingCat.ofHom (algebraMap (A₀ ⧸ maximalIdeal A₀) (C ⧸ I)))) :=
      (HasRingHomProperty.Spec_iff (P := @Smooth)).2 hs
    have := AlgebraicGeometry.isReduced_of_smooth_of_field
      (Spec.map (CommRingCat.ofHom (algebraMap (A₀ ⧸ maximalIdeal A₀) (C ⧸ I))))
    exact (affine_isReduced_iff _).1 this
  haveI hlocQ : IsLocalization (Algebra.algebraMapSubmonoid (C ⧸ I) 𝔭.primeCompl) (B ⧸ J) := inferInstance
  haveI : _root_.IsReduced (B ⧸ J) :=
    isReduced_localizationPreserves (Algebra.algebraMapSubmonoid (C ⧸ I) 𝔭.primeCompl) (B ⧸ J) inferInstance

  have hJle : J ≤ maximalIdeal B := by
    rw [hJ, Ideal.span_le, Set.singleton_subset_iff]
    exact (IsLocalRing.mem_maximalIdeal _).2 (fun hu => (hcstU η₀ ϖ₀).1 hu (by rw [hη₀]; exact hϖ₀m))
  have hJne : J ≠ ⊤ := fun h => (maximalIdeal.isMaximal B).ne_top (top_le_iff.1 (h ▸ hJle))
  haveI : Nontrivial (B ⧸ J) := Ideal.Quotient.nontrivial_iff.2 hJne
  haveI : IsLocalRing (B ⧸ J) := IsLocalRing.of_surjective' (Ideal.Quotient.mk J) Ideal.Quotient.mk_surjective
  haveI : IsLocalHom (Ideal.Quotient.mk J) := IsLocalHom.of_surjective _ Ideal.Quotient.mk_surjective
  have hmax0 : maximalIdeal (B ⧸ J) = ⊥ := by
    refine le_bot_iff.1 fun x hx => ?_
    rw [Ideal.mem_bot]
    have hnil : IsNilpotent x := by
      rw [nilpotent_iff_mem_prime]
      intro Q hQ
      haveI := hQ
      have hQ' : (Q.comap (Ideal.Quotient.mk J)) = maximalIdeal B := by
        apply hPrimes _ (Ideal.comap_isPrime _ Q)
        rw [Ideal.mem_comap]
        have : Ideal.Quotient.mk J (cst η₀ ϖ₀) = 0 :=
          (Ideal.Quotient.eq_zero_iff_mem).2 (by rw [hJ]; exact Ideal.mem_span_singleton_self _)
        rw [this]; exact Q.zero_mem
      obtain ⟨b, rfl⟩ := Ideal.Quotient.mk_surjective x
      have hb : b ∈ maximalIdeal B := by
        refine (IsLocalRing.mem_maximalIdeal _).2 fun hu => ?_
        exact (IsLocalRing.mem_maximalIdeal _).1 hx (hu.map _)
      rw [← hQ'] at hb
      exact hb
    exact hnil.eq_zero
  have hfield : IsField (B ⧸ J) := (IsLocalRing.isField_iff_maximalIdeal_eq).2 hmax0
  have hJmax : J = maximalIdeal B := IsLocalRing.eq_maximalIdeal (Ideal.Quotient.maximal_of_isField J hfield)

  have h𝔪 : maximalIdeal B = Ideal.span {cst η₀ ϖ₀} := by rw [← hJmax, hJ]
  have hnf : ¬ IsField B := by
    intro h
    have := (IsLocalRing.isField_iff_maximalIdeal_eq).1 h
    rw [h𝔪, Ideal.span_singleton_eq_bot] at this
    exact hϖB this
  refine ⟨((IsDiscreteValuationRing.TFAE B hnf).out 0 4).2 (by rw [h𝔪]; infer_instance), h𝔪⟩

end MainGD0

end S_AlgebraicGeometry_isDiscreteValuationRing_stalk_of_mem_smoothLocus_of_forall_specializes_eq
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_isDiscreteValuationRing_stalk_of_mem_smoothLocus_of_forall_specializes_eq.lean
section
attribute [-instance] AlgebraicCurve.SemistableModel.Descent.commRing AlgebraicCurve.SemistableModel.Descent.isNoetherianRing AlgebraicCurve.SemistableModel.Descent.isProper₀ AlgebraicCurve.SemistableModel.Descent.isIntegral₀ AlgebraicCurve.SemistableModel.isProper AlgebraicCurve.SemistableModel.flat AlgebraicCurve.SemistableModel.Descent.henselianLocalRing AlgebraicCurve.SemistableModel.locallyOfFinitePresentation AlgebraicCurve.SemistableModel.Descent.isLocalHom AlgebraicCurve.SemistableModel.Descent.isAlgebraic AlgebraicCurve.SemistableModel.Descent.isAlgebraic_F₀ AlgebraicCurve.SemistableModel.Descent.locallyOfFinitePresentation₀ AlgebraicCurve.SemistableModel.isIntegral AlgebraicCurve.SemistableModel.Descent.flat₀ AlgebraicCurve.SemistableModel.isClosedImmersion_specMap_residue instDecEqAlgebraicClosureRat WeierstrassCurve.Affine.Point.instDistribMulActionAlgEquiv WeierstrassCurve.Affine.Point.instModuleZModTorsionBy WeierstrassCurve.Affine.Point.instSMulTorsionBy WeierstrassCurve.Affine.Point.instDistribMulActionTorsionBy WeierstrassCurve.Affine.Point.instSMulAlgEquiv WeierstrassCurve.Affine.Point.instSMulCommClassAlgEquivZModTorsionBy AlgebraicCurve.Place.instIsScalarTowerSubtypeMemValuationSubringToValuationSubring AlgebraicCurve.Divisor.instDistribMulActionAlgEquiv AlgebraicCurve.Place.instSMulAlgEquiv AlgebraicCurve.Place.instIsPrincipalIdealRingSubtypeMemValuationSubringToValuationSubring AlgebraicCurve.Place.instIsDiscreteValuationRingSubtypeMemValuationSubringToValuationSubring AlgebraicCurve.Pic0.instDistribMulActionAlgEquiv AlgebraicCurve.Place.instAlgebraSubtypeMemValuationSubringToValuationSubring AlgebraicCurve.Place.instMulActionAlgEquiv AlgebraicCurve.Pic0.instSMulAlgEquiv
attribute [-simp] AlgebraicCurve.SemistableModel.mk.injEq AlgebraicCurve.SemistableModel.mk.sizeOf_spec AlgebraicCurve.SemistableModel.Descent.mk.injEq AlgebraicCurve.SemistableModel.Descent.mk.sizeOf_spec AlgebraicCurve.ComponentChart.ofConstantReduction_integers AlgebraicCurve.ComponentChart.mk.sizeOf_spec AlgebraicCurve.ComponentChart.ofConstantReduction_placeMap AlgebraicCurve.ComponentChart.ofConstantReduction_nodes AlgebraicCurve.ComponentChart.mk.injEq AlgebraicCurve.ComponentChart.ofConstantReduction_dom AlgebraicCurve.Annulus.mk.sizeOf_spec AlgebraicCurve.Annulus.mk.injEq ModularCurve.FinitePlaceLift.traceHom_coe ModularCurve.FinitePlaceLift.mk.injEq ModularCurve.FinitePlaceLift.mk.sizeOf_spec WeierstrassCurve.reducePoint_zero FreyPackage.mk.sizeOf_spec FreyPackage.mk.injEq WeierstrassCurve.Affine.Point.galoisRep_apply WeierstrassCurve.Affine.Point.galoisRepModuleEnd_apply AlgebraicCurve.ConstantReduction.mk.injEq AlgebraicCurve.ConstantReduction.mk.sizeOf_spec AlgebraicCurve.ConstantReduction.divMap_apply AlgebraicCurve.ConstantReduction.coe_degZeroMap AlgebraicCurve.Place.mk.injEq AlgebraicCurve.Divisor.degree_single AlgebraicCurve.Divisor.smul_single AlgebraicCurve.Place.smul_toValuationSubring AlgebraicCurve.Place.heightOneSpectrum_asIdeal AlgebraicCurve.Place.coe_algebraMap AlgebraicCurve.Place.ord_one AlgebraicCurve.Place.coe_smulRingEquiv_apply AlgebraicCurve.Pic0.coe_degZeroSMulHom AlgebraicCurve.Place.deg_smul AlgebraicCurve.Pic0.mk_zero AlgebraicCurve.Place.mk.sizeOf_spec AlgebraicCurve.Divisor.degree_smul AlgebraicCurve.Pic0.mk_add AlgebraicCurve.Place.ord_zero AlgebraicCurve.Place.ofHeightOneSpectrum_toValuationSubring
attribute [-simp] AlgebraicCurve.Divisor.evalFun_zero AlgebraicCurve.Place.evalAt_one

set_option autoImplicit false

open IsLocalRing CategoryTheory AlgebraicGeometry

theorem AlgebraicGeometry.isDiscreteValuationRing_stalk_of_mem_smoothLocus_of_forall_specializes_eq
    (A₀ : Type) [CommRing A₀] [IsDomain A₀] [IsDiscreteValuationRing A₀]
    (ϖ₀ : A₀) (hϖ₀ : maximalIdeal A₀ = Ideal.span {ϖ₀})
    (X₀ : Scheme.{0}) (toBase₀ : X₀ ⟶ Spec (CommRingCat.of A₀))
    [IsIntegral X₀] [Flat toBase₀] [LocallyOfFinitePresentation toBase₀]
    (η₀ : X₀) (hη₀ : toBase₀.base η₀ = closedPoint A₀) (hsm : η₀ ∈ toBase₀.smoothLocus)
    (hgen : ∀ ζ : X₀, ζ ⤳ η₀ → toBase₀.base ζ = closedPoint A₀ → ζ = η₀) :
    IsDiscreteValuationRing (X₀.presheaf.stalk η₀) ∧
      maximalIdeal (X₀.presheaf.stalk η₀) =
        Ideal.span {(X₀.presheaf.germ ⊤ η₀ trivial).hom (toBase₀.appTop.hom ((Scheme.ΓSpecIso (CommRingCat.of A₀)).inv.hom ϖ₀))} := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_isDiscreteValuationRing_stalk_of_mem_smoothLocus_of_forall_specializes_eq.solution

end
