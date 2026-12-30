module
public import Definitions.Def_ModularCurve_FullLevelSemistableCovering
public import Definitions.Def_ModularCurve_SupersingularNodePlaces
public import Definitions.Def_AlgebraicCurve_RegularProlongation
public import Definitions.Def_GaloisRep_TameCharacter
public import Definitions.Def_AlgebraicCurve_ResidueDiscs
public import Definitions.Def_AlgebraicCurve_TwoChartIntegralModel
public import Definitions.Def_ModularCurve_CoeffSemilinearAut
public import Theorems.Thm_ModularCurve_FullLevel_exists_finite_subgroup_forall_levelAutBar_mem
public import P2M.Sol.S_ModularCurve_exists_mvPolynomial_mul_aeval_fricke_eq_of_qExpansion_coeff_mem
public import P2M.Sol.S_PowerSeries_mem_range_map_of_monic_of_mul_mem_range
public import P2M.Sol.S_WLight_exists_monicRel_j_K_of_mdifferentiable_frickeQuotient
public import Theorems.Thm_ModularCurve_FullLevel_levelAutBar_pow_inv_eq_levelAutBar_of_diag_conj
public import Theorems.Thm_ModularCurve_exists_isIntegralQExp_smul_of_ratCast_qExpansion
public import Theorems.Thm_ModularCurve_FullLevel_levelAutBar_apply_eq_self_of_coe_eq_qExpand_of_mem_laurentBaseChange_gamma0
public import Theorems.Thm_ModularFormClass_qCoeff_comp_heckeDiagMatrix_smul
public import Theorems.Thm_ModularForm_exists_degeneracy_Gamma0
public import Theorems.Thm_ModularCurve_FullLevel_qExpand_coe_mem_fieldBar_of_mem
public import Theorems.Thm_ModularCurve_qExpFunctionFieldC_rat_gamma0_eq_modularFunctionFieldFull
public import Theorems.Thm_ModularCurve_FullLevel_exists_ringEquiv_laurentBaseChange_levelField_coe_eq_coeffMap
public import Theorems.Thm_ModularCurve_mem_chartAlgFin_and_forall_mem_chartAlgInf_exists_mul_mem_of_coe_eq_coeffEmb_jq_qExpand_of_one_lt
public import Theorems.Thm_ModularCurve_exists_modularPolynomialData_evalSymm
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_FullLevel_exists_qExpand_mem_chartAlgFin_and_forall_mem_closure_levelAutBar_exists_algEquiv_levelField_of_eq_two
attribute [-instance] ModularCurve.instFiniteProjectiveLine ModularCurve.unimodularRowSetoid ModularCurve.instIsDomainTensorProduct AlgebraicClosure.Rat.isGalois AlgebraicCurve.Place.instIsPrimeCenter AlgebraicCurve.Place.instIsFractionRingIntegralClosureAt AlgebraicCurve.Place.instIsTorsionFreeSubtypeMemValuationSubringToValuationSubringIntegralClosureAt AlgebraicCurve.Place.instIsDedekindDomainIntegralClosureAt AlgebraicCurve.Place.instFiniteSubtypeMemValuationSubringToValuationSubringIntegralClosureAt
attribute [-simp] ModularForm.val_heckeDiagMatrix ModularForm.heckeU_zero ModularForm.heckeU_zero_left ModularForm.heckeT_zero ModularForm.val_heckeMatrix ModularForm.heckeMatrix_zero ModularForm.heckeT_zero_left ModularForm.heckeDiagMatrix_zero ModularForm.val_upperTriangularGL ModularCurve.qExpandAlgHomC_apply ModularCurve.ProjectiveLine.map_mk ModularCurve.coe_baseChangeEquiv_apply ModularCurve.baseChangeHom_tmul ModularCurve.coe_cuspidalDivisor₀ AlgebraicCurve.Place.placeOfPrime_toValuationSubring AlgebraicCurve.Place.mem_fiberOver AlgebraicCurve.Place.fiberEquiv_symm_apply AlgebraicCurve.Place.fiberEquiv_apply AlgebraicCurve.Place.centerHeightOneSpectrum_asIdeal ModularCurve.eisensteinNumerator_nineteen ModularCurve.eisensteinNumerator_seventeen ModularCurve.eisensteinNumerator_eleven ModularCurve.eisensteinNumerator_five ModularCurve.eisensteinNumerator_seven ModularCurve.eisensteinNumerator_twentythree ModularCurve.eisensteinNumerator_thirteen ModularCurve.constantCoeff_dedekindEtaUnitQ

set_option autoImplicit false

namespace TH1Transport

open Polynomial

section Chart

variable {A : Type} [CommRing A] {K : Type} [Field K] [Algebra A K]

