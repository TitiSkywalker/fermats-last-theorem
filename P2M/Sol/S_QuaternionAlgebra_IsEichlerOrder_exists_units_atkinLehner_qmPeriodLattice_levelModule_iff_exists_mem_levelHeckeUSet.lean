module
public import Definitions.Def_QuaternionAlgebra_QMPeriodLattice
public import Definitions.Def_QuaternionAlgebra_EichlerOrder
public import Definitions.Def_CerednikDrinfeld_ShimuraCurve
public import Definitions.Def_CerednikDrinfeld_ClassSetGraph
public import Theorems.Thm_QuaternionAlgebra_IsEichlerOrder_exists_units_mem_nrd_eq_level_forall_mem_iff_conj_mem
public import P2M.Sol.S_Matrix_SpecialLinearGroup_eq_top_of_normal_of_exists_ne_one_ne_neg_one
public import P2M.Sol.S_Matrix_exists_det_eq_one_unipotent_forall_mul_mem_of_ne_bot_of_ne_top
public import P2M.Sol.S_Matrix_exists_generalLinearGroup_forall_mem_addSubgroup_iff_of_isPrincipalIdealRing
public import P2M.Sol.S_Padic_exists_ternary_isotropic_of_norm_eq_one_of_ne_two
public import Theorems.Thm_QuaternionAlgebra_IsEichlerOrder_exists_levelModule
public import Theorems.Thm_QuaternionAlgebra_IsIndefiniteRamifiedExactlyAt_exists_algHom_matrix_injective
public import Theorems.Thm_QuaternionAlgebra_IsMaximalOrder_exists_isUnitOf_nrd_eq_neg_one
public import Theorems.Thm_QuaternionAlgebra_IsMaximalOrder_exists_isUnitOf_nrd_eq_one_forall_mem_iff_exists_mul_of_levelModule
public import Theorems.Thm_QuaternionAlgebra_IsMaximalOrder_exists_nrd_eq_forall_mul_mem_of_levelModule
public import Theorems.Thm_QuaternionAlgebra_IsMaximalOrder_exists_ofFiniteIdele_eq_of_forall_mul_mem_of_isIndefiniteRamifiedExactlyAt
public import Theorems.Thm_QuaternionAlgebra_IsOrder_forall_exists_nrd_eq_one_tmul_eq_add_smul_of_exists_ne_neg_one_of_ne_zero
public import Theorems.Thm_QuaternionAlgebra_nrd_eq_det_of_ringEquiv
public import Theorems.Thm_Submodule_eventually_finiteAdeleEvalAt_mem_localBox
public import Theorems.Thm_Submodule_ofFiniteIdele_diagonal_mul
public import Theorems.Thm_Submodule_ofFiniteIdele_eq_ofFiniteIdele_iff
public import Theorems.Thm_QuaternionAlgebra_IsEichlerOrder_levelIdentity_iff_exists_mem_levelHeckeUSet_conj_of_dvd
public import Theorems.Thm_QuaternionAlgebra_IsEichlerOrder_levelIdentity_iff_not_conj_eq_and_not_conj_le_of_dvd
public import Theorems.Thm_QuaternionAlgebra_IsEichlerOrder_levelIdentity_of_not_dvd
public import Theorems.Thm_QuaternionAlgebra_forall_qmPeriodLattice_levelIdentity_iff_forall_levelIdentity
public import Theorems.Thm_CerednikDrinfeld_exists_gl_conj_fuchsianGroup_iff_of_forall_mem_iff_conj_mem
public import Theorems.Thm_QuaternionAlgebra_IsEichlerOrder_exists_mem_primeHeckeSet_coe_eq_tmul_one_of_nrd_eq
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_QuaternionAlgebra_IsEichlerOrder_exists_units_atkinLehner_qmPeriodLattice_levelModule_iff_exists_mem_levelHeckeUSet
attribute [-instance] IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsDiscreteValuationRingSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.adicCompletion.instDimensionLEOneSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.instLiesOverSubtypeAdicCompletionMemValuationSubringAdicCompletionIntegersCompletionIdealAsIdeal IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsPrincipalIdealRingSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsDiscreteValuationRingSubtypeMemSubringIntegerWithZeroMultiplicativeInt_definitions IsDedekindDomain.HeightOneSpectrum.instIsRankOneDiscreteWithZeroMultiplicativeIntAdicCompletionV_definitions
attribute [-simp] LocalGL2.swapUnit_val QuaternionAlgebra.baseChangeRight_tmul QuaternionAlgebra.mapOfAlgebraMapEq_apply QuaternionAlgebra.baseChange_tmul

set_option autoImplicit false

open scoped Quaternion TensorProduct NumberField MatrixGroups Pointwise
open IsDedekindDomain NumberField QuaternionAlgebra CerednikDrinfeld

