module
public import Definitions.Def_CerednikDrinfeld_QMModuliProps
public import Definitions.Def_AlgebraicGeometry_NeronModelEndomorphismExtension
public import Theorems.Thm_GoodReductionJacobian_RelativeGroupLaw_exists_isReduced_isFinite_isClosedImmersion_forall_iff_mem_of_finite_of_isAlgClosed
public import Theorems.Thm_CerednikDrinfeld_QM_FakeEllipticCurve_exists_extraLevel_of_isClosedImmersion_of_equiv_points
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_exists_extraLevel_of_equiv_points

set_option autoImplicit false

open scoped TensorProduct Quaternion NumberField
p2m_open "CategoryTheory CategoryTheory.Limits AlgebraicGeometry QuaternionAlgebra CerednikDrinfeld P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_exists_extraLevel_of_equiv_points.CerednikDrinfeld CerednikDrinfeld.QM P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_exists_extraLevel_of_equiv_points.CerednikDrinfeld.QM NeronModelInfra GoodReductionJacobian"
universe u

namespace CerednikDrinfeld
p2m_export "CerednikDrinfeld" "QM.FakeEllipticCurve QM.FakeEllipticCurve.exists_extraLevel_of_isClosedImmersion_of_equiv_points"
namespace QM
p2m_export "CerednikDrinfeld.QM" "mapPt mapPt_coe pushPt FactorsThrough nsmulPt FakeEllipticCurve FakeEllipticCurve.exists_extraLevel_of_isClosedImmersion_of_equiv_points"
namespace EnumAux
p2m_open "CerednikDrinfeld.QM CerednikDrinfeld"

p2m_open "CategoryTheory AlgebraicGeometry NeronModelInfra CerednikDrinfeld.QM P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_exists_extraLevel_of_equiv_points.CerednikDrinfeld.QM"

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

theorem zero_def : (0 : Pt E) = E.L.one (𝟙 (Spec (CommRingCat.of k))) := rfl

end Basic

end CerednikDrinfeld.QM.EnumAux
p2m_reactivate "P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_exists_extraLevel_of_equiv_points.CerednikDrinfeld P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_exists_extraLevel_of_equiv_points.CerednikDrinfeld.QM P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_exists_extraLevel_of_equiv_points.CerednikDrinfeld.QM.EnumAux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_exists_extraLevel_of_equiv_points.CerednikDrinfeld P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_exists_extraLevel_of_equiv_points.CerednikDrinfeld.QM"
p2m_reactivate "P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_exists_extraLevel_of_equiv_points.CerednikDrinfeld"

namespace CerednikDrinfeld
p2m_export "CerednikDrinfeld" "QM.FakeEllipticCurve QM.FakeEllipticCurve.exists_extraLevel_of_isClosedImmersion_of_equiv_points"
namespace QM
p2m_export "CerednikDrinfeld.QM" "mapPt mapPt_coe pushPt FactorsThrough nsmulPt FakeEllipticCurve FakeEllipticCurve.exists_extraLevel_of_isClosedImmersion_of_equiv_points"
namespace EnumAux
p2m_open "CerednikDrinfeld.QM CerednikDrinfeld"

p2m_open "CategoryTheory AlgebraicGeometry NeronModelInfra CerednikDrinfeld.QM P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_exists_extraLevel_of_equiv_points.CerednikDrinfeld.QM"

section Torsion

theorem equiv_map_zero {G : Type} [AddGroup G] {H : Type} [AddGroup H] {S : Set H} (e : G ≃ S)
    (he : ∀ x y : G, ((e (x + y) : S) : H) = (e x : H) + (e y : H)) : ((e 0 : S) : H) = 0 := by
  have := he 0 0
  rw [add_zero] at this
  exact (left_eq_add.1 this)

theorem equiv_map_neg {G : Type} [AddGroup G] {H : Type} [AddGroup H] {S : Set H} (e : G ≃ S)
    (he : ∀ x y : G, ((e (x + y) : S) : H) = (e x : H) + (e y : H)) (x : G) :
    ((e (-x) : S) : H) = -(e x : H) := by
  have := he (-x) x
  rw [neg_add_cancel, equiv_map_zero e he] at this
  exact (neg_eq_of_add_eq_zero_left this.symm).symm

end Torsion
p2m_reactivate "P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_exists_extraLevel_of_equiv_points.CerednikDrinfeld P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_exists_extraLevel_of_equiv_points.CerednikDrinfeld.QM P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_exists_extraLevel_of_equiv_points.CerednikDrinfeld.QM.EnumAux"