theorem isIntegral_adjoin_map (τ : K →ₐ[A] K) (t b : K)
    (hb : IsIntegral (Algebra.adjoin A ({t} : Set K)) b) :
    IsIntegral (Algebra.adjoin A ({τ t} : Set K)) (τ b) := by
  have hmap : (Algebra.adjoin A ({t} : Set K)).map τ = Algebra.adjoin A {τ t} := by
    rw [AlgHom.map_adjoin, Set.image_singleton]
  let φ : Algebra.adjoin A ({t} : Set K) →+* Algebra.adjoin A ({τ t} : Set K) :=
    { toFun := fun s => ⟨τ s, by rw [← hmap]; exact Subalgebra.mem_map.mpr ⟨s, s.2, rfl⟩⟩
      map_one' := by ext; simp
      map_mul' := fun a b => by ext; simp
      map_zero' := by ext; simp
      map_add' := fun a b => by ext; simp }
  exact hb.map_of_comp_eq φ τ.toRingHom (by ext s; rfl)

theorem isIntegral_trans_subalgebra (S : Subalgebra A K) (b : K) (hb : IsIntegral (integralClosure S K) b) :
    IsIntegral S b := by
  haveI : IsScalarTower S (integralClosure S K) K := IsScalarTower.of_algebraMap_eq (fun _ => rfl)
  exact isIntegral_trans b hb

theorem isIntegral_adjoin_of_isIntegral_adjoin {t t' b : K}
    (ht' : IsIntegral (Algebra.adjoin A ({t} : Set K)) t')
    (hb : IsIntegral (Algebra.adjoin A ({t'} : Set K)) b) :
    IsIntegral (Algebra.adjoin A ({t} : Set K)) b := by
  exact isIntegral_trans_subalgebra (Algebra.adjoin A ({t} : Set K)) b
    (by
      have hle : Algebra.adjoin A ({t'} : Set K) ≤
          (integralClosure (Algebra.adjoin A ({t} : Set K)) K).restrictScalars A := by
        rw [Algebra.adjoin_le_iff, Set.singleton_subset_iff]
        exact ht'
      have hle' : (Algebra.adjoin A ({t'} : Set K)).toSubring ≤
          (integralClosure (Algebra.adjoin A ({t} : Set K)) K).toSubring := fun x hx => hle hx
      exact hb.map_of_comp_eq (Subring.inclusion hle') (RingHom.id K) (by ext; rfl))

theorem chartAlg_singleton_eq_of_isIntegral {t t' : K}
    (h1 : IsIntegral (Algebra.adjoin A ({t} : Set K)) t') (h2 : IsIntegral (Algebra.adjoin A ({t'} : Set K)) t) :
    AlgebraicCurve.TwoChartIntegralModel.chartAlg A K {t} = AlgebraicCurve.TwoChartIntegralModel.chartAlg A K {t'} := by
  ext b
  rw [AlgebraicCurve.TwoChartIntegralModel.mem_chartAlg_iff, AlgebraicCurve.TwoChartIntegralModel.mem_chartAlg_iff]
  exact ⟨isIntegral_adjoin_of_isIntegral_adjoin h2, isIntegral_adjoin_of_isIntegral_adjoin h1⟩

end Chart

section ModEq

variable {L : Type} [Field L] [CharZero L]

theorem exists_monic_eval₂_coeffEmb (p : ℕ) [Fact p.Prime] [NeZero p] :
    ∃ Φ : Polynomial (Polynomial ℤ), Φ.Monic ∧
      Φ.eval₂ (aeval (ModularCurve.coeffEmb L ModularCurve.jq)).toRingHom
        (ModularCurve.coeffEmb L (ModularCurve.qExpand ℚ p ModularCurve.jq)) = 0 ∧
      Φ.eval₂ (aeval (ModularCurve.coeffEmb L (ModularCurve.qExpand ℚ p ModularCurve.jq))).toRingHom
        (ModularCurve.coeffEmb L ModularCurve.jq) = 0 := by
  obtain ⟨data, hsymm⟩ := ModularCurve.exists_modularPolynomialData_evalSymm p
  have h0 : data.Φ.eval₂ (aeval ModularCurve.jq).toRingHom (ModularCurve.qExpand ℚ p ModularCurve.jq) = 0 := by
    have := data.eval_eq_zero
    rwa [ModularCurve.evalAtJ_def] at this
  have h1 : data.Φ.eval₂ (aeval (ModularCurve.qExpand ℚ p ModularCurve.jq)).toRingHom ModularCurve.jq = 0 := by
    rw [← hsymm]; exact h0
  have key : ∀ x y : LaurentSeries ℚ,
      (ModularCurve.coeffEmb L) (data.Φ.eval₂ (aeval x).toRingHom y)
        = data.Φ.eval₂ (aeval (ModularCurve.coeffEmb L x)).toRingHom (ModularCurve.coeffEmb L y) := by
    intro x y
    rw [hom_eval₂]
    congr 1
    refine Polynomial.ringHom_ext (fun a => ?_) ?_
    · simp
    · simp
  refine ⟨data.Φ, data.monic, ?_, ?_⟩
  · rw [← key, h0, map_zero]
  · rw [← key, h1, map_zero]

end ModEq

section Generic

variable {A T S : Type} [CommRing A] [Field T] [CommRing S] [Algebra A T]

theorem isIntegral_adjoin_of_eval₂_hom (ι : T →+* S) (hι : Function.Injective ι) (a b : T)
    (Φ : Polynomial (Polynomial ℤ)) (hm : Φ.Monic)
    (h : Φ.eval₂ (aeval (ι a)).toRingHom (ι b) = 0) :
    IsIntegral (Algebra.adjoin A ({a} : Set T)) b := by
  let a' : Algebra.adjoin A ({a} : Set T) := ⟨a, Algebra.self_mem_adjoin_singleton A a⟩
  let θ : Polynomial ℤ →+* Algebra.adjoin A ({a} : Set T) := (aeval a').toRingHom
  refine ⟨Φ.map θ, hm.map θ, ?_⟩
  rw [eval₂_map]
  apply hι
  rw [hom_eval₂, map_zero]
  convert h using 2
  refine Polynomial.ringHom_ext (fun n => by simp) ?_
  simp [θ, a']

theorem mem_chartAlg_singleton_iff_map_mem (σ : T ≃ₐ[A] T) {t t' : T}
    (h1 : IsIntegral (Algebra.adjoin A ({t} : Set T)) t') (h2 : IsIntegral (Algebra.adjoin A ({t'} : Set T)) t)
    (hfix : σ t' = t') (b : T) :
    b ∈ AlgebraicCurve.TwoChartIntegralModel.chartAlg A T {t} ↔
      σ b ∈ AlgebraicCurve.TwoChartIntegralModel.chartAlg A T {t} := by
  rw [chartAlg_singleton_eq_of_isIntegral h1 h2, AlgebraicCurve.TwoChartIntegralModel.mem_chartAlg_iff,
    AlgebraicCurve.TwoChartIntegralModel.mem_chartAlg_iff]
  have hfix' : σ.symm t' = t' := by
    conv_lhs => rw [← hfix]
    exact σ.symm_apply_apply t'
  constructor
  · intro hb
    have := isIntegral_adjoin_map (σ : T →ₐ[A] T) t' b hb
    rwa [AlgEquiv.coe_algHom, hfix] at this
  · intro hb
    have := isIntegral_adjoin_map (σ.symm : T →ₐ[A] T) t' (σ b) hb
    rwa [AlgEquiv.coe_algHom, hfix', AlgEquiv.symm_apply_apply] at this

end Generic

section JQ

theorem isIntegral_adjoin_jq_qExpand {A T : Type} [CommRing A] [Field T] [Algebra A T]
    (p : ℕ) [Fact p.Prime] (a b : T)
    (ι : T →+* LaurentSeries (AlgebraicClosure ℚ)) (hι : Function.Injective ι)
    (ha : ι a = ModularCurve.coeffEmb (AlgebraicClosure ℚ) ModularCurve.jq)
    (hb : haveI : NeZero p := ⟨(Fact.out : p.Prime).ne_zero⟩
      ι b = ModularCurve.coeffEmb (AlgebraicClosure ℚ) (ModularCurve.qExpand ℚ p ModularCurve.jq)) :
    IsIntegral (Algebra.adjoin A ({a} : Set T)) b ∧ IsIntegral (Algebra.adjoin A ({b} : Set T)) a := by
  haveI : NeZero p := ⟨(Fact.out : p.Prime).ne_zero⟩
  obtain ⟨Φ, hm, h1, h2⟩ := exists_monic_eval₂_coeffEmb (L := AlgebraicClosure ℚ) p
  refine ⟨isIntegral_adjoin_of_eval₂_hom ι hι a b Φ hm ?_, isIntegral_adjoin_of_eval₂_hom ι hι b a Φ hm ?_⟩
  · convert h1 using 2 <;> first | rfl | exact Polynomial.ringHom_ext (fun n => by simp) (by simp [ha])
  · convert h2 using 2 <;> first | rfl | exact Polynomial.ringHom_ext (fun n => by simp) (by simp [hb])

end JQ

end TH1Transport

p2m_open "CategoryTheory AlgebraicGeometry AlgebraicCurve ModularCurve~coeffMap_injective ModularCurve.FullLevel IsLocalRing CongruenceSubgroup"
open scoped MatrixGroups

namespace TH1AuxIg

section Closure

variable {G : Type*} [Group G]

theorem forall_mem_closure_of_generators (s : Set G) (p : G → Prop)
    (h1 : p 1) (hmul : ∀ x y, p x → p y → p (x * y))
    (hgen : ∀ x ∈ s, p x) (hfin : ∀ x ∈ s, IsOfFinOrder x) :
    ∀ g ∈ Subgroup.closure s, p g := by
  have hpow : ∀ x, p x → ∀ n : ℕ, p (x ^ n) := by
    intro x hx n
    induction n with
    | zero => simpa using h1
    | succ n ih => rw [pow_succ]; exact hmul _ _ ih hx
  intro g hg
  induction hg using Subgroup.closure_induction'' with
  | mem x hx => exact hgen x hx
  | inv_mem x hx =>
      have h := hfin x hx
      have : x⁻¹ = x ^ (orderOf x - 1) := by
        rw [eq_comm, ← mul_eq_one_iff_eq_inv, ← pow_succ, tsub_add_cancel_of_le (by exact h.orderOf_pos),
          pow_orderOf_eq_one]
      rw [this]
      exact hpow x (hgen x hx) _
  | one => exact h1
  | mul x y _ _ hx hy => exact hmul x y hx hy

end Closure

section Comap

end Comap

section W1

end W1

section LevelAut

set_option synthInstance.maxHeartbeats 1600000 in
set_option maxHeartbeats 3200000 in

theorem isOfFinOrder_levelAutBar (q : ℕ) [Fact q.Prime] (M' : ℕ) [NeZero M'] (hqM' : ¬ q ∣ M')
    (ζ : Idx q) (γ : SL(2, ℤ)) (hγ : γ ∈ Gamma0 M') :
    IsOfFinOrder (levelAutBar q M' ζ γ) := by
  obtain ⟨G, hGfin, hmem, -⟩ := ModularCurve.FullLevel.exists_finite_subgroup_forall_levelAutBar_mem q M' hqM' ζ
  haveI := hGfin
  have h : IsOfFinOrder (⟨levelAutBar q M' ζ γ, hmem γ hγ⟩ : ↥G) := isOfFinOrder_of_finite _
  exact MonoidHom.isOfFinOrder G.subtype h

end LevelAut

section W2

set_option synthInstance.maxHeartbeats 1600000 in
set_option maxHeartbeats 3200000 in

theorem exists_qExpand_and_forall_closure_exists_algEquiv_restrict
    (q : ℕ) [Fact q.Prime] (hq2 : q = 2) (M' : ℕ) [NeZero M'] (hqM' : ¬ q ∣ M')
    (k₀ : IntermediateField ℚ (AlgebraicClosure ℚ))
    (K₁ : IntermediateField ↥k₀ (AlgebraicClosure ℚ)) (hK₁ : FiniteDimensional ↥k₀ ↥K₁)
    (A₁ : ValuationSubring ↥K₁) :
    letI : Algebra ↥k₀ ↥(fieldBar q M') :=
      ((algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M')).comp (algebraMap ↥k₀ (AlgebraicClosure ℚ))).toAlgebra
    ∀ (F₀ : IntermediateField ↥k₀ ↥(fieldBar q M')),
      (IntermediateField.adjoin ↥k₀ (Set.range (algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M'))) ⊔ F₀ = ⊤) →
      (∀ (ζ' : Idx q) (γ : SL(2, ℤ)), γ ∈ Gamma0 M' → ∀ f : ↥(fieldBar q M'), f ∈ F₀ → levelAutBar q M' ζ' γ f ∈ F₀) →
      (∀ (K' : IntermediateField ↥k₀ (AlgebraicClosure ℚ)), FiniteDimensional ↥k₀ ↥K' →
        ∀ (m : ℕ) (c : Fin m → AlgebraicClosure ℚ) (a : Fin m → ↥(fieldBar q M')), (∀ i, a i ∈ IntermediateField.adjoin ↥k₀ (⇑(algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M')) '' (↑K' : Set (AlgebraicClosure ℚ))) ⊔ F₀) →
          LinearIndependent ↥K' c → ∑ i, algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M') (c i) * a i = 0 → ∀ i, a i = 0) →
      (∀ f : ↥(fieldBar q M'), (f : LaurentSeries (AlgebraicClosure ℚ)) ∈ Set.range ⇑(coeffEmb (AlgebraicClosure ℚ)) → f ∈ F₀) →
    ∀ [Algebra ↥A₁ ↥(IntermediateField.adjoin ↥k₀ (⇑(algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M')) '' (↑K₁ : Set (AlgebraicClosure ℚ))) ⊔ F₀)],
      (∀ a : ↥A₁, ((algebraMap ↥A₁ ↥(IntermediateField.adjoin ↥k₀ (⇑(algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M')) '' (↑K₁ : Set (AlgebraicClosure ℚ))) ⊔ F₀) a : ↥(IntermediateField.adjoin ↥k₀ (⇑(algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M')) '' (↑K₁ : Set (AlgebraicClosure ℚ))) ⊔ F₀)) : ↥(fieldBar q M')) =
        algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M') ((a : ↥K₁) : AlgebraicClosure ℚ)) →
    ∃ j' : ↥(IntermediateField.adjoin ↥k₀ (⇑(algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M')) '' (↑K₁ : Set (AlgebraicClosure ℚ))) ⊔ F₀),
      ((j' : ↥(fieldBar q M')) : LaurentSeries (AlgebraicClosure ℚ)) =
        coeffEmb (AlgebraicClosure ℚ) (qExpand ℚ q jq) ∧
      ∀ g ∈ Subgroup.closure {τ : ↥(fieldBar q M') ≃ₐ[AlgebraicClosure ℚ] ↥(fieldBar q M') | ∃ (ζ : Idx q) (γ : SL(2, ℤ)), γ ∈ Gamma0 M' ∧ τ = levelAutBar q M' ζ γ},
        ∃ σ : ↥(IntermediateField.adjoin ↥k₀ (⇑(algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M')) '' (↑K₁ : Set (AlgebraicClosure ℚ))) ⊔ F₀) ≃ₐ[↥A₁] ↥(IntermediateField.adjoin ↥k₀ (⇑(algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M')) '' (↑K₁ : Set (AlgebraicClosure ℚ))) ⊔ F₀),
          (∀ f : ↥(IntermediateField.adjoin ↥k₀ (⇑(algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M')) '' (↑K₁ : Set (AlgebraicClosure ℚ))) ⊔ F₀), ((σ f : ↥(IntermediateField.adjoin ↥k₀ (⇑(algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M')) '' (↑K₁ : Set (AlgebraicClosure ℚ))) ⊔ F₀)) : ↥(fieldBar q M')) = g (f : ↥(fieldBar q M'))) ∧
          (∀ f : ↥(IntermediateField.adjoin ↥k₀ (⇑(algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M')) '' (↑K₁ : Set (AlgebraicClosure ℚ))) ⊔ F₀), ((σ.symm f : ↥(IntermediateField.adjoin ↥k₀ (⇑(algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M')) '' (↑K₁ : Set (AlgebraicClosure ℚ))) ⊔ F₀)) : ↥(fieldBar q M')) = g.symm (f : ↥(fieldBar q M'))) ∧
          σ j' = j' := by
  intro F₀ hK1 hSTAB hLD hRAT instA halg
  haveI : IsScalarTower ↥k₀ (AlgebraicClosure ℚ) ↥(fieldBar q M') := IsScalarTower.of_algebraMap_eq fun _ => rfl
  haveI : NeZero q := ⟨(Fact.out : q.Prime).ne_zero⟩

  have hjq : ∀ (N : ℕ) [NeZero N], coeffEmb (AlgebraicClosure ℚ) jq ∈
      laurentBaseChange (AlgebraicClosure ℚ) (qExpFunctionFieldC ℚ (Gamma0 N)) := by
    intro N _
    refine coeffEmb_mem_laurentBaseChange (AlgebraicClosure ℚ) ?_
    rw [ModularCurve.qExpFunctionFieldC_rat_gamma0_eq_modularFunctionFieldFull]
    exact modularFunctionField_le_full N (jq_mem N)
  have hcoe : coeffEmb (AlgebraicClosure ℚ) (qExpand ℚ q jq) =
      qExpand (AlgebraicClosure ℚ) q (coeffEmb (AlgebraicClosure ℚ) jq) :=
    ModularCurve.coeffSemilinearAut.coeffMap_qExpand (algebraMap ℚ (AlgebraicClosure ℚ)) q jq
  have hj'mem : coeffEmb (AlgebraicClosure ℚ) (qExpand ℚ q jq) ∈ fieldBar q M' := by
    rw [hcoe]
    exact ModularCurve.FullLevel.qExpand_coe_mem_fieldBar_of_mem q M' hqM' _ (hjq (q * M'))
  let j'F : ↥(fieldBar q M') := ⟨coeffEmb (AlgebraicClosure ℚ) (qExpand ℚ q jq), hj'mem⟩
  have hj'T : j'F ∈ (IntermediateField.adjoin ↥k₀ (⇑(algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M')) '' (↑K₁ : Set (AlgebraicClosure ℚ))) ⊔ F₀) :=
    (le_sup_right : F₀ ≤ (IntermediateField.adjoin ↥k₀ (⇑(algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M')) '' (↑K₁ : Set (AlgebraicClosure ℚ))) ⊔ F₀)) (hRAT j'F ⟨qExpand ℚ q jq, rfl⟩)

  have hfix : ∀ (ζ' : Idx q) (γ : SL(2, ℤ)), γ ∈ Gamma0 M' → levelAutBar q M' ζ' γ j'F = j'F := fun ζ' γ hγ =>
    ModularCurve.FullLevel.levelAutBar_apply_eq_self_of_coe_eq_qExpand_of_mem_laurentBaseChange_gamma0 q M' hqM' ζ' γ hγ
      (coeffEmb (AlgebraicClosure ℚ) jq) (hjq M') j'F hcoe

  have hstab : ∀ (ζ' : Idx q) (γ : SL(2, ℤ)), γ ∈ Gamma0 M' →
      ∀ f : ↥(fieldBar q M'), f ∈ (IntermediateField.adjoin ↥k₀ (⇑(algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M')) '' (↑K₁ : Set (AlgebraicClosure ℚ))) ⊔ F₀) → levelAutBar q M' ζ' γ f ∈ (IntermediateField.adjoin ↥k₀ (⇑(algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M')) '' (↑K₁ : Set (AlgebraicClosure ℚ))) ⊔ F₀) := by
    intro ζ' γ hγ
    let τ' : ↥(fieldBar q M') →ₐ[↥k₀] ↥(fieldBar q M') := (levelAutBar q M' ζ' γ).toAlgHom.restrictScalars ↥k₀
    suffices h : (IntermediateField.adjoin ↥k₀ (⇑(algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M')) '' (↑K₁ : Set (AlgebraicClosure ℚ))) ⊔ F₀) ≤ ((IntermediateField.adjoin ↥k₀ (⇑(algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M')) '' (↑K₁ : Set (AlgebraicClosure ℚ))) ⊔ F₀)).comap τ' by
      intro f hf
      exact h hf
    refine sup_le ?_ ?_
    · rw [IntermediateField.adjoin_le_iff]
      rintro f ⟨x, hx, rfl⟩
      show τ' (algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M') x) ∈ (IntermediateField.adjoin ↥k₀ (⇑(algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M')) '' (↑K₁ : Set (AlgebraicClosure ℚ))) ⊔ F₀)
      rw [show τ' (algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M') x) = algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M') x
        from (levelAutBar q M' ζ' γ).commutes x]
      exact le_sup_left (b := F₀) (IntermediateField.subset_adjoin _ _ ⟨x, hx, rfl⟩)
    · intro f hf
      show levelAutBar q M' ζ' γ f ∈ (IntermediateField.adjoin ↥k₀ (⇑(algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M')) '' (↑K₁ : Set (AlgebraicClosure ℚ))) ⊔ F₀)
      exact le_sup_right (a := IntermediateField.adjoin ↥k₀ (⇑(algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M')) '' (↑K₁ : Set (AlgebraicClosure ℚ)))) (hSTAB ζ' γ hγ f hf)

  have hP : ∀ g ∈ Subgroup.closure {τ : ↥(fieldBar q M') ≃ₐ[AlgebraicClosure ℚ] ↥(fieldBar q M') | ∃ (ζ : Idx q) (γ : SL(2, ℤ)), γ ∈ Gamma0 M' ∧ τ = levelAutBar q M' ζ γ},
      (∀ f : ↥(fieldBar q M'), f ∈ (IntermediateField.adjoin ↥k₀ (⇑(algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M')) '' (↑K₁ : Set (AlgebraicClosure ℚ))) ⊔ F₀) → g f ∈ (IntermediateField.adjoin ↥k₀ (⇑(algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M')) '' (↑K₁ : Set (AlgebraicClosure ℚ))) ⊔ F₀)) ∧ g j'F = j'F := by
    refine forall_mem_closure_of_generators _ _ ⟨fun f hf => hf, rfl⟩ ?_ ?_ ?_
    · intro x y hx hy
      exact ⟨fun f hf => by rw [AlgEquiv.mul_apply]; exact hx.1 _ (hy.1 f hf), by rw [AlgEquiv.mul_apply, hy.2, hx.2]⟩
    · rintro τ ⟨ζ', γ, hγ, rfl⟩
      exact ⟨hstab ζ' γ hγ, hfix ζ' γ hγ⟩
    · rintro τ ⟨ζ', γ, hγ, rfl⟩
      exact isOfFinOrder_levelAutBar q M' hqM' ζ' γ hγ
  refine ⟨⟨j'F, hj'T⟩, rfl, fun g hg => ?_⟩
  obtain ⟨hg1, hg2⟩ := hP g hg
  obtain ⟨hi1, hi2⟩ := hP g⁻¹ (Subgroup.inv_mem _ hg)
  refine ⟨{ toFun := fun f => ⟨g (f : ↥(fieldBar q M')), hg1 _ f.2⟩
            invFun := fun f => ⟨g⁻¹ (f : ↥(fieldBar q M')), hi1 _ f.2⟩
            left_inv := fun f => Subtype.ext (by simp)
            right_inv := fun f => Subtype.ext (by simp)
            map_mul' := fun a b => Subtype.ext (by simp)
            map_add' := fun a b => Subtype.ext (by simp)
            commutes' := fun a => Subtype.ext (by
              dsimp only
              rw [halg]
              exact g.commutes _) }, fun f => rfl, fun f => ?_, Subtype.ext hg2⟩
  show g⁻¹ (f : ↥(fieldBar q M')) = g.symm (f : ↥(fieldBar q M'))
  rfl

end W2

section W4

end W4

p2m_open "Polynomial AlgebraicGeometry.Polynomial"

section ModEq

variable {L : Type} [Field L] [CharZero L]

theorem exists_monic_eval₂_coeffEmb (p : ℕ) [Fact p.Prime] [NeZero p] :
    ∃ Φ : Polynomial (Polynomial ℤ), Φ.Monic ∧
      Φ.eval₂ (aeval (ModularCurve.coeffEmb L ModularCurve.jq)).toRingHom
        (ModularCurve.coeffEmb L (ModularCurve.qExpand ℚ p ModularCurve.jq)) = 0 ∧
      Φ.eval₂ (aeval (ModularCurve.coeffEmb L (ModularCurve.qExpand ℚ p ModularCurve.jq))).toRingHom
        (ModularCurve.coeffEmb L ModularCurve.jq) = 0 := by
  obtain ⟨data, hsymm⟩ := ModularCurve.exists_modularPolynomialData_evalSymm p
  have h0 : data.Φ.eval₂ (aeval ModularCurve.jq).toRingHom (ModularCurve.qExpand ℚ p ModularCurve.jq) = 0 := by
    have := data.eval_eq_zero
    rwa [ModularCurve.evalAtJ_def] at this
  have h1 : data.Φ.eval₂ (aeval (ModularCurve.qExpand ℚ p ModularCurve.jq)).toRingHom ModularCurve.jq = 0 := by
    rw [← hsymm]; exact h0
  have key : ∀ x y : LaurentSeries ℚ,
      (ModularCurve.coeffEmb L) (data.Φ.eval₂ (aeval x).toRingHom y)
        = data.Φ.eval₂ (aeval (ModularCurve.coeffEmb L x)).toRingHom (ModularCurve.coeffEmb L y) := by
    intro x y
    rw [hom_eval₂]
    congr 1
    refine Polynomial.ringHom_ext (fun a => ?_) ?_
    · simp
    · simp
  refine ⟨data.Φ, data.monic, ?_, ?_⟩
  · rw [← key, h0, map_zero]
  · rw [← key, h1, map_zero]

end ModEq

section Generic

variable {A T S : Type} [CommRing A] [Field T] [CommRing S] [Algebra A T]

theorem isIntegral_adjoin_of_eval₂_hom (ι : T →+* S) (hι : Function.Injective ι) (a b : T)
    (Φ : Polynomial (Polynomial ℤ)) (hm : Φ.Monic)
    (h : Φ.eval₂ (aeval (ι a)).toRingHom (ι b) = 0) :
    IsIntegral (Algebra.adjoin A ({a} : Set T)) b := by
  let a' : Algebra.adjoin A ({a} : Set T) := ⟨a, Algebra.self_mem_adjoin_singleton A a⟩
  let θ : Polynomial ℤ →+* Algebra.adjoin A ({a} : Set T) := (aeval a').toRingHom
  refine ⟨Φ.map θ, hm.map θ, ?_⟩
  rw [eval₂_map]
  apply hι
  rw [hom_eval₂, map_zero]
  convert h using 2
  refine Polynomial.ringHom_ext (fun n => by simp) ?_
  simp [θ, a']

end Generic

section JQ

private theorem _root_.TH1AuxIg.isIntegral_adjoin_jq_qExpand {A T : Type} [CommRing A] [Field T] [Algebra A T]
    (p : ℕ) [Fact p.Prime] (a b : T)
    (ι : T →+* LaurentSeries (AlgebraicClosure ℚ)) (hι : Function.Injective ι)
    (ha : ι a = ModularCurve.coeffEmb (AlgebraicClosure ℚ) ModularCurve.jq)
    (hb : haveI : NeZero p := ⟨(Fact.out : p.Prime).ne_zero⟩
      ι b = ModularCurve.coeffEmb (AlgebraicClosure ℚ) (ModularCurve.qExpand ℚ p ModularCurve.jq)) :
    IsIntegral (Algebra.adjoin A ({a} : Set T)) b ∧ IsIntegral (Algebra.adjoin A ({b} : Set T)) a := by
  haveI : NeZero p := ⟨(Fact.out : p.Prime).ne_zero⟩
  obtain ⟨Φ, hm, h1, h2⟩ := exists_monic_eval₂_coeffEmb (L := AlgebraicClosure ℚ) p
  refine ⟨isIntegral_adjoin_of_eval₂_hom ι hι a b Φ hm ?_, isIntegral_adjoin_of_eval₂_hom ι hι b a Φ hm ?_⟩
  · convert h1 using 2 <;> first | rfl | exact Polynomial.ringHom_ext (fun n => by simp) (by simp [ha])
  · convert h2 using 2 <;> first | rfl | exact Polynomial.ringHom_ext (fun n => by simp) (by simp [hb])

p2m_export "TH1AuxIg" "isIntegral_adjoin_jq_qExpand"
end JQ

section W6

end W6

end TH1AuxIg

set_option synthInstance.maxHeartbeats 1600000 in
set_option maxHeartbeats 12800000 in
theorem solution
    (q : ℕ) [Fact q.Prime] (hq2 : q = 2) (M' : ℕ) [NeZero M'] (hqM' : ¬ q ∣ M')
    (hle : modularFunctionFieldBar M' ≤ fieldBar q M')
    (k₀ : IntermediateField ℚ (AlgebraicClosure ℚ))
    (K₁ : IntermediateField ↥k₀ (AlgebraicClosure ℚ)) (hK₁ : FiniteDimensional ↥k₀ ↥K₁)
    (A₁ : ValuationSubring ↥K₁) :
    letI : Algebra ↥k₀ ↥(fieldBar q M') :=
      ((algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M')).comp (algebraMap ↥k₀ (AlgebraicClosure ℚ))).toAlgebra
    ∀ (F₀ : IntermediateField ↥k₀ ↥(fieldBar q M')),
      (IntermediateField.adjoin ↥k₀ (Set.range (algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M'))) ⊔ F₀ = ⊤) →
      (∀ (ζ' : Idx q) (γ : SL(2, ℤ)), γ ∈ Gamma0 M' → ∀ f : ↥(fieldBar q M'), f ∈ F₀ → levelAutBar q M' ζ' γ f ∈ F₀) →
      (∀ (K' : IntermediateField ↥k₀ (AlgebraicClosure ℚ)), FiniteDimensional ↥k₀ ↥K' →
        ∀ (m : ℕ) (c : Fin m → AlgebraicClosure ℚ) (a : Fin m → ↥(fieldBar q M')), (∀ i, a i ∈ IntermediateField.adjoin ↥k₀ (⇑(algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M')) '' (↑K' : Set (AlgebraicClosure ℚ))) ⊔ F₀) →
          LinearIndependent ↥K' c → ∑ i, algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M') (c i) * a i = 0 → ∀ i, a i = 0) →
      (∀ f : ↥(fieldBar q M'), (f : LaurentSeries (AlgebraicClosure ℚ)) ∈ Set.range ⇑(coeffEmb (AlgebraicClosure ℚ)) → f ∈ F₀) →
    ∀ [Algebra ↥A₁ ↥(IntermediateField.adjoin ↥k₀ (⇑(algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M')) '' (↑K₁ : Set (AlgebraicClosure ℚ))) ⊔ F₀)],
      (∀ a : ↥A₁, ((algebraMap ↥A₁ ↥(IntermediateField.adjoin ↥k₀ (⇑(algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M')) '' (↑K₁ : Set (AlgebraicClosure ℚ))) ⊔ F₀) a : ↥(IntermediateField.adjoin ↥k₀ (⇑(algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M')) '' (↑K₁ : Set (AlgebraicClosure ℚ))) ⊔ F₀)) : ↥(fieldBar q M')) =
        algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M') ((a : ↥K₁) : AlgebraicClosure ℚ)) →
    ∀ (j₁ : ↥(IntermediateField.adjoin ↥k₀ (⇑(algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M')) '' (↑K₁ : Set (AlgebraicClosure ℚ))) ⊔ F₀)),
      ((j₁ : ↥(fieldBar q M')) = IntermediateField.inclusion hle (⟨coeffEmb (AlgebraicClosure ℚ) jq,
          coeffEmb_mem_laurentBaseChange (AlgebraicClosure ℚ) (modularFunctionField_le_full M' (jq_mem M'))⟩ : ↥(modularFunctionFieldBar M'))) →
    ∃ j' : ↥(IntermediateField.adjoin ↥k₀ (⇑(algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M')) '' (↑K₁ : Set (AlgebraicClosure ℚ))) ⊔ F₀),
      ((j' : ↥(fieldBar q M')) : LaurentSeries (AlgebraicClosure ℚ)) = coeffEmb (AlgebraicClosure ℚ) (qExpand ℚ q jq) ∧
      j' ∈ TwoChartIntegralModel.chartAlgFin ↥A₁ ↥(IntermediateField.adjoin ↥k₀ (⇑(algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M')) '' (↑K₁ : Set (AlgebraicClosure ℚ))) ⊔ F₀) j₁ ∧
      j₁ ∈ TwoChartIntegralModel.chartAlgFin ↥A₁ ↥(IntermediateField.adjoin ↥k₀ (⇑(algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M')) '' (↑K₁ : Set (AlgebraicClosure ℚ))) ⊔ F₀) j' ∧
      ∀ g ∈ Subgroup.closure {τ : ↥(fieldBar q M') ≃ₐ[AlgebraicClosure ℚ] ↥(fieldBar q M') |
          ∃ (ζ : Idx q) (γ : SL(2, ℤ)), γ ∈ Gamma0 M' ∧ τ = levelAutBar q M' ζ γ},
        ∃ σ : ↥(IntermediateField.adjoin ↥k₀ (⇑(algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M')) '' (↑K₁ : Set (AlgebraicClosure ℚ))) ⊔ F₀) ≃ₐ[↥A₁] ↥(IntermediateField.adjoin ↥k₀ (⇑(algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M')) '' (↑K₁ : Set (AlgebraicClosure ℚ))) ⊔ F₀),
          (∀ f : ↥(IntermediateField.adjoin ↥k₀ (⇑(algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M')) '' (↑K₁ : Set (AlgebraicClosure ℚ))) ⊔ F₀), ((σ f : ↥(IntermediateField.adjoin ↥k₀ (⇑(algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M')) '' (↑K₁ : Set (AlgebraicClosure ℚ))) ⊔ F₀)) : ↥(fieldBar q M')) = g (f : ↥(fieldBar q M'))) ∧
          (∀ f : ↥(IntermediateField.adjoin ↥k₀ (⇑(algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M')) '' (↑K₁ : Set (AlgebraicClosure ℚ))) ⊔ F₀), ((σ.symm f : ↥(IntermediateField.adjoin ↥k₀ (⇑(algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M')) '' (↑K₁ : Set (AlgebraicClosure ℚ))) ⊔ F₀)) : ↥(fieldBar q M')) = g.symm (f : ↥(fieldBar q M'))) ∧
          σ j' = j' ∧
          (∀ b : ↥(IntermediateField.adjoin ↥k₀ (⇑(algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M')) '' (↑K₁ : Set (AlgebraicClosure ℚ))) ⊔ F₀), b ∈ TwoChartIntegralModel.chartAlgFin ↥A₁ ↥(IntermediateField.adjoin ↥k₀ (⇑(algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M')) '' (↑K₁ : Set (AlgebraicClosure ℚ))) ⊔ F₀) j₁ ↔ σ b ∈ TwoChartIntegralModel.chartAlgFin ↥A₁ ↥(IntermediateField.adjoin ↥k₀ (⇑(algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M')) '' (↑K₁ : Set (AlgebraicClosure ℚ))) ⊔ F₀) j₁) ∧
          (∀ b : ↥(IntermediateField.adjoin ↥k₀ (⇑(algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M')) '' (↑K₁ : Set (AlgebraicClosure ℚ))) ⊔ F₀), b ∈ TwoChartIntegralModel.chartAlgInf ↥A₁ ↥(IntermediateField.adjoin ↥k₀ (⇑(algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M')) '' (↑K₁ : Set (AlgebraicClosure ℚ))) ⊔ F₀) j' ↔ σ b ∈ TwoChartIntegralModel.chartAlgInf ↥A₁ ↥(IntermediateField.adjoin ↥k₀ (⇑(algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M')) '' (↑K₁ : Set (AlgebraicClosure ℚ))) ⊔ F₀) j') ∧
          (∀ P : Place (AlgebraicClosure ℚ) ↥(fieldBar q M'), P.IsRational →
            (g • P).IsRational ∧
            ∀ f : ↥(fieldBar q M'), (g • P).evalAt (g f) = P.evalAt f ∧
              (g f ∈ (g • P).toValuationSubring ↔ f ∈ P.toValuationSubring)) := by
  intro F₀ hK1 hSTAB hLD hRAT instA₁ halg j₁ hj₁
  obtain ⟨j', hj', hW2⟩ :=
    TH1AuxIg.exists_qExpand_and_forall_closure_exists_algEquiv_restrict q hq2 M' hqM' k₀ K₁ hK₁ A₁ F₀ hK1 hSTAB hLD hRAT halg
  have hι : Function.Injective ((algebraMap ↥(fieldBar q M') (LaurentSeries (AlgebraicClosure ℚ))).comp (algebraMap (type_of% j₁) ↥(fieldBar q M')) :
      (type_of% j₁) →+* LaurentSeries (AlgebraicClosure ℚ)) := by
    intro a b h
    exact Subtype.ext (Subtype.ext h)
  have hmut := TH1Transport.isIntegral_adjoin_jq_qExpand (A := ↥A₁) q j₁ j'
    ((algebraMap ↥(fieldBar q M') (LaurentSeries (AlgebraicClosure ℚ))).comp (algebraMap (type_of% j₁) ↥(fieldBar q M'))) hι
    (by show ((j₁ : ↥(fieldBar q M')) : LaurentSeries (AlgebraicClosure ℚ)) = _; rw [hj₁]; rfl)
    (by show ((j' : ↥(fieldBar q M')) : LaurentSeries (AlgebraicClosure ℚ)) = _; rw [hj'])
  refine ⟨j', hj', (AlgebraicCurve.TwoChartIntegralModel.mem_chartAlg_iff ↥A₁ _).2 hmut.1,
    (AlgebraicCurve.TwoChartIntegralModel.mem_chartAlg_iff ↥A₁ _).2 hmut.2, fun g hg => ?_⟩
  obtain ⟨σ, hσ, hσsymm, hσj'⟩ := hW2 g hg
  have hσj'inv : σ j'⁻¹ = j'⁻¹ := by rw [map_inv₀, hσj']
  have hself : IsIntegral ↥(Algebra.adjoin ↥A₁ ({j'⁻¹} : Set _)) j'⁻¹ :=
    isIntegral_algebraMap (x := (⟨j'⁻¹, Algebra.self_mem_adjoin_singleton ↥A₁ j'⁻¹⟩ : ↥(Algebra.adjoin ↥A₁ ({j'⁻¹} : Set _))))
  refine ⟨σ, hσ, hσsymm, hσj', fun b => TH1Transport.mem_chartAlg_singleton_iff_map_mem σ hmut.1 hmut.2 hσj' b,
    fun b => TH1Transport.mem_chartAlg_singleton_iff_map_mem σ hself hself hσj'inv b, fun P hP => ?_⟩
  exact ⟨(Place.Transport.isRational_smul_iff g P).2 hP,
    fun f => ⟨Place.Transport.evalAt_smul g P hP f, Place.Transport.mem_smul_iff' g P f⟩⟩
