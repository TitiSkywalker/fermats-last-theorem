module
public import Definitions.Def_CerednikDrinfeld_QMFormalModuleOf
public import Definitions.Def_GoodReductionJacobian_BareDeformation
public import Definitions.Def_GoodReductionJacobian_IsRegluingBy
public import Definitions.Def_GoodReductionJacobian_RelativeGroupLawBaseChange
public import Definitions.Def_AlgebraicGeometry_OrderedAffineCoverComap
public import Definitions.Def_AlgebraicGeometry_OModulePresheafHom
public import Definitions.Def_AlgebraicGeometry_SquareZeroDeformation
public import Definitions.Def_AlgebraicGeometry_SquareZeroRelTangent
public import Definitions.Def_AlgebraicGeometry_SmallExtensionPairTangent
public import Definitions.Def_AlgebraicGeometry_TangentCoordsOfPair
public import Definitions.Def_AlgebraicGeometry_SmallExtensionTangentCoords
public import Definitions.Def_AlgebraicGeometry_TangentCoordsOfPairAt
public import Definitions.Def_Algebra_PointDerivations

public import Theorems.Thm_AlgebraicGeometry_IsPullback_exists_iso_Spec_quotient_comp_morphismRestrict_eq
public import Theorems.Thm_AlgebraicGeometry_SmallExtension_exists_pointDerivations_isTangentCoordsOfPairAt_of_flat
public import Theorems.Thm_AlgebraicGeometry_SmallExtension_isTangentCoordsOfPairAt_comp_of_flat
public import Theorems.Thm_AlgebraicGeometry_SmallExtension_isTangentCoordsOfPairAt_add
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_GoodReductionJacobian_BareDeformation_exists_pointDerivations_isTangentCoordsOfPairAt_of_isRegluingBy_bare

set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option synthInstance.maxHeartbeats 320000

p2m_open "CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra GoodReductionJacobian P2MW.S_GoodReductionJacobian_BareDeformation_exists_pointDerivations_isTangentCoordsOfPairAt_of_isRegluingBy_bare.GoodReductionJacobian QuaternionAlgebra CerednikDrinfeld CerednikDrinfeld.QM CerednikDrinfeld.SpecialFormal IsLocalRing AlgebraicGeometry.Scheme.TwoAffineOpenCover TensorProduct AlgebraicGeometry.SmallExtension"

open scoped Quaternion TensorProduct NumberField

universe u

noncomputable section

namespace GoodReductionJacobian
p2m_export "GoodReductionJacobian" "RelativeGroupLaw AbelianSchemePropertyBundle BareDeformation RelativeGroupLaw.baseChange"
namespace P2mRegluedClass
p2m_open "GoodReductionJacobian"