end CerednikDrinfeld.QM.EnumAux
p2m_reactivate "P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_exists_extraLevel_of_equiv_points.CerednikDrinfeld P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_exists_extraLevel_of_equiv_points.CerednikDrinfeld.QM P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_exists_extraLevel_of_equiv_points.CerednikDrinfeld.QM.EnumAux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_exists_extraLevel_of_equiv_points.CerednikDrinfeld P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_exists_extraLevel_of_equiv_points.CerednikDrinfeld.QM P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_exists_extraLevel_of_equiv_points.CerednikDrinfeld.QM.EnumAux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_exists_extraLevel_of_equiv_points.CerednikDrinfeld P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_exists_extraLevel_of_equiv_points.CerednikDrinfeld.QM P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_exists_extraLevel_of_equiv_points.CerednikDrinfeld.QM.EnumAux"

namespace EtaleOfReducedFinite

open scoped TensorProduct

theorem formallyUnramified_of_isReduced_of_finite (K : Type u) [Field K] [PerfectField K]
    (R : Type u) [CommRing R] [Algebra K R] [Module.Finite K R] [IsReduced R] : Algebra.FormallyUnramified K R := by
  haveI : IsArtinianRing R := IsArtinianRing.of_finite K R
  haveI : ∀ I : MaximalSpectrum R, Algebra.FormallyUnramified K (R ⧸ I.asIdeal) := by
    intro I
    haveI := I.isMaximal
    letI : Field (R ⧸ I.asIdeal) := Ideal.Quotient.field I.asIdeal
    exact Algebra.FormallyUnramified.of_isSeparable K _
  haveI : Algebra.FormallyUnramified K (∀ I : MaximalSpectrum R, R ⧸ I.asIdeal) :=
    (Algebra.FormallyUnramified.pi_iff _).mpr this
  exact Algebra.FormallyUnramified.of_equiv ((IsArtinianRing.equivPi R).restrictScalars K).symm

theorem etale_of_isFinite_of_isReduced {K : Type u} [Field K] [PerfectField K]
    {B : Scheme.{u}} (g : B ⟶ Spec (CommRingCat.of K)) [IsFinite g] [IsReduced B] : Etale g := by
  haveI : IsAffine B := isAffine_of_isAffineHom g
  let φ : CommRingCat.of K ⟶ Γ(B, ⊤) := Spec.preimage (B.isoSpec.inv ≫ g)
  have hφ : Spec.map φ = B.isoSpec.inv ≫ g := Spec.map_preimage _
  letI : Algebra K Γ(B, ⊤) := φ.hom.toAlgebra
  haveI : Module.Finite K Γ(B, ⊤) := by
    have h1 : IsFinite (Spec.map φ) := by rw [hφ]; infer_instance
    rw [IsFinite.SpecMap_iff] at h1
    exact h1
  haveI : Algebra.FormallyUnramified K Γ(B, ⊤) := formallyUnramified_of_isReduced_of_finite K _
  haveI hFU : FormallyUnramified (Spec.map φ) := by
    rw [HasRingHomProperty.Spec_iff (P := @FormallyUnramified)]
    show Algebra.FormallyUnramified K Γ(B, ⊤)
    infer_instance
  haveI hFP : LocallyOfFinitePresentation (Spec.map φ) := by
    rw [HasRingHomProperty.Spec_iff (P := @LocallyOfFinitePresentation)]
    exact RingHom.FinitePresentation.of_finiteType.mp (show φ.hom.FiniteType from
      show Algebra.FiniteType K Γ(B, ⊤) from inferInstance)
  have hE : Etale (Spec.map φ) := Etale.of_formallyUnramified_of_flat _
  have : g = B.isoSpec.hom ≫ Spec.map φ := by rw [hφ, Iso.hom_inv_id_assoc]
  rw [this]
  infer_instance

end EtaleOfReducedFinite
p2m_reactivate "P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_exists_extraLevel_of_equiv_points.CerednikDrinfeld P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_exists_extraLevel_of_equiv_points.CerednikDrinfeld.QM P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_exists_extraLevel_of_equiv_points.CerednikDrinfeld.QM.EnumAux"

namespace CerednikDrinfeld p2m_export "CerednikDrinfeld" "QM.FakeEllipticCurve QM.FakeEllipticCurve.exists_extraLevel_of_isClosedImmersion_of_equiv_points" namespace QM p2m_export "CerednikDrinfeld.QM" "mapPt mapPt_coe pushPt FactorsThrough nsmulPt FakeEllipticCurve FakeEllipticCurve.exists_extraLevel_of_isClosedImmersion_of_equiv_points" namespace EnumAux end CerednikDrinfeld.QM.EnumAux
p2m_open_scoped "CerednikDrinfeld CerednikDrinfeld.QM" in

theorem CerednikDrinfeld.QM.EnumAux.etale_of_isReduced_of_isFinite
    {k : Type} [Field k] [IsAlgClosed k] {B : Scheme.{0}} (g : B ⟶ Spec (CommRingCat.of k))
    (hred : IsReduced B) (hfin : IsFinite g) : Etale g :=
  haveI := hred; haveI := hfin; EtaleOfReducedFinite.etale_of_isFinite_of_isReduced g

