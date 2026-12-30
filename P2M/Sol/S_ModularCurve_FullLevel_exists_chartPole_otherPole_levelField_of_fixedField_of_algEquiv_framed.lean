module
public import Definitions.Def_ModularCurve_FullLevelSemistableCovering
public import Definitions.Def_ModularCurve_SupersingularNodePlaces
public import Definitions.Def_AlgebraicCurve_RegularProlongation
public import Definitions.Def_AlgebraicCurve_ResidueDiscs
public import Definitions.Def_ModularCurve_PlaceWidthChar
public import Definitions.Def_ModularCurve_FullLevelSemistableCoveringW2
public import Definitions.Def_ModularCurve_UVCrossingModel
public import Definitions.Def_AlgebraicCurve_TwoChartIntegralModel
public import Definitions.Def_ModularCurve_FullLevelLevelAutAt
public import Definitions.Def_ModularCurve_RigidDescentHyps
public import Definitions.Def_AdicCompletionRingFunctoriality
public import Theorems.Thm_ModularCurve_qExpand_coeffEmb_mem_laurentBaseChange_xHFunctionField_of_mem_modularFunctionFieldFull
public import Theorems.Thm_ModularCurve_FullLevel_AuxLevel_exists_isLevelAutAt_of_mem_gamma0_of_exists_ringHom
public import P2M.Sol.S_ModularCurve_exists_mvPolynomial_mul_aeval_fricke_eq_of_qExpansion_coeff_mem
public import P2M.Sol.S_PowerSeries_mem_range_map_of_monic_of_mul_mem_range
public import Theorems.Thm_ModularCurve_FullLevel_exists_isLevelAutAt_conj_of_isLevelAutAt_of_isPrimitiveRoot
public import P2M.Sol.S_integralClosure_exists_complex_ringEquiv_apply_eq
public import Theorems.Thm_ModularCurve_FullLevel_AuxLevel_finite_and_natCard_dvd_of_eq_closure_isLevelAutAt_gamma
public import P2M.Sol.S_Matrix_SpecialLinearGroup_natCard_fin_two_zmod_eq_of_prime
public import P2M.Sol.S_ModularCurve_exists_ratCast_qExpansion_slash_of_mem_Gamma0
public import P2M.Sol.S_ModularForm_exists_mul_eq_mul_norm_of_forall_slash_mul_eq
public import Theorems.Thm_CuspForm_exists_basis_gamma1_qCoeff_mem_adjoin_exp
public import Theorems.Thm_ModularCurve_FullLevel_qExpand_mem_and_apply_eq_of_isLevelAutAt_of_mem_Gamma_of_exists_ringHom
public import Theorems.Thm_ModularCurve_exists_mem_laurentBaseChange_coeffMap_mul_qExpansion_eq_of_forall_coeff_mem_range
public import Theorems.Thm_AlgebraicCurve_Place_exists_restrictAlong_eq_of_finiteDimensional_fieldRange
public import Theorems.Thm_ModularCurve_mem_chartAlgFin_and_forall_mem_chartAlgInf_exists_mul_mem_of_coe_eq_coeffEmb_jq_qExpand_of_one_lt
public import Theorems.Thm_ModularCurve_FullLevel_jqNModC_mem_fieldBar
public import Theorems.Thm_ModularFormClass_qCoeff_comp_heckeDiagMatrix_smul
public import Theorems.Thm_ModularForm_exists_degeneracy_Gamma0
public import Theorems.Thm_ModularCurve_coeffEmb_jq_ne_zero
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_FullLevel_exists_chartPole_otherPole_levelField_of_fixedField_of_algEquiv_framed
attribute [-instance] ModularCurve.instFiniteProjectiveLine ModularCurve.unimodularRowSetoid ModularCurve.PhiGen.instNeZeroPhiGenCosetA ModularCurve.instIsDomainTensorProduct AlgebraicClosure.Rat.isGalois AlgebraicCurve.Place.instIsPrimeCenter AlgebraicCurve.Place.instIsFractionRingIntegralClosureAt AlgebraicCurve.Place.instIsTorsionFreeSubtypeMemValuationSubringToValuationSubringIntegralClosureAt AlgebraicCurve.Place.instIsDedekindDomainIntegralClosureAt AlgebraicCurve.Place.instFiniteSubtypeMemValuationSubringToValuationSubringIntegralClosureAt
attribute [-simp] ModularCurve.qExpandAlgHomC_apply ModularCurve.ProjectiveLine.map_mk ModularCurve.evalAtJqN_X ModularCurve.qTwistFun_coeff ModularCurve.swapBivar_C_X ModularCurve.PhiGen.cosetA_succ ModularCurve.qTwist_coeff ModularCurve.PhiGen.cosetB_zero ModularCurve.PhiGen.cosetA_zero ModularCurve.qTwist_single ModularCurve.swapBivar_X ModularCurve.aeval_toRingHom_X ModularCurve.PhiGen.cosetB_succ ModularForm.val_heckeDiagMatrix ModularForm.heckeU_zero ModularForm.heckeU_zero_left ModularForm.heckeT_zero ModularForm.val_heckeMatrix ModularForm.heckeMatrix_zero ModularForm.heckeT_zero_left ModularForm.heckeDiagMatrix_zero ModularForm.val_upperTriangularGL ModularCurve.coe_baseChangeEquiv_apply ModularCurve.baseChangeHom_tmul ModularCurve.coe_cuspidalDivisor₀ AlgebraicCurve.Place.placeOfPrime_toValuationSubring AlgebraicCurve.Place.mem_fiberOver AlgebraicCurve.Place.fiberEquiv_symm_apply AlgebraicCurve.Place.fiberEquiv_apply AlgebraicCurve.Place.centerHeightOneSpectrum_asIdeal ModularCurve.eisensteinNumerator_nineteen ModularCurve.eisensteinNumerator_seventeen ModularCurve.eisensteinNumerator_eleven ModularCurve.eisensteinNumerator_five ModularCurve.eisensteinNumerator_seven ModularCurve.eisensteinNumerator_twentythree ModularCurve.eisensteinNumerator_thirteen ModularCurve.constantCoeff_dedekindEtaUnitQ

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 3200000
set_option maxHeartbeats 0

namespace S3GlueKit
open IsLocalRing

section image
variable {K L : Type*} [Field K] [Field L]

def imS (e : K ≃+* L) (O : Subring K) : Subring L := O.map e.toRingHom

def imSEquiv (e : K ≃+* L) (O : Subring K) : O ≃+* imS e O := RingEquiv.subringMap (s := O) e

@[scoped simp] theorem coe_imSEquiv (e : K ≃+* L) (O : Subring K) (x : O) : ((imSEquiv e O x : imS e O) : L) = e x := rfl

end image

section completion
variable {R S : Type*} [CommRing R] [CommRing S] [IsLocalRing R] [IsLocalRing S]

end completion

end S3GlueKit
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_exists_chartPole_otherPole_levelField_of_fixedField_of_algEquiv_framed.S3GlueKit"

namespace S3GlueKit

open IsLocalRing

variable {K L : Type*} [Field K] [Field L]

def comapEquiv (e : K ≃+* L) (V : ValuationSubring L) : (V.comap (e : K →+* L)) ≃+* V where
  toFun x := ⟨e x, x.2⟩
  invFun y := ⟨e.symm y, by show e (e.symm y) ∈ V; rw [e.apply_symm_apply]; exact y.2⟩
  left_inv x := by ext; simp
  right_inv y := by ext; simp
  map_mul' x y := by ext; simp
  map_add' x y := by ext; simp

@[scoped simp] theorem coe_comapEquiv (e : K ≃+* L) (V : ValuationSubring L) (x : V.comap (e : K →+* L)) :
    ((comapEquiv e V x : V) : L) = e x := rfl

theorem mem_maximalIdeal_comap_iff (e : K ≃+* L) (V : ValuationSubring L) (x : V.comap (e : K →+* L)) :
    x ∈ maximalIdeal (V.comap (e : K →+* L)) ↔ (comapEquiv e V x) ∈ maximalIdeal V := by
  rw [mem_maximalIdeal, mem_maximalIdeal, mem_nonunits_iff, mem_nonunits_iff, not_iff_not]
  exact ⟨fun h => h.map (comapEquiv e V).toRingHom,
    fun h => by simpa using h.map (comapEquiv e V).symm.toRingHom⟩

