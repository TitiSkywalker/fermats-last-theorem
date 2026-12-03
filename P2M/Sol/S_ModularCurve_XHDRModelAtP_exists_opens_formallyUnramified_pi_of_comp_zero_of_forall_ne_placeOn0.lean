import Mathlib.AlgebraicGeometry.Morphisms.Etale
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.CategoryTheory.Groupoid.Discrete
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.NumberTheory.ModularForms.LevelOne.DimensionFormula
import Mathlib.Topology.Category.Compactum
import Mathlib
import Definitions.Def_ModularCurve_XHDRModelAtP
namespace P2MW.S_ModularCurve_XHDRModelAtP_exists_opens_formallyUnramified_pi_of_comp_zero_of_forall_ne_placeOn0

set_option autoImplicit false
set_option linter.unusedSectionVars false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra AlgebraicCurve IsLocalRing ModularCurve ModularCurve.XHDRLevel

open scoped MatrixGroups TensorProduct

namespace PiFibre

end PiFibre

namespace PiFibre

end PiFibre
namespace PiFibre

theorem isUnramifiedAt_of_subsingleton_tensorProduct
    {R S K : Type*} [CommRing R] [CommRing S] [Algebra R S] [Algebra.EssFiniteType R S]
    [Field K] [Algebra S K] (P : Ideal S) [P.IsPrime]
    (hP : RingHom.ker (algebraMap S K) = P)
    (h : Subsingleton (K ⊗[S] Ω[S⁄R])) : Algebra.IsUnramifiedAt R P := by
  have h1 : P ≤ RingHom.ker (algebraMap S K) := hP.ge
  have h2 : P.primeCompl ≤ (IsUnit.submonoid K).comap (algebraMap S K) := by
    intro s hs
    simp only [Submonoid.mem_comap, IsUnit.mem_submonoid_iff, isUnit_iff_ne_zero]
    intro h0
    exact hs (hP ▸ (RingHom.mem_ker).mpr h0)
  let g : P.ResidueField →+* K := Ideal.ResidueField.lift P (algebraMap S K) h1 h2
  letI : Algebra P.ResidueField K := g.toAlgebra
  haveI : IsScalarTower S P.ResidueField K :=
    IsScalarTower.of_algebraMap_eq fun s => (Ideal.ResidueField.lift_algebraMap P (algebraMap S K) h1 h2 s).symm
  have e := TensorProduct.AlgebraTensorModule.cancelBaseChange S P.ResidueField K K Ω[S⁄R]
  have hK : Subsingleton (K ⊗[P.ResidueField] (P.ResidueField ⊗[S] Ω[S⁄R])) := e.toEquiv.subsingleton
  have hκ : Subsingleton (P.ResidueField ⊗[S] Ω[S⁄R]) :=
    (Module.FaithfullyFlat.subsingleton_tensorProduct_iff_right (R := P.ResidueField) (M := K)).mp hK
  change (⟨P, inferInstance⟩ : PrimeSpectrum S) ∈ Algebra.unramifiedLocus R S
  rw [Algebra.unramifiedLocus_eq_compl_support, Set.mem_compl_iff,
    Module.mem_support_iff_nontrivial_residueField_tensorProduct]
  exact not_nontrivial_iff_subsingleton.mpr hκ

theorem subsingleton_residueField_tensorProduct_of_isUnramifiedAt
    {R S : Type*} [CommRing R] [CommRing S] [Algebra R S] [Algebra.EssFiniteType R S]
    (Q : Ideal S) [Q.IsPrime] [Algebra.IsUnramifiedAt R Q] :
    Subsingleton (Q.ResidueField ⊗[S] Ω[S⁄R]) := by
  have hmem : (⟨Q, inferInstance⟩ : PrimeSpectrum S) ∈ Algebra.unramifiedLocus R S := ‹_›
  rw [Algebra.unramifiedLocus_eq_compl_support, Set.mem_compl_iff,
    Module.mem_support_iff_nontrivial_residueField_tensorProduct] at hmem
  exact not_nontrivial_iff_subsingleton.mp hmem