theorem solution
    {a b : ℚ} (Λ : Submodule ℤ ℍ[ℚ, a, b]) {N : ℕ}
    (ℓ : ℕ) [Fact ℓ.Prime] (k : Type) [Field k] [IsAlgClosed k] (hℓk : (ℓ : k) ≠ 0)
    (E : FakeEllipticCurve Λ N k)
    (S : Set (SchemeHomOver (𝟙 (Spec (CommRingCat.of k))) E.f))
    (e : ZMod ℓ × ZMod ℓ ≃ S)
    (he : ∀ x y : ZMod ℓ × ZMod ℓ,
      ((e (x + y) : S) : SchemeHomOver (𝟙 (Spec (CommRingCat.of k))) E.f) =
        E.L.mul (𝟙 (Spec (CommRingCat.of k))) (e x) (e y))
    (hstab : ∀ (m : ↥Λ) (P : SchemeHomOver (𝟙 (Spec (CommRingCat.of k))) E.f),
      P ∈ S → pushPt (E.act m) (E.act_over m) P ∈ S)
    (hdisj : ∀ P : SchemeHomOver (𝟙 (Spec (CommRingCat.of k))) E.f,
      P ∈ S → FactorsThrough E.lev P → P = E.L.one (𝟙 (Spec (CommRingCat.of k)))) :
    ∃ K : E.ExtraLevel ℓ,
      ∀ P : SchemeHomOver (𝟙 (Spec (CommRingCat.of k))) E.f, FactorsThrough K.levK P ↔ P ∈ S := by
  classical
  haveI : IsProper E.f := E.bundle.proper
  letI := CerednikDrinfeld.QM.EnumAux.ptGroup E
  haveI : NeZero ℓ := ⟨(Fact.out : ℓ.Prime).ne_zero⟩
  have hfinS : S.Finite := Set.finite_coe_iff.mp (Finite.of_equiv _ e)
  have he' : ∀ x y : ZMod ℓ × ZMod ℓ, ((e (x + y) : S) : CerednikDrinfeld.QM.EnumAux.Pt E) = (e x : CerednikDrinfeld.QM.EnumAux.Pt E) + (e y : CerednikDrinfeld.QM.EnumAux.Pt E) := he
  have hone : E.L.one (𝟙 (Spec (CommRingCat.of k))) ∈ S := by
    have h0 := CerednikDrinfeld.QM.EnumAux.equiv_map_zero e he'
    rw [← CerednikDrinfeld.QM.EnumAux.zero_def, ← h0]
    exact (e 0).2
  have hmul : ∀ x ∈ S, ∀ y ∈ S, E.L.mul (𝟙 (Spec (CommRingCat.of k))) x y ∈ S := by
    intro x hx y hy
    obtain ⟨a, rfl⟩ : ∃ a, (e a : CerednikDrinfeld.QM.EnumAux.Pt E) = x := ⟨e.symm ⟨x, hx⟩, by rw [Equiv.apply_symm_apply]⟩
    obtain ⟨b, rfl⟩ : ∃ b, (e b : CerednikDrinfeld.QM.EnumAux.Pt E) = y := ⟨e.symm ⟨y, hy⟩, by rw [Equiv.apply_symm_apply]⟩
    rw [← he a b]
    exact (e (a + b)).2
  have hinv : ∀ x ∈ S, E.L.inv (𝟙 (Spec (CommRingCat.of k))) x ∈ S := by
    intro x hx
    obtain ⟨a, rfl⟩ : ∃ a, (e a : CerednikDrinfeld.QM.EnumAux.Pt E) = x := ⟨e.symm ⟨x, hx⟩, by rw [Equiv.apply_symm_apply]⟩
    have := CerednikDrinfeld.QM.EnumAux.equiv_map_neg e he' a
    show -(e a : CerednikDrinfeld.QM.EnumAux.Pt E) ∈ S
    rw [← this]
    exact (e (-a)).2
  obtain ⟨B, g, LB, i, hred, hfin, hci, hhom, eB, heB⟩ :=
    GoodReductionJacobian.RelativeGroupLaw.exists_isReduced_isFinite_isClosedImmersion_forall_iff_mem_of_finite_of_isAlgClosed
      E.f E.L S hfinS hone hmul hinv
  have hget : Etale g := CerednikDrinfeld.QM.EnumAux.etale_of_isReduced_of_isFinite g hred hfin
  obtain ⟨K, -, hK⟩ :=
    CerednikDrinfeld.QM.FakeEllipticCurve.exists_extraLevel_of_isClosedImmersion_of_equiv_points Λ ℓ k hℓk E B g LB i hred hfin hget hci
      hhom S eB heB e he hstab hdisj
  exact ⟨K, hK⟩
