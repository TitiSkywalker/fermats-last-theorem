module
public import Mathlib
public import Definitions.Def_AlgebraicCurve_SemistableModel
public import Definitions.Def_AlgebraicCurve_RegularProlongation
public import Definitions.Def_AlgebraicCurve_IsCurveOver
public import Theorems.Thm_AlgebraicCurve_SemistableModel_isPrincipalIdealRing_stalk_quotient_map_maximalIdeal_of_mem_smoothLocus
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicCurve_exists_maximalIdeal_localRing_eq_map_sup_span_of_ord_eq_one_of_mem_smoothLocus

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
p2m_reactivate "P2MW.S_AlgebraicCurve_exists_maximalIdeal_localRing_eq_map_sup_span_of_ord_eq_one_of_mem_smoothLocus.M3aGlue"

namespace M3aGlue

theorem algebraMap_germ_appTop {R : Type} [CommRing R] {X : Scheme.{0}} [IsIntegral X]
    (f : X ⟶ Spec (CommRingCat.of R)) (y : X) (a : R) :
    algebraMap (X.presheaf.stalk y) X.functionField
      ((X.presheaf.germ ⊤ y trivial).hom (f.appTop.hom ((Scheme.ΓSpecIso (CommRingCat.of R)).inv a))) =
    SemistableModel.baseToFunctionField f a := by
  unfold SemistableModel.baseToFunctionField
  rw [RingHom.comp_apply, RingHom.comp_apply, RingHom.algebraMap_toAlgebra, ← CommRingCat.comp_apply,
    TopCat.Presheaf.germ_stalkSpecializes]

end M3aGlue
p2m_reactivate "P2MW.S_AlgebraicCurve_exists_maximalIdeal_localRing_eq_map_sup_span_of_ord_eq_one_of_mem_smoothLocus.M3aGlue"