section algEquiv
variable {R A B : Type*} [CommSemiring R] [Semiring A] [Semiring B] [Algebra R A] [Algebra R B]

end algEquiv
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_exists_chartPole_otherPole_levelField_of_fixedField_of_algEquiv_framed.S3GlueKit"

section idealDict
variable {Ab Ak B₀ B : Type*} [CommRing Ab] [IsLocalRing Ab] [CommRing Ak] [IsDomain Ak] [IsLocalRing Ak]
  [CommRing B₀] [Algebra Ak B₀] [CommRing B]

end idealDict
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_exists_chartPole_otherPole_levelField_of_fixedField_of_algEquiv_framed.S3GlueKit"

section smoothTransfer
variable {Ab Ak B₀ B : Type*} [CommRing Ab] [CommRing Ak] [CommRing B₀] [Algebra Ak B₀] [CommRing B]

end smoothTransfer
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_exists_chartPole_otherPole_levelField_of_fixedField_of_algEquiv_framed.S3GlueKit"

theorem exists_emb (k₀ : IntermediateField ℚ (AlgebraicClosure ℚ)) (m : ℕ) [NeZero m]
    (ξ : ↥k₀) (hξ : IsPrimitiveRoot ξ m) :
    ∃ ι : ↥k₀ →+* ℂ, ι ξ = Complex.exp (2 * Real.pi * Complex.I / m) := by
  haveI hQbar : Algebra.IsAlgebraic ℚ (AlgebraicClosure ℚ) := by
    have h := AlgebraicClosure.isAlgebraic ℚ
    convert h <;> first | rfl | exact Subsingleton.elim _ _
  haveI : Algebra.IsAlgebraic ℚ ↥k₀ :=
    Algebra.IsAlgebraic.of_injective (k₀.val) (k₀.val).toRingHom.injective
  have hmin : minpoly ℚ ξ = Polynomial.cyclotomic m ℚ :=
    (Polynomial.cyclotomic_eq_minpoly_rat hξ (Nat.pos_of_ne_zero (NeZero.ne m))).symm
  have hroot : Complex.exp (2 * Real.pi * Complex.I / m) ∈ (minpoly ℚ ξ).rootSet ℂ := by
    rw [hmin, Polynomial.mem_rootSet]
    refine ⟨Polynomial.cyclotomic_ne_zero m ℚ, ?_⟩
    rw [Polynomial.aeval_def, Polynomial.eval₂_eq_eval_map, Polynomial.map_cyclotomic]
    exact (Polynomial.isRoot_cyclotomic_iff.mpr (Complex.isPrimitiveRoot_exp m (NeZero.ne m))).eq_zero
  rw [← Algebra.IsAlgebraic.range_eval_eq_rootSet_minpoly ℂ ξ] at hroot
  obtain ⟨ψ, hψ⟩ := hroot
  exact ⟨ψ.toRingHom, hψ⟩

end S3GlueKit
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_exists_chartPole_otherPole_levelField_of_fixedField_of_algEquiv_framed.S3GlueKit"

namespace S3GlueKit
open IsLocalRing

section nodeTransport
variable {k E₀ E₁ : Type*} [Field k] [Field E₀] [Field E₁] [Algebra k E₀] [Algebra k E₁]

theorem toRingEquiv_apply' (φ : E₀ ≃ₐ[k] E₁) (x : E₀) : φ.toRingEquiv x = φ x := rfl
theorem toRingEquiv_algebraMap' (φ : E₀ ≃ₐ[k] E₁) (x : k) : φ.toRingEquiv (algebraMap k E₀ x) = algebraMap k E₁ x :=
  φ.commutes x
end nodeTransport
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_exists_chartPole_otherPole_levelField_of_fixedField_of_algEquiv_framed.S3GlueKit"

end S3GlueKit
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_exists_chartPole_otherPole_levelField_of_fixedField_of_algEquiv_framed.S3GlueKit"

namespace S3GlueKit
open IsLocalRing

section lawTransport
variable {k E F : Type*} [Field k] [Field E] [Field F] [Algebra k E] [Algebra k F]

