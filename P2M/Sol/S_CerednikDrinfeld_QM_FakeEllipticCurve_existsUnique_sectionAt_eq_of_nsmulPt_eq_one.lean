module
public import Definitions.Def_CerednikDrinfeld_QMFineModuli
public import Theorems.Thm_CerednikDrinfeld_QM_FakeEllipticCurve_isReduced_pullback_one_of_natCast_ne_zero
public import Theorems.Thm_AlgebraicGeometry_exists_comp_fromSpecResidueField_eq_of_range_subset_singleton
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_existsUnique_sectionAt_eq_of_nsmulPt_eq_one
attribute [-instance] GoodReductionJacobian.RelativeGroupLaw.isIso_endKerStr_schemeHomOverId
attribute [-simp] GoodReductionJacobian.RelativeGroupLaw.nsmul_zero GoodReductionJacobian.RelativeGroupLaw.mem_torsionSubset GoodReductionJacobian.RelativeGroupLaw.nsmul_succ NeronModelInfra.schemeHomOverNpow_succ NeronModelInfra.schemeHomOverNpow_zero NeronModelInfra.NeronModelPropertyBundle.endExtensionEquiv_symm_restrict NeronModelInfra.schemeHomOverComp_id_left NeronModelInfra.schemeHomOverComp_id_right NeronModelInfra.schemeHomOverId_coe NeronModelInfra.NeronModelPropertyBundle.endExtensionEquiv_apply NeronModelInfra.NeronModelPropertyBundle.restrict_endExtensionEquiv_symm NeronModelInfra.schemeHomOverComp_coe

set_option autoImplicit false

universe u

p2m_open "CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra~schemeHomOverComp GoodReductionJacobian CerednikDrinfeld CerednikDrinfeld.QM QuaternionAlgebra"
open scoped Quaternion

namespace GLUEaux

variable {R : Type u} [CommRing R]

theorem eq_one_of_mul_self {A : Scheme.{u}} {f : A ⟶ Spec (CommRingCat.of R)} (L : RelativeGroupLaw R f)
    {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R)) (y : SchemeHomOver t f) (h : L.mul t y y = y) :
    y = L.one t := by
  have := congrArg (L.mul t (L.inv t y)) h
  rw [← L.mul_assoc, L.inv_mul_cancel, L.one_mul] at this
  exact this

theorem map_one_of_hom {A A' : Scheme.{u}} {f : A ⟶ Spec (CommRingCat.of R)} {f' : A' ⟶ Spec (CommRingCat.of R)}
    (L : RelativeGroupLaw R f) (L' : RelativeGroupLaw R f') (φ : A ⟶ A') (hφ : φ ≫ f' = f)
    (hhom : ∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R)) (P Q : SchemeHomOver t f),
      mapPt φ hφ (L.mul t P Q) = L'.mul t (mapPt φ hφ P) (mapPt φ hφ Q))
    {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R)) :
    mapPt φ hφ (L.one t) = L'.one t := by
  apply eq_one_of_mul_self
  rw [← hhom, L.one_mul]

theorem map_nsmulPt_of_hom {A A' : Scheme.{u}} {f : A ⟶ Spec (CommRingCat.of R)} {f' : A' ⟶ Spec (CommRingCat.of R)}
    (L : RelativeGroupLaw R f) (L' : RelativeGroupLaw R f') (φ : A ⟶ A') (hφ : φ ≫ f' = f)
    (hhom : ∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R)) (P Q : SchemeHomOver t f),
      mapPt φ hφ (L.mul t P Q) = L'.mul t (mapPt φ hφ P) (mapPt φ hφ Q))
    {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R)) (n : ℕ) (P : SchemeHomOver t f) :
    mapPt φ hφ (nsmulPt L t n P) = nsmulPt L' t n (mapPt φ hφ P) := by
  induction n with
  | zero => exact map_one_of_hom L L' φ hφ hhom t
  | succ n ih => simp only [nsmulPt]; rw [hhom, ih]

