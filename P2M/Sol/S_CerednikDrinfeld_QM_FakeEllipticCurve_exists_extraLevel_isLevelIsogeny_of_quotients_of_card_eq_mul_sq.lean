module
public import Definitions.Def_CerednikDrinfeld_QMModuliProps
public import Theorems.Thm_CerednikDrinfeld_QM_FakeEllipticCurve_exists_comp_eq_act_comp_of_quotients
public import Theorems.Thm_CerednikDrinfeld_QM_FakeEllipticCurve_isReduced_pullback_one_of_natCast_ne_zero
public import Theorems.Thm_CerednikDrinfeld_QM_FakeEllipticCurve_ExtraLevel_isReduced_K_of_natCast_ne_zero
public import Theorems.Thm_CerednikDrinfeld_QM_FakeEllipticCurve_exists_extraLevel_of_equiv_points
public import Theorems.Thm_CerednikDrinfeld_QM_FakeEllipticCurve_pushPt_act_natCast_eq_nsmulPt
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_exists_extraLevel_isLevelIsogeny_of_quotients_of_card_eq_mul_sq
attribute [-instance] GoodReductionJacobian.RelativeGroupLaw.isIso_endKerStr_schemeHomOverId
attribute [-simp] GoodReductionJacobian.relativeGroupLawOfGrpObj_inv GoodReductionJacobian.relativeGroupLawOfGrpObj_mul GoodReductionJacobian.overHomEquivSchemeHomOver_apply_coe GoodReductionJacobian.relativeGroupLawOfGrpObj_one GoodReductionJacobian.overHomEquivSchemeHomOver_symm_apply_left GoodReductionJacobian.RelativeGroupLaw.nsmul_zero GoodReductionJacobian.RelativeGroupLaw.mem_torsionSubset GoodReductionJacobian.RelativeGroupLaw.nsmul_succ NeronModelInfra.schemeHomOverNpow_succ NeronModelInfra.schemeHomOverNpow_zero NeronModelInfra.NeronModelPropertyBundle.endExtensionEquiv_symm_restrict NeronModelInfra.schemeHomOverComp_id_left NeronModelInfra.schemeHomOverComp_id_right NeronModelInfra.schemeHomOverId_coe NeronModelInfra.NeronModelPropertyBundle.endExtensionEquiv_apply NeronModelInfra.NeronModelPropertyBundle.restrict_endExtensionEquiv_symm NeronModelInfra.schemeHomOverComp_coe

set_option autoImplicit false

open scoped TensorProduct Quaternion NumberField
p2m_open "CategoryTheory CategoryTheory.Limits AlgebraicGeometry QuaternionAlgebra CerednikDrinfeld P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_exists_extraLevel_isLevelIsogeny_of_quotients_of_card_eq_mul_sq.CerednikDrinfeld CerednikDrinfeld.QM P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_exists_extraLevel_isLevelIsogeny_of_quotients_of_card_eq_mul_sq.CerednikDrinfeld.QM NeronModelInfra GoodReductionJacobian"
universe u

namespace CerednikDrinfeld
p2m_export "CerednikDrinfeld" "QM.FakeEllipticCurve.ExtraLevel QM.FakeEllipticCurve QM.FakeEllipticCurve.exists_comp_eq_act_comp_of_quotients QM.FakeEllipticCurve.isReduced_pullback_one_of_natCast_ne_zero QM.FakeEllipticCurve.ExtraLevel.isReduced_K_of_natCast_ne_zero QM.FakeEllipticCurve.exists_extraLevel_of_equiv_points QM.exists_comp_eq_of_forall_factorsThrough_of_isReduced QM.FakeEllipticCurve.pushPt_act_natCast_eq_nsmulPt"
namespace QM
p2m_export "CerednikDrinfeld.QM" "FakeEllipticCurve.ExtraLevel FakeEllipticCurve.WithExtraLevel FakeEllipticCurve.IsLevelIsogeny mapPt mapPt_coe pushPt FactorsThrough nsmulPt FakeEllipticCurve FakeEllipticCurve.exists_comp_eq_act_comp_of_quotients FakeEllipticCurve.isReduced_pullback_one_of_natCast_ne_zero FakeEllipticCurve.ExtraLevel.isReduced_K_of_natCast_ne_zero FakeEllipticCurve.exists_extraLevel_of_equiv_points exists_comp_eq_of_forall_factorsThrough_of_isReduced FakeEllipticCurve.pushPt_act_natCast_eq_nsmulPt"
namespace EnumAux
p2m_open "CerednikDrinfeld.QM CerednikDrinfeld"

p2m_open "CategoryTheory AlgebraicGeometry NeronModelInfra CerednikDrinfeld.QM P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_exists_extraLevel_isLevelIsogeny_of_quotients_of_card_eq_mul_sq.CerednikDrinfeld.QM"

variable {a b : ℚ} {Λ : Submodule ℤ ℍ[ℚ, a, b]} {N : ℕ} {k : Type} [Field k]

abbrev Pt (E : FakeEllipticCurve Λ N k) : Type := SchemeHomOver (𝟙 (Spec (CommRingCat.of k))) E.f

noncomputable scoped instance ptAdd (E : FakeEllipticCurve Λ N k) : Add (Pt E) := ⟨fun P Q => E.L.mul (𝟙 (Spec (CommRingCat.of k))) P Q⟩
noncomputable scoped instance ptZero (E : FakeEllipticCurve Λ N k) : Zero (Pt E) := ⟨E.L.one (𝟙 (Spec (CommRingCat.of k)))⟩
noncomputable scoped instance ptNeg (E : FakeEllipticCurve Λ N k) : Neg (Pt E) := ⟨fun P => E.L.inv (𝟙 (Spec (CommRingCat.of k))) P⟩