theorem coverHyp_transport
    (K₀ : IntermediateField k E) (F₀ : IntermediateField k F) (φ : K₀ ≃ₐ[k] F₀)
    (V : ValuationSubring F₀) (PA : k → Prop) (P : ∀ c : k, PA c → Prop)
    (y : E) (hyK : y ∈ K₀) (v : F) (hv : ((φ ⟨y, hyK⟩ : F₀) : F) = v)
    (hd : ∃ hF : v ∈ F₀, (⟨v, hF⟩ : F₀) ∈ V ∧
      ∀ (c : k) (hc : PA c), P c hc → ∃ hm : (⟨v, hF⟩ : F₀) - algebraMap k F₀ c ∈ V, (⟨_, hm⟩ : V) ∈ maximalIdeal V) :
    (⟨y, hyK⟩ : K₀) ∈ V.comap (φ.toRingEquiv : K₀ →+* F₀) ∧
      ∀ (c : k) (hc : PA c), P c hc →
        ∃ hm : (⟨y, hyK⟩ : K₀) - algebraMap k K₀ c ∈ V.comap (φ.toRingEquiv : K₀ →+* F₀),
          (⟨_, hm⟩ : V.comap (φ.toRingEquiv : K₀ →+* F₀)) ∈ maximalIdeal _ := by
  obtain ⟨hF, hV, hm⟩ := hd
  have hxv : (⟨v, hF⟩ : F₀) = φ ⟨y, hyK⟩ := Subtype.ext hv.symm
  refine ⟨?_, fun c hc hP => ?_⟩
  · show φ.toRingEquiv ⟨y, hyK⟩ ∈ V; rw [toRingEquiv_apply', ← hxv]; exact hV
  · obtain ⟨hm1, hmax⟩ := hm c hc hP
    have heq : φ.toRingEquiv ((⟨y, hyK⟩ : K₀) - algebraMap k K₀ c) = (⟨v, hF⟩ : F₀) - algebraMap k F₀ c := by
      rw [map_sub, toRingEquiv_algebraMap', toRingEquiv_apply', hxv]
    have hm0 : (⟨y, hyK⟩ : K₀) - algebraMap k K₀ c ∈ V.comap (φ.toRingEquiv : K₀ →+* F₀) := by
      show φ.toRingEquiv _ ∈ V; rw [heq]; exact hm1
    refine ⟨hm0, ?_⟩
    rw [mem_maximalIdeal_comap_iff]
    have : comapEquiv φ.toRingEquiv V ⟨_, hm0⟩ = ⟨_, hm1⟩ := Subtype.ext heq
    rw [this]; exact hmax

theorem coverConst_transport (K₀ : IntermediateField k E) (F₀ : IntermediateField k F) (φ : K₀ ≃ₐ[k] F₀)
    (V : ValuationSubring F₀) (PA : k → Prop)
    (h : ∀ x : k, PA x ↔ algebraMap k F₀ x ∈ V) (x : k) :
    PA x ↔ algebraMap k K₀ x ∈ V.comap (φ.toRingEquiv : K₀ →+* F₀) := by
  rw [h, ValuationSubring.mem_comap]
  show _ ↔ φ.toRingEquiv (algebraMap k K₀ x) ∈ V
  rw [toRingEquiv_algebraMap']

end lawTransport
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_exists_chartPole_otherPole_levelField_of_fixedField_of_algEquiv_framed.S3GlueKit"

section coverRight
variable {k E₀ E₁ : Type*} [Field k] [Field E₀] [Field E₁] [Algebra k E₀] [Algebra k E₁]

end coverRight
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_exists_chartPole_otherPole_levelField_of_fixedField_of_algEquiv_framed.S3GlueKit"

section chart
variable {k E F : Type*} [Field k] [Field E] [Field F] [Algebra k E] [Algebra k F]

end chart
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_exists_chartPole_otherPole_levelField_of_fixedField_of_algEquiv_framed.S3GlueKit"

section chart2
variable {k E₀ E₁ : Type*} [Field k] [Field E₀] [Field E₁] [Algebra k E₀] [Algebra k E₁]

end chart2
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_exists_chartPole_otherPole_levelField_of_fixedField_of_algEquiv_framed.S3GlueKit"

end S3GlueKit
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_exists_chartPole_otherPole_levelField_of_fixedField_of_algEquiv_framed.S3GlueKit"

namespace S3GlueKit
open ModularCurve ModularCurve.FullLevel
open scoped MatrixGroups

section dict
variable (q : ℕ) [Fact q.Prime] (hq : 5 ≤ q) (M' : ℕ) [NeZero M'] (hqM' : ¬ q ∣ M')
  (ℓ' : ℕ) [Fact ℓ'.Prime] (hℓ'3 : 3 ≤ ℓ') (hℓ'q : ℓ' ≠ q) (hℓ'M : ¬ ℓ' ∣ M')
  (k₀ : IntermediateField ℚ (AlgebraicClosure ℚ)) (ξ : ↥k₀) (hξ : IsPrimitiveRoot ξ (q * ℓ'))
  (Kℓ : IntermediateField ↥k₀ (LaurentSeries ↥k₀))
  (hKℓ : Kℓ = ModularCurve.laurentBaseChange ↥k₀
      (ModularCurve.xHFunctionField ((q * ℓ') ^ 2 * M') (ModularCurve.FullLevel.levelH (q * ℓ') M')))
  (K₀ : IntermediateField ↥k₀ ↥Kℓ)
  [Algebra ↥k₀ ↥(fieldBar q M')] (F₀ : IntermediateField ↥k₀ ↥(fieldBar q M')) (φ : ↥K₀ ≃ₐ[↥k₀] ↥F₀)
  (hφ4 :       (∀ (ζ : Idx q) (ξ' : ↥k₀), IsPrimitiveRoot ξ' (q * ℓ') → ζ.val = (((ξ' ^ ℓ' : ↥k₀)) : AlgebraicClosure ℚ) →
        ∀ (γ : SL(2, ℤ)), γ ∈ CongruenceSubgroup.Gamma0 M' →
        ∀ (τ : ↥Kℓ ≃ₐ[↥k₀] ↥Kℓ),
          ModularCurve.FullLevel.IsLevelAutAt ↥k₀ (q * ℓ') ξ' (q * ℓ') ((q * ℓ') ^ 2 * M') (ModularCurve.FullLevel.levelH (q * ℓ') M') γ Kℓ τ →
          ∃ hτ : ∀ f : ↥Kℓ, f ∈ K₀ → τ f ∈ K₀,
            ∀ f : ↥K₀, ((φ ⟨τ (f : ↥Kℓ), hτ (f : ↥Kℓ) f.2⟩ : ↥F₀) : ↥(fieldBar q M')) =
              levelAutBar q M' ζ γ ((φ f : ↥F₀) : ↥(fieldBar q M'))))

include hq hqM' hℓ'3 hℓ'q hℓ'M hξ hKℓ hφ4

end dict
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_exists_chartPole_otherPole_levelField_of_fixedField_of_algEquiv_framed.S3GlueKit"

section nodesLevel
variable {k E F : Type*} [Field k] [Field E] [Field F] [Algebra k E] [Algebra k F]

end nodesLevel
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_exists_chartPole_otherPole_levelField_of_fixedField_of_algEquiv_framed.S3GlueKit"

end S3GlueKit
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_exists_chartPole_otherPole_levelField_of_fixedField_of_algEquiv_framed.S3GlueKit"

namespace S3GlueKit
open ModularCurve AlgebraicCurve

theorem isIntegral_laurentBaseChange_of_coeffEmb_mem (X : IntermediateField ℚ (LaurentSeries ℚ))
    (K : Type*) [Field K] [Algebra K ↥(laurentBaseChange (AlgebraicClosure ℚ) X)]
    (F₀ : IntermediateField K ↥(laurentBaseChange (AlgebraicClosure ℚ) X))
    (hF₀ : ∀ (x : LaurentSeries ℚ) (hx : x ∈ X),
      (⟨coeffEmb (AlgebraicClosure ℚ) x, coeffEmb_mem_laurentBaseChange (AlgebraicClosure ℚ) hx⟩ :
        ↥(laurentBaseChange (AlgebraicClosure ℚ) X)) ∈ F₀) :
    Algebra.IsIntegral ↥F₀ ↥(laurentBaseChange (AlgebraicClosure ℚ) X) := by
  haveI hQbar : Algebra.IsAlgebraic ℚ (AlgebraicClosure ℚ) := by
    have h := AlgebraicClosure.isAlgebraic ℚ
    convert h <;> first | rfl | exact Subsingleton.elim _ _
  let S' : Subfield (LaurentSeries (AlgebraicClosure ℚ)) :=
    (algebraicClosure ↥F₀ ↥(laurentBaseChange (AlgebraicClosure ℚ) X)).toSubfield.map (algebraMap ↥(laurentBaseChange (AlgebraicClosure ℚ) X) (LaurentSeries (AlgebraicClosure ℚ)))
  have hle : Subfield.closure (Set.range (algebraMap (AlgebraicClosure ℚ) (LaurentSeries (AlgebraicClosure ℚ))) ∪
      (⇑(coeffEmb (AlgebraicClosure ℚ)) '' (X : Set (LaurentSeries ℚ)))) ≤ S' := by
    rw [Subfield.closure_le]
    rintro z (⟨c, rfl⟩ | ⟨x, hx, rfl⟩)
    · refine Subfield.mem_map.mpr ⟨algebraMap (AlgebraicClosure ℚ) ↥(laurentBaseChange (AlgebraicClosure ℚ) X) c, ?_, rfl⟩
      rw [IntermediateField.mem_toSubfield, mem_algebraicClosure_iff']
      have hc : IsIntegral ℚ c := (Algebra.IsAlgebraic.isAlgebraic c).isIntegral
      have hc' : IsIntegral ℚ (algebraMap (AlgebraicClosure ℚ) ↥(laurentBaseChange (AlgebraicClosure ℚ) X) c) :=
        hc.map (IsScalarTower.toAlgHom ℚ (AlgebraicClosure ℚ) ↥(laurentBaseChange (AlgebraicClosure ℚ) X))
      exact hc'.tower_top
    · refine Subfield.mem_map.mpr ⟨⟨coeffEmb _ x, coeffEmb_mem_laurentBaseChange _ hx⟩, ?_, rfl⟩
      rw [IntermediateField.mem_toSubfield, mem_algebraicClosure_iff']
      exact isIntegral_algebraMap (A := ↥(laurentBaseChange (AlgebraicClosure ℚ) X)) (x := (⟨_, hF₀ x hx⟩ : ↥F₀))
  refine ⟨fun f => ?_⟩
  have hf : (f : LaurentSeries (AlgebraicClosure ℚ)) ∈ S' := hle (mem_laurentBaseChange_iff.mp f.2)
  obtain ⟨g, hg, hgf⟩ := Subfield.mem_map.mp hf
  have : g = f := Subtype.ext hgf
  rw [← this]
  exact mem_algebraicClosure_iff'.mp hg

end S3GlueKit
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_exists_chartPole_otherPole_levelField_of_fixedField_of_algEquiv_framed.S3GlueKit"

namespace S3GlueKit
open ModularCurve

theorem qExpand_coeffEmb_mem_of_coeffLaw (k₀ : IntermediateField ℚ (AlgebraicClosure ℚ)) (ℓ' : ℕ) [NeZero ℓ']
    (Kℓ : IntermediateField ↥k₀ (LaurentSeries ↥k₀)) (K₀ : IntermediateField ↥k₀ ↥Kℓ)
    (X : IntermediateField ℚ (LaurentSeries ℚ)) [Algebra ↥k₀ ↥(laurentBaseChange (AlgebraicClosure ℚ) X)]
    (F₀ : IntermediateField ↥k₀ ↥(laurentBaseChange (AlgebraicClosure ℚ) X)) (φ : ↥K₀ ≃ₐ[↥k₀] ↥F₀)
    (hφ1 : ∀ f : ↥K₀, coeffMap (algebraMap ↥k₀ (AlgebraicClosure ℚ)) (((f : ↥Kℓ)) : LaurentSeries ↥k₀) =
        ModularCurve.qExpand (AlgebraicClosure ℚ) ℓ' (((φ f : ↥F₀) : ↥(laurentBaseChange (AlgebraicClosure ℚ) X)) : LaurentSeries (AlgebraicClosure ℚ)))
    (g : LaurentSeries ℚ) (v : ↥(laurentBaseChange (AlgebraicClosure ℚ) X))
    (hv : (v : LaurentSeries (AlgebraicClosure ℚ)) = coeffEmb (AlgebraicClosure ℚ) g) (hvF₀ : v ∈ F₀)
    (hgK : ModularCurve.qExpand ↥k₀ ℓ' (coeffEmb ↥k₀ g) ∈ Kℓ) :
    (⟨ModularCurve.qExpand ↥k₀ ℓ' (coeffEmb ↥k₀ g), hgK⟩ : ↥Kℓ) ∈ K₀ := by
  have hLS : (((φ.symm ⟨v, hvF₀⟩ : ↥K₀) : ↥Kℓ) : LaurentSeries ↥k₀) = ModularCurve.qExpand ↥k₀ ℓ' (coeffEmb ↥k₀ g) := by
    apply ModularCurve.coeffMap_injective (f := algebraMap ↥k₀ (AlgebraicClosure ℚ)) (algebraMap ↥k₀ _).injective
    rw [hφ1, AlgEquiv.apply_symm_apply, ModularCurve.coeffMap_qExpand, coeffEmb, coeffMap_coeffMap,
      RingHom.ext_rat ((algebraMap ↥k₀ (AlgebraicClosure ℚ)).comp (algebraMap ℚ ↥k₀)) (algebraMap ℚ (AlgebraicClosure ℚ))]
    show ModularCurve.qExpand (AlgebraicClosure ℚ) ℓ' (v : LaurentSeries (AlgebraicClosure ℚ)) = _
    rw [hv]; rfl
  have : (⟨ModularCurve.qExpand ↥k₀ ℓ' (coeffEmb ↥k₀ g), hgK⟩ : ↥Kℓ) = ((φ.symm ⟨v, hvF₀⟩ : ↥K₀) : ↥Kℓ) :=
    Subtype.ext hLS.symm
  rw [this]; exact (φ.symm ⟨v, hvF₀⟩).2

end S3GlueKit
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_exists_chartPole_otherPole_levelField_of_fixedField_of_algEquiv_framed.S3GlueKit"

namespace S3GlueKit
open IsLocalRing

theorem aeval_map_algebraMap_transport {k E₀ E₁ : Type*} [Field k] [Field E₀] [Field E₁] [Algebra k E₀] [Algebra k E₁]
    (φ : E₀ ≃ₐ[k] E₁) (x : E₀) (p : Polynomial k) :
    φ (Polynomial.aeval x (p.map (algebraMap k E₀))) = Polynomial.aeval (φ x) (p.map (algebraMap k E₁)) := by
  rw [Polynomial.coe_aeval_eq_eval, Polynomial.coe_aeval_eq_eval, Polynomial.eval_map, Polynomial.eval_map]
  rw [show (φ : E₀ → E₁) = ((φ : E₀ →ₐ[k] E₁) : E₀ →+* E₁) from rfl, Polynomial.hom_eval₂, AlgHom.comp_algebraMap]

section Etransport
variable {k L F : Type*} [Field k] [Field L] [Field F] [Algebra k L] [Algebra k F]

theorem igusaPole_transport
    (Kℓ : IntermediateField k L) (K₀ : IntermediateField k ↥Kℓ) (F₀ : IntermediateField k F) (φ : ↥K₀ ≃ₐ[k] ↥F₀)
    (PA : k → Prop) (π₀ : k)
    (Ob : Type*) [CommRing Ob] [Algebra Ob ↥Kℓ] (B₀ : Subalgebra Ob ↥Kℓ) (B : Subring F)
    (hB : ∀ y : F, y ∈ B ↔ ∃ x : ↥K₀, x ∈ B₀.toSubring.comap (algebraMap ↥K₀ ↥Kℓ) ∧
      y = ((algebraMap ↥F₀ F).comp φ.toAlgHom.toRingHom) x)
    (JK : L) (JF : F) (hJKmem : JK ∈ Kℓ) (hJK₀ : (⟨JK, hJKmem⟩ : ↥Kℓ) ∈ K₀) (hJφ : ((φ ⟨⟨JK, hJKmem⟩, hJK₀⟩ : ↥F₀) : F) = JF)
    (hE1 : ∃ b : ↥K₀, (b : ↥Kℓ) ∈ B₀ ∧ ∀ V : ValuationSubring ↥K₀,
          (∀ x : k, PA x ↔ algebraMap k ↥K₀ x ∈ V) →
          (∀ hπV : algebraMap k ↥K₀ π₀ ∈ V, (⟨_, hπV⟩ : ↥V) ∈ maximalIdeal ↥V) →
          ∀ (hjK' : JK ∈ Kℓ) (hjF : (⟨JK, hjK'⟩ : ↥Kℓ) ∈ K₀) (hjV : (⟨_, hjF⟩ : ↥K₀) ∈ V),
            (∀ p : Polynomial k, p.Monic → (∀ i : ℕ, PA (p.coeff i)) →
              ∀ hp : Polynomial.aeval (⟨_, hjF⟩ : ↥K₀) (p.map (algebraMap k ↥K₀)) ∈ V,
                (⟨_, hp⟩ : ↥V) ∉ maximalIdeal ↥V) →
          b ∉ V) :
    ∃ (b : F) (hbF : b ∈ F₀), b ∈ B ∧ ∀ V : ValuationSubring ↥F₀,
          (∀ x : k, PA x ↔ algebraMap k ↥F₀ x ∈ V) →
          (∀ hπV : algebraMap k ↥F₀ π₀ ∈ V, (⟨_, hπV⟩ : ↥V) ∈ maximalIdeal ↥V) →
          ∀ (hjF : JF ∈ F₀) (hjV : (⟨JF, hjF⟩ : ↥F₀) ∈ V),
            (∀ p : Polynomial k, p.Monic → (∀ i : ℕ, PA (p.coeff i)) →
              ∀ hp : Polynomial.aeval (⟨JF, hjF⟩ : ↥F₀) (p.map (algebraMap k ↥F₀)) ∈ V,
                (⟨_, hp⟩ : ↥V) ∉ maximalIdeal ↥V) →
          (⟨b, hbF⟩ : ↥F₀) ∉ V := by
  obtain ⟨b₀, hb₀B, hb₀⟩ := hE1
  refine ⟨((φ b₀ : ↥F₀) : F), (φ b₀).2, (hB _).mpr ⟨b₀, Subring.mem_comap.mpr hb₀B, rfl⟩, ?_⟩
  intro V hVA hVπ hjF hjV hres hbV
  have hJx : (⟨JF, hjF⟩ : ↥F₀) = φ.toRingEquiv ⟨⟨JK, hJKmem⟩, hJK₀⟩ := Subtype.ext hJφ.symm
  have hb : (⟨((φ b₀ : ↥F₀) : F), (φ b₀).2⟩ : ↥F₀) = φ.toRingEquiv b₀ := Subtype.ext rfl
  refine hb₀ (V.comap (φ.toRingEquiv : ↥K₀ →+* ↥F₀)) (fun x => coverConst_transport K₀ F₀ φ V PA hVA x) ?_ hJKmem hJK₀ ?_ ?_ ?_
  · intro hπV
    have hπV' : algebraMap k ↥F₀ π₀ ∈ V := by
      have h1 : φ.toRingEquiv (algebraMap k ↥K₀ π₀) ∈ V := hπV
      rwa [toRingEquiv_algebraMap'] at h1
    rw [mem_maximalIdeal_comap_iff]
    have : comapEquiv φ.toRingEquiv V ⟨_, hπV⟩ = ⟨_, hπV'⟩ := Subtype.ext (toRingEquiv_algebraMap' φ π₀)
    rw [this]; exact hVπ hπV'
  · show φ.toRingEquiv ⟨⟨JK, hJKmem⟩, hJK₀⟩ ∈ V
    rw [← hJx]; exact hjV
  · intro p hp hpA hpV
    have hae : φ.toRingEquiv (Polynomial.aeval (⟨⟨JK, hJKmem⟩, hJK₀⟩ : ↥K₀) (p.map (algebraMap k ↥K₀))) =
        Polynomial.aeval (⟨JF, hjF⟩ : ↥F₀) (p.map (algebraMap k ↥F₀)) := by
      rw [hJx, toRingEquiv_apply', toRingEquiv_apply']
      exact aeval_map_algebraMap_transport φ _ p
    have hpV' : Polynomial.aeval (⟨JF, hjF⟩ : ↥F₀) (p.map (algebraMap k ↥F₀)) ∈ V := by
      rw [← hae]; exact hpV
    rw [mem_maximalIdeal_comap_iff]
    have : comapEquiv φ.toRingEquiv V ⟨_, hpV⟩ = ⟨_, hpV'⟩ := Subtype.ext hae
    rw [this]; exact hres p hp hpA hpV'
  · show φ.toRingEquiv b₀ ∈ V
    rw [← hb]; exact hbV

theorem overPole_transport
    (Kℓ : IntermediateField k L) (K₀ : IntermediateField k ↥Kℓ) (F₀ : IntermediateField k F) (φ : ↥K₀ ≃ₐ[k] ↥F₀)
    (PA : k → Prop)
    (Ob : Type*) [CommRing Ob] [Algebra Ob ↥Kℓ] (B₀ : Subalgebra Ob ↥Kℓ) (B : Subring F)
    (hB : ∀ y : F, y ∈ B ↔ ∃ x : ↥K₀, x ∈ B₀.toSubring.comap (algebraMap ↥K₀ ↥Kℓ) ∧
      y = ((algebraMap ↥F₀ F).comp φ.toAlgHom.toRingHom) x)
    {SS : Type*} (s₀ : SS)
    (G₁ : Type*) (MF : G₁ → Prop) (Q : ∀ g : G₁, MF g → Prop) (C : ∀ (g : G₁) (hg : MF g), Q g hg → Prop)
    (RS : SS → ∀ (g : G₁) (hg : MF g), Q g hg → Prop)
    (Pc : SS → ∀ (g : G₁) (hg : MF g), Q g hg → ∀ c : k, PA c → Prop) (yK : G₁ → L) (vF : ∀ g : G₁, MF g → F)
    (hyK : ∀ g : G₁, MF g → yK g ∈ Kℓ) (hyK₀ : ∀ (g : G₁) (hg : MF g), (⟨yK g, hyK g hg⟩ : ↥Kℓ) ∈ K₀)
    (hv : ∀ (g : G₁) (hg : MF g) (hgK : yK g ∈ Kℓ) (hF : (⟨yK g, hgK⟩ : ↥Kℓ) ∈ K₀), ((φ ⟨⟨yK g, hgK⟩, hF⟩ : ↥F₀) : F) = vF g hg)
    (hE3 : ∀ s' : SS, s' ≠ s₀ → ∃ b : ↥K₀, (b : ↥Kℓ) ∈ B₀ ∧ ∀ V : ValuationSubring ↥K₀,
          (∀ x : k, PA x ↔ algebraMap k ↥K₀ x ∈ V) →
          (∀ (g : G₁) (hg : MF g) (hgi : Q g hg),
            C g hg hgi →
            RS s' g hg hgi →
              ∀ (hgK : yK g ∈ Kℓ), ∃ hF : (⟨yK g, hgK⟩ : ↥Kℓ) ∈ K₀,
                (⟨_, hF⟩ : ↥K₀) ∈ V ∧
                ∀ (c : k) (hc : PA c),
                  Pc s' g hg hgi c hc →
                  ∃ hm : (⟨_, hF⟩ : ↥K₀) - algebraMap k ↥K₀ c ∈ V, (⟨_, hm⟩ : ↥V) ∈ maximalIdeal ↥V) →
          b ∉ V) :
    ∀ s' : SS, s' ≠ s₀ → ∃ (b : F) (hbF : b ∈ F₀), b ∈ B ∧ ∀ V : ValuationSubring ↥F₀,
          (∀ x : k, PA x ↔ algebraMap k ↥F₀ x ∈ V) →
          (∀ (g : G₁) (hg : MF g) (hgi : Q g hg),
            C g hg hgi →
            RS s' g hg hgi →
              ∃ hF : vF g hg ∈ F₀,
                (⟨_, hF⟩ : ↥F₀) ∈ V ∧
                ∀ (c : k) (hc : PA c),
                  Pc s' g hg hgi c hc →
                  ∃ hm : (⟨_, hF⟩ : ↥F₀) - algebraMap k ↥F₀ c ∈ V, (⟨_, hm⟩ : ↥V) ∈ maximalIdeal ↥V) →
          (⟨b, hbF⟩ : ↥F₀) ∉ V := by
  intro s' hs'
  obtain ⟨b₀, hb₀B, hb₀⟩ := hE3 s' hs'
  refine ⟨((φ b₀ : ↥F₀) : F), (φ b₀).2, (hB _).mpr ⟨b₀, Subring.mem_comap.mpr hb₀B, rfl⟩, ?_⟩
  intro V hVA hVs hbV
  have hb : (⟨((φ b₀ : ↥F₀) : F), (φ b₀).2⟩ : ↥F₀) = φ.toRingEquiv b₀ := Subtype.ext rfl
  refine hb₀ (V.comap (φ.toRingEquiv : ↥K₀ →+* ↥F₀)) (fun x => coverConst_transport K₀ F₀ φ V PA hVA x)
    (fun g hg hgi hC hRS hgK => ⟨hyK₀ g hg, coverHyp_transport K₀ F₀ φ V PA (Pc s' g hg hgi) _ (hyK₀ g hg) _
      (hv g hg hgK (hyK₀ g hg)) (hVs g hg hgi hC hRS)⟩) ?_
  show φ.toRingEquiv b₀ ∈ V
  rw [← hb]; exact hbV

end Etransport
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_exists_chartPole_otherPole_levelField_of_fixedField_of_algEquiv_framed.S3GlueKit"

end S3GlueKit
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_exists_chartPole_otherPole_levelField_of_fixedField_of_algEquiv_framed.S3GlueKit"

open AlgebraicCurve ModularCurve ModularCurve.FullLevel IsLocalRing CongruenceSubgroup AlgebraicCurve.TwoChartIntegralModel
open scoped MatrixGroups

attribute [local instance] ModularCurve.instDecidableEqResidueFieldSemistable
  ModularCurve.instAlgebraResidueFieldModularFunctionFieldCSemistable

theorem solution
    (q : ℕ)
    [Fact q.Prime]
    (M' : ℕ)
    [NeZero M']
    (A : ValuationSubring (AlgebraicClosure ℚ))
    (W : Finset (Place (ResidueField A) (modularFunctionFieldC (ResidueField A) M')))
    (hle : modularFunctionFieldBar M' ≤ fieldBar q M')
    (R₀ : ConstantReduction A ↥(modularFunctionFieldBar M') (modularFunctionFieldC (ResidueField A) M'))
    (s : ↥W)
    (k₀ : IntermediateField ℚ (AlgebraicClosure ℚ))
    (π₀ : ↥k₀)
    (hπ : (π₀ : (AlgebraicClosure ℚ)) ∈ A)
    (ℓ : ℕ)
    (ζ₀ : ↥k₀)
    (ϖt : ↥k₀)
    (Kb : IntermediateField ↥k₀ (AlgebraicClosure ℚ))
    (Ab : ValuationSubring ↥Kb)
    (hAb : ∀ x : ↥Kb, x ∈ Ab ↔ (x : (AlgebraicClosure ℚ)) ∈ A)
    (ϖb : ↥Ab)
    (ℓ' : ℕ)
    [Fact ℓ'.Prime]
    (ξ : ↥k₀)
    (Kℓ : IntermediateField ↥k₀ (LaurentSeries ↥k₀))
    [Algebra ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))) ↥Kℓ]
    [IsScalarTower ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))) ↥k₀ ↥Kℓ]
    (jℓ : ↥Kℓ)
    [Fact (jℓ ≠ 0)]
    (ϖt' : ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))))
    (y : Ideal ↥(chartAlgFin ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))) (↥Kℓ) jℓ))
    (Bt : Subalgebra ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))) ↥Kℓ)
    (Wt : ValuationSubring ↥Kℓ)
    (hBW : ∀ f : ↥Kℓ, f ∈ Bt → f ∈ Wt)
    (n : ℕ)
    (γ₀ : SL(2, ℤ))
    (τ₀ : ↥Kℓ ≃ₐ[↥k₀] ↥Kℓ)
    (m : ℕ)
    (ζc : (AdicCompletion (maximalIdeal ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ)))) ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ)))))
    (hjK : ModularCurve.jqNModC ↥k₀ (q * ℓ') ∈ Kℓ)
    (a₀ : ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))))
    (ends : Finset (Subring ↥Kℓ))
    (ℱ : ModularCurve.FullLevel.RigidDescentHyps q M' A W hle R₀ s k₀ π₀ hπ ℓ ζ₀ ϖt Kb Ab hAb ϖb ℓ' ξ Kℓ jℓ ϖt' y Bt Wt hBW n γ₀ τ₀ m ζc hjK a₀ ends)
    (G : Subgroup (↥Kℓ ≃ₐ[↥k₀] ↥Kℓ))
    (hG : G = Subgroup.closure {τ : ↥Kℓ ≃ₐ[↥k₀] ↥Kℓ | ∃ γ : SL(2, ℤ), γ ∈ CongruenceSubgroup.Gamma q ∧ γ ∈ CongruenceSubgroup.Gamma0 M' ∧
      ModularCurve.FullLevel.IsLevelAutAt ↥k₀ (q * ℓ') ξ (q * ℓ') ((q * ℓ') ^ 2 * M') (ModularCurve.FullLevel.levelH (q * ℓ') M') γ⁻¹ Kℓ τ})
    (K₀ : IntermediateField ↥k₀ ↥Kℓ)
    (hK₀ : K₀ = IntermediateField.fixedField G)
    (B₀ : Subalgebra ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))) ↥Kℓ)
    (hB₀ : ∀ f : ↥Kℓ, f ∈ B₀ ↔ f ∈ Bt ∧ ∀ τ : ↥Kℓ ≃ₐ[↥k₀] ↥Kℓ, τ ∈ G → τ f = f)
    (W₀' : ValuationSubring ↥K₀)
    (hW₀' : ∀ f : ↥K₀, f ∈ W₀' ↔ ((f : ↥Kℓ)) ∈ Wt)
    :
    letI : Algebra ↥k₀ ↥(fieldBar q M') :=
      ((algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M')).comp (algebraMap ↥k₀ (AlgebraicClosure ℚ))).toAlgebra
    ∀ (F₀ : IntermediateField ↥k₀ ↥(fieldBar q M')),

    (∀ f : ↥(fieldBar q M'), f ∈ F₀ ↔ ∀ n : ℤ, ∃ c : ↥k₀, ((f : ↥(fieldBar q M')) : LaurentSeries (AlgebraicClosure ℚ)).coeff n = ((c : ↥k₀) : AlgebraicClosure ℚ)) →
    ∀ (φ : ↥K₀ ≃ₐ[↥k₀] ↥F₀),

    (      (∀ f : ↥K₀, coeffMap (algebraMap ↥k₀ (AlgebraicClosure ℚ)) (((f : ↥Kℓ)) : LaurentSeries ↥k₀) =
        ModularCurve.qExpand (AlgebraicClosure ℚ) ℓ' (((φ f : ↥F₀) : ↥(fieldBar q M')) : LaurentSeries (AlgebraicClosure ℚ)))) →

          (∀ (ζ : Idx q) (ξ' : ↥k₀), IsPrimitiveRoot ξ' (q * ℓ') → ζ.val = (((ξ' ^ ℓ' : ↥k₀)) : AlgebraicClosure ℚ) →
        ∀ (γ : SL(2, ℤ)), γ ∈ CongruenceSubgroup.Gamma0 M' →
        ∀ (τ : ↥Kℓ ≃ₐ[↥k₀] ↥Kℓ),
          ModularCurve.FullLevel.IsLevelAutAt ↥k₀ (q * ℓ') ξ' (q * ℓ') ((q * ℓ') ^ 2 * M') (ModularCurve.FullLevel.levelH (q * ℓ') M') γ Kℓ τ →
          ∃ hτ : ∀ f : ↥Kℓ, f ∈ K₀ → τ f ∈ K₀,
            ∀ f : ↥K₀, ((φ ⟨τ (f : ↥Kℓ), hτ (f : ↥Kℓ) f.2⟩ : ↥F₀) : ↥(fieldBar q M')) =
              levelAutBar q M' ζ γ ((φ f : ↥F₀) : ↥(fieldBar q M'))) →

          (∀ (g : LaurentSeries ℚ) (hg : g ∈ modularFunctionFieldFull M')
        (hgK : ModularCurve.qExpand ↥k₀ ℓ' (coeffEmb ↥k₀ g) ∈ Kℓ) (hgK₀ : (⟨_, hgK⟩ : ↥Kℓ) ∈ K₀),
        ((φ ⟨⟨_, hgK⟩, hgK₀⟩ : ↥F₀) : ↥(fieldBar q M')) =
          IntermediateField.inclusion hle ⟨coeffEmb (AlgebraicClosure ℚ) g, coeffEmb_mem_laurentBaseChange (AlgebraicClosure ℚ) hg⟩) →
    ∀ (W₀ : ValuationSubring ↥F₀), W₀ = W₀'.comap (φ.symm.toRingEquiv : ↥F₀ →+* ↥K₀) →
    ∀ (B : Subring ↥(fieldBar q M')),
    (∀ y : ↥(fieldBar q M'), y ∈ B ↔ ∃ x : ↥K₀, x ∈ B₀.toSubring.comap (algebraMap ↥K₀ ↥Kℓ) ∧
      y = ((algebraMap ↥F₀ ↥(fieldBar q M')).comp φ.toAlgHom.toRingHom) x) →

    (∃ b : ↥K₀, (b : ↥Kℓ) ∈ B₀ ∧ ∀ V : ValuationSubring ↥K₀,
          (∀ x : ↥k₀, (x : (AlgebraicClosure ℚ)) ∈ A ↔ algebraMap ↥k₀ ↥K₀ x ∈ V) →
          (∀ hπV : algebraMap ↥k₀ ↥K₀ π₀ ∈ V, (⟨_, hπV⟩ : ↥V) ∈ maximalIdeal ↥V) →
          ∀ (hjK' : ModularCurve.qExpand ↥k₀ ℓ' (coeffEmb ↥k₀ jq) ∈ Kℓ) (hjF : (⟨ModularCurve.qExpand ↥k₀ ℓ' (coeffEmb ↥k₀ jq), hjK'⟩ : ↥Kℓ) ∈ K₀) (hjV : (⟨_, hjF⟩ : ↥K₀) ∈ V),
            (∀ p : Polynomial ↥k₀, p.Monic → (∀ i : ℕ, ((p.coeff i : ↥k₀) : (AlgebraicClosure ℚ)) ∈ A) →
              ∀ hp : Polynomial.aeval (⟨_, hjF⟩ : ↥K₀) (p.map (algebraMap ↥k₀ ↥K₀)) ∈ V,
                (⟨_, hp⟩ : ↥V) ∉ maximalIdeal ↥V) →
          b ∉ V) →

    (∀ s' : ↥W, s' ≠ s → ∃ b : ↥K₀, (b : ↥Kℓ) ∈ B₀ ∧ ∀ V : ValuationSubring ↥K₀,
          (∀ x : ↥k₀, (x : (AlgebraicClosure ℚ)) ∈ A ↔ algebraMap ↥k₀ ↥K₀ x ∈ V) →
          (∀ (g : LaurentSeries ℚ) (hg : g ∈ modularFunctionFieldFull M')
            (hgi : (⟨coeffEmb (AlgebraicClosure ℚ) g, coeffEmb_mem_laurentBaseChange (AlgebraicClosure ℚ) hg⟩ : ↥(modularFunctionFieldBar M')) ∈ R₀.integers),
            (∀ P : Place (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar M'),
              0 ≤ P.ord ((⟨coeffEmb (AlgebraicClosure ℚ) jq,
                coeffEmb_mem_laurentBaseChange (AlgebraicClosure ℚ) (modularFunctionField_le_full M' (jq_mem M'))⟩ :
                ↥(modularFunctionFieldBar M')) : ↥(modularFunctionFieldBar M')) →
              0 ≤ P.ord ((⟨coeffEmb (AlgebraicClosure ℚ) g, coeffEmb_mem_laurentBaseChange (AlgebraicClosure ℚ) hg⟩ : ↥(modularFunctionFieldBar M')) :
                ↥(modularFunctionFieldBar M'))) →
            (R₀.residue ⟨_, hgi⟩ : modularFunctionFieldC (ResidueField A) M') ∈
                ((s' : ↥W) : Place (ResidueField A) (modularFunctionFieldC (ResidueField A) M')).toValuationSubring →
              ∀ (hgK : ModularCurve.qExpand ↥k₀ ℓ' (coeffEmb ↥k₀ g) ∈ Kℓ), ∃ hF : (⟨ModularCurve.qExpand ↥k₀ ℓ' (coeffEmb ↥k₀ g), hgK⟩ : ↥Kℓ) ∈ K₀,
                (⟨_, hF⟩ : ↥K₀) ∈ V ∧
                ∀ (c : ↥k₀) (hc : (c : (AlgebraicClosure ℚ)) ∈ A),
                  residue A ⟨(c : (AlgebraicClosure ℚ)), hc⟩ =
                    ((s' : ↥W) : Place (ResidueField A) (modularFunctionFieldC (ResidueField A) M')).evalAt (R₀.residue ⟨_, hgi⟩) →
                  ∃ hm : (⟨_, hF⟩ : ↥K₀) - algebraMap ↥k₀ ↥K₀ c ∈ V, (⟨_, hm⟩ : ↥V) ∈ maximalIdeal ↥V) →
          b ∉ V) →

    ((∃ (b : ↥(fieldBar q M')) (hbF : b ∈ F₀), b ∈ B ∧ ∀ V : ValuationSubring ↥F₀,
          (∀ x : ↥k₀, (x : (AlgebraicClosure ℚ)) ∈ A ↔ algebraMap ↥k₀ ↥F₀ x ∈ V) →
          (∀ hπV : algebraMap ↥k₀ ↥F₀ π₀ ∈ V, (⟨_, hπV⟩ : ↥V) ∈ maximalIdeal ↥V) →
          ∀ (hjF : (IntermediateField.inclusion hle (⟨coeffEmb (AlgebraicClosure ℚ) jq,
                  coeffEmb_mem_laurentBaseChange (AlgebraicClosure ℚ) (modularFunctionField_le_full M' (jq_mem M'))⟩ :
                  ↥(modularFunctionFieldBar M')) : ↥(fieldBar q M')) ∈ F₀)
            (hjV : (⟨(IntermediateField.inclusion hle (⟨coeffEmb (AlgebraicClosure ℚ) jq,
                  coeffEmb_mem_laurentBaseChange (AlgebraicClosure ℚ) (modularFunctionField_le_full M' (jq_mem M'))⟩ :
                  ↥(modularFunctionFieldBar M')) : ↥(fieldBar q M')), hjF⟩ : ↥F₀) ∈ V),
            (∀ p : Polynomial ↥k₀, p.Monic → (∀ i : ℕ, ((p.coeff i : ↥k₀) : (AlgebraicClosure ℚ)) ∈ A) →
              ∀ hp : Polynomial.aeval (⟨(IntermediateField.inclusion hle (⟨coeffEmb (AlgebraicClosure ℚ) jq,
                  coeffEmb_mem_laurentBaseChange (AlgebraicClosure ℚ) (modularFunctionField_le_full M' (jq_mem M'))⟩ :
                  ↥(modularFunctionFieldBar M')) : ↥(fieldBar q M')), hjF⟩ : ↥F₀) (p.map (algebraMap ↥k₀ ↥F₀)) ∈ V,
                (⟨_, hp⟩ : ↥V) ∉ maximalIdeal ↥V) →
          (⟨b, hbF⟩ : ↥F₀) ∉ V) ∧
        (∀ s' : ↥W, s' ≠ s → ∃ (b : ↥(fieldBar q M')) (hbF : b ∈ F₀), b ∈ B ∧ ∀ V : ValuationSubring ↥F₀,
          (∀ x : ↥k₀, (x : (AlgebraicClosure ℚ)) ∈ A ↔ algebraMap ↥k₀ ↥F₀ x ∈ V) →
          (∀ (g : LaurentSeries ℚ) (hg : g ∈ modularFunctionFieldFull M')
            (hgi : (⟨coeffEmb (AlgebraicClosure ℚ) g, coeffEmb_mem_laurentBaseChange (AlgebraicClosure ℚ) hg⟩ : ↥(modularFunctionFieldBar M')) ∈ R₀.integers),
            (∀ P : Place (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar M'),
              0 ≤ P.ord ((⟨coeffEmb (AlgebraicClosure ℚ) jq,
                coeffEmb_mem_laurentBaseChange (AlgebraicClosure ℚ) (modularFunctionField_le_full M' (jq_mem M'))⟩ :
                ↥(modularFunctionFieldBar M')) : ↥(modularFunctionFieldBar M')) →
              0 ≤ P.ord ((⟨coeffEmb (AlgebraicClosure ℚ) g, coeffEmb_mem_laurentBaseChange (AlgebraicClosure ℚ) hg⟩ : ↥(modularFunctionFieldBar M')) :
                ↥(modularFunctionFieldBar M'))) →
            (R₀.residue ⟨_, hgi⟩ : modularFunctionFieldC (ResidueField A) M') ∈
                ((s' : ↥W) : Place (ResidueField A) (modularFunctionFieldC (ResidueField A) M')).toValuationSubring →
              ∃ hF : (IntermediateField.inclusion hle ⟨coeffEmb (AlgebraicClosure ℚ) g, coeffEmb_mem_laurentBaseChange (AlgebraicClosure ℚ) hg⟩ : ↥(fieldBar q M')) ∈ F₀,
                (⟨_, hF⟩ : ↥F₀) ∈ V ∧
                ∀ (c : ↥k₀) (hc : (c : (AlgebraicClosure ℚ)) ∈ A),
                  residue A ⟨(c : (AlgebraicClosure ℚ)), hc⟩ =
                    ((s' : ↥W) : Place (ResidueField A) (modularFunctionFieldC (ResidueField A) M')).evalAt (R₀.residue ⟨_, hgi⟩) →
                  ∃ hm : (⟨_, hF⟩ : ↥F₀) - algebraMap ↥k₀ ↥F₀ c ∈ V, (⟨_, hm⟩ : ↥V) ∈ maximalIdeal ↥V) →
          (⟨b, hbF⟩ : ↥F₀) ∉ V)):= by
  obtain ⟨hq, hqM', hA, hW, hR₀, hdvr, hunif, hhens, hres, hκ, hℓ, hℓ3, hℓq, hℓM', hζ₀, hϖtA, hϖt, hKb, hϖb, hϖb0, hℓ'3, hℓ'q, hℓ'M, htame, hξ, hKℓ, hjℓ, hϖt', hy, hϖy, hss, hover, hOrbit, hS1, hn1, hnq, hγ₀Γ, hγ₀Γ0, hτ₀, hτ₀W, hm1, hm, hζc, hζcprim, hjC, ha₀y, hR7, hR9, hR10, hn⟩ := ℱ
  intro F₀ hCHAR φ hφ1 hφ4 hφ5 W₀ hW₀ B hB hE1' hE3'
  letI : Algebra ↥k₀ ↥(fieldBar q M') :=
    ((algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M')).comp (algebraMap ↥k₀ (AlgebraicClosure ℚ))).toAlgebra
  classical

  have hgKall : ∀ (g : LaurentSeries ℚ) (hg : g ∈ modularFunctionFieldFull M'), ModularCurve.qExpand ↥k₀ ℓ' (coeffEmb ↥k₀ g) ∈ Kℓ := by
    intro g hg
    have h0 := ModularCurve.qExpand_coeffEmb_mem_laurentBaseChange_xHFunctionField_of_mem_modularFunctionFieldFull ↥k₀ M' ℓ' ((q * ℓ') ^ 2 * M')
        ⟨q ^ 2 * ℓ', by ring⟩ (ModularCurve.FullLevel.levelH (q * ℓ') M') g hg
    rw [hKℓ]; exact h0
  have hℓ'1 : 1 < ℓ' := by omega
  have hq0 : 0 < q := (Fact.out : q.Prime).pos
  have hℓ0 : 0 < ℓ' := (Fact.out : ℓ'.Prime).pos
  haveI : NeZero (q * ℓ') := ⟨Nat.mul_ne_zero hq0.ne' hℓ0.ne'⟩
  have hι' := S3GlueKit.exists_emb k₀ (q * ℓ') ξ hξ
  haveI hGfin : Finite ↥G := (ModularCurve.FullLevel.AuxLevel.finite_and_natCard_dvd_of_eq_closure_isLevelAutAt_gamma q hq M' hqM'
    ℓ' hℓ'3 hℓ'q hℓ'M ↥k₀ ξ hξ (by simpa only [Nat.cast_mul] using hι') Kℓ hKℓ G hG).1
  have hcoef : ∀ (x : LaurentSeries ℚ) (n : ℤ), (coeffEmb (AlgebraicClosure ℚ) x).coeff n =
      ((algebraMap ℚ ↥k₀ (x.coeff n) : ↥k₀) : AlgebraicClosure ℚ) := by
    intro x n
    rw [coeffEmb_coeff]
    exact congrArg (fun f : ℚ →+* AlgebraicClosure ℚ => f (x.coeff n))
      (RingHom.ext_rat (algebraMap ℚ (AlgebraicClosure ℚ)) ((algebraMap ↥k₀ (AlgebraicClosure ℚ)).comp (algebraMap ℚ ↥k₀)))
  have hintF : Algebra.IsIntegral ↥F₀ ↥(fieldBar q M') :=
    S3GlueKit.isIntegral_laurentBaseChange_of_coeffEmb_mem (ModularCurve.xHFunctionField (q ^ 2 * M') (ModularCurve.FullLevel.levelH q M'))
      ↥k₀ F₀ (fun x hx => (hCHAR _).mpr (fun n => ⟨algebraMap ℚ ↥k₀ (x.coeff n), hcoef x n⟩))
  have hvF₀ : ∀ (g : LaurentSeries ℚ) (hg : g ∈ modularFunctionFieldFull M'),
      (IntermediateField.inclusion hle ⟨coeffEmb (AlgebraicClosure ℚ) g, coeffEmb_mem_laurentBaseChange (AlgebraicClosure ℚ) hg⟩ : ↥(fieldBar q M')) ∈ F₀ :=
    fun g hg => (hCHAR _).mpr (fun n => ⟨algebraMap ℚ ↥k₀ (g.coeff n), hcoef g n⟩)
  have hK₀mem : ∀ (g : LaurentSeries ℚ) (hg : g ∈ modularFunctionFieldFull M'),
      (⟨ModularCurve.qExpand ↥k₀ ℓ' (coeffEmb ↥k₀ g), hgKall g hg⟩ : ↥Kℓ) ∈ K₀ :=
    fun g hg => S3GlueKit.qExpand_coeffEmb_mem_of_coeffLaw k₀ ℓ' Kℓ K₀ (ModularCurve.xHFunctionField (q ^ 2 * M') (ModularCurve.FullLevel.levelH q M'))
      F₀ φ hφ1 g _ rfl (hvF₀ g hg) (hgKall g hg)
  refine ⟨?_, ?_⟩
  · exact S3GlueKit.igusaPole_transport (k := ↥k₀) (L := LaurentSeries ↥k₀) (F := ↥(fieldBar q M')) Kℓ K₀ F₀ φ
      (fun c : ↥k₀ => (c : (AlgebraicClosure ℚ)) ∈ A) π₀ ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))) B₀ B hB
      (ModularCurve.qExpand ↥k₀ ℓ' (coeffEmb ↥k₀ jq))
      (IntermediateField.inclusion hle ⟨coeffEmb (AlgebraicClosure ℚ) jq, coeffEmb_mem_laurentBaseChange (AlgebraicClosure ℚ) (modularFunctionField_le_full M' (jq_mem M'))⟩)
      (hgKall jq (modularFunctionField_le_full M' (jq_mem M'))) (hK₀mem jq (modularFunctionField_le_full M' (jq_mem M')))
      (hφ5 jq (modularFunctionField_le_full M' (jq_mem M')) _ _) hE1'
  · exact S3GlueKit.overPole_transport (k := ↥k₀) (L := LaurentSeries ↥k₀) (F := ↥(fieldBar q M')) Kℓ K₀ F₀ φ
      (fun c : ↥k₀ => (c : (AlgebraicClosure ℚ)) ∈ A) ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))) B₀ B hB s
      (LaurentSeries ℚ) (fun g : LaurentSeries ℚ => g ∈ modularFunctionFieldFull M')
      (fun (g : LaurentSeries ℚ) (hg : g ∈ modularFunctionFieldFull M') =>
        (⟨coeffEmb (AlgebraicClosure ℚ) g, coeffEmb_mem_laurentBaseChange (AlgebraicClosure ℚ) hg⟩ : ↥(modularFunctionFieldBar M')) ∈ R₀.integers)
      (fun (g : LaurentSeries ℚ) (hg : g ∈ modularFunctionFieldFull M')
          (hgi : (⟨coeffEmb (AlgebraicClosure ℚ) g, coeffEmb_mem_laurentBaseChange (AlgebraicClosure ℚ) hg⟩ : ↥(modularFunctionFieldBar M')) ∈ R₀.integers) =>
        ∀ P : Place (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar M'),
          0 ≤ P.ord ((⟨coeffEmb (AlgebraicClosure ℚ) jq,
            coeffEmb_mem_laurentBaseChange (AlgebraicClosure ℚ) (modularFunctionField_le_full M' (jq_mem M'))⟩ :
            ↥(modularFunctionFieldBar M')) : ↥(modularFunctionFieldBar M')) →
          0 ≤ P.ord ((⟨coeffEmb (AlgebraicClosure ℚ) g, coeffEmb_mem_laurentBaseChange (AlgebraicClosure ℚ) hg⟩ : ↥(modularFunctionFieldBar M')) :
            ↥(modularFunctionFieldBar M')))
      (fun (s' : ↥W) (g : LaurentSeries ℚ) (hg : g ∈ modularFunctionFieldFull M')
          (hgi : (⟨coeffEmb (AlgebraicClosure ℚ) g, coeffEmb_mem_laurentBaseChange (AlgebraicClosure ℚ) hg⟩ : ↥(modularFunctionFieldBar M')) ∈ R₀.integers) =>
        (R₀.residue ⟨_, hgi⟩ : modularFunctionFieldC (ResidueField A) M') ∈
          ((s' : ↥W) : Place (ResidueField A) (modularFunctionFieldC (ResidueField A) M')).toValuationSubring)
      (fun (s' : ↥W) (g : LaurentSeries ℚ) (hg : g ∈ modularFunctionFieldFull M')
          (hgi : (⟨coeffEmb (AlgebraicClosure ℚ) g, coeffEmb_mem_laurentBaseChange (AlgebraicClosure ℚ) hg⟩ : ↥(modularFunctionFieldBar M')) ∈ R₀.integers)
          (c : ↥k₀) (hc : (c : (AlgebraicClosure ℚ)) ∈ A) =>
        residue A ⟨(c : (AlgebraicClosure ℚ)), hc⟩ =
          ((s' : ↥W) : Place (ResidueField A) (modularFunctionFieldC (ResidueField A) M')).evalAt (R₀.residue ⟨_, hgi⟩))
      (fun g : LaurentSeries ℚ => ModularCurve.qExpand ↥k₀ ℓ' (coeffEmb ↥k₀ g))
      (fun (g : LaurentSeries ℚ) (hg : g ∈ modularFunctionFieldFull M') =>
        IntermediateField.inclusion hle ⟨coeffEmb (AlgebraicClosure ℚ) g, coeffEmb_mem_laurentBaseChange (AlgebraicClosure ℚ) hg⟩)
      hgKall hK₀mem (fun g hg hgK hF => hφ5 g hg hgK hF) hE3'