theorem mapPt_mapPt {A A' A'' : Scheme.{u}} {f : A ⟶ Spec (CommRingCat.of R)} {f' : A' ⟶ Spec (CommRingCat.of R)}
    {f'' : A'' ⟶ Spec (CommRingCat.of R)} (φ : A ⟶ A') (hφ : φ ≫ f' = f) (ψ : A' ⟶ A'') (hψ : ψ ≫ f'' = f')
    {T : Scheme.{u}} {t : T ⟶ Spec (CommRingCat.of R)} (P : SchemeHomOver t f) :
    mapPt ψ hψ (mapPt φ hφ P) = mapPt (φ ≫ ψ) (by rw [Category.assoc, hψ, hφ]) P := by
  apply Subtype.ext; simp [mapPt, Category.assoc]

end GLUEaux

namespace GLUEact

variable {a b : ℚ} {Λ : Submodule ℤ ℍ[ℚ, a, b]} {N : ℕ} {S : Type u} [CommRing S]

end GLUEact

namespace GLUEgrp

variable {R : Type u} [CommRing R] {A : Scheme.{u}} {f : A ⟶ Spec (CommRingCat.of R)} (L : RelativeGroupLaw R f)
  {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R))

end GLUEgrp

namespace GLUEbc

section A

variable {K : Type u} [Field K] [IsAlgClosed K]

theorem discreteTopology_of_isFinite {Z : Scheme.{u}} (g : Z ⟶ Spec (CommRingCat.of K)) [IsFinite g] :
    DiscreteTopology ↥Z := by
  have h0 : DiscreteTopology ↥(Spec (CommRingCat.of K)) := ⟨Subsingleton.elim _ _⟩
  have h1 : _root_.IsDiscrete (Set.univ : Set ↥(Spec (CommRingCat.of K))) := isDiscrete_univ_iff.mpr h0
  have h2 := g.isDiscrete_preimage h1
  rw [Set.preimage_univ] at h2
  exact isDiscrete_univ_iff.mp h2

theorem isClosed_singleton_of_isFinite {Z : Scheme.{u}} (g : Z ⟶ Spec (CommRingCat.of K)) [IsFinite g] (x : ↥Z) :
    IsClosed ({x} : Set ↥Z) := by
  haveI := discreteTopology_of_isFinite g
  exact isClosed_discrete _