noncomputable scoped instance ptGroup (E : FakeEllipticCurve Λ N k) : AddCommGroup (Pt E) where
  add := (· + ·)
  zero := 0
  neg := Neg.neg
  nsmul := nsmulRec
  zsmul := zsmulRec
  add_assoc := E.L.mul_assoc (𝟙 (Spec (CommRingCat.of k)))
  zero_add := E.L.one_mul (𝟙 (Spec (CommRingCat.of k)))
  add_zero := E.L.mul_one (𝟙 (Spec (CommRingCat.of k)))
  neg_add_cancel := E.L.inv_mul_cancel (𝟙 (Spec (CommRingCat.of k)))
  add_comm P Q := E.comm (𝟙 (Spec (CommRingCat.of k))) P Q

section Basic

variable (E : FakeEllipticCurve Λ N k)

theorem add_def (P Q : Pt E) : P + Q = E.L.mul (𝟙 (Spec (CommRingCat.of k))) P Q := rfl

theorem nsmulPt_eq_nsmul (n : ℕ) (P : Pt E) : nsmulPt E.L (𝟙 (Spec (CommRingCat.of k))) n P = n • P := by
  induction n with
  | zero => rw [zero_nsmul]; rfl
  | succ n ih =>
    rw [succ_nsmul, add_def, ← ih]
    rfl

end Basic

end CerednikDrinfeld.QM.EnumAux
p2m_reactivate "P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_exists_extraLevel_isLevelIsogeny_of_quotients_of_card_eq_mul_sq.CerednikDrinfeld P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_exists_extraLevel_isLevelIsogeny_of_quotients_of_card_eq_mul_sq.CerednikDrinfeld.QM P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_exists_extraLevel_isLevelIsogeny_of_quotients_of_card_eq_mul_sq.CerednikDrinfeld.QM.EnumAux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_exists_extraLevel_isLevelIsogeny_of_quotients_of_card_eq_mul_sq.CerednikDrinfeld P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_exists_extraLevel_isLevelIsogeny_of_quotients_of_card_eq_mul_sq.CerednikDrinfeld.QM"
p2m_reactivate "P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_exists_extraLevel_isLevelIsogeny_of_quotients_of_card_eq_mul_sq.CerednikDrinfeld"

namespace CerednikDrinfeld
p2m_export "CerednikDrinfeld" "QM.FakeEllipticCurve.ExtraLevel QM.FakeEllipticCurve QM.FakeEllipticCurve.exists_comp_eq_act_comp_of_quotients QM.FakeEllipticCurve.isReduced_pullback_one_of_natCast_ne_zero QM.FakeEllipticCurve.ExtraLevel.isReduced_K_of_natCast_ne_zero QM.FakeEllipticCurve.exists_extraLevel_of_equiv_points QM.exists_comp_eq_of_forall_factorsThrough_of_isReduced QM.FakeEllipticCurve.pushPt_act_natCast_eq_nsmulPt"
namespace QM
p2m_export "CerednikDrinfeld.QM" "FakeEllipticCurve.ExtraLevel FakeEllipticCurve.WithExtraLevel FakeEllipticCurve.IsLevelIsogeny mapPt mapPt_coe pushPt FactorsThrough nsmulPt FakeEllipticCurve FakeEllipticCurve.exists_comp_eq_act_comp_of_quotients FakeEllipticCurve.isReduced_pullback_one_of_natCast_ne_zero FakeEllipticCurve.ExtraLevel.isReduced_K_of_natCast_ne_zero FakeEllipticCurve.exists_extraLevel_of_equiv_points exists_comp_eq_of_forall_factorsThrough_of_isReduced FakeEllipticCurve.pushPt_act_natCast_eq_nsmulPt"
namespace EnumAux
p2m_open "CerednikDrinfeld.QM CerednikDrinfeld"

p2m_open "CategoryTheory AlgebraicGeometry NeronModelInfra CerednikDrinfeld.QM P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_exists_extraLevel_isLevelIsogeny_of_quotients_of_card_eq_mul_sq.CerednikDrinfeld.QM"

section Torsion

end Torsion
p2m_reactivate "P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_exists_extraLevel_isLevelIsogeny_of_quotients_of_card_eq_mul_sq.CerednikDrinfeld P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_exists_extraLevel_isLevelIsogeny_of_quotients_of_card_eq_mul_sq.CerednikDrinfeld.QM P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_exists_extraLevel_isLevelIsogeny_of_quotients_of_card_eq_mul_sq.CerednikDrinfeld.QM.EnumAux"

end CerednikDrinfeld.QM.EnumAux
p2m_reactivate "P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_exists_extraLevel_isLevelIsogeny_of_quotients_of_card_eq_mul_sq.CerednikDrinfeld P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_exists_extraLevel_isLevelIsogeny_of_quotients_of_card_eq_mul_sq.CerednikDrinfeld.QM P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_exists_extraLevel_isLevelIsogeny_of_quotients_of_card_eq_mul_sq.CerednikDrinfeld.QM.EnumAux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_exists_extraLevel_isLevelIsogeny_of_quotients_of_card_eq_mul_sq.CerednikDrinfeld P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_exists_extraLevel_isLevelIsogeny_of_quotients_of_card_eq_mul_sq.CerednikDrinfeld.QM P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_exists_extraLevel_isLevelIsogeny_of_quotients_of_card_eq_mul_sq.CerednikDrinfeld.QM.EnumAux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_exists_extraLevel_isLevelIsogeny_of_quotients_of_card_eq_mul_sq.CerednikDrinfeld P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_exists_extraLevel_isLevelIsogeny_of_quotients_of_card_eq_mul_sq.CerednikDrinfeld.QM P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_exists_extraLevel_isLevelIsogeny_of_quotients_of_card_eq_mul_sq.CerednikDrinfeld.QM.EnumAux"

namespace EtaleOfReducedFinite

open scoped TensorProduct

end EtaleOfReducedFinite
p2m_reactivate "P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_exists_extraLevel_isLevelIsogeny_of_quotients_of_card_eq_mul_sq.CerednikDrinfeld P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_exists_extraLevel_isLevelIsogeny_of_quotients_of_card_eq_mul_sq.CerednikDrinfeld.QM P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_exists_extraLevel_isLevelIsogeny_of_quotients_of_card_eq_mul_sq.CerednikDrinfeld.QM.EnumAux"

