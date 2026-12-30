module
public import Definitions.Def_LanglandsTunnell_CubicInduction_ArchCentre3
public import Definitions.Def_LanglandsTunnell_CubicInduction_AutomorphyDatum31
public import Definitions.Def_LanglandsTunnell_CubicInduction_GlobalZeta31
public import Theorems.Thm_LanglandsTunnell_CubicInduction_exists_threshold_secondRatioCoeff_flat_regularSingular_system_of_leading_of_casimir_relations
public import Definitions.Def_M4aHerbrand_AdeleTopologyFacts
public import Definitions.Def_Mathlib_LinearAlgebra_Countable
public import Definitions.Def_Mathlib_Order_Filter_Cofinite
public import Definitions.Def_Mathlib_Topology_Algebra_ContinuousMonoidHom
public import Definitions.Def_Mathlib_Topology_Algebra_Group_Units
public import Definitions.Def_Mathlib_Topology_Algebra_Module_Quotient
public import Definitions.Def_Mathlib_Topology_Algebra_RestrictedProduct_Basic
public import Definitions.Def_Mathlib_Topology_Algebra_RestrictedProduct_TopologicalSpace
public import Definitions.Def_Mathlib_Topology_Bases
public import Definitions.Def_NumberField_HeightOneSpectrum
public import P2M.Sol.S_NumberField_AdeleRing_secondCountableTopology
public import P2M.Sol.S_Polynomial_aeval_eq_zero_of_forall_pos_aeval_sum_pow_smul_eq_zero
public import P2M.Sol.S_RegularSingular_exists_twoLevel_coeff_of_transport_of_slice_expansion
public import P2M.Sol.S_RegularSingular_exists_twoLevel_expansion_of_commuting_systems
public import P2M.Sol.S_RegularSingular_expLogSum_coeff_eq_of_norm_sub_sum_le_of_norm_sub_sum_le
public import P2M.Sol.S_RegularSingular_hasDerivAt_coeff_inv_smul_fold_of_system_of_norm_sub_expansion_le
public import Theorems.Thm_LanglandsTunnell_CubicInduction_WhittakerBlock_casimir_commute_archDeriv_and_sum_reversed_cubic_eq
public import Theorems.Thm_LanglandsTunnell_CubicInduction_WhittakerBlock_hasDerivAt_apply_mul_archRealLift3_of_isArchSmooth3
public import Theorems.Thm_LanglandsTunnell_CubicInduction_WhittakerBlock_isArchSmooth3_archDeriv_and_archDeriv_add_smul_comm_translate
public import Theorems.Thm_LanglandsTunnell_CubicInduction_exists_words_whittaker3_diag_hasDerivAt_systems_of_casimir_relations_natDegree_le
public import Theorems.Thm_LanglandsTunnell_CubicInduction_foldr_archDeriv_mul_right_eq_sum
public import Theorems.Thm_LanglandsTunnell_CubicInduction_isArchSmooth3_and_sum_smul_iterate_casimir_eq_zero_of_mem_span_foldr_archDeriv_mul_right
public import Theorems.Thm_LanglandsTunnell_CubicInduction_norm_whittaker3_archRealLift3_diag_mul_le_of_isCompact
public import Theorems.Thm_RegularSingular_eq_zero_of_norm_le_mul_rpow_of_forall_isRoot_re_lt
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_LanglandsTunnell_CubicInduction_exists_threshold_secondRatioCoeff_eq_zero_orth_of_flat_of_leading_of_casimir_relations
attribute [-instance] RestrictedProduct.SecondCountableTopology_of_principal instCountableElemSetSetsCofinite_definitions instCountableHeightOneSpectrumRingOfIntegers_definitions instCountableHeightOneSpectrumRingOfIntegersRat_definitions WhittakerBlock.sigmaCompactSpace_adelicGL3 M4aHerbrand.Bridge.sigmaCompactSpace_finiteAdeleRing M4aHerbrand.Bridge.sigmaCompactSpace_adeleRing M4aHerbrand.Bridge.sigmaCompactSpace_infiniteAdeleRing M4aHerbrand.Bridge.sigmaCompactSpace_completion M4aHerbrand.Bridge.instT2SpaceAdeleRing instCountableOfNumberField_definitions
attribute [-simp] LanglandsTunnell.CubicInduction.WhittakerBlock.coe_archDerivₗ_apply ContinuousAddEquiv.restrictedProductPi_apply RestrictedProduct.flatten_homeomorph_apply RestrictedProduct.flatten_homeomorph'_symm_apply ContinuousMulEquiv.restrictedProductPi_symm_apply RestrictedProduct.flatten_homeomorph'_apply RestrictedProduct.flatten_homeomorph_symm_apply ContinuousMulEquiv.restrictedProductPi_apply ContinuousAddEquiv.restrictedProductPi_symm_apply RingEquiv.restrictedProductCongr_symm_apply RingEquiv.restrictedProductCongrRight_apply MulEquiv.restrictedProductCongrRight_apply Equiv.restrictedProductProd_symm_apply_coe Equiv.restrictedProductCongrRight_apply AddEquiv.restrictedProductCongr_apply Equiv.restrictedProductCongrLeft'_symm_apply_apply Equiv.restrictedProductCongr_apply_apply Equiv.restrictedProductCongrLeft_apply_apply RestrictedProduct.flatten_equiv'_apply AddEquiv.restrictedProductCongrRight_apply Equiv.restrictedProductCongr_symm_apply Equiv.restrictedProductCongrRight_symm_apply RestrictedProduct.flatten_equiv'_symm_apply AddEquiv.restrictedProductCongrLeft'_apply Equiv.restrictedProductCongrLeft'_apply RestrictedProduct.flatten_apply RingEquiv.restrictedProductCongr_apply_apply RingEquiv.restrictedProductCongrLeft'_apply Equiv.restrictedProductProd_apply RestrictedProduct.flatten_equiv_apply RestrictedProduct.flatten_equiv_symm_apply LinearEquiv.restrictedProductCongrLeft'_apply RestrictedProduct.not_mem_support RestrictedProduct.mem_structureSubring_iff RestrictedProduct.not_mem_mulSupport RestrictedProduct.support_neg RestrictedProduct.mem_indexSupport_iff RestrictedProduct.mulSupport_inv RestrictedProduct.mapAlongLinearMap_apply IsLocalization.map_moduleTensorEquiv_symm_tmul
attribute [-simp] IsLocalization.leftModuleTensorEquiv_apply IsLocalization.moduleLid_symm_apply IsLocalization.leftModuleTensorEquiv_symm_apply IsLocalization.map_moduleTensorEquiv_tmul