theorem exists_formallyUnramified_away_of_baseChange
    {R₀ B B' κ : Type*} [CommRing R₀] [CommRing B] [CommRing B'] [CommRing κ]
    [Algebra R₀ B] [Algebra R₀ B'] [Algebra R₀ κ] (φ : B' →ₐ[R₀] B) (hφ : φ.toRingHom.FiniteType)
    (q : Ideal (B ⊗[R₀] κ)) [q.IsPrime] (g : B ⊗[R₀] κ) (hg : g ∉ q)
    (hψ : ((algebraMap (B ⊗[R₀] κ) (Localization.Away g)).comp
      (Algebra.TensorProduct.map φ (AlgHom.id R₀ κ)).toRingHom).FormallyUnramified) :
    ∃ f : B, f ∉ q.comap (algebraMap B (B ⊗[R₀] κ)) ∧
      ((algebraMap B (Localization.Away f)).comp φ.toRingHom).FormallyUnramified := by

  letI iB : Algebra B' B := φ.toRingHom.toAlgebra
  haveI : IsScalarTower R₀ B' B := IsScalarTower.of_algebraMap_eq fun r => (φ.commutes r).symm
  haveI : Algebra.FiniteType B' B := (RingHom.finiteType_algebraMap).mp hφ
  let φκ : B' ⊗[R₀] κ →ₐ[R₀] B ⊗[R₀] κ := Algebra.TensorProduct.map φ (AlgHom.id R₀ κ)
  letI iκ : Algebra (B' ⊗[R₀] κ) (B ⊗[R₀] κ) := φκ.toRingHom.toAlgebra
  haveI : IsScalarTower B' (B' ⊗[R₀] κ) (B ⊗[R₀] κ) := IsScalarTower.of_algebraMap_eq fun b => by
    show algebraMap B (B ⊗[R₀] κ) (φ b) = φκ (b ⊗ₜ 1)
    simp [φκ, Algebra.TensorProduct.algebraMap_apply]

  haveI hpo : Algebra.IsPushout B' B (B' ⊗[R₀] κ) (B ⊗[R₀] κ) :=
    Algebra.IsPushout.tensorProduct_tensorProduct R₀ κ B' B (by ext k; simp [φκ, RingHom.algebraMap_toAlgebra])
  haveI hpo' : Algebra.IsPushout B' (B' ⊗[R₀] κ) B (B ⊗[R₀] κ) := hpo.symm
  haveI : Algebra.FiniteType (B' ⊗[R₀] κ) (B ⊗[R₀] κ) :=
    Algebra.FiniteType.equiv inferInstance (Algebra.IsPushout.equiv B' (B' ⊗[R₀] κ) B (B ⊗[R₀] κ))

  have hFU : Algebra.FormallyUnramified (B' ⊗[R₀] κ) (Localization.Away g) := by
    rw [← RingHom.formallyUnramified_algebraMap,
      IsScalarTower.algebraMap_eq (B' ⊗[R₀] κ) (B ⊗[R₀] κ) (Localization.Away g)]
    exact hψ
  haveI hq : Algebra.IsUnramifiedAt (B' ⊗[R₀] κ) q :=
    Algebra.basicOpen_subset_unramifiedLocus_iff.mpr hFU (show (⟨q, inferInstance⟩ : PrimeSpectrum _) ∈ _ from hg)
  have h1 : Subsingleton (q.ResidueField ⊗[B ⊗[R₀] κ] Ω[(B ⊗[R₀] κ)⁄(B' ⊗[R₀] κ)]) :=
    subsingleton_residueField_tensorProduct_of_isUnramifiedAt q

  have e1 := KaehlerDifferential.tensorKaehlerEquiv B' (B' ⊗[R₀] κ) B (B ⊗[R₀] κ)
  have e2 : q.ResidueField ⊗[B ⊗[R₀] κ] ((B ⊗[R₀] κ) ⊗[B] Ω[B⁄B']) ≃ₗ[q.ResidueField]
      q.ResidueField ⊗[B ⊗[R₀] κ] Ω[(B ⊗[R₀] κ)⁄(B' ⊗[R₀] κ)] :=
    LinearEquiv.baseChange (B ⊗[R₀] κ) q.ResidueField _ _ e1
  have e3 := TensorProduct.AlgebraTensorModule.cancelBaseChange B (B ⊗[R₀] κ) q.ResidueField q.ResidueField Ω[B⁄B']
  have h2 : Subsingleton (q.ResidueField ⊗[B] Ω[B⁄B']) :=
    e3.symm.toEquiv.subsingleton_congr.mpr (e2.toEquiv.subsingleton_congr.mpr h1)

  have hker : RingHom.ker (algebraMap B q.ResidueField) = q.comap (algebraMap B (B ⊗[R₀] κ)) := by
    rw [IsScalarTower.algebraMap_eq B (B ⊗[R₀] κ) q.ResidueField, ← RingHom.comap_ker,
      Ideal.ker_algebraMap_residueField]
  haveI : (q.comap (algebraMap B (B ⊗[R₀] κ))).IsPrime := Ideal.IsPrime.comap _
  haveI : Algebra.IsUnramifiedAt B' (q.comap (algebraMap B (B ⊗[R₀] κ))) :=
    isUnramifiedAt_of_subsingleton_tensorProduct (R := B') _ hker h2
  obtain ⟨f, hf, hfU⟩ := Algebra.exists_formallyUnramified_of_isUnramifiedAt (R := B') (q.comap (algebraMap B (B ⊗[R₀] κ)))
  refine ⟨f, hf, ?_⟩
  rw [show (algebraMap B (Localization.Away f)).comp φ.toRingHom = algebraMap B' (Localization.Away f) from
    (IsScalarTower.algebraMap_eq B' B (Localization.Away f)).symm, RingHom.formallyUnramified_algebraMap]
  exact hfU

theorem exists_formallyUnramified_away_of_isOpenImmersion_fibre
    {R₀ B B' : Type u} [CommRing R₀] [CommRing B] [CommRing B'] [Algebra R₀ B] [Algebra R₀ B']
    (φ : B' →ₐ[R₀] B) (hφ : φ.toRingHom.FiniteType)
    {XM XN : Scheme.{u}} (tM : XM ⟶ Spec (CommRingCat.of R₀)) (tN : XN ⟶ Spec (CommRingCat.of R₀))
    (π : XM ⟶ XN)
    (ι : Spec (CommRingCat.of B) ⟶ XM) [IsOpenImmersion ι] (ι' : Spec (CommRingCat.of B') ⟶ XN) [IsOpenImmersion ι']
    (hι : ι ≫ tM = Spec.map (CommRingCat.ofHom (algebraMap R₀ B)))
    (hι' : ι' ≫ tN = Spec.map (CommRingCat.ofHom (algebraMap R₀ B')))
    (hchart : ι ≫ π = Spec.map (CommRingCat.ofHom φ.toRingHom) ≫ ι')
    {κ : Type u} [Field κ] (τ : R₀ →+* κ)
    (πκ : pullback tM (Spec.map (CommRingCat.ofHom τ)) ⟶ pullback tN (Spec.map (CommRingCat.ofHom τ)))
    (hπκ₁ : πκ ≫ pullback.fst _ _ = pullback.fst _ _ ≫ π) (hπκ₂ : πκ ≫ pullback.snd _ _ = pullback.snd _ _)
    (x : ↥(pullback tM (Spec.map (CommRingCat.ofHom τ))))
    (hx : (pullback.fst tM (Spec.map (CommRingCat.ofHom τ))).base x ∈ Set.range ι.base)
    (V₀ : (pullback tM (Spec.map (CommRingCat.ofHom τ))).Opens) (hxV : x ∈ V₀)
    (hV : IsOpenImmersion (V₀.ι ≫ πκ)) :
    ∃ (W : Scheme.{u}) (w : W ⟶ XM), IsOpenImmersion w ∧
      (pullback.fst tM (Spec.map (CommRingCat.ofHom τ))).base x ∈ Set.range w.base ∧
      FormallyUnramified (w ≫ π) := by
  classical
  letI : Algebra R₀ κ := τ.toAlgebra
  let sκ : Spec (CommRingCat.of κ) ⟶ Spec (CommRingCat.of R₀) := Spec.map (CommRingCat.ofHom τ)

  have eB₁ : Spec.map (CommRingCat.ofHom (algebraMap R₀ B)) ≫ 𝟙 _ = ι ≫ tM := by rw [Category.comp_id, hι]
  have eB'₁ : Spec.map (CommRingCat.ofHom (algebraMap R₀ B')) ≫ 𝟙 _ = ι' ≫ tN := by rw [Category.comp_id, hι']
  have eB₂ : sκ ≫ 𝟙 _ = 𝟙 _ ≫ sκ := by rw [Category.comp_id, Category.id_comp]
  let jB : Spec (CommRingCat.of (B ⊗[R₀] κ)) ⟶ pullback tM sκ :=
    (pullbackSpecIso R₀ B κ).inv ≫ pullback.map _ _ _ _ ι (𝟙 _) (𝟙 _) eB₁ eB₂
  let jB' : Spec (CommRingCat.of (B' ⊗[R₀] κ)) ⟶ pullback tN sκ :=
    (pullbackSpecIso R₀ B' κ).inv ≫ pullback.map _ _ _ _ ι' (𝟙 _) (𝟙 _) eB'₁ eB₂
  haveI : IsOpenImmersion jB := inferInstance
  haveI : IsOpenImmersion jB' := inferInstance
  have jB_fst : jB ≫ pullback.fst tM sκ =
      Spec.map (CommRingCat.ofHom (algebraMap B (B ⊗[R₀] κ))) ≫ ι := by
    simp only [jB, Category.assoc, pullback.lift_fst]
    rw [← Category.assoc, pullbackSpecIso_inv_fst']
  have jB_snd : jB ≫ pullback.snd tM sκ =
      Spec.map (CommRingCat.ofHom (Algebra.TensorProduct.includeRight (R := R₀) (A := B) (B := κ)).toRingHom) := by
    simp only [jB, Category.assoc, pullback.lift_snd, Category.comp_id]
    exact pullbackSpecIso_inv_snd R₀ B κ
  have jB'_fst : jB' ≫ pullback.fst tN sκ =
      Spec.map (CommRingCat.ofHom (algebraMap B' (B' ⊗[R₀] κ))) ≫ ι' := by
    simp only [jB', Category.assoc, pullback.lift_fst]
    rw [← Category.assoc, pullbackSpecIso_inv_fst']
  have jB'_snd : jB' ≫ pullback.snd tN sκ =
      Spec.map (CommRingCat.ofHom (Algebra.TensorProduct.includeRight (R := R₀) (A := B') (B := κ)).toRingHom) := by
    simp only [jB', Category.assoc, pullback.lift_snd, Category.comp_id]
    exact pullbackSpecIso_inv_snd R₀ B' κ

  have hxr : x ∈ Set.range jB.base := by
    have hm : x ∈ Set.range (pullback.map _ _ _ _ ι (𝟙 _) (𝟙 _) eB₁ eB₂).base := by
      rw [Scheme.Pullback.range_map]
      exact ⟨hx, ⟨(pullback.snd tM sκ).base x, by simp⟩⟩
    obtain ⟨y, hy⟩ := hm
    refine ⟨(pullbackSpecIso R₀ B κ).hom.base y, ?_⟩
    rw [← Scheme.Hom.comp_apply]
    simp only [jB, Iso.hom_inv_id_assoc]
    exact hy
  obtain ⟨q, rfl⟩ := hxr

  have hqU : q ∈ jB ⁻¹ᵁ V₀ := hxV
  obtain ⟨_, ⟨g, rfl⟩, hqg, hgU⟩ :=
    PrimeSpectrum.isTopologicalBasis_basic_opens.exists_subset_of_mem_open hqU (jB ⁻¹ᵁ V₀).isOpen
  let lg := Spec.map (CommRingCat.ofHom (algebraMap (B ⊗[R₀] κ) (Localization.Away g)))
  have hlg_mem : ∀ w, lg.base w ∈ PrimeSpectrum.basicOpen g := fun w => by
    have hw : PrimeSpectrum.comap (algebraMap (B ⊗[R₀] κ) (Localization.Away g)) w ∈
        Set.range (PrimeSpectrum.comap (algebraMap (B ⊗[R₀] κ) (Localization.Away g))) := ⟨w, rfl⟩
    rw [PrimeSpectrum.localization_away_comap_range (Localization.Away g) g] at hw
    exact hw
  have hsub : Set.range (lg ≫ jB).base ⊆ Set.range V₀.ι.base := by
    rw [Scheme.Opens.range_ι]
    rintro _ ⟨w, rfl⟩
    show jB.base (lg.base w) ∈ V₀
    exact hgU (hlg_mem w)
  let l := IsOpenImmersion.lift V₀.ι (lg ≫ jB) hsub
  have hl : l ≫ V₀.ι = lg ≫ jB := IsOpenImmersion.lift_fac _ _ _
  haveI : IsOpenImmersion l := by
    have : IsOpenImmersion (l ≫ V₀.ι) := by rw [hl]; infer_instance
    exact IsOpenImmersion.of_comp l V₀.ι
  have hcmpOI : IsOpenImmersion (lg ≫ jB ≫ πκ) := by
    have : lg ≫ jB ≫ πκ = l ≫ (V₀.ι ≫ πκ) := by rw [← Category.assoc, ← hl, Category.assoc]
    rw [this]
    infer_instance

  let φκ : B' ⊗[R₀] κ →ₐ[R₀] B ⊗[R₀] κ := Algebra.TensorProduct.map φ (AlgHom.id R₀ κ)
  let ψ : B' ⊗[R₀] κ →+* Localization.Away g := (algebraMap (B ⊗[R₀] κ) (Localization.Away g)).comp φκ.toRingHom
  have hcmp : lg ≫ jB ≫ πκ = Spec.map (CommRingCat.ofHom ψ) ≫ jB' := by
    apply pullback.hom_ext
    · have h1 : (lg ≫ jB ≫ πκ) ≫ pullback.fst tN sκ =
          lg ≫ Spec.map (CommRingCat.ofHom (algebraMap B (B ⊗[R₀] κ))) ≫
            Spec.map (CommRingCat.ofHom φ.toRingHom) ≫ ι' := by
        rw [Category.assoc, Category.assoc, hπκ₁, ← Category.assoc jB, jB_fst, Category.assoc, hchart]
      have h2 : (Spec.map (CommRingCat.ofHom ψ) ≫ jB') ≫ pullback.fst tN sκ =
          Spec.map (CommRingCat.ofHom ψ) ≫ Spec.map (CommRingCat.ofHom (algebraMap B' (B' ⊗[R₀] κ))) ≫ ι' := by
        rw [Category.assoc, jB'_fst]
      rw [h1, h2, ← Category.assoc, ← Category.assoc, ← Category.assoc (Spec.map (CommRingCat.ofHom ψ))]
      congr 1
      simp only [lg, ← Spec.map_comp]
      congr 1
      all_goals
        ext b
        change algebraMap (B ⊗[R₀] κ) (Localization.Away g) (algebraMap B (B ⊗[R₀] κ) (φ b)) =
          algebraMap (B ⊗[R₀] κ) (Localization.Away g) (φκ (algebraMap B' (B' ⊗[R₀] κ) b))
        simp [φκ, Algebra.TensorProduct.algebraMap_apply]
    · have h1 : (lg ≫ jB ≫ πκ) ≫ pullback.snd tN sκ =
          lg ≫ Spec.map (CommRingCat.ofHom (Algebra.TensorProduct.includeRight (R := R₀) (A := B) (B := κ)).toRingHom) := by
        rw [Category.assoc, Category.assoc, hπκ₂, jB_snd]
      have h2 : (Spec.map (CommRingCat.ofHom ψ) ≫ jB') ≫ pullback.snd tN sκ =
          Spec.map (CommRingCat.ofHom ψ) ≫ Spec.map (CommRingCat.ofHom (Algebra.TensorProduct.includeRight (R := R₀) (A := B') (B := κ)).toRingHom) := by
        rw [Category.assoc, jB'_snd]
      rw [h1, h2]
      simp only [lg, ← Spec.map_comp]
      congr 1
      all_goals
        ext k
        change algebraMap (B ⊗[R₀] κ) (Localization.Away g) ((1 : B) ⊗ₜ k) =
          algebraMap (B ⊗[R₀] κ) (Localization.Away g) (φκ ((1 : B') ⊗ₜ k))
        simp [φκ]
  have hψOI : IsOpenImmersion (Spec.map (CommRingCat.ofHom ψ)) := by
    have : IsOpenImmersion (Spec.map (CommRingCat.ofHom ψ) ≫ jB') := by rw [← hcmp]; exact hcmpOI
    exact IsOpenImmersion.of_comp _ jB'
  have hψ : ψ.FormallyUnramified := by
    have : FormallyUnramified (Spec.map (CommRingCat.ofHom ψ)) := inferInstance
    exact (HasRingHomProperty.Spec_iff (P := @FormallyUnramified)).mp this

  obtain ⟨f, hf, hfU⟩ := exists_formallyUnramified_away_of_baseChange φ hφ q.asIdeal g hqg hψ
  refine ⟨_, Spec.map (CommRingCat.ofHom (algebraMap B (Localization.Away f))) ≫ ι, inferInstance, ?_, ?_⟩
  swap
  ·
    rw [Category.assoc, hchart, ← Category.assoc, ← Spec.map_comp]
    have h1 : FormallyUnramified (Spec.map (CommRingCat.ofHom φ.toRingHom ≫ CommRingCat.ofHom (algebraMap B (Localization.Away f)))) :=
      (HasRingHomProperty.Spec_iff (P := @FormallyUnramified)).mpr hfU
    exact MorphismProperty.comp_mem _ _ _ h1 inferInstance

  have hpt : (pullback.fst tM sκ).base (jB.base q) =
      ι.base (PrimeSpectrum.comap (algebraMap B (B ⊗[R₀] κ)) q) := by
    rw [← Scheme.Hom.comp_apply, jB_fst, Scheme.Hom.comp_apply]
    rfl
  have hmemf : PrimeSpectrum.comap (algebraMap B (B ⊗[R₀] κ)) q ∈
      Set.range (PrimeSpectrum.comap (algebraMap B (Localization.Away f))) := by
    rw [PrimeSpectrum.localization_away_comap_range (Localization.Away f) f]
    exact hf
  obtain ⟨w, hw⟩ := hmemf
  refine ⟨w, ?_⟩
  rw [hpt, Scheme.Hom.comp_apply, ← hw]
  rfl

end PiFibre

namespace PiFibre

variable {p : ℕ} [Fact p.Prime] {Γ Γ' : Subgroup SL(2, ℤ)} {hj : jqModC ℚ ∈ qExpFunctionFieldC ℚ (⊤ : Subgroup SL(2, ℤ))}

theorem fibreMap_fst (φ : SchemeHomOver (toBase p Γ hj) (toBase p Γ' hj)) {κ : Type} [CommRing κ] (toκ : R p →+* κ) :
    XHDRLevel.fibreMap (Γ := Γ) (Γ' := Γ') φ toκ ≫ pullback.fst _ _ = pullback.fst _ _ ≫ φ.1 := by
  rw [XHDRLevel.fibreMap, pullback.lift_fst]

theorem fibreMap_snd (φ : SchemeHomOver (toBase p Γ hj) (toBase p Γ' hj)) {κ : Type} [CommRing κ] (toκ : R p →+* κ) :
    XHDRLevel.fibreMap (Γ := Γ) (Γ' := Γ') φ toκ ≫ pullback.snd _ _ = pullback.snd _ _ := by
  rw [XHDRLevel.fibreMap, pullback.lift_snd, Category.comp_id]

end PiFibre

namespace PiFibre

variable {p M : ℕ} [Fact p.Prime] [NeZero M] {H : Subgroup (ZMod M)ˣ} {hpM : p ∣ M} [NeZero (M / p)]
  {hj : jqModC ℚ ∈ qExpFunctionFieldC ℚ (⊤ : Subgroup SL(2, ℤ))} (𝔛 : XHDRModelAtP p M H hpM hj)
  (A : ValuationSubring (AlgebraicClosure ℚ)) (hA : A.LiesOverPrime p)
  [CharP (ResidueField ↥A) p] [IsAlgClosed (ResidueField ↥A)]
  (ρ : R p →+* ↥A) (hρ : A.subtype.comp ρ = algebraMap (R p) (AlgebraicClosure ℚ))

def offComp1 : (fibre (Γ := ΓM M H) (hj := hj) ((IsLocalRing.residue ↥A).comp ρ)).Opens :=
  ⟨(Set.range (𝔛.comp A hA ρ hρ 1).base)ᶜ,
    (𝔛.comp_isClosedImmersion A hA ρ hρ 1).base_closed.isClosed_range.isOpen_compl⟩

theorem isOpenImmersion_offComp1_ι_fibreMap_pi :
    IsOpenImmersion ((offComp1 𝔛 A hA ρ hρ).ι ≫
      XHDRLevel.fibreMap (Γ := ΓM M H) (Γ' := ΓN p M H hpM) 𝔛.π ((IsLocalRing.residue ↥A).comp ρ)) := by
  set V₀ := offComp1 𝔛 A hA ρ hρ with hV₀
  set c := 𝔛.comp A hA ρ hρ 0 with hc
  haveI : IsClosedImmersion c := 𝔛.comp_isClosedImmersion A hA ρ hρ 0
  haveI : IsReduced (fibre (Γ := ΓM M H) (hj := hj) ((IsLocalRing.residue ↥A).comp ρ)) :=
    𝔛.fibre_reduced A hA ρ hρ
  have hcπ : c ≫ XHDRLevel.fibreMap (Γ := ΓM M H) (Γ' := ΓN p M H hpM) 𝔛.π ((IsLocalRing.residue ↥A).comp ρ) = 𝟙 _ :=
    𝔛.comp_pi A hA ρ hρ

  haveI : Surjective (c ∣_ V₀) := by
    refine ⟨fun v => ?_⟩
    obtain ⟨v, hv⟩ := v
    have hv' : v ∉ Set.range (𝔛.comp A hA ρ hρ 1).base := hv
    obtain (⟨z, rfl⟩ | h1) := 𝔛.comp_jointly_surjective A hA ρ hρ v
    · refine ⟨⟨z, show c.base z ∈ V₀ from hv⟩, ?_⟩
      apply Subtype.ext
      exact morphismRestrict_base_coe c V₀ ⟨z, _⟩
    · exact absurd h1 hv'
  haveI : IsIso (c ∣_ V₀) := isIso_of_isClosedImmersion_of_surjective _
  have hι : V₀.ι = inv (c ∣_ V₀) ≫ (c ⁻¹ᵁ V₀).ι ≫ c := by
    rw [← morphismRestrict_ι, IsIso.inv_hom_id_assoc]
  rw [hι, Category.assoc, Category.assoc, hcπ, Category.comp_id]
  infer_instance

end PiFibre

namespace PiFibre

variable {p M : ℕ} [Fact p.Prime] [NeZero M] {H : Subgroup (ZMod M)ˣ} {hpM : p ∣ M} [NeZero (M / p)]
  {hj : jqModC ℚ ∈ qExpFunctionFieldC ℚ (⊤ : Subgroup SL(2, ℤ))} (𝔛 : XHDRModelAtP p M H hpM hj)
  (A : ValuationSubring (AlgebraicClosure ℚ)) (hA : A.LiesOverPrime p)
  [CharP (ResidueField ↥A) p] [IsAlgClosed (ResidueField ↥A)]
  (ρ : R p →+* ↥A) (hρ : A.subtype.comp ρ = algebraMap (R p) (AlgebraicClosure ℚ))

theorem exists_opens_formallyUnramified_pi
    (z : ↥(fibre (Γ := ΓM M H) (hj := hj) ((IsLocalRing.residue ↥A).comp ρ)))
    (hz : z ∉ Set.range (𝔛.comp A hA ρ hρ 1).base) :
    ∃ V : (X p (ΓM M H) hj).Opens,
      (pullback.fst (toBase p (ΓM M H) hj) (Spec.map (CommRingCat.ofHom ((IsLocalRing.residue ↥A).comp ρ)))).base z ∈ V ∧
      FormallyUnramified (V.ι ≫ 𝔛.π.1) := by

  letI algM : Algebra (R p) ↥(chartAlgFin p (ΓM M H) hj) := (chartAlgFin p (ΓM M H) hj).algebra
  letI algN : Algebra (R p) ↥(chartAlgFin p (ΓN p M H hpM) hj) := (chartAlgFin p (ΓN p M H hpM) hj).algebra
  letI algMi : Algebra (R p) ↥(chartAlgInf p (ΓM M H) hj) := (chartAlgInf p (ΓM M H) hj).algebra
  letI algNi : Algebra (R p) ↥(chartAlgInf p (ΓN p M H hpM) hj) := (chartAlgInf p (ΓN p M H hpM) hj).algebra
  have hG := isOpenImmersion_offComp1_ι_fibreMap_pi 𝔛 A hA ρ hρ
  have e₁ := fibreMap_fst 𝔛.π ((IsLocalRing.residue ↥A).comp ρ)
  have e₂ := fibreMap_snd 𝔛.π ((IsLocalRing.residue ↥A).comp ρ)
  have hzV : z ∈ offComp1 𝔛 A hA ρ hρ := hz
  haveI := 𝔛.lfp
  haveI : LocallyOfFiniteType (toBase p (ΓM M H) hj) := inferInstance
  rcases AlgebraicCurve.TwoChartIntegralModel.mem_range_ιFin_or_mem_range_ιInf (R p) _ _
      ((pullback.fst (toBase p (ΓM M H) hj) (Spec.map (CommRingCat.ofHom ((IsLocalRing.residue ↥A).comp ρ)))).base z)
    with hfin | hinf
  ·
    have hl : LocallyOfFiniteType (ιFin p (ΓM M H) hj ≫ toBase p (ΓM M H) hj) := inferInstance
    rw [AlgebraicCurve.TwoChartIntegralModel.ιFin_toBase] at hl
    have hB := (HasRingHomProperty.Spec_iff (P := @LocallyOfFiniteType)).mp hl
    have hca := AlgHom.comp_algebraMap 𝔛.iota0
    have hφ : 𝔛.iota0.toRingHom.FiniteType := by
      rw [CommRingCat.hom_ofHom, ← hca] at hB
      exact RingHom.FiniteType.of_comp_finiteType hB
    obtain ⟨W, w, hwOI, hmem, hFU⟩ := exists_formallyUnramified_away_of_isOpenImmersion_fibre 𝔛.iota0 hφ
      (toBase p (ΓM M H) hj) (toBase p (ΓN p M H hpM) hj) 𝔛.π.1 (ιFin p (ΓM M H) hj) (ιFin p (ΓN p M H hpM) hj)
      (AlgebraicCurve.TwoChartIntegralModel.ιFin_toBase _ _ _) (AlgebraicCurve.TwoChartIntegralModel.ιFin_toBase _ _ _)
      𝔛.pi_chart ((IsLocalRing.residue ↥A).comp ρ) _ e₁ e₂ z hfin (offComp1 𝔛 A hA ρ hρ) hzV hG
    haveI := hwOI
    refine ⟨w.opensRange, hmem, ?_⟩
    have hwe : (Scheme.Hom.isoOpensRange w).inv ≫ w = w.opensRange.ι := by
      rw [Iso.inv_comp_eq, Scheme.Hom.isoOpensRange_hom_ι]
    have key : w.opensRange.ι ≫ 𝔛.π.1 = (Scheme.Hom.isoOpensRange w).inv ≫ (w ≫ 𝔛.π.1) := by
      rw [← Category.assoc, hwe]
    rw [key]
    exact MorphismProperty.comp_mem _ _ _ inferInstance hFU
  ·
    have hl : LocallyOfFiniteType (ιInf p (ΓM M H) hj ≫ toBase p (ΓM M H) hj) := inferInstance
    rw [AlgebraicCurve.TwoChartIntegralModel.ιInf_toBase] at hl
    have hB := (HasRingHomProperty.Spec_iff (P := @LocallyOfFiniteType)).mp hl
    have hca := AlgHom.comp_algebraMap 𝔛.iotaInf
    have hφ : 𝔛.iotaInf.toRingHom.FiniteType := by
      rw [CommRingCat.hom_ofHom, ← hca] at hB
      exact RingHom.FiniteType.of_comp_finiteType hB
    obtain ⟨W, w, hwOI, hmem, hFU⟩ := exists_formallyUnramified_away_of_isOpenImmersion_fibre 𝔛.iotaInf hφ
      (toBase p (ΓM M H) hj) (toBase p (ΓN p M H hpM) hj) 𝔛.π.1 (ιInf p (ΓM M H) hj) (ιInf p (ΓN p M H hpM) hj)
      (AlgebraicCurve.TwoChartIntegralModel.ιInf_toBase _ _ _) (AlgebraicCurve.TwoChartIntegralModel.ιInf_toBase _ _ _)
      𝔛.pi_chartInf ((IsLocalRing.residue ↥A).comp ρ) _ e₁ e₂ z hinf (offComp1 𝔛 A hA ρ hρ) hzV hG
    haveI := hwOI
    refine ⟨w.opensRange, hmem, ?_⟩
    have hwe : (Scheme.Hom.isoOpensRange w).inv ≫ w = w.opensRange.ι := by
      rw [Iso.inv_comp_eq, Scheme.Hom.isoOpensRange_hom_ι]
    have key : w.opensRange.ι ≫ 𝔛.π.1 = (Scheme.Hom.isoOpensRange w).inv ≫ (w ≫ 𝔛.π.1) := by
      rw [← Category.assoc, hwe]
    rw [key]
    exact MorphismProperty.comp_mem _ _ _ inferInstance hFU

end PiFibre

set_option maxHeartbeats 3200000 in

theorem solution
    (p M : ℕ) [Fact p.Prime] [NeZero M] (H : Subgroup (ZMod M)ˣ) (hpM : p ∣ M) [NeZero (M / p)]
    (hj : jqModC ℚ ∈ qExpFunctionFieldC ℚ (⊤ : Subgroup SL(2, ℤ)))
    (𝔛 : XHDRModelAtP p M H hpM hj)
    (A : ValuationSubring (AlgebraicClosure ℚ)) (hA : A.LiesOverPrime p)
    [CharP (ResidueField ↥A) p] [IsAlgClosed (ResidueField ↥A)]
    (ρ : R p →+* ↥A) (hρ : A.subtype.comp ρ = algebraMap (R p) (AlgebraicClosure ℚ))

    (y : {q : Spec (CommRingCat.of (AlgebraicClosure ℚ)) ⟶ 𝔛.Meta.C // q ≫ 𝔛.Meta.toBase = 𝟙 _})
    (u : SchemeHomOver (Spec.map (CommRingCat.ofHom ρ)) (toBase p (ΓM M H) hj))
    (hu : Spec.map (CommRingCat.ofHom A.subtype) ≫ u.1 = y.1 ≫ 𝔛.eeta ≫ pullback.fst _ _)
    (uκ : Spec (CommRingCat.of (ResidueField ↥A)) ⟶ fibre (Γ := ΓM M H) (hj := hj) ((IsLocalRing.residue ↥A).comp ρ))
    (huκ₁ : uκ ≫ pullback.fst _ _ = Spec.map (CommRingCat.ofHom (IsLocalRing.residue ↥A)) ≫ u.1)
    (huκ₂ : uκ ≫ pullback.snd _ _ = 𝟙 _)
    (P : closedPoints (𝔛.Mfib A hA ρ hρ).C)
    (hP : (𝔛.efib A hA ρ hρ ≫ 𝔛.comp A hA ρ hρ 0).base P.1 = uκ.base (IsLocalRing.closedPoint (ResidueField ↥A)))
    (hP₀ : ∀ n : ↥(pullback (𝔛.comp A hA ρ hρ 0) (𝔛.comp A hA ρ hρ 1)),
      (𝔛.Mfib A hA ρ hρ).placeOfPoint P ≠ 𝔛.placeOn0 A hA ρ hρ n) :
    ∃ V : (X p (ΓM M H) hj).Opens, Set.range u.1.base ⊆ (V : Set (X p (ΓM M H) hj)) ∧
      FormallyUnramified (V.ι ≫ 𝔛.π.1) := by
  haveI := 𝔛.efib_iso A hA ρ hρ
  set cp := IsLocalRing.closedPoint (ResidueField ↥A) with hcpdef
  have hinvE' : ∀ q, (inv (𝔛.efib A hA ρ hρ)).base ((𝔛.efib A hA ρ hρ).base q) = q := fun q => by
    rw [← Scheme.Hom.comp_apply, IsIso.hom_inv_id]; rfl
  have hcpA : (Spec.map (CommRingCat.ofHom (IsLocalRing.residue ↥A))).base cp = IsLocalRing.closedPoint ↥A :=
    IsLocalRing.comap_closedPoint (IsLocalRing.residue ↥A)

  have hxu : (pullback.fst (toBase p (ΓM M H) hj) (Spec.map (CommRingCat.ofHom ((IsLocalRing.residue ↥A).comp ρ)))).base
      (uκ.base cp) = u.1.base (IsLocalRing.closedPoint ↥A) := by
    rw [← Scheme.Hom.comp_apply, huκ₁, Scheme.Hom.comp_apply, hcpA]
  have hx1 : uκ.base cp ∉ Set.range (𝔛.comp A hA ρ hρ 1).base := by
    rintro ⟨z₁, hz₁⟩
    have hmem : (𝔛.efib A hA ρ hρ).base P.1 ∈ Set.range (pullback.fst (𝔛.comp A hA ρ hρ 0) (𝔛.comp A hA ρ hρ 1)).base := by
      rw [Scheme.Pullback.range_fst]
      refine ⟨z₁, ?_⟩
      rw [hz₁, ← hP, Scheme.Hom.comp_apply]
    obtain ⟨n, hn⟩ := hmem
    obtain ⟨h, hh⟩ := (𝔛.node_pin A hA ρ hρ n).2
    have hPn : (⟨_, h⟩ : closedPoints (𝔛.Mfib A hA ρ hρ).C) = P :=
      Subtype.ext (by change (inv (𝔛.efib A hA ρ hρ)).base _ = P.1; rw [hn, hinvE'])
    rw [hPn] at hh
    exact hP₀ n hh

  obtain ⟨V, hV, hFU⟩ := PiFibre.exists_opens_formallyUnramified_pi 𝔛 A hA ρ hρ _ hx1
  rw [hxu] at hV
  refine ⟨V, ?_, hFU⟩
  rintro _ ⟨t, rfl⟩
  exact ((IsLocalRing.specializes_closedPoint t).map u.1.base.hom.continuous).mem_open V.2 hV