namespace CerednikDrinfeld p2m_export "CerednikDrinfeld" "QM.FakeEllipticCurve.ExtraLevel QM.FakeEllipticCurve QM.FakeEllipticCurve.exists_comp_eq_act_comp_of_quotients QM.FakeEllipticCurve.isReduced_pullback_one_of_natCast_ne_zero QM.FakeEllipticCurve.ExtraLevel.isReduced_K_of_natCast_ne_zero QM.FakeEllipticCurve.exists_extraLevel_of_equiv_points QM.exists_comp_eq_of_forall_factorsThrough_of_isReduced QM.FakeEllipticCurve.pushPt_act_natCast_eq_nsmulPt" namespace QM p2m_export "CerednikDrinfeld.QM" "FakeEllipticCurve.ExtraLevel FakeEllipticCurve.WithExtraLevel FakeEllipticCurve.IsLevelIsogeny mapPt mapPt_coe pushPt FactorsThrough nsmulPt FakeEllipticCurve FakeEllipticCurve.exists_comp_eq_act_comp_of_quotients FakeEllipticCurve.isReduced_pullback_one_of_natCast_ne_zero FakeEllipticCurve.ExtraLevel.isReduced_K_of_natCast_ne_zero FakeEllipticCurve.exists_extraLevel_of_equiv_points exists_comp_eq_of_forall_factorsThrough_of_isReduced FakeEllipticCurve.pushPt_act_natCast_eq_nsmulPt" namespace EnumAux end CerednikDrinfeld.QM.EnumAux
namespace STEPU

variable {R : Type} [CommRing R]