theorem solution
    {N q q' : ℕ} [NeZero N] [Fact q.Prime] [Fact q'.Prime] (hqN : ¬ q ∣ N) (hq'N : ¬ q' ∣ N) (hqq' : q' ≠ q)
    {a b : ℚ} (hB : IsIndefiniteRamifiedExactlyAt a b q q')
    (Λ : Submodule ℤ ℍ[ℚ, a, b]) (hΛ : IsMaximalOrder Λ)
    (hN : Squarefree N) (R : Submodule ℤ ℍ[ℚ, a, b]) (hR : IsEichlerOrder R N) (hRΛ : R ≤ Λ)
    (ι : ℍ[ℚ, a, b] →ₐ[ℚ] Matrix (Fin 2) (Fin 2) ℝ) (hι : Function.Injective ι)
    (J' : Submodule ℤ ℍ[ℚ, a, b])
    (hJ' : Λ ≤ J' ∧ (∀ x ∈ Λ, ∀ y ∈ J', x * y ∈ J') ∧ (∀ y ∈ J', ((N : ℤ) • y) ∈ Λ) ∧
      Λ.toAddSubgroup.relIndex J'.toAddSubgroup = N ^ 2 ∧ (∀ x ∈ Λ, x ∈ R ↔ ∀ y ∈ J', y * x ∈ J')) :
    ∃ (wN : (ℍ[ℚ, a, b])ˣ) (g : GL (Fin 2) ℝ),

      (g : Matrix (Fin 2) (Fin 2) ℝ) = ι (wN : ℍ[ℚ, a, b]) ∧ 0 < g.det.val ∧

      (∀ x : ℍ[ℚ, a, b], x ∈ R ↔ (wN : ℍ[ℚ, a, b]) * x * ((wN⁻¹ : (ℍ[ℚ, a, b])ˣ) : ℍ[ℚ, a, b]) ∈ R) ∧
      (∀ x : ℍ[ℚ, a, b], nrd ((wN : ℍ[ℚ, a, b]) * x * ((wN⁻¹ : (ℍ[ℚ, a, b])ˣ) : ℍ[ℚ, a, b])) = nrd x) ∧

      (∀ γ : GL (Fin 2) ℝ, γ ∈ fuchsianGroup R ι ↔ g * γ * g⁻¹ ∈ fuchsianGroup R ι) ∧

      (∀ u : ℍ[ℚ, a, b], IsUnitOf R u → nrd u = 1 →
        ∃ γ : GL (Fin 2) ℝ, γ ∈ fuchsianGroup R ι ∧ (γ : Matrix (Fin 2) (Fin 2) ℝ) = ι u) ∧

      (∀ (ℓ : ℕ), ℓ.Prime → ℓ ≠ q → ℓ ≠ q' → ∀ (τ : UpperHalfPlane) (t : ℍ[ℚ, a, b]), t ∈ R → nrd t = (ℓ : ℚ) →
        ((∀ v : Fin 2 → ℂ, (∃ w ∈ qmPeriodLattice ι J' τ, ∃ y ∈ Λ, (ℓ : ℂ) • w + qmPeriodMap ι τ (y * t) = v) ↔
            ∃ y ∈ J', qmPeriodMap ι τ (y * t) = v) ↔
          ∃ h ∈ (if ℓ ∣ N then levelHeckeUSet Λ R ℓ else primeHeckeSet R ℓ),
            (h : ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ) =
              ((wN : ℍ[ℚ, a, b]) * t * ((wN⁻¹ : (ℍ[ℚ, a, b])ˣ) : ℍ[ℚ, a, b])) ⊗ₜ[ℚ] (1 : FiniteAdeleRing (𝓞 ℚ) ℚ))) := by
  classical
  obtain ⟨w, hwR, hwn, hwnorm⟩ :=
    QuaternionAlgebra.IsEichlerOrder.exists_units_mem_nrd_eq_level_forall_mem_iff_conj_mem hqN hq'N hqq' hB Λ hΛ hN R hR hRΛ
  have hwpos : 0 < nrd (w : ℍ[ℚ, a, b]) := by
    rw [hwn]; exact_mod_cast Nat.pos_of_ne_zero (NeZero.ne N)
  obtain ⟨g, hgι, hgdet, hN2, hN3, hnrd⟩ :=
    CerednikDrinfeld.exists_gl_conj_fuchsianGroup_iff_of_forall_mem_iff_conj_mem hqN hq'N hqq' hB Λ hΛ hN R hR hRΛ ι hι w hwpos hwnorm
  refine ⟨w, g, hgι, hgdet, hwnorm, hnrd, hN2, hN3, ?_⟩
  intro ℓ hℓ hℓq hℓq' τ t ht hnt
  rw [QuaternionAlgebra.forall_qmPeriodLattice_levelIdentity_iff_forall_levelIdentity hB ι hι Λ J' t ℓ τ]
  by_cases hℓN : ℓ ∣ N
  · simp only [if_pos hℓN]
    exact QuaternionAlgebra.IsEichlerOrder.levelIdentity_iff_exists_mem_levelHeckeUSet_conj_of_dvd
      hqN hq'N hqq' hB Λ hΛ hN R hR hRΛ J' hJ' w hwR hwn hwnorm ℓ hℓ hℓN t ht hnt
  · simp only [if_neg hℓN]
    constructor
    · intro _
      have hx : (w : ℍ[ℚ, a, b]) * t * ((w⁻¹ : (ℍ[ℚ, a, b])ˣ) : ℍ[ℚ, a, b]) ∈ R := (hwnorm t).1 ht
      have hnx : nrd ((w : ℍ[ℚ, a, b]) * t * ((w⁻¹ : (ℍ[ℚ, a, b])ˣ) : ℍ[ℚ, a, b])) = (ℓ : ℚ) := by rw [hnrd, hnt]
      exact QuaternionAlgebra.IsEichlerOrder.exists_mem_primeHeckeSet_coe_eq_tmul_one_of_nrd_eq hB Λ hΛ R hR hRΛ ℓ hℓ _ hx hnx
    · intro _
      exact QuaternionAlgebra.IsEichlerOrder.levelIdentity_of_not_dvd hqN hq'N hqq' hB Λ hΛ hN R hR hRΛ J' hJ' ℓ hℓ hℓN t ht hnt