section MainCX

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
    (∀ a : ↥A, algebraMap L F (a : L) ∈ S) →
    ∀ (Q : Place (ResidueField ↥A) Fbar), Q.IsRational →
      (∀ f : ↥S, ∃ hR : (f : F) ∈ R.integers, R.residue ⟨(f : F), hR⟩ ∈ Q.toValuationSubring) →
      (∀ (f : ↥S) (hR : (f : F) ∈ R.integers),
        IsUnit f ↔ Q.ord (R.residue ⟨(f : F), hR⟩) = 0 ∧ R.residue ⟨(f : F), hR⟩ ≠ 0) →
      ∀ (T : ↥S), (∃ hR : (T : F) ∈ R.integers, Q.ord (R.residue ⟨(T : F), hR⟩) = 1) →
      ∃ (ι : ↥A →+* ↥S) (_ : ∀ a : ↥A, ((ι a : ↥S) : F) = algebraMap L F (a : L)) (_ : IsLocalRing ↥S),
        maximalIdeal ↥S = (maximalIdeal ↥A).map ι ⊔ Ideal.span {T} ∧
        T ∉ (maximalIdeal ↥A).map ι ∧
        Function.Surjective ((IsLocalRing.residue ↥S).comp ι) := by
  intro S hconstS Q hQrat hRES hUNITS T hT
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
  let ι : ↥A →+* ↥S := (locEquiv φ x).toRingHom.comp (cstHom x)
  have hι : ∀ a : ↥A, ((ι a : ↥S) : F) = algebraMap L F (a : L) := fun a => hcst x a
  haveI hlocS : IsLocalRing ↥S := IsLocalRing.of_surjective' (locEquiv φ x).toRingHom (locEquiv φ x).surjective

  obtain ⟨hD, hPIR, hnf, hrat⟩ :=
    AlgebraicCurve.SemistableModel.isPrincipalIdealRing_stalk_quotient_map_maximalIdeal_of_mem_smoothLocus
      A X toBase φ hφ x hx hxc hxs
  set J : Ideal ↥S := (maximalIdeal ↥A).map ι with hJdef
  have hIJ : J = ((maximalIdeal ↥A).map (cstHom x)).map ((locEquiv φ x : X.presheaf.stalk x ≃+* ↥S) : X.presheaf.stalk x →+* ↥S) := by
    rw [hJdef, Ideal.map_map]; rfl
  let qe := Ideal.quotientEquiv _ J (locEquiv φ x) hIJ
  haveI : IsDomain (↥S ⧸ J) := Function.Injective.isDomain qe.symm.toRingHom qe.symm.injective
  haveI : IsPrincipalIdealRing (↥S ⧸ J) := IsPrincipalIdealRing.of_surjective qe.toRingHom qe.surjective
  have hnf' : ¬ IsField (↥S ⧸ J) := fun hf => hnf (MulEquiv.isField hf qe.toMulEquiv)
  haveI : IsLocalRing (↥S ⧸ J) := IsLocalRing.of_surjective' (Ideal.Quotient.mk J) Ideal.Quotient.mk_surjective
  haveI hmkloc : IsLocalHom (Ideal.Quotient.mk J) := IsLocalHom.of_surjective _ Ideal.Quotient.mk_surjective
  haveI : IsDiscreteValuationRing (↥S ⧸ J) :=
    { not_a_field' := by rwa [ne_eq, ← IsLocalRing.isField_iff_maximalIdeal_eq] }

  have hSR : ∀ f : ↥S, (f : F) ∈ R.integers := fun f => (hRES f).1
  let ρ : ↥S →+* Fbar := R.residue.comp
    { toFun := fun f => ⟨(f : F), hSR f⟩, map_one' := rfl, map_mul' := fun _ _ => rfl,
      map_zero' := rfl, map_add' := fun _ _ => rfl }
  have hρ : ∀ f : ↥S, ρ f = R.residue ⟨(f : F), hSR f⟩ := fun f => rfl
  have hρι : ∀ a : ↥A, ρ (ι a) = algebraMap (ResidueField ↥A) Fbar (IsLocalRing.residue ↥A a) := by
    intro a
    rw [hρ]
    have : (⟨((ι a : ↥S) : F), hSR (ι a)⟩ : ↥R.integers) =
        ⟨algebraMap L F (a : L), (R.algebraMap_mem_iff (a : L)).mpr a.2⟩ := Subtype.ext (hι a)
    rw [this, R.residue_algebraMap]
  have hJker : ∀ s ∈ J, ρ s = 0 := by
    intro s hs
    rw [hJdef] at hs
    refine Submodule.span_induction (p := fun s _ => ρ s = 0) ?_ ?_ ?_ ?_ hs
    · rintro s ⟨a, ha, rfl⟩
      rw [hρι, (IsLocalRing.residue_eq_zero_iff _).2 ha, map_zero]
    · exact map_zero ρ
    · intro a b _ _ ha hb; rw [map_add, ha, hb, add_zero]
    · intro r s _ hs; rw [smul_eq_mul, map_mul, hs, mul_zero]
  let ρbar : (↥S ⧸ J) →+* Fbar := Ideal.Quotient.lift J ρ hJker
  have hρbar : ∀ s : ↥S, ρbar (Ideal.Quotient.mk J s) = ρ s := fun s => rfl

  obtain ⟨hTR, hT1⟩ := hT
  have hTR' : (⟨(T : F), hTR⟩ : ↥R.integers) = ⟨(T : F), hSR T⟩ := rfl
  have hresT : R.residue ⟨(T : F), hSR T⟩ ≠ 0 := by
    intro h0
    rw [← hTR', h0, Place.ord_zero] at hT1
    exact zero_ne_one hT1
  have hTnu : ¬ IsUnit T := by
    intro hu
    have := ((hUNITS T (hSR T)).1 hu).1
    rw [hTR'] at hT1
    omega
  have hTbar0 : Ideal.Quotient.mk J T ≠ 0 := by
    intro h0
    apply hresT
    rw [← hρ, ← hρbar, h0, map_zero]
  have hTbarm : Ideal.Quotient.mk J T ∈ maximalIdeal (↥S ⧸ J) := map_nonunit (Ideal.Quotient.mk J) T hTnu

  have hinj : Function.Injective ρbar := by
    rw [RingHom.injective_iff_ker_eq_bot]
    by_contra hker
    haveI : (RingHom.ker ρbar).IsPrime := RingHom.ker_isPrime ρbar
    have hmax : RingHom.ker ρbar = maximalIdeal _ :=
      IsLocalRing.eq_maximalIdeal (Ideal.IsPrime.isMaximal inferInstance hker)
    have : Ideal.Quotient.mk J T ∈ RingHom.ker ρbar := hmax ▸ hTbarm
    rw [RingHom.mem_ker, hρbar, hρ] at this
    exact hresT this

  obtain ⟨ϖ, hϖ⟩ := IsDiscreteValuationRing.exists_irreducible (↥S ⧸ J)
  obtain ⟨k, u, hu⟩ := IsDiscreteValuationRing.associated_pow_irreducible hTbar0 hϖ

  obtain ⟨p, hp⟩ := Ideal.Quotient.mk_surjective ϖ
  obtain ⟨v, hv⟩ := Ideal.Quotient.mk_surjective (u : ↥S ⧸ J)
  have hϖ0 : ϖ ≠ 0 := hϖ.ne_zero
  have hpnu : ¬ IsUnit p := fun h => hϖ.not_isUnit (hp ▸ h.map (Ideal.Quotient.mk J))
  have hvu : IsUnit v := by
    by_contra h
    exact (map_nonunit (Ideal.Quotient.mk J) v h) (hv ▸ Units.isUnit u)
  have hordv : Q.ord (R.residue ⟨(v : F), hSR v⟩) = 0 := ((hUNITS v (hSR v)).1 hvu).1
  have hresv0 : R.residue ⟨(v : F), hSR v⟩ ≠ 0 := ((hUNITS v (hSR v)).1 hvu).2
  have hresp0 : R.residue ⟨(p : F), hSR p⟩ ≠ 0 := by
    intro h0
    apply hϖ0
    apply hinj
    rw [← hp, hρbar, hρ, h0, map_zero]
  have hordp : Q.ord (R.residue ⟨(p : F), hSR p⟩) ≠ 0 := fun h0 =>
    hpnu ((hUNITS p (hSR p)).2 ⟨h0, hresp0⟩)
  have hk : k = 1 := by
    have h := congrArg ρbar hu
    rw [map_mul, map_pow, ← hv, ← hp, hρbar, hρbar, hρbar, hρ, hρ, hρ] at h
    have h' := congrArg Q.ord h
    rw [Q.ord_mul hresT hresv0, ← zpow_natCast, Q.ord_zpow, hT1, hordv, add_zero] at h'

    have hk0 : (0 : ℤ) ≤ k := Int.natCast_nonneg k
    have := Int.eq_one_of_mul_eq_one_right hk0 h'.symm
    exact_mod_cast this
  have hassoc : Associated (Ideal.Quotient.mk J T) ϖ := by
    refine ⟨u, ?_⟩; rw [hu, hk, pow_one]
  have hmbar : maximalIdeal (↥S ⧸ J) = Ideal.span {Ideal.Quotient.mk J T} := by
    rw [hϖ.maximalIdeal_eq]
    exact (Ideal.span_singleton_eq_span_singleton.2 hassoc).symm

  refine ⟨ι, hι, hlocS, ?_, ?_, ?_⟩
  ·
    have hcomap : (maximalIdeal (↥S ⧸ J)).comap (Ideal.Quotient.mk J) = maximalIdeal ↥S := by
      ext s
      rw [Ideal.mem_comap, IsLocalRing.mem_maximalIdeal, IsLocalRing.mem_maximalIdeal, mem_nonunits_iff,
        mem_nonunits_iff]
      exact ⟨fun h hu => h (hu.map _), fun h => map_nonunit (Ideal.Quotient.mk J) s h⟩
    rw [← hcomap, hmbar, ← Set.image_singleton, ← Ideal.map_span, Ideal.comap_map_of_surjective _ Ideal.Quotient.mk_surjective,
      ← RingHom.ker_eq_comap_bot, Ideal.mk_ker, sup_comm]
  ·
    intro hTJ
    exact hTbar0 ((Ideal.Quotient.eq_zero_iff_mem).2 hTJ)
  ·
    intro r
    obtain ⟨s, rfl⟩ := IsLocalRing.residue_surjective r
    obtain ⟨b, rfl⟩ := (locEquiv φ x).surjective s
    obtain ⟨a, ha⟩ := hrat b
    refine ⟨a, ?_⟩
    change IsLocalRing.residue ↥S (ι a) = IsLocalRing.residue ↥S (locEquiv φ x b)
    have hι' : ι a = locEquiv φ x (cstHom x a) := rfl
    rw [hι', eq_comm, ← sub_eq_zero, ← map_sub, IsLocalRing.residue_eq_zero_iff, ← map_sub]
    intro hu
    exact ha (by have h__af := hu.map (locEquiv φ x).symm.toRingHom; simp at h__af; exact h__af)

end MainCX
p2m_reactivate "P2MW.S_AlgebraicCurve_exists_maximalIdeal_localRing_eq_map_sup_span_of_ord_eq_one_of_mem_smoothLocus.M3aGlue"