theorem eq_specMap_comp_pointOfClosedPoint {Z : Scheme.{u}} (g : Z ⟶ Spec (CommRingCat.of K)) [IsFinite g]
    (k' : Type u) [Field k'] (sk : K →+* k')
    (z : Spec (CommRingCat.of k') ⟶ Z) (hz : z ≫ g = Spec.map (CommRingCat.ofHom sk)) :
    z = Spec.map (CommRingCat.ofHom sk) ≫
      pointOfClosedPoint g (z.base (IsLocalRing.closedPoint k')) (isClosed_singleton_of_isFinite g _) := by
  set x := z.base (IsLocalRing.closedPoint k') with hx
  have hxc : IsClosed ({x} : Set ↥Z) := isClosed_singleton_of_isFinite g _
  haveI : IsAffine Z := isAffine_of_isAffineHom g
  have hrange : Set.range z.base ⊆ {x} := by
    rintro _ ⟨p, rfl⟩
    rw [Set.mem_singleton_iff, Subsingleton.elim p (IsLocalRing.closedPoint k')]
  obtain ⟨t, ht⟩ :=
    AlgebraicGeometry.exists_comp_fromSpecResidueField_eq_of_range_subset_singleton z x hxc hrange
  have hfrom : Z.fromSpecResidueField x =
      Spec.map (residueFieldIsoBase g x hxc).inv ≫ pointOfClosedPoint g x hxc := by
    rw [pointOfClosedPoint, ← Category.assoc, ← Spec.map_comp, Iso.hom_inv_id, Spec.map_id, Category.id_comp]
  have ht' : t ≫ Spec.map (residueFieldIsoBase g x hxc).inv = Spec.map (CommRingCat.ofHom sk) := by
    have := hz
    rw [← ht, hfrom, Category.assoc, Category.assoc, pointOfClosedPoint_comp, Category.comp_id] at this
    exact this
  rw [← ht', Category.assoc, ← hfrom, ht]

theorem base_specMap_comp {Z : Scheme.{u}} (k' : Type u) [Field k'] (sk : K →+* k')
    (p : Spec (CommRingCat.of K) ⟶ Z) :
    (Spec.map (CommRingCat.ofHom sk) ≫ p).base (IsLocalRing.closedPoint k') = p.base (IsLocalRing.closedPoint K) := by
  rw [Scheme.Hom.comp_base, TopCat.coe_comp, Function.comp_apply,
    Subsingleton.elim ((Spec.map (CommRingCat.ofHom sk)).base (IsLocalRing.closedPoint k')) (IsLocalRing.closedPoint K)]

theorem bijective_specMap_comp {Z : Scheme.{u}} (g : Z ⟶ Spec (CommRingCat.of K)) [IsFinite g]
    (k' : Type u) [Field k'] (sk : K →+* k') :
    Function.Bijective (fun p : {p : Spec (CommRingCat.of K) ⟶ Z // p ≫ g = 𝟙 _} =>
      (⟨Spec.map (CommRingCat.ofHom sk) ≫ p.1, by rw [Category.assoc, p.2, Category.comp_id]⟩ :
        {z : Spec (CommRingCat.of k') ⟶ Z // z ≫ g = Spec.map (CommRingCat.ofHom sk)})) := by
  constructor
  · rintro ⟨p₁, hp₁⟩ ⟨p₂, hp₂⟩ h
    have h' := congrArg (fun z : {z : Spec (CommRingCat.of k') ⟶ Z // z ≫ g = Spec.map (CommRingCat.ofHom sk)} =>
      z.1.base (IsLocalRing.closedPoint k')) h
    simp only [base_specMap_comp] at h'
    exact Subtype.ext (ext_of_apply_closedPoint_eq g hp₁ hp₂ h')
  · rintro ⟨z, hz⟩
    refine ⟨⟨pointOfClosedPoint g (z.base (IsLocalRing.closedPoint k')) (isClosed_singleton_of_isFinite g _),
      pointOfClosedPoint_comp _ _ _⟩, Subtype.ext ?_⟩
    exact (eq_specMap_comp_pointOfClosedPoint g k' sk z hz).symm

end A

section B

variable {K : Type u} [Field K] {a b : ℚ} {Λ : Submodule ℤ ℍ[ℚ, a, b]} {N : ℕ}
  (E E' : FakeEllipticCurve Λ N K) (φ : E.A ⟶ E'.A)

theorem fst_comp_f (hφ : φ ≫ E'.f = E.f) :
    pullback.fst φ (E'.L.one (𝟙 (Spec (CommRingCat.of K)))).1 ≫ E.f =
      pullback.snd φ (E'.L.one (𝟙 (Spec (CommRingCat.of K)))).1 := by
  rw [← hφ, ← Category.assoc, pullback.condition, Category.assoc, (E'.L.one (𝟙 (Spec (CommRingCat.of K)))).2,
    Category.comp_id]

noncomputable def ptsOverEquivFactorsThrough (hφ : φ ≫ E'.f = E.f) (k' : Type u) [Field k'] (sk : K →+* k') :
    {z : Spec (CommRingCat.of k') ⟶ pullback φ (E'.L.one (𝟙 (Spec (CommRingCat.of K)))).1 //
        z ≫ (pullback.fst φ (E'.L.one (𝟙 (Spec (CommRingCat.of K)))).1 ≫ E.f) = Spec.map (CommRingCat.ofHom sk)} ≃
    {P : SchemeHomOver (geomPoint k' sk) E.f //
        FactorsThrough (pullback.fst φ (E'.L.one (𝟙 (Spec (CommRingCat.of K)))).1) P} where
  toFun z := ⟨⟨z.1 ≫ pullback.fst φ (E'.L.one (𝟙 (Spec (CommRingCat.of K)))).1, by
      rw [Category.assoc]; exact z.2⟩, ⟨z.1, rfl⟩⟩
  invFun P := ⟨pullback.lift P.1.1 (geomPoint k' sk) (by
      obtain ⟨z, hz⟩ := P.2
      rw [← hz, Category.assoc, pullback.condition, ← Category.assoc, ← fst_comp_f E E' φ hφ, ← Category.assoc z, hz]
      exact congrArg (· ≫ _) P.1.2), by
    rw [← Category.assoc, pullback.lift_fst]; exact P.1.2⟩
  left_inv z := by
    apply Subtype.ext
    apply pullback.hom_ext
    · rw [pullback.lift_fst]
    · rw [pullback.lift_snd, ← fst_comp_f E E' φ hφ, ← Category.assoc]; exact z.2.symm
  right_inv P := by
    apply Subtype.ext; apply Subtype.ext
    simp only [pullback.lift_fst]

end B

section C

variable {R : Type u} [CommRing R]

private theorem _root_.GLUEbc.eq_one_of_mul_self {A : Scheme.{u}} {f : A ⟶ Spec (CommRingCat.of R)} (L : RelativeGroupLaw R f)
    {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R)) (y : SchemeHomOver t f) (h : L.mul t y y = y) :
    y = L.one t := by
  have := congrArg (L.mul t (L.inv t y)) h
  rw [← L.mul_assoc, L.inv_mul_cancel, L.one_mul] at this
  exact this

p2m_export "GLUEbc" "eq_one_of_mul_self"

variable {K : Type u} [Field K] {a b : ℚ} {Λ : Submodule ℤ ℍ[ℚ, a, b]} {N : ℕ}
  (E E' : FakeEllipticCurve Λ N K) (φ : E.A ⟶ E'.A) (hφ : φ ≫ E'.f = E.f)

end C

section D

variable {K : Type u} [Field K] [IsAlgClosed K] {a b : ℚ} {Λ : Submodule ℤ ℍ[ℚ, a, b]} {N : ℕ}

end D

end GLUEbc

theorem solution
    {a b : ℚ} {Λ : Submodule ℤ ℍ[ℚ, a, b]} {N : ℕ}
    (k : Type) [Field k] [IsAlgClosed k] (E : FakeEllipticCurve Λ N k) (m : ℕ) (hm : (m : k) ≠ 0)
    (k' : Type) [Field k'] (sk : k →+* k')
    (Q : SchemeHomOver (geomPoint k' sk) E.f)
    (hQ : nsmulPt E.L (geomPoint k' sk) m Q = E.L.one (geomPoint k' sk)) :
    ∃! Q₀ : SchemeHomOver (𝟙 (Spec (CommRingCat.of k))) E.f,
      nsmulPt E.L (𝟙 (Spec (CommRingCat.of k))) m Q₀ = E.L.one (𝟙 (Spec (CommRingCat.of k))) ∧
        FakeEllipticCurve.sectionAt Q₀ k' sk = Q := by
  classical

  let idPt : SchemeHomOver E.f E.f := ⟨𝟙 E.A, Category.id_comp _⟩
  let φm : E.A ⟶ E.A := (nsmulPt E.L E.f m idPt).1
  have hφm : φm ≫ E.f = E.f := (nsmulPt E.L E.f m idPt).2
  have mapPt_φm : ∀ {T : Scheme.{0}} (t : T ⟶ Spec (CommRingCat.of k)) (P : SchemeHomOver t E.f),
      mapPt φm hφm P = nsmulPt E.L t m P := by
    intro T t P

    have nat : ∀ n : ℕ, schemeHomOverComp P.1 P.2 (nsmulPt E.L E.f n idPt) = nsmulPt E.L t n (schemeHomOverComp P.1 P.2 idPt) := by
      intro n
      induction n with
      | zero => exact E.L.one_natural E.f t P.1 P.2
      | succ n ih => simp only [nsmulPt]; rw [E.L.mul_natural, ih]
    have hid : schemeHomOverComp P.1 P.2 idPt = P := by apply Subtype.ext; simp [idPt]
    have := nat m
    rw [hid] at this
    rw [← this]
    apply Subtype.ext; simp [mapPt, schemeHomOverComp, φm]
  have φm_hom : ∀ {T : Scheme.{0}} (t : T ⟶ Spec (CommRingCat.of k)) (P Q : SchemeHomOver t E.f),
      mapPt φm hφm (E.L.mul t P Q) = E.L.mul t (mapPt φm hφm P) (mapPt φm hφm Q) := by
    intro T t P Q
    letI : CommGroup (SchemeHomOver t E.f) := { E.L.pointGroup t with mul_comm := E.comm t }
    have pow_eq : ∀ (n : ℕ) (R : SchemeHomOver t E.f), R ^ n = nsmulPt E.L t n R := by
      intro n R; induction n with
      | zero => rfl
      | succ n ih => rw [pow_succ, ih]; rfl
    rw [mapPt_φm, mapPt_φm, mapPt_φm, ← pow_eq, ← pow_eq, ← pow_eq]
    exact mul_pow P Q m
  have φm_act : ∀ x : ↥Λ, E.act x ≫ φm = φm ≫ E.act x := by
    intro x
    have h1 : mapPt (E.act x ≫ φm) (by rw [Category.assoc, hφm, E.act_over]) idPt =
        mapPt (φm ≫ E.act x) (by rw [Category.assoc, E.act_over, hφm]) idPt := by
      rw [← GLUEaux.mapPt_mapPt (E.act x) (E.act_over x) φm hφm, ← GLUEaux.mapPt_mapPt φm hφm (E.act x) (E.act_over x),
        mapPt_φm, mapPt_φm]
      exact (GLUEaux.map_nsmulPt_of_hom E.L E.L (E.act x) (E.act_over x) (E.act_hom x) E.f m idPt).symm
    have := congrArg Subtype.val h1
    simpa [mapPt, idPt] using this

  obtain ⟨-, -, hfin⟩ := CerednikDrinfeld.QM.FakeEllipticCurve.isReduced_pullback_one_of_natCast_ne_zero
    k E E φm hφm φm_hom φm_act (𝟙 E.A) (Category.id_comp _) m hm
    (fun t P => by rw [show mapPt (𝟙 E.A) (Category.id_comp _) (mapPt φm hφm P) = mapPt φm hφm P from
      Subtype.ext (Category.comp_id _)]; exact mapPt_φm t P)
    (fun t Q => by rw [show mapPt (𝟙 E.A) (Category.id_comp _) Q = Q from Subtype.ext (Category.comp_id _)]; exact mapPt_φm t Q)
  haveI := hfin

  let eZ := GLUEbc.ptsOverEquivFactorsThrough E E φm hφm k' sk
  have hbij := GLUEbc.bijective_specMap_comp
    (Limits.pullback.fst φm (E.L.one (𝟙 (Spec (CommRingCat.of k)))).1 ≫ E.f) k' sk

  have one_nat : ∀ {T : Scheme.{0}} (t : T ⟶ Spec (CommRingCat.of k)),
      (E.L.one t).1 = t ≫ (E.L.one (𝟙 (Spec (CommRingCat.of k)))).1 := by
    intro T t
    have := E.L.one_natural (𝟙 _) t t (Category.comp_id t)
    exact (congrArg Subtype.val this).symm
  have hfst_f : Limits.pullback.fst φm (E.L.one (𝟙 (Spec (CommRingCat.of k)))).1 ≫ E.f =
      Limits.pullback.snd φm (E.L.one (𝟙 (Spec (CommRingCat.of k)))).1 := by
    have h0 : Limits.pullback.fst φm (E.L.one (𝟙 (Spec (CommRingCat.of k)))).1 ≫ φm ≫ E.f =
        Limits.pullback.snd φm (E.L.one (𝟙 (Spec (CommRingCat.of k)))).1 := by
      rw [← Category.assoc, Limits.pullback.condition, Category.assoc, (E.L.one (𝟙 (Spec (CommRingCat.of k)))).2,
        Category.comp_id]
    rwa [hφm] at h0
  have hpts : ∀ {T : Scheme.{0}} (t : T ⟶ Spec (CommRingCat.of k)) (P : SchemeHomOver t E.f),
      FactorsThrough (Limits.pullback.fst φm (E.L.one (𝟙 (Spec (CommRingCat.of k)))).1) P ↔ nsmulPt E.L t m P = E.L.one t := by
    intro T t P
    rw [← mapPt_φm]
    constructor
    · rintro ⟨c, hc⟩
      apply Subtype.ext
      show P.1 ≫ φm = (E.L.one t).1
      have ht : c ≫ Limits.pullback.snd φm (E.L.one (𝟙 (Spec (CommRingCat.of k)))).1 = t := by
        rw [← hfst_f, ← Category.assoc, hc]; exact P.2
      rw [one_nat, ← hc, Category.assoc, Limits.pullback.condition, ← Category.assoc, ht]
    · intro h
      have h1 : P.1 ≫ φm = t ≫ (E.L.one (𝟙 (Spec (CommRingCat.of k)))).1 := by
        rw [← one_nat]; exact congrArg Subtype.val h
      exact ⟨Limits.pullback.lift P.1 t h1, Limits.pullback.lift_fst _ _ _⟩
  have hQker : FactorsThrough (Limits.pullback.fst φm (E.L.one (𝟙 (Spec (CommRingCat.of k)))).1) Q := (hpts _ Q).2 hQ

  let z := eZ.symm ⟨Q, hQker⟩
  have hz : z.1 ≫ Limits.pullback.fst φm (E.L.one (𝟙 (Spec (CommRingCat.of k)))).1 = Q.1 := by
    have := congrArg (fun w => (w.1 : SchemeHomOver (geomPoint k' sk) E.f).1) (eZ.apply_symm_apply ⟨Q, hQker⟩)
    exact this
  obtain ⟨p, hp⟩ := hbij.2 z
  have hp1 : Spec.map (CommRingCat.ofHom sk) ≫ p.1 = z.1 := congrArg Subtype.val hp
  refine ⟨⟨p.1 ≫ Limits.pullback.fst φm (E.L.one (𝟙 (Spec (CommRingCat.of k)))).1, by rw [Category.assoc]; exact p.2⟩,
    ⟨(hpts _ _).1 ⟨p.1, rfl⟩, ?_⟩, ?_⟩
  ·
    apply Subtype.ext
    show geomPoint k' sk ≫ p.1 ≫ Limits.pullback.fst φm (E.L.one (𝟙 (Spec (CommRingCat.of k)))).1 = Q.1
    rw [← hz, ← hp1, Category.assoc]; rfl
  ·
    rintro Q₁ ⟨hQ₁tors, hQ₁sec⟩
    obtain ⟨c₁, hc₁⟩ := (hpts _ Q₁).2 hQ₁tors

    have hc₁sec : c₁ ≫ (Limits.pullback.fst φm (E.L.one (𝟙 (Spec (CommRingCat.of k)))).1 ≫ E.f) = 𝟙 _ := by
      rw [← Category.assoc, hc₁]; exact Q₁.2

    have hz₁ : (⟨Spec.map (CommRingCat.ofHom sk) ≫ c₁, by rw [Category.assoc, hc₁sec, Category.comp_id]⟩ :
        {w : Spec (CommRingCat.of k') ⟶ Limits.pullback φm (E.L.one (𝟙 (Spec (CommRingCat.of k)))).1 //
          w ≫ (Limits.pullback.fst φm (E.L.one (𝟙 (Spec (CommRingCat.of k)))).1 ≫ E.f) = Spec.map (CommRingCat.ofHom sk)}) = z := by
      apply eZ.injective
      rw [Equiv.apply_symm_apply]
      apply Subtype.ext; apply Subtype.ext
      show (Spec.map (CommRingCat.ofHom sk) ≫ c₁) ≫ Limits.pullback.fst φm (E.L.one (𝟙 (Spec (CommRingCat.of k)))).1 = Q.1
      rw [Category.assoc, hc₁, ← hQ₁sec]; rfl
    have hpc : (⟨c₁, hc₁sec⟩ : {w : Spec (CommRingCat.of k) ⟶ Limits.pullback φm (E.L.one (𝟙 (Spec (CommRingCat.of k)))).1 //
        w ≫ (Limits.pullback.fst φm (E.L.one (𝟙 (Spec (CommRingCat.of k)))).1 ≫ E.f) = 𝟙 _}) = p := by
      apply hbij.1
      rw [hp]; exact hz₁
    apply Subtype.ext
    show Q₁.1 = p.1 ≫ Limits.pullback.fst φm (E.L.one (𝟙 (Spec (CommRingCat.of k)))).1
    rw [← hpc, hc₁]