theorem mapPt_comp {A A' A'' : Scheme.{0}} {f : A ⟶ Spec (CommRingCat.of R)} {f' : A' ⟶ Spec (CommRingCat.of R)}
    {f'' : A'' ⟶ Spec (CommRingCat.of R)} (φ : A ⟶ A') (hφ : φ ≫ f' = f) (ψ : A' ⟶ A'') (hψ : ψ ≫ f'' = f')
    {h : (φ ≫ ψ) ≫ f'' = f} {T : Scheme.{0}} {t : T ⟶ Spec (CommRingCat.of R)} (P : SchemeHomOver t f) :
    mapPt (φ ≫ ψ) h P = mapPt ψ hψ (mapPt φ hφ P) := by
  apply Subtype.ext; simp [mapPt]

theorem map_one_of_hom {X Y : Scheme.{0}} {gX : X ⟶ Spec (CommRingCat.of R)} {gY : Y ⟶ Spec (CommRingCat.of R)}
    (LX : RelativeGroupLaw R gX) (LY : RelativeGroupLaw R gY) (α : X ⟶ Y) (hα : α ≫ gY = gX)
    (h : ∀ {T : Scheme.{0}} (t : T ⟶ Spec (CommRingCat.of R)) (u v : SchemeHomOver t gX),
      mapPt α hα (LX.mul t u v) = LY.mul t (mapPt α hα u) (mapPt α hα v))
    {T : Scheme.{0}} (t : T ⟶ Spec (CommRingCat.of R)) : mapPt α hα (LX.one t) = LY.one t := by
  have h' := h t (LX.one t) (LX.one t)
  rw [LX.one_mul] at h'
  have := congrArg (LY.mul t (LY.inv t (mapPt α hα (LX.one t)))) h'
  rw [← LY.mul_assoc, LY.inv_mul_cancel, LY.one_mul] at this
  exact this.symm

theorem factorsThrough_lev_iff_eq_one {a b : ℚ} {Λ : Submodule ℤ ℍ[ℚ, a, b]} {S : Type} [CommRing S]
    (X : FakeEllipticCurve Λ 1 S) {T : Scheme.{0}} (t : T ⟶ Spec (CommRingCat.of S)) (Q : SchemeHomOver t X.f) :
    FactorsThrough X.lev Q ↔ Q = X.L.one t := by
  haveI := X.lev_finite; haveI := X.lev_flat; haveI := X.lev_finitePresentation
  haveI : IsIso (X.lev ≫ X.f) := by
    rw [Scheme.Hom.isIso_iff_finrank_eq]
    funext s; rw [X.lev_rank s]; simp
  constructor
  · rintro ⟨c, hc⟩
    obtain ⟨c₁, hc₁⟩ := X.lev_one t
    have hcg : ∀ (d : T ⟶ X.C), d ≫ X.lev ≫ X.f = t → d = t ≫ inv (X.lev ≫ X.f) := by
      intro d hd; rw [← hd, Category.assoc, IsIso.hom_inv_id, Category.comp_id]
    have h1 : c = t ≫ inv (X.lev ≫ X.f) := hcg c (by rw [← Category.assoc, hc]; exact Q.2)
    have h2 : c₁ = t ≫ inv (X.lev ≫ X.f) := hcg c₁ (by rw [← Category.assoc, hc₁]; exact (X.L.one t).2)
    apply Subtype.ext
    rw [← hc, ← hc₁, h1, h2]
  · rintro rfl; exact X.lev_one t

end STEPU
p2m_reactivate "P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_exists_extraLevel_isLevelIsogeny_of_quotients_of_card_eq_mul_sq.CerednikDrinfeld P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_exists_extraLevel_isLevelIsogeny_of_quotients_of_card_eq_mul_sq.CerednikDrinfeld.QM P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_exists_extraLevel_isLevelIsogeny_of_quotients_of_card_eq_mul_sq.CerednikDrinfeld.QM.EnumAux"

open CerednikDrinfeld.QM.EnumAux in
theorem solution
    {q q' : ℕ} [Fact q.Prime] [Fact q'.Prime] (hqq' : q' ≠ q)
    {a b : ℚ} (hB : IsIndefiniteRamifiedExactlyAt a b q q')
    (Λ : Submodule ℤ ℍ[ℚ, a, b]) (hΛ : IsMaximalOrder Λ)
    (E : FakeEllipticCurve Λ 1 (AlgebraicClosure ℚ))
    (ℓ : ℕ) [Fact ℓ.Prime] (hℓq : ℓ ≠ q) (hℓq' : ℓ ≠ q')
    (H : Set (SchemeHomOver (𝟙 (Spec (CommRingCat.of (AlgebraicClosure ℚ)))) E.f)) (hHfin : H.Finite)
    (hHone : E.L.one (𝟙 (Spec (CommRingCat.of (AlgebraicClosure ℚ)))) ∈ H)
    (hHmul : ∀ P Q, P ∈ H → Q ∈ H → E.L.mul (𝟙 (Spec (CommRingCat.of (AlgebraicClosure ℚ)))) P Q ∈ H)
    (hHinv : ∀ P, P ∈ H → E.L.inv (𝟙 (Spec (CommRingCat.of (AlgebraicClosure ℚ)))) P ∈ H)
    (hHstab : ∀ (x : ↥Λ) P, P ∈ H → pushPt (E.act x) (E.act_over x) P ∈ H)
    (H' : Set (SchemeHomOver (𝟙 (Spec (CommRingCat.of (AlgebraicClosure ℚ)))) E.f)) (hH'fin : H'.Finite)
    (hH'one : E.L.one (𝟙 (Spec (CommRingCat.of (AlgebraicClosure ℚ)))) ∈ H')
    (hH'mul : ∀ P Q, P ∈ H' → Q ∈ H' → E.L.mul (𝟙 (Spec (CommRingCat.of (AlgebraicClosure ℚ)))) P Q ∈ H')
    (hH'inv : ∀ P, P ∈ H' → E.L.inv (𝟙 (Spec (CommRingCat.of (AlgebraicClosure ℚ)))) P ∈ H')
    (hH'stab : ∀ (x : ↥Λ) P, P ∈ H' → pushPt (E.act x) (E.act_over x) P ∈ H')
    (hHH' : H ⊆ H') (hcard : Nat.card ↥H' = ℓ ^ 2 * Nat.card ↥H)
    (htors : ∀ P, P ∈ H' → nsmulPt E.L (𝟙 (Spec (CommRingCat.of (AlgebraicClosure ℚ)))) ℓ P ∈ H)
    (C : FakeEllipticCurve Λ 1 (AlgebraicClosure ℚ)) (p : E.A ⟶ C.A) (hp : p ≫ C.f = E.f) (K : Scheme.{0}) (κ : K ⟶ E.A)
    (hC :
      (∀ {T : Scheme.{0}} (t : T ⟶ Spec (CommRingCat.of (AlgebraicClosure ℚ))) (P Q : SchemeHomOver t E.f),
        mapPt p hp (E.L.mul t P Q) = C.L.mul t (mapPt p hp P) (mapPt p hp Q)) ∧
      (∀ x : ↥Λ, E.act x ≫ p = p ≫ C.act x) ∧
      IsFinite p ∧ Flat p ∧ Surjective p ∧
      (∀ R : SchemeHomOver (𝟙 (Spec (CommRingCat.of (AlgebraicClosure ℚ)))) C.f, ∃ P : SchemeHomOver (𝟙 (Spec (CommRingCat.of (AlgebraicClosure ℚ)))) E.f, mapPt p hp P = R) ∧
      IsClosedImmersion κ ∧ IsReduced K ∧ IsFinite (κ ≫ E.f) ∧
      (∀ P : SchemeHomOver (𝟙 (Spec (CommRingCat.of (AlgebraicClosure ℚ)))) E.f, FactorsThrough κ P ↔ P ∈ H) ∧
      (∀ {T : Scheme.{0}} (t : T ⟶ Spec (CommRingCat.of (AlgebraicClosure ℚ))) (Q : SchemeHomOver t E.f),
        mapPt p hp Q = C.L.one t ↔ FactorsThrough κ Q))
    (C' : FakeEllipticCurve Λ 1 (AlgebraicClosure ℚ)) (p' : E.A ⟶ C'.A) (hp' : p' ≫ C'.f = E.f) (K' : Scheme.{0}) (κ' : K' ⟶ E.A)
    (hC' :
      (∀ {T : Scheme.{0}} (t : T ⟶ Spec (CommRingCat.of (AlgebraicClosure ℚ))) (P Q : SchemeHomOver t E.f),
        mapPt p' hp' (E.L.mul t P Q) = C'.L.mul t (mapPt p' hp' P) (mapPt p' hp' Q)) ∧
      (∀ x : ↥Λ, E.act x ≫ p' = p' ≫ C'.act x) ∧
      IsFinite p' ∧ Flat p' ∧ Surjective p' ∧
      (∀ R : SchemeHomOver (𝟙 (Spec (CommRingCat.of (AlgebraicClosure ℚ)))) C'.f, ∃ P : SchemeHomOver (𝟙 (Spec (CommRingCat.of (AlgebraicClosure ℚ)))) E.f, mapPt p' hp' P = R) ∧
      IsClosedImmersion κ' ∧ IsReduced K' ∧ IsFinite (κ' ≫ E.f) ∧
      (∀ P : SchemeHomOver (𝟙 (Spec (CommRingCat.of (AlgebraicClosure ℚ)))) E.f, FactorsThrough κ' P ↔ P ∈ H') ∧
      (∀ {T : Scheme.{0}} (t : T ⟶ Spec (CommRingCat.of (AlgebraicClosure ℚ))) (Q : SchemeHomOver t E.f),
        mapPt p' hp' Q = C'.L.one t ↔ FactorsThrough κ' Q))
    :
    ∃ Kx : C.ExtraLevel ℓ,
      FakeEllipticCurve.IsLevelIsogeny ℓ (⟨C, Kx⟩ : FakeEllipticCurve.WithExtraLevel Λ 1 ℓ (AlgebraicClosure ℚ)) C' := by
  classical
  obtain ⟨p_hom, p_act, hpfin, hpflat, hpsurj, hponto, hκci, hKred, hκfin, hκpts, hkerp⟩ := hC
  obtain ⟨p'_hom, p'_act, hp'fin, hp'flat, hp'surj, hp'onto, hκ'ci, hK'red, hκ'fin, hκ'pts, hkerp'⟩ := hC'
  have hℓP : ℓ.Prime := Fact.out
  have hO : IsOrder Λ := hΛ.1
  have hℓk : (ℓ : (AlgebraicClosure ℚ)) ≠ 0 := by exact_mod_cast hℓP.ne_zero
  have hℓΛ : ((ℓ : ℚ) : ℍ[ℚ, a, b]) ∈ Λ := by
    have : ((ℓ : ℚ) : ℍ[ℚ, a, b]) = (ℓ : ℤ) • (1 : ℍ[ℚ, a, b]) := by rw [zsmul_eq_mul, mul_one]; norm_cast
    rw [this]; exact Λ.smul_mem _ hO.one_mem
  letI iE := CerednikDrinfeld.QM.EnumAux.ptGroup E
  letI iC := CerednikDrinfeld.QM.EnumAux.ptGroup C

  let SA : AddSubgroup (Pt E) :=
    { carrier := H, add_mem' := fun {P Q} hP hQ => hHmul P Q hP hQ, zero_mem' := hHone, neg_mem' := fun {P} hP => hHinv P hP }
  let SA' : AddSubgroup (Pt E) :=
    { carrier := H', add_mem' := fun {P Q} hP hQ => hH'mul P Q hP hQ, zero_mem' := hH'one, neg_mem' := fun {P} hP => hH'inv P hP }
  have hactℓ : ∀ P : Pt E, pushPt (E.act ⟨_, hℓΛ⟩) (E.act_over _) P = ℓ • P := by
    intro P; rw [CerednikDrinfeld.QM.FakeEllipticCurve.pushPt_act_natCast_eq_nsmulPt E hO.one_mem ℓ hℓΛ, nsmulPt_eq_nsmul]
  have hact1 : E.act ⟨1, hO.one_mem⟩ = 𝟙 E.A := E.act_one hO.one_mem

  obtain ⟨φs, hφs, hpφs, φs_hom, φs_uniq, φs_lin⟩ :=
    CerednikDrinfeld.QM.FakeEllipticCurve.exists_comp_eq_act_comp_of_quotients (AlgebraicClosure ℚ) E H C p hp K κ
      ⟨p_hom, p_act, hpfin, hpflat, hpsurj, hponto, hκci, hKred, hκfin, hκpts, hkerp⟩
      H' C' p' hp' K' κ' ⟨p'_hom, p'_act, hp'fin, hp'flat, hp'surj, hp'onto, hκ'ci, hK'red, hκ'fin, hκ'pts, hkerp'⟩
      ⟨1, hO.one_mem⟩ (fun P hP => by
        rw [show pushPt (E.act ⟨1, hO.one_mem⟩) (E.act_over _) P = P from Subtype.ext (by simp [pushPt, hact1])]
        exact hHH' hP)
  rw [hact1, Category.id_comp] at hpφs
  obtain ⟨ψs, hψs, hpψs, ψs_hom, ψs_uniq, ψs_lin⟩ :=
    CerednikDrinfeld.QM.FakeEllipticCurve.exists_comp_eq_act_comp_of_quotients (AlgebraicClosure ℚ) E H' C' p' hp' K' κ'
      ⟨p'_hom, p'_act, hp'fin, hp'flat, hp'surj, hp'onto, hκ'ci, hK'red, hκ'fin, hκ'pts, hkerp'⟩
      H C p hp K κ ⟨p_hom, p_act, hpfin, hpflat, hpsurj, hponto, hκci, hKred, hκfin, hκpts, hkerp⟩
      ⟨_, hℓΛ⟩ (fun P hP => by rw [hactℓ, ← nsmulPt_eq_nsmul]; exact htors P hP)

  have hcommℓ : ∀ x : ↥Λ, E.act ⟨_, hℓΛ⟩ ≫ E.act x = E.act x ≫ E.act ⟨_, hℓΛ⟩ := by
    intro x
    have hxl : (x : ℍ[ℚ, a, b]) * ((ℓ : ℚ) : ℍ[ℚ, a, b]) ∈ Λ := hO.mul_mem x.2 hℓΛ
    have hlx : ((ℓ : ℚ) : ℍ[ℚ, a, b]) * (x : ℍ[ℚ, a, b]) ∈ Λ := hO.mul_mem hℓΛ x.2
    have e1 := E.act_mul x ⟨_, hℓΛ⟩ hxl
    have e2 := E.act_mul ⟨_, hℓΛ⟩ x hlx
    have hc : (x : ℍ[ℚ, a, b]) * ((ℓ : ℚ) : ℍ[ℚ, a, b]) = ((ℓ : ℚ) : ℍ[ℚ, a, b]) * (x : ℍ[ℚ, a, b]) :=
      (QuaternionAlgebra.coe_commutes (ℓ : ℚ) (x : ℍ[ℚ, a, b])).symm
    rw [← e1, ← e2]; congr 1; exact Subtype.ext hc
  have φs_act : ∀ x : ↥Λ, C.act x ≫ φs = φs ≫ C'.act x := fun x =>
    φs_lin x (by rw [hact1, Category.id_comp, Category.comp_id]) (fun P hP => hHstab x P hP)
  have ψs_act : ∀ x : ↥Λ, C'.act x ≫ ψs = ψs ≫ C.act x := fun x =>
    ψs_lin x (hcommℓ x) (fun P hP => hH'stab x P hP)

  have hHℓ : ∀ P, P ∈ H → pushPt (E.act ⟨_, hℓΛ⟩) (E.act_over _) P ∈ H := by
    intro P hP; rw [hactℓ]; exact SA.nsmul_mem hP ℓ
  have hH'ℓ : ∀ P, P ∈ H' → pushPt (E.act ⟨_, hℓΛ⟩) (E.act_over _) P ∈ H' := by
    intro P hP; rw [hactℓ]; exact SA'.nsmul_mem hP ℓ
  have hφψ_m : φs ≫ ψs = C.act ⟨_, hℓΛ⟩ := by
    obtain ⟨θ, hθ, -, -, θuniq, -⟩ :=
      CerednikDrinfeld.QM.FakeEllipticCurve.exists_comp_eq_act_comp_of_quotients (AlgebraicClosure ℚ) E H C p hp K κ
        ⟨p_hom, p_act, hpfin, hpflat, hpsurj, hponto, hκci, hKred, hκfin, hκpts, hkerp⟩
        H C p hp K κ ⟨p_hom, p_act, hpfin, hpflat, hpsurj, hponto, hκci, hKred, hκfin, hκpts, hkerp⟩ ⟨_, hℓΛ⟩ hHℓ
    have hA := θuniq (φs ≫ ψs) (by rw [Category.assoc, hψs, hφs]) (by rw [← Category.assoc, hpφs, hpψs])
    have hB := θuniq (C.act ⟨_, hℓΛ⟩) (C.act_over _) (by rw [p_act])
    rw [hA, hB]
  have hψφ_m : ψs ≫ φs = C'.act ⟨_, hℓΛ⟩ := by
    obtain ⟨θ, hθ, -, -, θuniq, -⟩ :=
      CerednikDrinfeld.QM.FakeEllipticCurve.exists_comp_eq_act_comp_of_quotients (AlgebraicClosure ℚ) E H' C' p' hp' K' κ'
        ⟨p'_hom, p'_act, hp'fin, hp'flat, hp'surj, hp'onto, hκ'ci, hK'red, hκ'fin, hκ'pts, hkerp'⟩
        H' C' p' hp' K' κ' ⟨p'_hom, p'_act, hp'fin, hp'flat, hp'surj, hp'onto, hκ'ci, hK'red, hκ'fin, hκ'pts, hkerp'⟩ ⟨_, hℓΛ⟩ hH'ℓ
    have hA := θuniq (ψs ≫ φs) (by rw [Category.assoc, hφs, hψs]) (by rw [← Category.assoc, hpψs, Category.assoc, hpφs])
    have hB := θuniq (C'.act ⟨_, hℓΛ⟩) (C'.act_over _) (by rw [p'_act])
    rw [hA, hB]
  have hψφs : ∀ {T : Scheme.{0}} (t : T ⟶ Spec (CommRingCat.of (AlgebraicClosure ℚ))) (P : SchemeHomOver t C.f),
      mapPt ψs hψs (mapPt φs hφs P) = nsmulPt C.L t ℓ P := by
    intro T t P
    rw [← STEPU.mapPt_comp φs hφs ψs hψs (h := by rw [Category.assoc, hψs, hφs]),
      ← CerednikDrinfeld.QM.FakeEllipticCurve.pushPt_act_natCast_eq_nsmulPt C hO.one_mem ℓ hℓΛ t P]
    apply Subtype.ext; simp only [pushPt, hφψ_m]
  have hφψs : ∀ {T : Scheme.{0}} (t : T ⟶ Spec (CommRingCat.of (AlgebraicClosure ℚ))) (Q : SchemeHomOver t C'.f),
      mapPt φs hφs (mapPt ψs hψs Q) = nsmulPt C'.L t ℓ Q := by
    intro T t Q
    rw [← STEPU.mapPt_comp ψs hψs φs hφs (h := by rw [Category.assoc, hφs, hψs]),
      ← CerednikDrinfeld.QM.FakeEllipticCurve.pushPt_act_natCast_eq_nsmulPt C' hO.one_mem ℓ hℓΛ t Q]
    apply Subtype.ext; simp only [pushPt, hψφ_m]

  let pA : Pt E →+ Pt C :=
    { toFun := fun P => mapPt p hp P
      map_zero' := STEPU.map_one_of_hom E.L C.L p hp p_hom _
      map_add' := fun P Q => p_hom _ P Q }
  have pA_apply : ∀ P : Pt E, pA P = mapPt p hp P := fun P => rfl
  have hkerA : ∀ P : Pt E, pA P = 0 ↔ P ∈ H := by
    intro P; rw [pA_apply, ← hκpts]; exact hkerp _ P
  let T₁ : AddSubgroup (Pt C) := SA'.map pA
  have memT₁ : ∀ R : Pt C, R ∈ T₁ ↔ ∃ P ∈ H', pA P = R := fun R => AddSubgroup.mem_map

  have hT₁ℓ : ∀ R : ↥T₁, ℓ • R = 0 := by
    rintro ⟨R, hR⟩
    obtain ⟨P, hP, rfl⟩ := (memT₁ R).1 hR
    apply Subtype.ext
    show ℓ • pA P = 0
    rw [← map_nsmul, hkerA, ← nsmulPt_eq_nsmul]; exact htors P hP
  haveI : Finite ↥H' := hH'fin.to_subtype
  haveI : Finite ↥H := hHfin.to_subtype
  haveI : Finite ↥SA' := hH'fin.to_subtype
  have hcardT₁ : Nat.card ↥T₁ = ℓ ^ 2 := by
    let r : ↥SA' →+ Pt C := pA.comp SA'.subtype
    have hrange : r.range = T₁ := by
      ext R; simp only [memT₁]
      constructor
      · rintro ⟨⟨P, hP⟩, rfl⟩; exact ⟨P, hP, rfl⟩
      · rintro ⟨P, hP, rfl⟩; exact ⟨⟨P, hP⟩, rfl⟩
    have hker : Nat.card ↥r.ker = Nat.card ↥H := by
      refine Nat.card_congr ⟨fun x => ⟨x.1.1, (hkerA _).1 x.2⟩, fun P => ⟨⟨P.1, hHH' P.2⟩, (hkerA _).2 P.2⟩,
        fun x => rfl, fun P => rfl⟩
    have h1 := AddSubgroup.card_eq_card_quotient_mul_card_addSubgroup r.ker
    rw [Nat.card_congr (QuotientAddGroup.quotientKerEquivRange r).toEquiv, hrange, hker,
      show Nat.card ↥SA' = Nat.card ↥H' from rfl, hcard] at h1
    have hHpos : 0 < Nat.card ↥H := Nat.card_pos_iff.2 ⟨⟨⟨_, hHone⟩⟩, inferInstance⟩
    exact (Nat.eq_of_mul_eq_mul_right hHpos h1).symm
  haveI : Finite ↥T₁ := Nat.finite_of_card_ne_zero (by rw [hcardT₁]; exact pow_ne_zero 2 hℓP.ne_zero)

  obtain ⟨e, he⟩ : ∃ e : ZMod ℓ × ZMod ℓ ≃ ↥(T₁ : Set (Pt C)),
      ∀ x y : ZMod ℓ × ZMod ℓ, ((e (x + y) : ↥(T₁ : Set (Pt C))) : Pt C) = C.L.mul (𝟙 _) (e x) (e y) := by
    letI iM : Module (ZMod ℓ) ↥T₁ := AddCommGroup.zmodModule hT₁ℓ
    haveI hF : Module.Finite (ZMod ℓ) ↥T₁ := Module.Finite.of_finite
    haveI hFr : Module.Free (ZMod ℓ) ↥T₁ := Module.Free.of_divisionRing (ZMod ℓ) ↥T₁
    letI : Fintype ↥T₁ := Fintype.ofFinite _
    have hfr : Module.finrank (ZMod ℓ) ↥T₁ = 2 := by
      have h := @Module.card_eq_pow_finrank (ZMod ℓ) ↥T₁ _ _ iM _ _
      rw [ZMod.card, Fintype.card_eq_nat_card, hcardT₁] at h
      exact (Nat.pow_right_injective hℓP.two_le h).symm
    let B := @Module.finBasisOfFinrankEq (ZMod ℓ) ↥T₁ _ _ iM hFr _ hF 2 hfr
    let A : ↥T₁ ≃+ (Fin 2 → ZMod ℓ) := B.equivFun.toAddEquiv
    let e : ZMod ℓ × ZMod ℓ ≃ ↥T₁ := (A.toEquiv.trans (piFinTwoEquiv fun _ => ZMod ℓ)).symm
    refine ⟨e, fun x y => ?_⟩
    have hpi : ∀ u v : Fin 2 → ZMod ℓ, (piFinTwoEquiv fun _ => ZMod ℓ).symm (piFinTwoEquiv (fun _ => ZMod ℓ) u + piFinTwoEquiv (fun _ => ZMod ℓ) v) = u + v := by
      intro u v; ext i; fin_cases i <;> rfl
    have : e (x + y) = e x + e y := by
      show A.symm ((piFinTwoEquiv fun _ => ZMod ℓ).symm (x + y)) = A.symm ((piFinTwoEquiv fun _ => ZMod ℓ).symm x) + A.symm ((piFinTwoEquiv fun _ => ZMod ℓ).symm y)
      rw [← map_add]
      congr 1
      ext i; fin_cases i <;> rfl
    rw [this]; rfl
  have hT₁stab : ∀ (m : ↥Λ) (R : Pt C), R ∈ (T₁ : Set (Pt C)) → pushPt (C.act m) (C.act_over m) R ∈ (T₁ : Set (Pt C)) := by
    intro m R hR
    obtain ⟨P, hP, rfl⟩ := (memT₁ R).1 hR
    refine (memT₁ _).2 ⟨pushPt (E.act m) (E.act_over m) P, hH'stab m P hP, ?_⟩
    apply Subtype.ext
    show (P.1 ≫ E.act m) ≫ p = (P.1 ≫ p) ≫ C.act m
    rw [Category.assoc, Category.assoc, p_act]
  have hT₁disj : ∀ R : Pt C, R ∈ (T₁ : Set (Pt C)) → FactorsThrough C.lev R → R = C.L.one _ :=
    fun R _ hR => (STEPU.factorsThrough_lev_iff_eq_one C _ R).1 hR
  obtain ⟨Kx, hKx⟩ := CerednikDrinfeld.QM.FakeEllipticCurve.exists_extraLevel_of_equiv_points Λ ℓ (AlgebraicClosure ℚ) hℓk C
    (T₁ : Set (Pt C)) e he hT₁stab hT₁disj

  haveI hKxred : IsReduced Kx.K := CerednikDrinfeld.QM.FakeEllipticCurve.ExtraLevel.isReduced_K_of_natCast_ne_zero (AlgebraicClosure ℚ) C Kx hℓk
  haveI := Kx.levK_closed
  haveI := Kx.levK_finite
  set o' : Spec (CommRingCat.of (AlgebraicClosure ℚ)) ⟶ C'.A := (C'.L.one (𝟙 _)).1 with ho'
  have ho'f : o' ≫ C'.f = 𝟙 _ := (C'.L.one (𝟙 _)).2
  haveI : IsProper C'.f := C'.bundle.proper
  haveI : IsClosedImmersion (o' ≫ C'.f) := by rw [ho'f]; infer_instance
  haveI : IsClosedImmersion o' := IsClosedImmersion.of_comp o' C'.f
  have hone' : ∀ {T : Scheme.{0}} (t : T ⟶ Spec (CommRingCat.of (AlgebraicClosure ℚ))), (C'.L.one t).1 = t ≫ o' := by
    intro T t
    have hn := GoodReductionJacobian.RelativeGroupLaw.one_natural C'.L (𝟙 _) t t (Category.comp_id _)
    rw [← hn]; rfl

  obtain ⟨g₁, hg₁⟩ := CerednikDrinfeld.QM.exists_comp_eq_of_forall_factorsThrough_of_isReduced (AlgebraicClosure ℚ)
    (Kx.levK ≫ C.f) C'.f o' (Kx.levK ≫ φs) (by rw [Category.assoc, hφs]) (by
      intro y
      let R : Pt C := ⟨y.1 ≫ Kx.levK, by rw [Category.assoc]; exact y.2⟩
      have hR : R ∈ (T₁ : Set (Pt C)) := (hKx R).1 ⟨y.1, rfl⟩
      obtain ⟨P, hP, hPR⟩ := (memT₁ R).1 hR
      have h0 : mapPt φs hφs R = 0 := by
        rw [← hPR, pA_apply, ← STEPU.mapPt_comp p hp φs hφs (h := by rw [Category.assoc, hφs, hp])]
        rw [show mapPt (p ≫ φs) _ P = mapPt p' hp' P from by apply Subtype.ext; simp only [hpφs]]
        exact (hkerp' _ P).2 ((hκ'pts P).2 hP)
      refine ⟨𝟙 _, ?_⟩
      rw [Category.id_comp]
      show o' = y.1 ≫ (Kx.levK ≫ φs)
      rw [← Category.assoc]; exact (congrArg Subtype.val h0).symm)

  obtain ⟨hZred, hZlft, hZfin⟩ := CerednikDrinfeld.QM.FakeEllipticCurve.isReduced_pullback_one_of_natCast_ne_zero (AlgebraicClosure ℚ) C C'
    φs hφs φs_hom φs_act ψs hψs ℓ hℓk hψφs hφψs
  haveI := hZred; haveI := hZlft
  obtain ⟨g₂, hg₂⟩ := CerednikDrinfeld.QM.exists_comp_eq_of_forall_factorsThrough_of_isReduced (AlgebraicClosure ℚ)
    (pullback.fst φs (C'.L.one (𝟙 (Spec (CommRingCat.of (AlgebraicClosure ℚ))))).1 ≫ C.f) C.f Kx.levK
    (pullback.fst φs (C'.L.one (𝟙 (Spec (CommRingCat.of (AlgebraicClosure ℚ))))).1) rfl (by
      intro z
      let R : Pt C := ⟨z.1 ≫ pullback.fst φs (C'.L.one (𝟙 (Spec (CommRingCat.of (AlgebraicClosure ℚ))))).1, by rw [Category.assoc]; exact z.2⟩
      have hfs : pullback.fst φs (C'.L.one (𝟙 (Spec (CommRingCat.of (AlgebraicClosure ℚ))))).1 ≫ C.f =
          pullback.snd φs (C'.L.one (𝟙 (Spec (CommRingCat.of (AlgebraicClosure ℚ))))).1 := by
        rw [← hφs, ← Category.assoc, pullback.condition, Category.assoc]
        show pullback.snd φs o' ≫ o' ≫ C'.f = pullback.snd φs o'
        rw [ho'f, Category.comp_id]
      have hzs : z.1 ≫ pullback.snd φs (C'.L.one (𝟙 (Spec (CommRingCat.of (AlgebraicClosure ℚ))))).1 = 𝟙 _ := by
        rw [← hfs]; exact z.2
      have hR1 : mapPt φs hφs R = C'.L.one _ := by
        apply Subtype.ext
        rw [hone']
        show (z.1 ≫ pullback.fst φs (C'.L.one (𝟙 (Spec (CommRingCat.of (AlgebraicClosure ℚ))))).1) ≫ φs = 𝟙 _ ≫ o'
        rw [Category.assoc, pullback.condition, ← Category.assoc, hzs]
      obtain ⟨P, hP⟩ := hponto R
      have hP' : mapPt p' hp' P = C'.L.one _ := by
        rw [← hR1, ← hP, ← STEPU.mapPt_comp p hp φs hφs (h := by rw [Category.assoc, hφs, hp])]
        apply Subtype.ext; simp only [mapPt, hpφs]
      have hPH' : P ∈ H' := (hκ'pts P).1 ((hkerp' _ P).1 hP')
      have hRT : R ∈ (T₁ : Set (Pt C)) := (memT₁ R).2 ⟨P, hPH', hP⟩
      obtain ⟨c, hc⟩ := (hKx R).2 hRT
      exact ⟨c, hc⟩)

  have hkerφs : ∀ {T : Scheme.{0}} (t : T ⟶ Spec (CommRingCat.of (AlgebraicClosure ℚ))) (Q : SchemeHomOver t C.f),
      mapPt φs hφs Q = C'.L.one t ↔ FactorsThrough Kx.levK Q := by
    intro T t Q
    constructor
    · intro hQ
      have hQo : Q.1 ≫ φs = t ≫ o' := by rw [← hone']; exact congrArg Subtype.val hQ
      exact ⟨pullback.lift Q.1 t hQo ≫ g₂, by rw [Category.assoc, hg₂, pullback.lift_fst]⟩
    · rintro ⟨c, hc⟩
      apply Subtype.ext
      rw [hone']
      show Q.1 ≫ φs = t ≫ o'
      have hcg : c ≫ g₁ = t := by
        rw [← Category.comp_id (c ≫ g₁), ← ho'f, Category.assoc, ← Category.assoc g₁, hg₁, Category.assoc, hφs,
          ← Category.assoc, hc]
        exact Q.2
      rw [← hc, Category.assoc, ← hg₁, ← Category.assoc, hcg]

  have hlev : ∀ {T : Scheme.{0}} (t : T ⟶ Spec (CommRingCat.of (AlgebraicClosure ℚ))) (P : SchemeHomOver t C.f),
      FactorsThrough C.lev P → FactorsThrough C'.lev (mapPt φs hφs P) := by
    intro T t P hP
    rw [STEPU.factorsThrough_lev_iff_eq_one] at hP ⊢
    rw [hP]; exact STEPU.map_one_of_hom C.L C'.L φs hφs φs_hom t
  exact ⟨Kx, φs, hφs, ψs, hψs, φs_hom, ψs_hom, φs_act, ψs_act, fun hℓ' => ⟨hφψ_m, hψφ_m⟩, hkerφs, hlev⟩