set_option autoImplicit false

open IsDedekindDomain NumberField AutomorphicForm
open LanglandsTunnell LanglandsTunnell.CubicInduction

theorem solution
    (ω : (AdeleRing (𝓞 ℚ) ℚ)ˣ →* ℂˣ) (N₂ : ℕ) (a₂ : Fin (N₂ + 1) → ℂ) (ha₂ : a₂ (Fin.last N₂) = 1)
    (N₃ : ℕ) (a₃ : Fin (N₃ + 1) → ℂ) (ha₃ : a₃ (Fin.last N₃) = 1) :
    ∃ ρ₀ : ℝ, ∀ ρ : ℝ, ρ₀ ≤ ρ → ∀ (n J : ℕ) (e : Fin n → ℂ) (δ : ℝ), 0 < δ → Function.Injective e →
      (∀ i, (e i).re ≤ ρ) →
      ∀ (N : ℕ) (u : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ),
      (∀ w : List (Fin 3 × Fin 3), Continuous (List.foldr (fun ij φ => WhittakerBlock.archDeriv ij.1 ij.2 φ) u w)) →
      (∀ (γ : GL (Fin 3) ℚ) (g : AdelicGL 3 (𝓞 ℚ) ℚ), u (globalPointsGL 3 (𝓞 ℚ) ℚ γ * g) = u g) →
      (∀ (z : (AdeleRing (𝓞 ℚ) ℚ)ˣ) (g : AdelicGL 3 (𝓞 ℚ) ℚ),
        u (centralScalarGL 3 (𝓞 ℚ) ℚ z * g) = (ω z : ℂ) * u g) →
      WhittakerBlock.IsArchSmooth3 u →
      (∃ s : Finset (AdelicGL 3 (𝓞 ℚ) ℚ → ℂ), ∀ k : AdelicGL 3 (𝓞 ℚ) ℚ,
        (∀ p : HeightOneSpectrum (𝓞 ℚ), componentAt3 (𝓞 ℚ) ℚ p k = 1) → archComponent3 (𝓞 ℚ) ℚ k ∈ orth3 →
          (fun g => u (g * k)) ∈ Submodule.span ℂ (s : Set (AdelicGL 3 (𝓞 ℚ) ℚ → ℂ))) →
      (∑ m, a₂ m • (WhittakerBlock.casimir2^[m] u) = 0) →
      (∑ m, a₃ m • (WhittakerBlock.casimir3^[m] u) = 0) →
      (∀ w : List (Fin 3 × Fin 3), ∃ C : ℝ, ∀ g : AdelicGL 3 (𝓞 ℚ) ℚ,
        ‖List.foldr (fun ij φ => WhittakerBlock.archDeriv ij.1 ij.2 φ) u w g‖ ≤ C * gauge3 ℚ g ^ N) →
      ∀ (c : Fin n → Fin J → ℝ → AdelicGL 3 (𝓞 ℚ) ℚ → ℂ),
        (∀ i j, ContinuousOn (fun p : ℝ × AdelicGL 3 (𝓞 ℚ) ℚ => c i j p.1 p.2) {p | 0 < p.1}) →
        (∀ K : Set (AdelicGL 3 (𝓞 ℚ) ℚ), IsCompact K → ∀ b : ℝ, 1 ≤ b → ∃ C : ℝ, ∀ k ∈ K,
          ∀ y₁ : ℝ, b⁻¹ ≤ y₁ → y₁ ≤ b → ∀ y₂ : ℝ, 0 < y₂ → y₂ ≤ 1 →
          ‖whittaker3 (productionPinsOf ℚ ∅ (fun _ => ⊥) (fun _ => 1) (AdelicBox.adelicBox ℚ))
              NumberField.StandardAddChar.psiQ u
              (WhittakerBlock.archRealLift3 (fun i j => if i = j then ![y₁ * y₂, y₂, 1] i else 0) * k) -
            (∑ i : Fin n, ∑ j : Fin J, c i j y₁ k * ((y₂ : ℂ) ^ e i * ((Real.log y₂ : ℝ) : ℂ) ^ (j : ℕ)))‖ ≤
          C * y₂ ^ (ρ + δ)) →
        ∀ (i : Fin n) (j : Fin J),
            (∀ (k : AdelicGL 3 (𝓞 ℚ) ℚ) (i'' : Fin n) (j'' : Fin J), (e i'').re < (e i).re →
              ∀ y₁ : ℝ, 0 < y₁ → c i'' j'' y₁ k = 0) →
            (∀ j' : Fin J, j ≤ j' →
              (∀ K : Set (AdelicGL 3 (𝓞 ℚ) ℚ), IsCompact K → ∃ C : ℝ, ∀ k ∈ K,
              ∀ y₁ : ℝ, 0 < y₁ → y₁ ≤ 1 → ‖c i j' y₁ k‖ ≤ C * y₁ ^ (ρ + δ))) →
            ∀ (g₀ : AdelicGL 3 (𝓞 ℚ) ℚ), archComponent3 (𝓞 ℚ) ℚ g₀ ∈ orth3 →
              ∀ (j' : Fin J), j ≤ j' → ∀ (y₁ : ℝ), 0 < y₁ → c i j' y₁ g₀ = 0 := by
  obtain ⟨ρ₀, h⟩ :=
    LanglandsTunnell.CubicInduction.exists_threshold_secondRatioCoeff_flat_regularSingular_system_of_leading_of_casimir_relations ω N₂ a₂ ha₂ N₃ a₃ ha₃
  refine ⟨ρ₀, ?_⟩
  intro ρ hρ n J e δ hδ hinj hre N u h1 h2 h3 h4 h5 h6 h7 h8 c hc hC i j hlead hflat g₀ hg₀ j' hjj' y₁ hy
  obtain ⟨R, d, Mm, A, q, σ, B, V, V', a₀, hq, hqM, hroots, hsys, hB, hV⟩ :=
    h ρ hρ n J e δ hδ hinj hre N u h1 h2 h3 h4 h5 h6 h7 h8 c hc hC i j hlead hflat g₀ hg₀ j' hjj'
      (max 1 y₁) (le_max_left _ _)
  have hZ : 0 < max 1 y₁ := lt_of_lt_of_le one_pos (le_max_left _ _)
  have hs : y₁ / max 1 y₁ ∈ Set.Ioc (0 : ℝ) 1 :=
    ⟨div_pos hy hZ, (div_le_one hZ).2 (le_max_right _ _)⟩
  have hzero := RegularSingular.eq_zero_of_norm_le_mul_rpow_of_forall_isRoot_re_lt ℂ R d Mm A q hq hqM σ
    hroots V V' hsys B hB _ hs
  have hc0 := hV _ hs
  rw [hzero, Pi.zero_apply] at hc0
  have hmul : max 1 y₁ * (y₁ / max 1 y₁) = y₁ := by field_simp
  rw [hmul] at hc0
  exact hc0.symm