theorem exists_pointDerivations_pi {k : Type*} [Field k] {A : Type*} [CommRing A] [Algebra k A] (ev : A →+* k)
    {W : Type*} [AddCommGroup W] [Module k W] {ι' : Type*} {N : ι' → Type*} {M : ι' → Type*}
    [∀ i, AddCommGroup (N i)] [∀ i, Module k (N i)] [∀ i, AddCommGroup (M i)] [∀ i, Module k (M i)]
    (D : ∀ i, ↥(Algebra.PointDerivations k A ev (W →ₗ[k] N i))) (L : ∀ i, N i →ₗ[k] M i) :
    ∃ B : ↥(Algebra.PointDerivations k A ev (W →ₗ[k] ((i : ι') → M i))),
      ∀ (a : A) (w : W) (i : ι'), B.1 a w i = L i ((D i).1 a w) := by
  let B₀ : A →ₗ[k] (W →ₗ[k] ((i : ι') → M i)) :=
    { toFun := fun a => LinearMap.pi fun i => (L i).comp ((D i).1 a)
      map_add' := fun a a' => by
        apply LinearMap.ext; intro w; funext i
        simp only [LinearMap.pi_apply, LinearMap.comp_apply, map_add, LinearMap.add_apply, Pi.add_apply]
      map_smul' := fun r a => by
        apply LinearMap.ext; intro w; funext i
        simp only [LinearMap.pi_apply, LinearMap.comp_apply, map_smul, LinearMap.smul_apply, Pi.smul_apply,
          RingHom.id_apply] }
  refine ⟨⟨B₀, fun a a' => ?_⟩, fun a w i => rfl⟩
  apply LinearMap.ext; intro w; funext i
  show L i ((D i).1 (a * a') w) = (ev a • B₀ a' + ev a' • B₀ a) w i
  rw [(D i).2 a a']
  simp only [B₀, LinearMap.add_apply, LinearMap.smul_apply, map_add, map_smul, Pi.add_apply, Pi.smul_apply,
    LinearMap.coe_mk, AddHom.coe_mk, LinearMap.pi_apply, LinearMap.comp_apply]

theorem fromSpec_comp_eq {R : Type u} [CommRing R] {X : Scheme.{u}} (f : X ⟶ Spec (.of R)) {U : X.Opens}
    (hU : IsAffineOpen U) :
    letI := algebraOfHom f U
    hU.fromSpec ≫ f = Spec.map (CommRingCat.ofHom (algebraMap R Γ(X, U))) := by
  letI := algebraOfHom f U
  have h := IsAffineOpen.SpecMap_appLE_fromSpec f (isAffineOpen_top (Spec (.of R))) hU
    (show U ≤ f ⁻¹ᵁ ⊤ by simp)
  rw [← h, IsAffineOpen.fromSpec_top, Scheme.isoSpec_Spec_inv, ← Spec.map_comp]
  rfl

theorem flat_sections {R : Type u} [CommRing R] {X : Scheme.{u}} (f : X ⟶ Spec (.of R)) [hf : Flat f] {U : X.Opens}
    (hU : IsAffineOpen U) :
    letI := algebraOfHom f U
    Module.Flat R Γ(X, U) := by
  have h := HasRingHomProperty.appLE @Flat f hf ⟨⊤, isAffineOpen_top _⟩ ⟨U, hU⟩ (by simp)
  have h' : RingHom.Flat ((Scheme.ΓSpecIso (.of R)).inv ≫ f.appLE ⊤ U le_top).hom := by
    rw [CommRingCat.hom_comp]
    exact RingHom.Flat.comp (RingHom.Flat.of_bijective (Scheme.ΓSpecIso (.of R)).symm.commRingCatIsoToRingEquiv.bijective) h
  exact h'

section Charts

variable {T' : Type u} [CommRing T'] {X Y : Scheme.{u}} (q : X ⟶ Spec (CommRingCat.of T')) (qY : Y ⟶ Spec (CommRingCat.of T'))
  [IsSeparated q] (𝒲 : X.OrderedAffineCover) (m : ∀ i : 𝒲.ι, (↑(𝒲.U i) : Scheme.{u}) ⟶ Y)

variable {T : Type u} [CommRing T] (π : T' →+* T) {X₀ : Scheme.{u}} (q₀ : X₀ ⟶ Spec (CommRingCat.of T)) (G : X₀ ⟶ X)
  (v : X₀ ⟶ Y)

end Charts

section Sigma

variable {T' : Type u} [CommRing T'] [IsLocalRing T'] {X : Scheme.{u}} (q : X ⟶ Spec (CommRingCat.of T'))
  [IsSeparated q] (𝒲 : X.OrderedAffineCover)
  {Pk : Scheme.{u}} (bk : Pk ⟶ X) [IsAffineHom bk]
  (σ : ∀ {n : ℕ} (s : 𝒲.Idx n),
    letI := algebraOfHom q (𝒲.inter s)
    ((ResidueField T') ⊗[T'] Γ(X, 𝒲.inter s)) ≃+* Γ(Pk, (𝒲.comap bk).inter s))

end Sigma

end GoodReductionJacobian.P2mRegluedClass

open GoodReductionJacobian.P2mRegluedClass

theorem solution
    (B B₁ : Type) [CommRing B] [IsLocalRing B] [IsArtinianRing B] [IsAlgClosed (ResidueField B)]
    [CommRing B₁] [Algebra B B₁]
    (hπ : Function.Surjective (algebraMap B B₁)) (hker : IsNilpotent (RingHom.ker (algebraMap B B₁)))
    (hsmall : RingHom.ker (algebraMap B B₁) * maximalIdeal B = ⊥)
    {A₁ : Scheme.{0}} (f₁ : A₁ ⟶ Spec (CommRingCat.of B₁)) (L₁ : RelativeGroupLaw B₁ f₁) (hc₁ : L₁.IsCommutative)
    (h₁ : AbelianSchemePropertyBundle B₁ f₁)
    (hI : RingHom.ker (algebraMap B B₁) ≤ maximalIdeal B)
    (V : Type) [AddCommGroup V] [Module (ResidueField B) V] [Module.Finite (ResidueField B) V]
    [Module B V] [IsScalarTower B (ResidueField B) V]
    [Module (ResidueField B)ᵐᵒᵖ V] [IsCentralScalar (ResidueField B) V]
    (ι : V →ₗ[B] B) (hι : Function.Injective ι)
    (hιI : LinearMap.range ι = Submodule.restrictScalars B (RingHom.ker (algebraMap B B₁)))

    (D₀ : BareDeformation f₁ L₁ B) [IsSeparated D₀.f]
    (𝒰 : D₀.A.OrderedAffineCover) (i₀ : 𝒰.ι) (e₀ : Spec (CommRingCat.of B) ⟶ ↑(𝒰.U i₀)) (he₀ : e₀ ≫ (𝒰.U i₀).ι = (D₀.L.one (𝟙 _)).1)

    (e₁ : Spec (CommRingCat.of (ResidueField B)) ⟶ (((𝒰.baseChange D₀.f (ResidueField B)).U i₀) : Scheme.{0}))
    (he₁ : e₁ ≫ ((𝒰.baseChange D₀.f (ResidueField B)).U i₀).ι = ((RelativeGroupLaw.baseChange (specMap B (ResidueField B)) D₀.L).one (𝟙 _)).1)
    (σ : ∀ s : 𝒰.Idx 1,
      letI := algebraOfHom D₀.f (𝒰.inter s)
      ((ResidueField B) ⊗[B] Γ(D₀.A, 𝒰.inter s)) ≃+* Γ((pullback D₀.f (specMap B (ResidueField B))), (𝒰.baseChange D₀.f (ResidueField B)).inter s))
    (hσ₁ : ∀ (s : 𝒰.Idx 1) (x : Γ(D₀.A, 𝒰.inter s)),
      letI := algebraOfHom D₀.f (𝒰.inter s)
      σ s ((1 : (ResidueField B)) ⊗ₜ[B] x) =
        ((pullback D₀.f (specMap B (ResidueField B))).presheaf.map (homOfLE (𝒰.baseChange_inter_le D₀.f (ResidueField B) s)).op).hom
          (((pullback.fst D₀.f (specMap B (ResidueField B))).app (𝒰.inter s)).hom x))
    (hσ₂ : ∀ (s : 𝒰.Idx 1) (a : (ResidueField B)),
      letI := algebraOfHom D₀.f (𝒰.inter s)
      letI := algebraOfHom (pullback.snd D₀.f (specMap B (ResidueField B))) ((𝒰.baseChange D₀.f (ResidueField B)).inter s)
      σ s (a ⊗ₜ[B] (1 : Γ(D₀.A, 𝒰.inter s))) = algebraMap (ResidueField B) Γ((pullback D₀.f (specMap B (ResidueField B))), (𝒰.baseChange D₀.f (ResidueField B)).inter s) a)
    (τ : ∀ s : 𝒰.Idx 1, ((↑(𝒰.inter s) : Scheme.{0}) ≅ ↑(𝒰.inter s)))
    (D : BareDeformation f₁ L₁ B) (hD : D₀.IsRegluingBy 𝒰 τ D) :
    letI := algebraOfHom (pullback.snd D₀.f (specMap B (ResidueField B))) ((𝒰.baseChange D₀.f (ResidueField B)).U i₀)
    ∃ c : ↥(Algebra.PointDerivations (ResidueField B) Γ((pullback D₀.f (specMap B (ResidueField B))), ((𝒰.baseChange D₀.f (ResidueField B)).U i₀)) ((((𝒰.baseChange D₀.f (ResidueField B)).U i₀).topIso.inv ≫ e₁.appTop ≫ (Scheme.ΓSpecIso (CommRingCat.of (ResidueField B))).hom).hom) (Module.Dual (ResidueField B) V →ₗ[(ResidueField B)] ((OModulePresheaf.unit (pullback.snd D₀.f (specMap B (ResidueField B)))).cochain (𝒰.baseChange D₀.f (ResidueField B)) 1))),
      ∀ s : 𝒰.Idx 1,
        letI := algebraOfHom D₀.f (𝒰.inter s)
        ∃ cs : Γ((pullback D₀.f (specMap B (ResidueField B))), ((𝒰.baseChange D₀.f (ResidueField B)).U i₀)) → (Module.Dual (ResidueField B) V →ₗ[(ResidueField B)] ((ResidueField B) ⊗[B] Γ(D₀.A, 𝒰.inter s))),
          AlgebraicGeometry.SmallExtension.IsTangentCoordsOfPairAt (RingHom.ker (algebraMap B B₁)) V ι Γ(D₀.A, 𝒰.inter s)
            ((Scheme.OrderedAffineCover.isAffineOpen_inter D₀.f 𝒰 s).fromSpec)
            ((Scheme.OrderedAffineCover.isAffineOpen_inter D₀.f 𝒰 s).isoSpec.inv ≫ (τ s).hom ≫ (𝒰.inter s).ι)
            (pullback.snd D₀.f (specMap B (ResidueField B))) (RelativeGroupLaw.baseChange (specMap B (ResidueField B)) D₀.L) (pullback.fst D₀.f (specMap B (ResidueField B))) ((𝒰.baseChange D₀.f (ResidueField B)).U i₀) cs ∧
          ∀ (a : Γ((pullback D₀.f (specMap B (ResidueField B))), ((𝒰.baseChange D₀.f (ResidueField B)).U i₀))) (ξ : Module.Dual (ResidueField B) V), σ s (cs a ξ) = c.1 a ξ s := by
  classical
  obtain ⟨hτf, hτg, ιD, hιopen, hιf, hιsurj, hιg, hιτ⟩ := hD
  haveI : Smooth D₀.f := D₀.bundle.smooth
  haveI hflat : Flat D₀.f := inferInstance
  have haff : ∀ {n : ℕ} (s : 𝒰.Idx n), IsAffineOpen (𝒰.inter s) := fun s => Scheme.OrderedAffineCover.isAffineOpen_inter D₀.f 𝒰 s
  have hspec : specMap B (ResidueField B) = Spec.map (CommRingCat.ofHom (residue B)) := by
    show Spec.map (CommRingCat.ofHom (algebraMap B (ResidueField B))) = _
    rw [IsLocalRing.ResidueField.algebraMap_eq]
  have hak : IsPullback (pullback.fst D₀.f (specMap B (ResidueField B))) (pullback.snd D₀.f (specMap B (ResidueField B)))
      D₀.f (Spec.map (CommRingCat.ofHom (residue B))) := by
    rw [← hspec]; exact IsPullback.of_hasPullback _ _
  have hUe : IsAffineOpen ((𝒰.baseChange D₀.f (ResidueField B)).U i₀) := (𝒰.baseChange D₀.f (ResidueField B)).isAffineOpen i₀
  letI instUe := algebraOfHom (pullback.snd D₀.f (specMap B (ResidueField B))) ((𝒰.baseChange D₀.f (ResidueField B)).U i₀)

  have hδ : ∀ s : 𝒰.Idx 1,
      letI := algebraOfHom D₀.f (𝒰.inter s)
      ∃ δ : ↥(Algebra.PointDerivations (ResidueField B) Γ((pullback D₀.f (specMap B (ResidueField B))), ((𝒰.baseChange D₀.f (ResidueField B)).U i₀))
          ((((𝒰.baseChange D₀.f (ResidueField B)).U i₀).topIso.inv ≫ e₁.appTop ≫ (Scheme.ΓSpecIso (CommRingCat.of (ResidueField B))).hom).hom)
          (Module.Dual (ResidueField B) V →ₗ[ResidueField B] ((ResidueField B) ⊗[B] Γ(D₀.A, 𝒰.inter s)))),
        IsTangentCoordsOfPairAt (RingHom.ker (algebraMap B B₁)) V ι Γ(D₀.A, 𝒰.inter s)
          ((Scheme.OrderedAffineCover.isAffineOpen_inter D₀.f 𝒰 s).fromSpec)
          ((Scheme.OrderedAffineCover.isAffineOpen_inter D₀.f 𝒰 s).isoSpec.inv ≫ (τ s).hom ≫ (𝒰.inter s).ι)
          (pullback.snd D₀.f (specMap B (ResidueField B))) (RelativeGroupLaw.baseChange (specMap B (ResidueField B)) D₀.L)
          (pullback.fst D₀.f (specMap B (ResidueField B))) ((𝒰.baseChange D₀.f (ResidueField B)).U i₀) (fun a => δ.1 a) := by
    intro s
    letI := algebraOfHom D₀.f (𝒰.inter s)
    haveI : Module.Flat B Γ(D₀.A, 𝒰.inter s) := flat_sections D₀.f (haff s)
    have hu : (haff s).fromSpec ≫ D₀.f = Spec.map (CommRingCat.ofHom (algebraMap B Γ(D₀.A, 𝒰.inter s))) :=
      fromSpec_comp_eq D₀.f (haff s)
    have hv : ((haff s).isoSpec.inv ≫ (τ s).hom ≫ (𝒰.inter s).ι) ≫ D₀.f = Spec.map (CommRingCat.ofHom (algebraMap B Γ(D₀.A, 𝒰.inter s))) := by
      rw [Category.assoc, Category.assoc, hτf s, ← Category.assoc, IsAffineOpen.isoSpec_inv_ι]
      exact hu
    have huv : Spec.map (CommRingCat.ofHom (Ideal.Quotient.mk ((RingHom.ker (algebraMap B B₁)).map (algebraMap B Γ(D₀.A, 𝒰.inter s))))) ≫
          (haff s).fromSpec
        = Spec.map (CommRingCat.ofHom (Ideal.Quotient.mk ((RingHom.ker (algebraMap B B₁)).map (algebraMap B Γ(D₀.A, 𝒰.inter s))))) ≫
          ((haff s).isoSpec.inv ≫ (τ s).hom ≫ (𝒰.inter s).ι) := by
      obtain ⟨-, ε, hε⟩ := AlgebraicGeometry.IsPullback.exists_iso_Spec_quotient_comp_morphismRestrict_eq (algebraMap B B₁) hπ hker
        D₀.f f₁ D₀.g D₀.cart (𝒰.inter s) (haff s)
      have hε' : Spec.map (CommRingCat.ofHom (Ideal.Quotient.mk ((RingHom.ker (algebraMap B B₁)).map (algebraMap B Γ(D₀.A, 𝒰.inter s)))))
          ≫ (haff s).isoSpec.inv = ε.hom ≫ (D₀.g ∣_ 𝒰.inter s) := by
        rw [← hε, Category.assoc, Category.assoc, Iso.hom_inv_id, Category.comp_id]
      rw [← IsAffineOpen.isoSpec_inv_ι, ← Category.assoc, hε', ← Category.assoc, hε', Category.assoc, Category.assoc,
        ← Category.assoc (D₀.g ∣_ 𝒰.inter s), hτg s]
    exact AlgebraicGeometry.SmallExtension.exists_pointDerivations_isTangentCoordsOfPairAt_of_flat
      (RingHom.ker (algebraMap B B₁)) hI hsmall V ι hι hιI Γ(D₀.A, 𝒰.inter s) D₀.f _ hu _ hv huv
      (pullback.snd D₀.f (specMap B (ResidueField B))) (RelativeGroupLaw.baseChange (specMap B (ResidueField B)) D₀.L)
      (pullback.fst D₀.f (specMap B (ResidueField B))) hak _ hUe e₁ he₁
  choose δ hδ using hδ

  have σlin : ∀ s : 𝒰.Idx 1,
      letI := algebraOfHom D₀.f (𝒰.inter s)
      ∃ L : ((ResidueField B) ⊗[B] Γ(D₀.A, 𝒰.inter s)) →ₗ[ResidueField B]
          (OModulePresheaf.unit (pullback.snd D₀.f (specMap B (ResidueField B)))).obj ((𝒰.baseChange D₀.f (ResidueField B)).inter s),
        ∀ x, L x = σ s x := by
    intro s
    letI := algebraOfHom D₀.f (𝒰.inter s)
    letI := algebraOfHom (pullback.snd D₀.f (specMap B (ResidueField B))) ((𝒰.baseChange D₀.f (ResidueField B)).inter s)
    refine ⟨{ toFun := fun x => σ s x, map_add' := fun x y => map_add (σ s) x y, map_smul' := fun r x => ?_ }, fun x => rfl⟩
    show σ s (r • x) = r • σ s x
    rw [Algebra.smul_def, Algebra.TensorProduct.algebraMap_apply, Algebra.algebraMap_self, RingHom.id_apply, map_mul,
      hσ₂ s r, ← Algebra.smul_def]
  choose σL hσL using σlin

  obtain ⟨c, hc0⟩ := exists_pointDerivations_pi
    ((((𝒰.baseChange D₀.f (ResidueField B)).U i₀).topIso.inv ≫ e₁.appTop ≫ (Scheme.ΓSpecIso (CommRingCat.of (ResidueField B))).hom).hom)
    (M := fun s : (𝒰.baseChange D₀.f (ResidueField B)).Idx 1 =>
      (OModulePresheaf.unit (pullback.snd D₀.f (specMap B (ResidueField B)))).obj ((𝒰.baseChange D₀.f (ResidueField B)).inter s))
    (fun s : (𝒰.baseChange D₀.f (ResidueField B)).Idx 1 => δ s) (fun s => σL s)
  refine ⟨c, fun s => ⟨fun a => (δ s).1 a, hδ s, fun a ξ => ?_⟩⟩
  rw [hc0, hσL]
