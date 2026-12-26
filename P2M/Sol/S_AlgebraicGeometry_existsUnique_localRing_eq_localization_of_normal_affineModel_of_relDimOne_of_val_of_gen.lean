module
public import Mathlib
public import Definitions.Def_AlgebraicCurve_SemistableModel
public import Theorems.Thm_AlgebraicGeometry_exists_localRing_eq_localization_of_normal_affineModel_of_map_maximalIdeal_le
public import Theorems.Thm_AlgebraicGeometry_mem_smoothLocus_iff_formallySmooth_of_ringEquiv_stalk
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_existsUnique_localRing_eq_localization_of_normal_affineModel_of_relDimOne_of_val_of_gen

set_option autoImplicit false

open CategoryTheory AlgebraicGeometry AlgebraicCurve IsLocalRing

namespace L1BLO

set_option maxHeartbeats 3200000 in

theorem eq_of_localRing_eq {O : Type} [CommRing O] {X : Scheme.{0}} [IsIntegral X]
    (f : X ⟶ Spec (CommRingCat.of O)) [IsSeparated f]
    {F : Type} [Field F] (φ : F ≃+* X.functionField) (x x' : X)
    (h : SemistableModel.localRing X φ x' = SemistableModel.localRing X φ x) : x' = x := by
  classical

  let ex : ∀ z : X, X.presheaf.stalk z →+* F := fun z =>
    (φ.symm : X.functionField ≃+* F).toRingHom.comp (algebraMap (X.presheaf.stalk z) X.functionField)
  have hmem : ∀ (z : X) (g : X.presheaf.stalk z), ex z g ∈ SemistableModel.localRing X φ z := fun z g => ⟨g, rfl⟩
  have hex_inj : ∀ z : X, Function.Injective (ex z) := fun z =>
    φ.symm.injective.comp (IsFractionRing.injective (X.presheaf.stalk z) X.functionField)
  let ψ : ∀ z : X, X.presheaf.stalk z →+* ↥(SemistableModel.localRing X φ z) := fun z => (ex z).codRestrict _ (hmem z)
  have hψbij : ∀ z : X, Function.Bijective (ψ z) := fun z =>
    ⟨fun a b hab => hex_inj z (congrArg Subtype.val hab), by rintro ⟨_, g, rfl⟩; exact ⟨g, rfl⟩⟩
  haveI hloc : ∀ z : X, IsLocalRing ↥(SemistableModel.localRing X φ z) := fun z =>
    IsLocalRing.of_surjective' (ψ z) (hψbij z).2

  let R : LocalSubring F := LocalSubring.mk (SemistableModel.localRing X φ x)
  obtain ⟨W, hW⟩ := R.exists_le_valuationSubring
  obtain ⟨hRW, hlocRW⟩ := LocalSubring.le_def.mp hW

  let V : ValuationSubring X.functionField := W.comap (φ.symm : X.functionField ≃+* F).toRingHom
  have hV : ∀ t : X.functionField, t ∈ V ↔ φ.symm t ∈ W := fun t => Iff.rfl

  have key : ∀ z : X, SemistableModel.localRing X φ z = SemistableModel.localRing X φ x →
      (∀ s : X.presheaf.stalk z, algebraMap (X.presheaf.stalk z) X.functionField s ∈ V) ∧
      (∀ s ∈ maximalIdeal (X.presheaf.stalk z),
        algebraMap (X.presheaf.stalk z) X.functionField s ∈ V.nonunits) := by
    intro z hz
    refine ⟨fun s => ?_, fun s hs => ?_⟩
    · rw [hV]
      apply hRW
      show ex z s ∈ SemistableModel.localRing X φ x
      rw [← hz]; exact hmem z s
    ·
      have hsR : ex z s ∈ SemistableModel.localRing X φ x := by rw [← hz]; exact hmem z s
      have hnu : (⟨ex z s, hsR⟩ : ↥(SemistableModel.localRing X φ x)) ∈ maximalIdeal _ := by
        rw [mem_maximalIdeal, mem_nonunits_iff]
        intro hu
        apply (mem_maximalIdeal _).mp hs
        have hu' : IsUnit (ψ z s) := by
          obtain ⟨u, hu1⟩ := hu.exists_right_inv
          have huz : (u : F) ∈ SemistableModel.localRing X φ z := by rw [hz]; exact u.2
          refine IsUnit.of_mul_eq_one (b := ⟨u, huz⟩) (Subtype.ext ?_)
          have := congrArg Subtype.val hu1
          exact this
        let e : X.presheaf.stalk z ≃+* ↥(SemistableModel.localRing X φ z) := RingEquiv.ofBijective (ψ z) (hψbij z)
        exact (isUnit_map_iff e s).mp hu'
      have hWmax : (⟨ex z s, hRW hsR⟩ : ↥W) ∈ maximalIdeal ↥W := by
        rw [mem_maximalIdeal, mem_nonunits_iff]
        intro hu
        have hu2 : IsUnit (Subring.inclusion hRW ⟨ex z s, hsR⟩) := hu
        exact ((mem_maximalIdeal _).mp hnu) (hlocRW.map_nonunit _ hu2)
      have hWnu : ex z s ∈ W.nonunits :=
        ValuationSubring.mem_nonunits_iff_exists_mem_maximalIdeal.mpr ⟨hRW hsR, hWmax⟩
      rw [ValuationSubring.mem_nonunits_iff_or] at hWnu ⊢
      rcases hWnu with h0 | hinv
      · left
        have : φ.symm (algebraMap (X.presheaf.stalk z) X.functionField s) = 0 := h0
        exact (map_eq_zero_iff (φ.symm : X.functionField ≃+* F) φ.symm.injective).mp this
      · right
        intro hmemV
        apply hinv
        have : φ.symm ((algebraMap (X.presheaf.stalk z) X.functionField s)⁻¹) ∈ W := hmemV
        rwa [map_inv₀] at this
  obtain ⟨h1, h1'⟩ := key x' h
  obtain ⟨h2, h2'⟩ := key x rfl
  exact AlgebraicGeometry.Scheme.eq_of_forall_mem_valuationSubring_of_isSeparated f V x' x h1 h1' h2 h2'

end L1BLO

open CategoryTheory AlgebraicGeometry AlgebraicCurve IsLocalRing

namespace L1BLO

theorem algebraMap_germ_appTop {R : Type} [CommRing R] {X : Scheme.{0}} [IsIntegral X]
    (f : X ⟶ Spec (CommRingCat.of R)) (y : X) (a : R) :
    algebraMap (X.presheaf.stalk y) X.functionField
      ((X.presheaf.germ ⊤ y trivial).hom (f.appTop.hom ((Scheme.ΓSpecIso (CommRingCat.of R)).inv a))) =
    SemistableModel.baseToFunctionField f a := by
  unfold SemistableModel.baseToFunctionField
  rw [RingHom.comp_apply, RingHom.comp_apply, RingHom.algebraMap_toAlgebra, ← CommRingCat.comp_apply,
    TopCat.Presheaf.germ_stalkSpecializes]

set_option maxHeartbeats 6400000 in
set_option synthInstance.maxHeartbeats 800000 in

theorem mem_smoothLocus_iff_of_localRing_eq
    {R : Type} [CommRing R] {X : Scheme.{0}} [IsIntegral X]
    (f : X ⟶ Spec (CommRingCat.of R)) [LocallyOfFinitePresentation f]
    {F : Type} [Field F] [Algebra R F] (φ : F ≃+* X.functionField)
    (hφ : ∀ a : R, φ (algebraMap R F a) = SemistableModel.baseToFunctionField f a)
    (B : Subalgebra R F) (𝔭 : Ideal ↥B) [𝔭.IsPrime] (x : X)
    (hx : ∀ g : F, g ∈ SemistableModel.localRing X φ x ↔ ∃ b c : ↥B, c ∉ 𝔭 ∧ g * (c : F) = (b : F)) :
    x ∈ f.smoothLocus ↔ (algebraMap R (Localization.AtPrime 𝔭)).FormallySmooth := by
  classical

  let ex : X.presheaf.stalk x →+* F :=
    (φ.symm : X.functionField ≃+* F).toRingHom.comp (algebraMap (X.presheaf.stalk x) X.functionField)
  have hmem : ∀ g : X.presheaf.stalk x, ex g ∈ SemistableModel.localRing X φ x := fun g => ⟨g, rfl⟩
  have hex_inj : Function.Injective ex :=
    φ.symm.injective.comp (IsFractionRing.injective (X.presheaf.stalk x) X.functionField)
  let ψ : X.presheaf.stalk x →+* ↥(SemistableModel.localRing X φ x) := ex.codRestrict _ hmem
  have hψbij : Function.Bijective ψ :=
    ⟨fun a b hab => hex_inj (congrArg Subtype.val hab), by rintro ⟨_, g, rfl⟩; exact ⟨g, rfl⟩⟩
  let eψ : X.presheaf.stalk x ≃+* ↥(SemistableModel.localRing X φ x) := RingEquiv.ofBijective ψ hψbij

  have hc0 : ∀ c : ↥B, c ∉ 𝔭 → (c : F) ≠ 0 := fun c hc h0 => hc (by
    have : c = 0 := Subtype.ext h0
    rw [this]; exact 𝔭.zero_mem)
  have hBmem : ∀ b : ↥B, (b : F) ∈ SemistableModel.localRing X φ x := fun b =>
    (hx b).mpr ⟨b, 1, fun h => (Ideal.ne_top_iff_one 𝔭).mp (Ideal.IsPrime.ne_top ‹_›) h, by simp⟩
  let jB : ↥B →+* ↥(SemistableModel.localRing X φ x) :=
    { toFun := fun b => ⟨b, hBmem b⟩
      map_one' := Subtype.ext (by simp)
      map_mul' := fun a b => Subtype.ext (by simp)
      map_zero' := Subtype.ext (by simp)
      map_add' := fun a b => Subtype.ext (by simp) }
  letI algBO : Algebra ↥B ↥(SemistableModel.localRing X φ x) := jB.toAlgebra
  haveI : IsLocalization.AtPrime ↥(SemistableModel.localRing X φ x) 𝔭 := by
    refine ⟨?_, ?_, ?_⟩
    · rintro ⟨c, hc⟩
      have hc' : c ∉ 𝔭 := hc
      have hinv : (c : F)⁻¹ ∈ SemistableModel.localRing X φ x :=
        (hx _).mpr ⟨1, c, hc', by rw [inv_mul_cancel₀ (hc0 c hc')]; simp⟩
      refine IsUnit.of_mul_eq_one (b := ⟨(c : F)⁻¹, hinv⟩) (Subtype.ext ?_)
      show (c : F) * (c : F)⁻¹ = 1
      exact mul_inv_cancel₀ (hc0 c hc')
    · intro z
      obtain ⟨b, c, hc, hz⟩ := (hx z).mp z.2
      refine ⟨⟨b, ⟨c, hc⟩⟩, Subtype.ext ?_⟩
      show (z : F) * (c : F) = (b : F)
      exact hz
    · intro b b' h
      have : (b : F) = (b' : F) := by
        have h2 := congrArg (fun z : ↥(SemistableModel.localRing X φ x) => (z : F)) h
        exact h2
      exact ⟨1, by rw [Subtype.ext this]⟩
  let eBO : Localization.AtPrime 𝔭 ≃ₐ[↥B] ↥(SemistableModel.localRing X φ x) :=
    IsLocalization.algEquiv 𝔭.primeCompl _ _
  let e : X.presheaf.stalk x ≃+* Localization.AtPrime 𝔭 := eψ.trans eBO.symm.toRingEquiv
  have he : ∀ a : R, e ((X.presheaf.germ ⊤ x trivial).hom (f.appTop.hom ((Scheme.ΓSpecIso (CommRingCat.of R)).inv.hom a))) =
      algebraMap R (Localization.AtPrime 𝔭) a := by
    intro a
    have h1 : eψ ((X.presheaf.germ ⊤ x trivial).hom (f.appTop.hom ((Scheme.ΓSpecIso (CommRingCat.of R)).inv.hom a))) =
        algebraMap ↥B ↥(SemistableModel.localRing X φ x) (algebraMap R ↥B a) := by
      apply Subtype.ext
      show φ.symm (algebraMap (X.presheaf.stalk x) X.functionField _) = ((algebraMap R ↥B a : ↥B) : F)
      rw [algebraMap_germ_appTop f x a, ← hφ, Subalgebra.coe_algebraMap]
      exact φ.symm_apply_apply _
    show eBO.symm (eψ _) = _
    rw [h1, AlgEquiv.commutes, IsScalarTower.algebraMap_apply R ↥B (Localization.AtPrime 𝔭)]
  rw [AlgebraicGeometry.mem_smoothLocus_iff_formallySmooth_of_ringEquiv_stalk f x e he,
    RingHom.formallySmooth_algebraMap]

end L1BLO

open CategoryTheory AlgebraicGeometry AlgebraicCurve IsLocalRing

namespace L1BSpec

variable {F : Type} [Field F] (X : Scheme.{0}) [IsIntegral X] (φ : F ≃+* X.functionField)

noncomputable def ex (z : X) : X.presheaf.stalk z →+* F :=
  (φ.symm : X.functionField ≃+* F).toRingHom.comp (algebraMap (X.presheaf.stalk z) X.functionField)

theorem mem_localRing_iff (z : X) (f : F) : f ∈ SemistableModel.localRing X φ z ↔ ∃ g, ex X φ z g = f := by
  show f ∈ RingHom.range _ ↔ _; rw [RingHom.mem_range]; rfl

theorem ex_mem (z : X) (g : X.presheaf.stalk z) : ex X φ z g ∈ SemistableModel.localRing X φ z :=
  (mem_localRing_iff X φ z _).mpr ⟨g, rfl⟩

noncomputable def ψ (z : X) : X.presheaf.stalk z →+* ↥(SemistableModel.localRing X φ z) :=
  (ex X φ z).codRestrict _ (ex_mem X φ z)

end L1BSpec

open AlgebraicCurve IsLocalRing CategoryTheory AlgebraicGeometry

set_option maxHeartbeats 6400000 in
set_option synthInstance.maxHeartbeats 800000 in
theorem solution
    (A₀ : Type) [CommRing A₀] [IsDomain A₀] [IsDiscreteValuationRing A₀]
    (X₀ : Scheme.{0}) (toBase₀ : X₀ ⟶ Spec (CommRingCat.of A₀))
    [IsIntegral X₀] [IsProper toBase₀] [Flat toBase₀] [LocallyOfFinitePresentation toBase₀]
    (hn₀ : ∀ y : X₀, IsIntegrallyClosed (X₀.presheaf.stalk y))
    {F₀ : Type} [Field F₀] [Algebra A₀ F₀]
    (φ₀ : F₀ ≃+* X₀.functionField)
    (hφ₀ : ∀ a : A₀, φ₀ (algebraMap A₀ F₀ a) = SemistableModel.baseToFunctionField toBase₀ a)

    (hdim : ∀ η y : X₀, toBase₀.base η = closedPoint A₀ → (∃ z : X₀, η ⤳ z ∧ z ≠ η) → η ⤳ y → y ≠ η →
      ∀ z : X₀, y ⤳ z → z = y)

    (hval : ∀ η : X₀, toBase₀.base η = closedPoint A₀ → (∃ y : X₀, η ⤳ y ∧ y ≠ η) →
      ∃ V : ValuationSubring F₀, V.toSubring = SemistableModel.localRing X₀ φ₀ η)

    (hgenX : ∀ V : ValuationSubring F₀, V ≠ ⊤ → (∀ a : A₀, a ≠ 0 → (algebraMap A₀ F₀ a)⁻¹ ∈ V) →
      ∃ y : X₀, V.toSubring = SemistableModel.localRing X₀ φ₀ y)

    (B : Subalgebra A₀ F₀) (hBfg : B.FG) (hBn : ∀ x : F₀, _root_.IsIntegral ↥B x → x ∈ B)
    (hBfrac : ∀ x : F₀, ∃ b c : F₀, b ∈ B ∧ c ∈ B ∧ c ≠ 0 ∧ x * c = b)

    (hdimB : ∀ 𝔮 : Ideal ↥B, 𝔮.IsPrime → Ideal.map (algebraMap A₀ ↥B) (maximalIdeal A₀) ≤ 𝔮 → ¬ 𝔮.IsMaximal →
      𝔮 ∈ (Ideal.map (algebraMap A₀ ↥B) (maximalIdeal A₀)).minimalPrimes)

    (hgenB : ∀ 𝔭 : Ideal ↥B, 𝔭.IsPrime → 𝔭 ≠ ⊥ → ¬ (Ideal.map (algebraMap A₀ ↥B) (maximalIdeal A₀) ≤ 𝔭) →
      ∃ V : ValuationSubring F₀, ∀ f : F₀, f ∈ V ↔ ∃ b c : ↥B, c ∉ 𝔭 ∧ f * (c : F₀) = (b : F₀))

    (hcomp : ∀ η : X₀, toBase₀.base η = closedPoint A₀ → (∃ y : X₀, η ⤳ y ∧ y ≠ η) →
      (B : Set F₀) ⊆ SemistableModel.localRing X₀ φ₀ η →
        ∃ 𝔮 : Ideal ↥B, 𝔮.IsPrime ∧ ∀ x : F₀, x ∈ SemistableModel.localRing X₀ φ₀ η ↔
          ∃ b c : ↥B, c ∉ 𝔮 ∧ x * (c : F₀) = (b : F₀))
    (hcomp' : ∀ 𝔮 : Ideal ↥B, 𝔮 ∈ (Ideal.map (algebraMap A₀ ↥B) (maximalIdeal A₀)).minimalPrimes →
      ∃ η : X₀, toBase₀.base η = closedPoint A₀ ∧ (∃ y : X₀, η ⤳ y ∧ y ≠ η) ∧
        ∀ x : F₀, x ∈ SemistableModel.localRing X₀ φ₀ η ↔ ∃ b c : ↥B, c ∉ 𝔮 ∧ x * (c : F₀) = (b : F₀)) :
    ∀ (𝔭 : Ideal ↥B) [𝔭.IsPrime],
      ∃ x : X₀, (∀ f : F₀, f ∈ SemistableModel.localRing X₀ φ₀ x ↔ ∃ b c : ↥B, c ∉ 𝔭 ∧ f * (c : F₀) = (b : F₀)) ∧
        (∀ x' : X₀, (∀ f : F₀, f ∈ SemistableModel.localRing X₀ φ₀ x' ↔ ∃ b c : ↥B, c ∉ 𝔭 ∧ f * (c : F₀) = (b : F₀)) → x' = x) ∧
        (x ∈ toBase₀.smoothLocus ↔ (algebraMap A₀ (Localization.AtPrime 𝔭)).FormallySmooth) := by
  intro 𝔭 _
  classical

  have hex : ∃ x : X₀, ∀ f : F₀, f ∈ SemistableModel.localRing X₀ φ₀ x ↔
      ∃ b c : ↥B, c ∉ 𝔭 ∧ f * (c : F₀) = (b : F₀) := by
    by_cases hsp : Ideal.map (algebraMap A₀ ↥B) (maximalIdeal A₀) ≤ 𝔭
    · exact AlgebraicGeometry.exists_localRing_eq_localization_of_normal_affineModel_of_map_maximalIdeal_le
        A₀ X₀ toBase₀ hn₀ φ₀ hφ₀ hdim hval B hBfg hBn hBfrac hdimB hcomp hcomp' 𝔭 hsp
    · by_cases h0 : 𝔭 = ⊥
      ·
        refine ⟨genericPoint X₀, fun f => ?_⟩
        constructor
        · intro _
          obtain ⟨b, c, hb, hc, hc0, hf⟩ := hBfrac f
          refine ⟨⟨b, hb⟩, ⟨c, hc⟩, ?_, hf⟩
          rw [h0, Ideal.mem_bot]
          exact fun h => hc0 (congrArg Subtype.val h)
        · intro _
          refine (L1BSpec.mem_localRing_iff X₀ φ₀ (genericPoint X₀) f).mpr ⟨φ₀ f, ?_⟩
          unfold L1BSpec.ex
          rw [RingHom.comp_apply, RingHom.algebraMap_toAlgebra]
          erw [TopCat.Presheaf.stalkSpecializes_refl]
          exact φ₀.symm_apply_apply f
      ·
        obtain ⟨V, hV⟩ := hgenB 𝔭 ‹_› h0 hsp
        have hinj : Function.Injective (fun b : ↥B => (b : F₀)) := Subtype.val_injective
        have hVtop : V ≠ ⊤ := by
          obtain ⟨c, hc𝔭, hc0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot h0
          intro htop
          have hmem : ((c : F₀))⁻¹ ∈ V := by rw [htop]; trivial
          obtain ⟨b, c', hc', h⟩ := (hV _).mp hmem
          apply hc'
          have hcF : (c : F₀) ≠ 0 := fun h0' => hc0 (Subtype.ext h0')
          have : c' = c * b := by
            apply Subtype.ext
            show (c' : F₀) = (c : F₀) * (b : F₀)
            rw [← h, ← mul_assoc, mul_inv_cancel₀ hcF, one_mul]
          rw [this]; exact Ideal.mul_mem_right _ _ hc𝔭
        have hK : ∀ a : A₀, a ≠ 0 → (algebraMap A₀ F₀ a)⁻¹ ∈ V := by
          intro a ha0

          have ha𝔭 : algebraMap A₀ ↥B a ∉ 𝔭 := by
            intro ha
            apply hsp
            have hP : (𝔭.comap (algebraMap A₀ ↥B)).IsPrime := Ideal.comap_isPrime _ _
            have hne : 𝔭.comap (algebraMap A₀ ↥B) ≠ ⊥ := fun hb => ha0 (by
              have : a ∈ 𝔭.comap (algebraMap A₀ ↥B) := ha
              rw [hb] at this; exact this)
            have hmax : (𝔭.comap (algebraMap A₀ ↥B)).IsMaximal := IsPrime.to_maximal_ideal hne
            rw [Ideal.map_le_iff_le_comap, ← IsLocalRing.eq_maximalIdeal hmax]
          have haF : algebraMap A₀ F₀ a ≠ 0 := by
            intro h
            apply ha𝔭
            have : algebraMap A₀ ↥B a = 0 := Subtype.ext (by rw [Subalgebra.coe_algebraMap]; exact h)
            rw [this]; exact 𝔭.zero_mem
          refine (hV _).mpr ⟨1, algebraMap A₀ ↥B a, ha𝔭, ?_⟩
          rw [Subalgebra.coe_algebraMap, inv_mul_cancel₀ haF]; simp
        obtain ⟨y, hy⟩ := hgenX V hVtop hK
        refine ⟨y, fun f => ?_⟩
        rw [← hV f]
        show f ∈ SemistableModel.localRing X₀ φ₀ y ↔ f ∈ V.toSubring
        rw [hy]
  obtain ⟨x, hx⟩ := hex
  refine ⟨x, hx, ?_, ?_⟩
  · intro x' hx'
    exact L1BLO.eq_of_localRing_eq toBase₀ φ₀ x x' (Subring.ext fun f => (hx' f).trans (hx f).symm)
  · exact L1BLO.mem_smoothLocus_iff_of_localRing_eq toBase₀ φ₀ hφ₀ B 𝔭 x hx
