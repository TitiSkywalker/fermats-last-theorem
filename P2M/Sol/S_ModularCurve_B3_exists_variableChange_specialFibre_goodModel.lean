module
public import Definitions.Def_ModularCurve_EMD
public import Definitions.Def_HahnSeries_Monodromy
public import Theorems.Thm_WeierstrassCurve_Affine_Point_vcInvFun_add
public import Theorems.Thm_WeierstrassCurve_card_torsionBy_eq_sq_of_isAlgClosed
public import Theorems.Thm_HahnSeries_isAlgClosed_rat
public import Theorems.Thm_WeierstrassCurve_Affine_Point_zsmul_some_eq_some_div
public import Theorems.Thm_WeierstrassCurve_Affine_evalEval_psi_sq
public import Theorems.Thm_WeierstrassCurve_mem_stabilizer_variableChange_iff_of_isShortNF_of_a4_eq_zero
public import Theorems.Thm_WeierstrassCurve_mem_stabilizer_variableChange_iff_of_isShortNF_of_a6_eq_zero
public import Definitions.Def_ModularCurve_SpecialisationVocab
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_B3_exists_variableChange_specialFibre_goodModel
attribute [-instance] WeierstrassCurve.instIsEllipticBaseChange WeierstrassCurve.Univ.Affine.instAddGroupPointFieldBaseChangeMvPolynomialCoeffIntCurve WeierstrassCurve.Univ.instIsEllipticFieldPointedCurve WeierstrassCurve.Univ.instCommRingPoly
attribute [-simp] compl₂EDSAux_neg_two compl₂EDSAux_zero WeierstrassCurve.ωe_zero WeierstrassCurve.Univ.pointedCurve_a₁ WeierstrassCurve.Univ.polyToField_polynomial WeierstrassCurve.Coeff.A₁.sizeOf_spec compl₂EDS_zero compl₂EDS_one WeierstrassCurve.Univ.Affine.smulY_zero Param.C.sizeOf_spec EllSequence.redInvarDenom_zero compl₂EDSAux_two compl₂EDSAux_neg_one compl₂EDSAux_one WeierstrassCurve.Coeff.A₆.sizeOf_spec WeierstrassCurve.ψc_neg WeierstrassCurve.Univ.Affine.smulY_one WeierstrassCurve.Univ.Affine.smulX_one WeierstrassCurve.Coeff.A₂.sizeOf_spec WeierstrassCurve.Univ.pointedCurve_a₄ compl₂EDS_neg WeierstrassCurve.Univ.pointedCurve_a₃ EllSequence.redInvarDenom_two WeierstrassCurve.Univ.pointedCurve_a₆ Param.D.sizeOf_spec WeierstrassCurve.ωe_one WeierstrassCurve.Univ.Affine.smulX_zero WeierstrassCurve.Coeff.A₃.sizeOf_spec EllSequence.redInvarDenom_one WeierstrassCurve.Coeff.A₄.sizeOf_spec WeierstrassCurve.Univ.pointedCurve_a₂ Param.B.sizeOf_spec compl₂EDS_two

set_option autoImplicit false

open scoped Classical

noncomputable section

p2m_open "ModularCurve P2MW.S_ModularCurve_B3_exists_variableChange_specialFibre_goodModel.ModularCurve WeierstrassCurve Polynomial"

namespace HahnSeries
p2m_export "HahnSeries" "support coeff_sub orderTop orderTop_mul algebraMap_apply' ofPowerSeries_C C_apply coeff_sum leadingCoeff_ne_zero orderTop_one orderTop_single_le coeff_eq_zero_of_lt_orderTop single orderTop_zero le_orderTop_iff_forall order powerSeriesAlgebra min_orderTop_le_orderTop_add coeff ofPowerSeries_X orderTop_add_eq_left order_eq_orderTop_of_ne_zero single_pow single_zero_one coeff_zero pow_add single_zero_intCast orderTop_single C map coeff_neg embDomain_notin_range orderTop_ne_top order_pow coeff_single_same ofPowerSeries_apply_coeff single_ne_zero orderTop_neg single_zero_natCast ofPowerSeries rec coeff_order_eq_zero leadingCoeff coeff_add coeff_single_of_ne ofPowerSeries_apply orderTop_le_of_coeff_ne_zero coeff_single single_mul_single coeff_mul_order_add_order order_mul_of_ne_zero hahnTwist coeff_hahnTwist hahnTwist_single order_hahnTwist MonoChar mem_monoChar_iff hahnTwistHom hahnTwistHom_apply monodromy fixes_single_one_of_mem_monodromy isAlgClosed_rat"
p2m_open "HahnSeries"

namespace ExtChar

variable (K : Type*) [Field K] [IsAlgClosed K]

@[reducible] def divisibleByIntAdditiveUnits : DivisibleBy (Additive Kˣ) ℤ :=
  divisibleByOfSMulRightSurj (Additive Kˣ) ℤ fun {n} hn a => by
    obtain ⟨k, rfl | rfl⟩ := Int.eq_nat_or_neg n
    · have hk : 0 < k := by omega
      obtain ⟨y, hy⟩ := IsAlgClosed.exists_pow_nat_eq ((a.toMul : Kˣ) : K) hk
      have hy0 : y ≠ 0 := fun h => (a.toMul).ne_zero (by rw [← hy, h, zero_pow hk.ne'])
      refine ⟨Additive.ofMul (Units.mk0 y hy0), ?_⟩
      apply Additive.toMul.injective
      rw [toMul_zsmul, toMul_ofMul, zpow_natCast]
      exact Units.ext (by rw [Units.val_pow_eq_pow_val, Units.val_mk0, hy])
    · have hk : 0 < k := by omega
      obtain ⟨y, hy⟩ := IsAlgClosed.exists_pow_nat_eq ((a.toMul⁻¹ : Kˣ) : K) hk
      have hy0 : y ≠ 0 := fun h => (a.toMul⁻¹).ne_zero (by rw [← hy, h, zero_pow hk.ne'])
      refine ⟨Additive.ofMul (Units.mk0 y hy0), ?_⟩
      apply Additive.toMul.injective
      rw [toMul_zsmul, toMul_ofMul, zpow_neg, zpow_natCast, ← inv_inv a.toMul]
      exact congrArg (·⁻¹) (Units.ext (by rw [Units.val_pow_eq_pow_val, Units.val_mk0, hy]))

variable {K}

private theorem exists_char_apply_eq (q : ℚ) (hq : q ≠ 0) (u : Kˣ) :
    ∃ χ : Multiplicative ℚ →* Kˣ, χ (Multiplicative.ofAdd q) = u := by

  let ε : ℤ ≃ₗ[ℤ] (ℤ ∙ q) := LinearEquiv.toSpanNonzeroSingleton ℤ ℚ q hq
  let g : (ℤ ∙ q) →ₗ[ℤ] Additive Kˣ :=
    (LinearMap.toSpanSingleton ℤ (Additive Kˣ) (Additive.ofMul u)).comp ε.symm.toLinearMap
  have hgq : g ⟨q, Submodule.mem_span_singleton_self q⟩ = Additive.ofMul u := by
    have h1 : ε.symm ⟨q, Submodule.mem_span_singleton_self q⟩ = 1 := by
      rw [LinearEquiv.symm_apply_eq]
      exact (LinearEquiv.toSpanNonzeroSingleton_one ℤ ℚ q hq).symm
    simp only [g, LinearMap.comp_apply, LinearEquiv.coe_toLinearMap, h1,
      LinearMap.toSpanSingleton_apply, one_smul]

  letI := divisibleByIntAdditiveUnits K
  obtain ⟨h, hh⟩ := (Module.Baer.of_divisible (Additive Kˣ)).extension_property (ℤ ∙ q).subtype
    (Submodule.subtype_injective _) g
  refine ⟨{ toFun := fun a => (h a.toAdd).toMul
            map_one' := by rw [toAdd_one, map_zero, toMul_zero]
            map_mul' := fun a b => by rw [toAdd_mul, map_add, toMul_add] }, ?_⟩
  show (h (Multiplicative.ofAdd q).toAdd).toMul = u
  rw [toAdd_ofAdd]
  have := LinearMap.congr_fun hh ⟨q, Submodule.mem_span_singleton_self q⟩
  rw [LinearMap.comp_apply, Submodule.subtype_apply] at this
  rw [this, hgq, toMul_ofMul]

end ExtChar

private theorem exists_mem_monodromy_single_eq (K : Type*) [Field K] [IsAlgClosed K] (e : ℕ) (he : 0 < e)
    (ζ : K) (hζ : ζ ^ e = 1) :
    ∃ m ∈ monodromy K,
      (m : HahnSeries ℚ K ≃ₐ[K] HahnSeries ℚ K) (single ((e : ℚ)⁻¹) (1 : K)) =
        single ((e : ℚ)⁻¹) ζ := by
  have hζ0 : ζ ≠ 0 := by
    rintro rfl
    rw [zero_pow he.ne'] at hζ
    exact zero_ne_one hζ
  have hq : ((e : ℚ)⁻¹) ≠ 0 := inv_ne_zero (by exact_mod_cast he.ne')
  obtain ⟨χ, hχ⟩ := ExtChar.exists_char_apply_eq ((e : ℚ)⁻¹) hq (Units.mk0 ζ hζ0)

  have hone : Multiplicative.ofAdd (1 : ℚ) = Multiplicative.ofAdd ((e : ℚ)⁻¹) ^ e := by
    rw [← ofAdd_nsmul, nsmul_eq_mul, mul_inv_cancel₀ (by exact_mod_cast he.ne' : (e : ℚ) ≠ 0)]
  have hmem : χ ∈ MonoChar K := by
    rw [mem_monoChar_iff, hone, map_pow, hχ]
    exact Units.ext (by rw [Units.val_pow_eq_pow_val, Units.val_mk0, hζ, Units.val_one])
  refine ⟨hahnTwistHom χ, Subgroup.mem_map_of_mem _ hmem, ?_⟩
  rw [hahnTwistHom_apply, hahnTwist_single, hχ, Units.val_mk0, mul_one]

end HahnSeries

namespace ModularCurve
p2m_export "ModularCurve" "CycSub SameOrbit"
namespace B3
p2m_export "ModularCurve.B3" "coeff_zero_mul_of_integral orderTop_pow_nonneg integralO mem_integralO resO resO_apply IntegralCoeffs specialFibre val_inv_sU scaleVC goodModel scaleVC_zero scaleVC_1728 scaleVC_of_ne goodModel_eq_nearCurve"
p2m_open "ModularCurve.B3 ModularCurve"

open ModularCurve.TatePoint

private theorem orderTop_nonneg_of_isRoot (P : Polynomial H)
    (hP : ∀ i, 0 ≤ (P.coeff i).orderTop) (hlead : P.leadingCoeff.orderTop = 0)
    {x : H} (hx : P.IsRoot x) : 0 ≤ x.orderTop := by
  by_contra hneg
  rw [not_le] at hneg
  have hx0 : x ≠ 0 := by
    rintro rfl
    rw [HahnSeries.orderTop_zero] at hneg
    exact not_top_lt hneg
  have hxneg : x.order < 0 := by
    rw [← HahnSeries.order_eq_orderTop_of_ne_zero hx0] at hneg
    exact_mod_cast hneg
  have hl0 : P.leadingCoeff ≠ 0 := by
    intro h
    rw [h, HahnSeries.orderTop_zero] at hlead
    exact ne_of_gt (WithTop.coe_lt_top (0 : ℚ)) hlead
  have hP0 : P ≠ 0 := Polynomial.leadingCoeff_ne_zero.mp hl0
  have han : P.coeff P.natDegree ≠ 0 := by
    rw [Polynomial.coeff_natDegree]; exact hl0
  have hxn : (x ^ P.natDegree : H) ≠ 0 := pow_ne_zero _ hx0
  have hordan : (P.coeff P.natDegree).order = 0 := by
    have h : ((P.coeff P.natDegree).order : WithTop ℚ) = 0 := by
      rw [HahnSeries.order_eq_orderTop_of_ne_zero han, Polynomial.coeff_natDegree, hlead]
    exact_mod_cast h
  have hordxn : (x ^ P.natDegree : H).order = P.natDegree • x.order :=
    HahnSeries.order_pow x P.natDegree

  have hleadterm :
      (P.coeff P.natDegree * x ^ P.natDegree : H).coeff (P.natDegree • x.order) ≠ 0 := by
    have key := HahnSeries.coeff_mul_order_add_order (P.coeff P.natDegree) (x ^ P.natDegree)
    rw [hordan, hordxn, zero_add] at key
    rw [key]
    exact mul_ne_zero (HahnSeries.leadingCoeff_ne_zero.mpr han)
      (HahnSeries.leadingCoeff_ne_zero.mpr hxn)

  have hlower : ∀ i ∈ Finset.range (P.natDegree + 1), i ≠ P.natDegree →
      (P.coeff i * x ^ i : H).coeff (P.natDegree • x.order) = 0 := by
    intro i hi hin
    have hilt : i < P.natDegree := lt_of_le_of_ne (Finset.mem_range_succ_iff.mp hi) hin
    rcases eq_or_ne (P.coeff i) 0 with h0 | h0
    · simp [h0]
    · apply HahnSeries.coeff_eq_zero_of_lt_orderTop
      have hxi : (x ^ i : H) ≠ 0 := pow_ne_zero _ hx0
      have hq : P.natDegree • x.order < i • x.order := by
        rw [nsmul_eq_mul, nsmul_eq_mul]
        exact mul_lt_mul_of_neg_right (by exact_mod_cast hilt) hxneg
      have h2 : ((i • x.order : ℚ) : WithTop ℚ) ≤ (P.coeff i * x ^ i : H).orderTop := by
        rw [HahnSeries.orderTop_mul]
        calc ((i • x.order : ℚ) : WithTop ℚ)
            = 0 + ((i • x.order : ℚ) : WithTop ℚ) := (zero_add _).symm
          _ ≤ (P.coeff i).orderTop + (x ^ i : H).orderTop := by
              refine add_le_add (hP i) ?_
              rw [← HahnSeries.order_eq_orderTop_of_ne_zero hxi, HahnSeries.order_pow]
      exact lt_of_lt_of_le (WithTop.coe_lt_coe.mpr hq) h2

  have heval : (P.eval x).coeff (P.natDegree • x.order) ≠ 0 := by
    rw [Polynomial.eval_eq_sum_range, HahnSeries.coeff_sum,
      Finset.sum_eq_single_of_mem P.natDegree (Finset.self_mem_range_succ P.natDegree) hlower]
    exact hleadterm
  rw [show P.eval x = 0 from hx] at heval
  simp only [HahnSeries.coeff_zero] at heval
  exact heval rfl

scoped instance instCharZeroH : CharZero H :=
  charZero_of_injective_algebraMap (algebraMap Qbar H).injective

local notation "ι" => (HahnSeries.ofPowerSeries ℚ Qbar)

theorem coeff_zero_ofPowerSeries (f : PowerSeries Qbar) :
    (ι f).coeff 0 = PowerSeries.constantCoeff f := by
  have h := HahnSeries.ofPowerSeries_apply_coeff (Γ := ℚ) f 0
  rw [Nat.cast_zero] at h
  rw [h, PowerSeries.coeff_zero_eq_constantCoeff_apply]

theorem coeff_ofPowerSeries_of_neg (f : PowerSeries Qbar) {q : ℚ} (hq : q < 0) :
    (ι f).coeff q = 0 := by
  rw [HahnSeries.ofPowerSeries_apply, HahnSeries.embDomain_notin_range]
  rintro ⟨n, hn⟩
  exact (not_le.mpr hq) (le_of_le_of_eq (Nat.cast_nonneg n) hn)

theorem orderTop_ofPowerSeries_nonneg (f : PowerSeries Qbar) : 0 ≤ (ι f).orderTop :=
  HahnSeries.le_orderTop_iff_forall.mpr fun _ hq =>
    coeff_ofPowerSeries_of_neg f (WithTop.coe_lt_zero.mp hq)

theorem orderTop_single_mul_ofPowerSeries (q : ℚ) (f : PowerSeries Qbar) :
    (q : WithTop ℚ) ≤ (HahnSeries.single q (1 : Qbar) * ι f).orderTop := by
  rw [HahnSeries.orderTop_mul, HahnSeries.orderTop_single one_ne_zero]
  exact le_add_of_nonneg_right (orderTop_ofPowerSeries_nonneg f)

theorem coeff_zero_single_mul_ofPowerSeries {q : ℚ} (hq : 0 < q) (f : PowerSeries Qbar) :
    (HahnSeries.single q (1 : Qbar) * ι f).coeff 0 = 0 :=
  HahnSeries.coeff_eq_zero_of_lt_orderTop
    (lt_of_lt_of_le (WithTop.coe_pos.mpr hq) (orderTop_single_mul_ofPowerSeries q f))

theorem map_ofJNe0Or1728 {R S : Type*} [CommRing R] [CommRing S] (f : R →+* S) (j : R) :
    (WeierstrassCurve.ofJNe0Or1728 j).map f = WeierstrassCurve.ofJNe0Or1728 (f j) := by
  simp only [WeierstrassCurve.ofJNe0Or1728, WeierstrassCurve.map, map_sub, map_ofNat, map_zero,
    map_mul, map_neg, map_pow]

theorem specialFibre_map_ofPowerSeries (W : WeierstrassCurve (PowerSeries Qbar)) :
    specialFibre (W.map ι) = W.map PowerSeries.constantCoeff := by
  simp only [specialFibre, WeierstrassCurve.map, coeff_zero_ofPowerSeries]

theorem integralCoeffs_map_ofPowerSeries (W : WeierstrassCurve (PowerSeries Qbar)) :
    IntegralCoeffs (W.map ι) := by
  unfold IntegralCoeffs
  exact ⟨orderTop_ofPowerSeries_nonneg _, orderTop_ofPowerSeries_nonneg _,
    orderTop_ofPowerSeries_nonneg _, orderTop_ofPowerSeries_nonneg _,
    orderTop_ofPowerSeries_nonneg _⟩

theorem orderTop_pow_eq_nsmul (x : H) (n : ℕ) : (x ^ n).orderTop = n • x.orderTop := by
  induction n with
  | zero => rw [pow_zero, HahnSeries.orderTop_one, zero_nsmul]
  | succ n ih => rw [pow_succ, HahnSeries.orderTop_mul, ih, succ_nsmul]

theorem coeff_one_jNear (j₀ : Qbar) : (jNear j₀).coeff 1 = 1 := by
  simp [jNear]

private theorem jNear_ne_zero (j₀ : Qbar) : jNear j₀ ≠ 0 := fun h => by
  simpa [h] using coeff_one_jNear j₀

private theorem jNear_ne_1728 (j₀ : Qbar) : jNear j₀ ≠ 1728 := fun h => by
  have h1 := coeff_one_jNear j₀
  have h2 : (1728 : H) = HahnSeries.C (1728 : Qbar) := (map_ofNat _ _).symm
  rw [h, h2, HahnSeries.C_apply, HahnSeries.coeff_single_of_ne one_ne_zero] at h1
  exact zero_ne_one h1

private theorem nearCurve_eq_ofJNe0Or1728 (j₀ : Qbar) :
    nearCurve j₀ = WeierstrassCurve.ofJNe0Or1728 (jNear j₀) :=
  WeierstrassCurve.ofJ_ne_0_ne_1728 (jNear j₀) (jNear_ne_zero j₀) (jNear_ne_1728 j₀)

theorem jNear_zero : jNear 0 = HahnSeries.single 1 1 := by
  simp only [jNear, map_zero, zero_add]

theorem jNear_sub_ofNat (j₀ : Qbar) : jNear j₀ - 1728 = jNear (j₀ - 1728) := by
  simp only [jNear, map_sub, map_ofNat]; ring

theorem orderTop_jNear_of_ne {j₀ : Qbar} (h : j₀ ≠ 0) : (jNear j₀).orderTop = 0 := by
  have h1 : (HahnSeries.C j₀ : H).orderTop = (0 : ℚ) := by
    rw [HahnSeries.C_apply, HahnSeries.orderTop_single h]
  have h2 : (HahnSeries.single (1 : ℚ) (1 : Qbar)).orderTop = (1 : ℚ) :=
    HahnSeries.orderTop_single one_ne_zero
  rw [jNear, HahnSeries.orderTop_add_eq_left
      (by rw [h1, h2]; exact WithTop.coe_lt_coe.mpr zero_lt_one), h1, WithTop.coe_zero]

theorem orderTop_jNear_zero : (jNear 0).orderTop = (1 : ℚ) := by
  rw [jNear_zero, HahnSeries.orderTop_single one_ne_zero]

theorem nearCurve_eq_map (j₀ : Qbar) :
    nearCurve j₀ =
      (WeierstrassCurve.ofJNe0Or1728 (PowerSeries.C j₀ + PowerSeries.X)).map ι := by
  rw [map_ofJNe0Or1728, map_add, HahnSeries.ofPowerSeries_C, HahnSeries.ofPowerSeries_X,
    nearCurve_eq_ofJNe0Or1728, jNear]

theorem integralCoeffs_nearCurve (j₀ : Qbar) : IntegralCoeffs (nearCurve j₀) := by
  rw [nearCurve_eq_map]; exact integralCoeffs_map_ofPowerSeries _

theorem specialFibre_nearCurve (j₀ : Qbar) :
    specialFibre (nearCurve j₀) = WeierstrassCurve.ofJNe0Or1728 j₀ := by
  rw [nearCurve_eq_map, specialFibre_map_ofPowerSeries, map_ofJNe0Or1728, map_add,
    PowerSeries.constantCoeff_C, PowerSeries.constantCoeff_X, add_zero]

theorem nearCurve_Δ (j₀ : Qbar) :
    (nearCurve j₀).Δ = jNear j₀ ^ 2 * jNear (j₀ - 1728) ^ 9 := by
  rw [nearCurve_eq_ofJNe0Or1728, WeierstrassCurve.ofJNe0Or1728_Δ, jNear_sub_ofNat]

private theorem nearCurve_delta_orderTop_generic (j₀ : Qbar) (h0 : j₀ ≠ 0) (h1728 : j₀ ≠ 1728) :
    (nearCurve j₀).Δ.orderTop = 0 := by
  rw [nearCurve_Δ, HahnSeries.orderTop_mul, orderTop_pow_eq_nsmul, orderTop_pow_eq_nsmul,
    orderTop_jNear_of_ne h0, orderTop_jNear_of_ne (sub_ne_zero.mpr h1728), nsmul_zero,
    nsmul_zero, add_zero]

private theorem nearCurve_delta_orderTop_zero : (nearCurve 0).Δ.orderTop = (2 : ℚ) := by
  rw [nearCurve_Δ, HahnSeries.orderTop_mul, orderTop_pow_eq_nsmul, orderTop_pow_eq_nsmul,
    orderTop_jNear_zero, zero_sub,
    orderTop_jNear_of_ne (neg_ne_zero.mpr (by norm_num : (1728 : Qbar) ≠ 0)), nsmul_zero,
    add_zero, ← WithTop.coe_nsmul]
  norm_num

private theorem nearCurve_delta_orderTop_1728 : (nearCurve 1728).Δ.orderTop = (9 : ℚ) := by
  rw [nearCurve_Δ, HahnSeries.orderTop_mul, orderTop_pow_eq_nsmul, orderTop_pow_eq_nsmul,
    orderTop_jNear_of_ne (by norm_num : (1728 : Qbar) ≠ 0), sub_self, orderTop_jNear_zero,
    nsmul_zero, zero_add, ← WithTop.coe_nsmul]
  norm_num

theorem specialFibre_nearCurve_generic (j₀ : Qbar) (h0 : j₀ ≠ 0) (h1728 : j₀ ≠ 1728) :
    specialFibre (nearCurve j₀) = WeierstrassCurve.ofJ j₀ := by
  rw [specialFibre_nearCurve, WeierstrassCurve.ofJ_ne_0_ne_1728 j₀ h0 h1728]

theorem goodModel_1728_eq : goodModel 1728 =
    ⟨HahnSeries.single (1 / 4 : ℚ) 1, 0, 0, HahnSeries.C (-36),
      -HahnSeries.single (1 / 2 : ℚ) 1⟩ := by
  have hA : jNear 1728 - 1728 = HahnSeries.single 1 1 := by
    rw [jNear_sub_ofNat, sub_self, jNear_zero]
  have h1 : HahnSeries.single (-(9 / 12 : ℚ)) (1 : Qbar) * HahnSeries.single 1 1 =
      HahnSeries.single (1 / 4 : ℚ) 1 := by
    rw [HahnSeries.single_mul_single, mul_one]; congr 1; norm_num
  have h4 : HahnSeries.single (-(9 / 12 : ℚ)) (1 : Qbar) ^ 4 * HahnSeries.single 1 1 ^ 3 = 1 := by
    rw [HahnSeries.single_pow, HahnSeries.single_pow, HahnSeries.single_mul_single,
      ← HahnSeries.single_zero_one]
    congr 1 <;> norm_num
  have h6 : HahnSeries.single (-(9 / 12 : ℚ)) (1 : Qbar) ^ 6 * HahnSeries.single 1 1 ^ 5 =
      HahnSeries.single (1 / 2 : ℚ) 1 := by
    rw [HahnSeries.single_pow, HahnSeries.single_pow, HahnSeries.single_mul_single]
    congr 1 <;> norm_num
  rw [goodModel, scaleVC_1728, nearCurve_eq_ofJNe0Or1728, variableChange_def]
  refine WeierstrassCurve.ext ?_ ?_ ?_ ?_ ?_
  · simp only [WeierstrassCurve.ofJNe0Or1728, hA, val_inv_sU]
    linear_combination h1
  · simp only [WeierstrassCurve.ofJNe0Or1728, hA, val_inv_sU]
    ring
  · simp only [WeierstrassCurve.ofJNe0Or1728, hA, val_inv_sU]
    ring
  · simp only [WeierstrassCurve.ofJNe0Or1728, hA, val_inv_sU, map_neg, map_ofNat]
    linear_combination (-36 : H) * h4
  · simp only [WeierstrassCurve.ofJNe0Or1728, hA, val_inv_sU]
    linear_combination (-1 : H) * h6

theorem goodModel_zero_eq : goodModel 0 =
    ⟨0, 0, 0,
      HahnSeries.single (1 / 3 : ℚ) 1 *
        ι (PowerSeries.C (-1 / 48 : Qbar) * (PowerSeries.X - PowerSeries.C 1728) ^ 3),
      ι (PowerSeries.C (1 / 864 : Qbar) * (PowerSeries.X - PowerSeries.C 1728) ^ 5)⟩ := by
  have hA : jNear 0 - 1728 = HahnSeries.single 1 1 - 1728 := by rw [jNear_zero]
  have h4 : HahnSeries.single (-(2 / 12 : ℚ)) (1 : Qbar) ^ 4 * HahnSeries.single 1 1 =
      HahnSeries.single (1 / 3 : ℚ) 1 := by
    rw [HahnSeries.single_pow, HahnSeries.single_mul_single]; congr 1 <;> norm_num
  have h6 : HahnSeries.single (-(2 / 12 : ℚ)) (1 : Qbar) ^ 6 * HahnSeries.single 1 1 = 1 := by
    rw [HahnSeries.single_pow, HahnSeries.single_mul_single, ← HahnSeries.single_zero_one]
    congr 1 <;> norm_num
  rw [goodModel, scaleVC_zero, nearCurve_eq_ofJNe0Or1728, variableChange_def]
  refine WeierstrassCurve.ext ?_ ?_ ?_ ?_ ?_
  · simp only [WeierstrassCurve.ofJNe0Or1728, val_inv_sU]
    ring
  · simp only [WeierstrassCurve.ofJNe0Or1728, hA]
    ring
  · simp only [WeierstrassCurve.ofJNe0Or1728, hA]
    ring
  · simp only [WeierstrassCurve.ofJNe0Or1728, hA, val_inv_sU, map_mul, map_pow, map_sub, map_neg,
      map_div₀, map_one, map_ofNat, HahnSeries.ofPowerSeries_C, HahnSeries.ofPowerSeries_X]
    linear_combination (-1 / 48 : H) * (HahnSeries.single (1 : ℚ) (1 : Qbar) - 1728) ^ 3 * h4
  · simp only [WeierstrassCurve.ofJNe0Or1728, hA, val_inv_sU, map_mul, map_pow, map_sub,
      map_div₀, map_one, map_ofNat, HahnSeries.ofPowerSeries_C, HahnSeries.ofPowerSeries_X]
    linear_combination (1 / 864 : H) * (HahnSeries.single (1 : ℚ) (1 : Qbar) - 1728) ^ 5 * h6

theorem specialFibre_goodModel_1728 : specialFibre (goodModel 1728) = ⟨0, 0, 0, -36, 0⟩ := by
  rw [goodModel_1728_eq]
  simp only [specialFibre, HahnSeries.coeff_zero, HahnSeries.coeff_neg, HahnSeries.C_apply,
    HahnSeries.coeff_single]
  norm_num

theorem specialFibre_goodModel_zero :
    specialFibre (goodModel 0) = ⟨0, 0, 0, 0, -(2 * 1728 ^ 4)⟩ := by
  rw [goodModel_zero_eq]
  simp only [specialFibre, coeff_zero_ofPowerSeries,
    coeff_zero_single_mul_ofPowerSeries (by norm_num : (0 : ℚ) < 1 / 3)]
  simp only [map_mul, map_pow, map_sub, PowerSeries.constantCoeff_C, PowerSeries.constantCoeff_X]
  norm_num

private theorem goodModel_zero_spec :
    IntegralCoeffs (goodModel 0) ∧ (goodModel 0).Δ.orderTop = 0 ∧
      ∃ _ : (specialFibre (goodModel 0)).IsElliptic, (specialFibre (goodModel 0)).j = 0 := by
  refine ⟨?_, ?_, ?_⟩
  · rw [goodModel_zero_eq]
    unfold IntegralCoeffs
    refine ⟨by simp, by simp, by simp, ?_, orderTop_ofPowerSeries_nonneg _⟩
    exact le_trans (WithTop.coe_nonneg.mpr (by norm_num)) (orderTop_single_mul_ofPowerSeries _ _)
  · rw [goodModel, scaleVC_zero, variableChange_Δ, HahnSeries.orderTop_mul,
      nearCurve_delta_orderTop_zero]
    simp only [val_inv_sU, HahnSeries.single_pow, one_pow]
    rw [HahnSeries.orderTop_single one_ne_zero, ← WithTop.coe_add, WithTop.coe_eq_zero]
    norm_num
  · rw [specialFibre_goodModel_zero]
    haveI hE : (⟨0, 0, 0, 0, -(2 * 1728 ^ 4)⟩ : WeierstrassCurve Qbar).IsElliptic := by
      rw [WeierstrassCurve.isElliptic_iff, isUnit_iff_ne_zero]
      simp only [WeierstrassCurve.Δ, WeierstrassCurve.b₂, WeierstrassCurve.b₄,
        WeierstrassCurve.b₆, WeierstrassCurve.b₈]
      norm_num
    refine ⟨hE, WeierstrassCurve.j_eq_zero _ ?_⟩
    simp only [WeierstrassCurve.c₄, WeierstrassCurve.b₂, WeierstrassCurve.b₄]
    norm_num

private theorem goodModel_1728_spec :
    IntegralCoeffs (goodModel 1728) ∧ (goodModel 1728).Δ.orderTop = 0 ∧
      ∃ _ : (specialFibre (goodModel 1728)).IsElliptic,
        (specialFibre (goodModel 1728)).j = 1728 := by
  refine ⟨?_, ?_, ?_⟩
  · rw [goodModel_1728_eq]
    unfold IntegralCoeffs
    refine ⟨le_trans (WithTop.coe_nonneg.mpr (by norm_num)) HahnSeries.orderTop_single_le,
      by simp, by simp, ?_, ?_⟩
    · rw [HahnSeries.C_apply]; exact HahnSeries.orderTop_single_le
    · rw [HahnSeries.orderTop_neg]
      exact le_trans (WithTop.coe_nonneg.mpr (by norm_num)) HahnSeries.orderTop_single_le
  · rw [goodModel, scaleVC_1728, variableChange_Δ, HahnSeries.orderTop_mul,
      nearCurve_delta_orderTop_1728]
    simp only [val_inv_sU, HahnSeries.single_pow, one_pow]
    rw [HahnSeries.orderTop_single one_ne_zero, ← WithTop.coe_add, WithTop.coe_eq_zero]
    norm_num
  · rw [specialFibre_goodModel_1728]
    haveI hE : (⟨0, 0, 0, -36, 0⟩ : WeierstrassCurve Qbar).IsElliptic := by
      rw [WeierstrassCurve.isElliptic_iff, isUnit_iff_ne_zero]
      simp only [WeierstrassCurve.Δ, WeierstrassCurve.b₂, WeierstrassCurve.b₄,
        WeierstrassCurve.b₆, WeierstrassCurve.b₈]
      norm_num
    refine ⟨hE, ?_⟩
    rw [WeierstrassCurve.j, Units.inv_mul_eq_iff_eq_mul, WeierstrassCurve.coe_Δ']
    simp only [WeierstrassCurve.c₄, WeierstrassCurve.Δ, WeierstrassCurve.b₂, WeierstrassCurve.b₄,
      WeierstrassCurve.b₆, WeierstrassCurve.b₈]
    norm_num

private theorem goodModel_generic_spec (j₀ : Qbar) (h0 : j₀ ≠ 0) (h1728 : j₀ ≠ 1728) :
    IntegralCoeffs (goodModel j₀) ∧ (goodModel j₀).Δ.orderTop = 0 ∧
      specialFibre (goodModel j₀) = WeierstrassCurve.ofJ j₀ := by
  rw [goodModel_eq_nearCurve h0 h1728]
  exact ⟨integralCoeffs_nearCurve j₀, nearCurve_delta_orderTop_generic j₀ h0 h1728,
    specialFibre_nearCurve_generic j₀ h0 h1728⟩

open WeierstrassCurve in

theorem eval_ΨSq_eq_zero_of_nsmul_some_eq_zero {F : Type*} [Field F] [DecidableEq F]
    (W : WeierstrassCurve F) {x y : F} (h : W.toAffine.Nonsingular x y)
    {d : ℕ} (htor : d • (Affine.Point.some x y h : W.toAffine.Point) = 0) :
    (W.ΨSq d).eval x = 0 := by
  by_contra hne
  have hψ : (W.ψ (d : ℤ)).evalEval x y ≠ 0 := fun h0 => hne <| by
    rw [← WeierstrassCurve.Affine.evalEval_psi_sq W h.1 (d : ℤ), h0, zero_pow two_ne_zero]
  obtain ⟨y', h', heq⟩ := WeierstrassCurve.Affine.Point.zsmul_some_eq_some_div W h hψ
  rw [natCast_zsmul, htor] at heq
  exact (WeierstrassCurve.Affine.Point.some_ne_zero h') heq.symm

theorem orderTop_intCast {n : ℤ} (hn : n ≠ 0) : (n : H).orderTop = 0 := by
  rw [← HahnSeries.single_zero_intCast]
  exact HahnSeries.orderTop_single (Int.cast_ne_zero.mpr hn)

theorem orderTop_leadingCoeff_ΨSq_eq_zero (W : WeierstrassCurve H) {n : ℤ} (hn : (n : H) ≠ 0) :
    (W.ΨSq n).leadingCoeff.orderTop = 0 := by
  have hn' : n ≠ 0 := fun h0 => hn (by rw [h0]; exact Int.cast_zero)
  rw [W.leadingCoeff_ΨSq hn, sq, HahnSeries.orderTop_mul, orderTop_intCast hn', add_zero]

def liftToIntegralO (W : WeierstrassCurve H) (hW : IntegralCoeffs W) :
    WeierstrassCurve integralO :=
  ⟨⟨W.a₁, mem_integralO.mpr hW.1⟩,
   ⟨W.a₂, mem_integralO.mpr hW.2.1⟩,
   ⟨W.a₃, mem_integralO.mpr hW.2.2.1⟩,
   ⟨W.a₄, mem_integralO.mpr hW.2.2.2.1⟩,
   ⟨W.a₆, mem_integralO.mpr hW.2.2.2.2⟩⟩

theorem map_liftToIntegralO (W : WeierstrassCurve H) (hW : IntegralCoeffs W) :
    (liftToIntegralO W hW).map integralO.subtype = W := by
  rfl

theorem orderTop_coeff_ΨSq_nonneg (W : WeierstrassCurve H) (hW : IntegralCoeffs W) (n : ℤ)
    (k : ℕ) : 0 ≤ ((W.ΨSq n).coeff k).orderTop := by
  rw [← map_liftToIntegralO W hW, WeierstrassCurve.map_ΨSq, Polynomial.coeff_map]
  exact mem_integralO.mp (((liftToIntegralO W hW).ΨSq n).coeff k).property

theorem natCast_H_ne_zero {n : ℕ} (hn : n ≠ 0) : (n : H) ≠ 0 := by
  rw [← HahnSeries.single_zero_natCast]
  exact HahnSeries.single_ne_zero (Nat.cast_ne_zero.mpr hn)

private theorem torsion_coords_integral (W : WeierstrassCurve H) [W.IsElliptic]
    (hW : IntegralCoeffs W) (hΔ : W.Δ.orderTop = 0) {x y : H}
    (h : W.toAffine.Nonsingular x y) {n : ℕ} (hn : n ≠ 0)
    (htor : n • (WeierstrassCurve.Affine.Point.some x y h : W.toAffine.Point) = 0) :
    0 ≤ x.orderTop ∧ 0 ≤ y.orderTop := by
  have _ := hΔ

  have hnH : ((n : ℤ) : H) ≠ 0 := by exact_mod_cast natCast_H_ne_zero hn
  have hroot_x : (W.ΨSq (n : ℤ)).IsRoot x := by
    rw [Polynomial.IsRoot]
    exact_mod_cast eval_ΨSq_eq_zero_of_nsmul_some_eq_zero W h htor
  have hx : 0 ≤ x.orderTop :=
    orderTop_nonneg_of_isRoot (W.ΨSq (n : ℤ))
      (orderTop_coeff_ΨSq_nonneg W hW (n : ℤ))
      (orderTop_leadingCoeff_ΨSq_eq_zero W hnH)
      hroot_x
  refine ⟨hx, ?_⟩

  let Q : Polynomial H := W.toAffine.polynomial.map (Polynomial.evalRingHom x)
  have hQmonic : Q.Monic := W.toAffine.monic_polynomial.map _
  have hQroot : Q.IsRoot y := by
    rw [show Q.IsRoot y ↔ Q.eval y = 0 from Iff.rfl, Polynomial.map_evalRingHom_eval]
    exact h.1
  have hQlead : Q.leadingCoeff.orderTop = 0 := by
    rw [hQmonic.leadingCoeff]; exact HahnSeries.orderTop_one
  have hQcoeff : ∀ i, 0 ≤ (Q.coeff i).orderTop := by
    intro i

    let x' : integralO := ⟨x, mem_integralO.mpr hx⟩
    have hx'val : integralO.subtype x' = x := rfl
    have key : Q.coeff i =
        integralO.subtype
          (((liftToIntegralO W hW).toAffine.polynomial.map (Polynomial.evalRingHom x')).coeff i) := by
      simp only [Q, Polynomial.coeff_map, Polynomial.coe_evalRingHom]
      rw [← Polynomial.eval₂_hom (f := integralO.subtype), ← Polynomial.eval_map]
      congr 1
      rw [← Polynomial.coe_mapRingHom, ← Polynomial.coeff_map,
        ← WeierstrassCurve.Affine.map_polynomial]
      rfl
    rw [key]
    exact mem_integralO.mp
      (((liftToIntegralO W hW).toAffine.polynomial.map (Polynomial.evalRingHom x')).coeff i).property
  exact orderTop_nonneg_of_isRoot Q hQcoeff hQlead hQroot

section E3

theorem orderTop_mul_nonneg {u v : H} (hu : 0 ≤ u.orderTop) (hv : 0 ≤ v.orderTop) :
    0 ≤ (u * v).orderTop := by
  rw [HahnSeries.orderTop_mul]; exact add_nonneg hu hv

theorem orderTop_add_nonneg {u v : H} (hu : 0 ≤ u.orderTop) (hv : 0 ≤ v.orderTop) :
    0 ≤ (u + v).orderTop :=
  le_trans (le_min hu hv) HahnSeries.min_orderTop_le_orderTop_add

theorem orderTop_neg_nonneg {u : H} (hu : 0 ≤ u.orderTop) : 0 ≤ (-u).orderTop := by
  rw [HahnSeries.orderTop_neg]; exact hu

theorem orderTop_sub_nonneg {u v : H} (hu : 0 ≤ u.orderTop) (hv : 0 ≤ v.orderTop) :
    0 ≤ (u - v).orderTop := by
  rw [sub_eq_add_neg]; exact orderTop_add_nonneg hu (orderTop_neg_nonneg hv)

theorem order_div (u v : H) (hu : u ≠ 0) (hv : v ≠ 0) :
    (u / v).order = u.order - v.order := by
  have huv : u / v ≠ 0 := div_ne_zero hu hv
  have h := HahnSeries.order_mul_of_ne_zero (x := u / v) (y := v)
    (mul_ne_zero (HahnSeries.leadingCoeff_ne_zero.mpr huv)
      (HahnSeries.leadingCoeff_ne_zero.mpr hv))
  rw [div_mul_cancel₀ u hv] at h
  linarith [h]

theorem order_pos_of_coeff_zero_eq_zero {u : H} (hu : u ≠ 0) (hint : 0 ≤ u.orderTop)
    (h0 : u.coeff 0 = 0) : 0 < u.order := by
  have hne : u.order ≠ 0 := fun h =>
    hu (HahnSeries.coeff_order_eq_zero.mp (by rw [h]; exact h0))
  have hge : 0 ≤ u.order := by
    rw [← HahnSeries.order_eq_orderTop_of_ne_zero hu] at hint
    exact_mod_cast hint
  exact lt_of_le_of_ne hge (Ne.symm hne)

theorem order_eq_zero_of_coeff_zero_ne_zero {u : H} (hint : 0 ≤ u.orderTop)
    (h0 : u.coeff 0 ≠ 0) : u.order = 0 ∧ u ≠ 0 := by
  have hu : u ≠ 0 := fun h => h0 (by rw [h]; exact HahnSeries.coeff_zero)
  refine ⟨?_, hu⟩
  have hle : u.orderTop ≤ ((0 : ℚ) : WithTop ℚ) := HahnSeries.orderTop_le_of_coeff_ne_zero h0
  have heq : u.orderTop = 0 := le_antisymm (by exact_mod_cast hle) hint
  have := (HahnSeries.order_eq_orderTop_of_ne_zero hu).trans heq
  exact_mod_cast this

theorem coeff_zero_div_of_unit {u v : H} (hu : 0 ≤ u.orderTop) (hv : 0 ≤ v.orderTop)
    (hv0 : v.coeff 0 ≠ 0) :
    0 ≤ (u / v).orderTop ∧ (u / v).coeff 0 = u.coeff 0 / v.coeff 0 := by
  obtain ⟨hvord, hvne⟩ := order_eq_zero_of_coeff_zero_ne_zero hv hv0
  rcases eq_or_ne u 0 with rfl | hu0
  · simp [HahnSeries.orderTop_zero, HahnSeries.coeff_zero]
  · have hdiv0 : u / v ≠ 0 := div_ne_zero hu0 hvne
    have hordu : 0 ≤ u.order := by
      rw [← HahnSeries.order_eq_orderTop_of_ne_zero hu0] at hu
      exact_mod_cast hu
    have hint : 0 ≤ (u / v).orderTop := by
      rw [← HahnSeries.order_eq_orderTop_of_ne_zero hdiv0]
      have : (u / v).order = u.order := by rw [order_div u v hu0 hvne, hvord, sub_zero]
      rw [this]
      exact_mod_cast hordu
    refine ⟨hint, ?_⟩
    have hmul := coeff_zero_mul_of_integral hint hv
    rw [div_mul_cancel₀ u hvne] at hmul
    rw [hmul, mul_div_cancel_right₀ _ hv0]

theorem specialFibre_Δ (W : WeierstrassCurve H) (hW : IntegralCoeffs W) :
    (specialFibre W).Δ = W.Δ.coeff 0 := by
  obtain ⟨h₁, h₂, h₃, h₄, h₆⟩ := hW
  let W₀ : WeierstrassCurve integralO :=
    ⟨⟨W.a₁, h₁⟩, ⟨W.a₂, h₂⟩, ⟨W.a₃, h₃⟩, ⟨W.a₄, h₄⟩, ⟨W.a₆, h₆⟩⟩
  have hres : W₀.map resO = specialFibre W := rfl
  have hsub : W₀.map integralO.subtype = W := rfl
  have e₁ : (specialFibre W).Δ = resO W₀.Δ := by
    rw [← hres, WeierstrassCurve.map_Δ]
  have e₂ : ((W₀.Δ : integralO) : H) = W.Δ := by
    conv_rhs => rw [← hsub, WeierstrassCurve.map_Δ]
    rfl
  rw [e₁, resO_apply, e₂]

private theorem isElliptic_specialFibre (W : WeierstrassCurve H) (hW : IntegralCoeffs W)
    (hΔ : W.Δ.orderTop = 0) : (specialFibre W).IsElliptic := by
  have hΔne : W.Δ ≠ 0 := HahnSeries.orderTop_ne_top.mp (by rw [hΔ]; simp)
  have hord : W.Δ.order = 0 := by
    have := (HahnSeries.order_eq_orderTop_of_ne_zero hΔne).trans hΔ
    exact_mod_cast this
  have hne : (specialFibre W).Δ ≠ 0 := by
    rw [specialFibre_Δ W hW, ← hord]
    exact fun h0 => hΔne (HahnSeries.coeff_order_eq_zero.mp h0)
  exact ⟨isUnit_iff_ne_zero.mpr hne⟩

theorem equation_specialFibre (W : WeierstrassCurve H) (hW : IntegralCoeffs W) {x y : H}
    (hx : 0 ≤ x.orderTop) (hy : 0 ≤ y.orderTop) (h : W.toAffine.Equation x y) :
    (specialFibre W).toAffine.Equation (x.coeff 0) (y.coeff 0) := by
  rw [WeierstrassCurve.Affine.equation_iff] at h ⊢
  obtain ⟨h₁, h₂, h₃, h₄, h₆⟩ := hW
  let A₁ : integralO := ⟨W.a₁, h₁⟩
  let A₂ : integralO := ⟨W.a₂, h₂⟩
  let A₃ : integralO := ⟨W.a₃, h₃⟩
  let A₄ : integralO := ⟨W.a₄, h₄⟩
  let A₆ : integralO := ⟨W.a₆, h₆⟩
  let X : integralO := ⟨x, hx⟩
  let Y : integralO := ⟨y, hy⟩
  have h₀ : Y ^ 2 + A₁ * X * Y + A₃ * Y = X ^ 3 + A₂ * X ^ 2 + A₄ * X + A₆ := by
    apply Subtype.coe_injective
    push_cast
    exact h
  have e := congrArg resO h₀
  simp only [map_add, map_mul, map_pow] at e
  exact e

theorem nonsingular_specialFibre (W : WeierstrassCurve H) (hW : IntegralCoeffs W)
    (hΔ : W.Δ.orderTop = 0) {x y : H} (hx : 0 ≤ x.orderTop) (hy : 0 ≤ y.orderTop)
    (h : W.toAffine.Nonsingular x y) :
    (specialFibre W).toAffine.Nonsingular (x.coeff 0) (y.coeff 0) := by
  haveI := isElliptic_specialFibre W hW hΔ
  rw [← WeierstrassCurve.Affine.equation_iff_nonsingular]
  exact equation_specialFibre W hW hx hy h.1

def redPoint (W : WeierstrassCurve H) (hW : IntegralCoeffs W) (hΔ : W.Δ.orderTop = 0) :
    W.toAffine.Point → (specialFibre W).toAffine.Point
  | .zero => 0
  | .some x y h =>
    if hxy : 0 ≤ x.orderTop ∧ 0 ≤ y.orderTop then
      WeierstrassCurve.Affine.Point.some (x.coeff 0) (y.coeff 0)
        (nonsingular_specialFibre W hW hΔ hxy.1 hxy.2 h)
    else 0

@[scoped simp] theorem redPoint_zero (W : WeierstrassCurve H) (hW : IntegralCoeffs W)
    (hΔ : W.Δ.orderTop = 0) : redPoint W hW hΔ 0 = 0 := rfl

theorem redPoint_some (W : WeierstrassCurve H) (hW : IntegralCoeffs W)
    (hΔ : W.Δ.orderTop = 0) {x y : H} (hx : 0 ≤ x.orderTop) (hy : 0 ≤ y.orderTop)
    (h : W.toAffine.Nonsingular x y) :
    redPoint W hW hΔ (WeierstrassCurve.Affine.Point.some x y h) =
      WeierstrassCurve.Affine.Point.some (x.coeff 0) (y.coeff 0)
        (nonsingular_specialFibre W hW hΔ hx hy h) := by
  simp only [redPoint, dif_pos (And.intro hx hy)]

theorem orderTop_addX_neg (W : WeierstrassCurve H) (hW : IntegralCoeffs W)
    {x₁ x₂ ℓ : H} (hx₁ : 0 ≤ x₁.orderTop) (hx₂ : 0 ≤ x₂.orderTop) (hℓ : ℓ.orderTop < 0) :
    (W.toAffine.addX x₁ x₂ ℓ).orderTop < 0 := by
  have hℓ0 : ℓ ≠ 0 := HahnSeries.orderTop_ne_top.mp (ne_of_lt (lt_of_lt_of_le hℓ le_top))
  set q : ℚ := ℓ.order with hqdef
  have hcoe : ℓ.orderTop = ((q : ℚ) : WithTop ℚ) :=
    (HahnSeries.order_eq_orderTop_of_ne_zero hℓ0).symm
  have hqneg : q < 0 := by rw [hcoe] at hℓ; exact_mod_cast hℓ
  have hsq : (ℓ ^ 2).orderTop = ((q + q : ℚ) : WithTop ℚ) := by
    rw [pow_two, HahnSeries.orderTop_mul, hcoe]
    norm_cast
  have hqq : ((q + q : ℚ) : WithTop ℚ) < ((q : ℚ) : WithTop ℚ) := by
    exact_mod_cast (by linarith : q + q < q)
  have hq0 : ((q : ℚ) : WithTop ℚ) < 0 := by exact_mod_cast hqneg

  have hba : ((q : ℚ) : WithTop ℚ) ≤ (W.a₁ * ℓ).orderTop := by
    rw [HahnSeries.orderTop_mul, hcoe]
    calc ((q : ℚ) : WithTop ℚ) = 0 + ((q : ℚ) : WithTop ℚ) := (zero_add _).symm
      _ ≤ W.a₁.orderTop + ((q : ℚ) : WithTop ℚ) := add_le_add hW.1 le_rfl
  have step₁ : (ℓ ^ 2 + W.a₁ * ℓ).orderTop = ((q + q : ℚ) : WithTop ℚ) := by
    rw [HahnSeries.orderTop_add_eq_left (by rw [hsq]; exact lt_of_lt_of_le hqq hba), hsq]
  have hstep : ∀ (u v : H), u.orderTop = ((q + q : ℚ) : WithTop ℚ) → 0 ≤ v.orderTop →
      (u - v).orderTop = ((q + q : ℚ) : WithTop ℚ) := by
    intro u v hu hv
    rw [sub_eq_add_neg, HahnSeries.orderTop_add_eq_left
      (by rw [hu, HahnSeries.orderTop_neg]
          exact lt_of_lt_of_le (lt_of_lt_of_le hqq (le_of_lt hq0)) hv), hu]
  have step₂ := hstep _ W.a₂ step₁ hW.2.1
  have step₃ := hstep _ x₁ step₂ hx₁
  have step₄ := hstep _ x₂ step₃ hx₂
  show (ℓ ^ 2 + W.a₁ * ℓ - W.a₂ - x₁ - x₂).orderTop < 0
  rw [step₄]
  exact lt_trans hqq hq0

theorem orderTop_negY_nonneg (W : WeierstrassCurve H) (hW : IntegralCoeffs W) {x y : H}
    (hx : 0 ≤ x.orderTop) (hy : 0 ≤ y.orderTop) : 0 ≤ (W.toAffine.negY x y).orderTop :=
  orderTop_sub_nonneg (orderTop_sub_nonneg (orderTop_neg_nonneg hy)
    (orderTop_mul_nonneg hW.1 hx)) hW.2.2.1

theorem coeff_zero_negY (W : WeierstrassCurve H) (hW : IntegralCoeffs W) {x y : H}
    (hx : 0 ≤ x.orderTop) :
    (W.toAffine.negY x y).coeff 0 =
      (specialFibre W).toAffine.negY (x.coeff 0) (y.coeff 0) := by
  show (-y - W.a₁ * x - W.a₃).coeff 0 =
    -(y.coeff 0) - W.a₁.coeff 0 * x.coeff 0 - W.a₃.coeff 0
  rw [HahnSeries.coeff_sub, HahnSeries.coeff_sub, HahnSeries.coeff_neg,
    coeff_zero_mul_of_integral hW.1 hx]

theorem chord_cross_identity (W : WeierstrassCurve H) {x₁ y₁ x₂ y₂ : H}
    (e₁ : W.toAffine.Equation x₁ y₁) (e₂ : W.toAffine.Equation x₂ y₂) :
    (y₁ - y₂) * (y₁ + y₂ + W.a₁ * x₁ + W.a₃) =
      (x₁ - x₂) * (x₁ ^ 2 + x₁ * x₂ + x₂ ^ 2 + W.a₂ * (x₁ + x₂) + W.a₄ - W.a₁ * y₂) := by
  rw [WeierstrassCurve.Affine.equation_iff] at e₁ e₂
  linear_combination e₁ - e₂

theorem lift_tangentNum (W : WeierstrassCurve H) (hW : IntegralCoeffs W) {x y : H}
    (hx : 0 ≤ x.orderTop) (hy : 0 ≤ y.orderTop) :
    0 ≤ (3 * x ^ 2 + 2 * W.a₂ * x + W.a₄ - W.a₁ * y).orderTop ∧
      (3 * x ^ 2 + 2 * W.a₂ * x + W.a₄ - W.a₁ * y).coeff 0 =
        3 * (x.coeff 0) ^ 2 + 2 * W.a₂.coeff 0 * x.coeff 0 + W.a₄.coeff 0
          - W.a₁.coeff 0 * y.coeff 0 := by
  obtain ⟨h₁, h₂, h₃, h₄, h₆⟩ := hW
  have hval : 3 * x ^ 2 + 2 * W.a₂ * x + W.a₄ - W.a₁ * y =
      ((3 * ⟨x, hx⟩ ^ 2 + 2 * ⟨W.a₂, h₂⟩ * ⟨x, hx⟩ + ⟨W.a₄, h₄⟩
        - ⟨W.a₁, h₁⟩ * ⟨y, hy⟩ : integralO) : H) := by
    push_cast
    rfl
  constructor
  · rw [hval]
    exact mem_integralO.mp (SetLike.coe_mem _)
  · rw [hval, ← resO_apply]
    simp only [map_sub, map_add, map_mul, map_pow, map_ofNat, resO_apply]

theorem lift_chordNum (W : WeierstrassCurve H) (hW : IntegralCoeffs W) {x₁ x₂ y₂ : H}
    (hx₁ : 0 ≤ x₁.orderTop) (hx₂ : 0 ≤ x₂.orderTop) (hy₂ : 0 ≤ y₂.orderTop) :
    0 ≤ (x₁ ^ 2 + x₁ * x₂ + x₂ ^ 2 + W.a₂ * (x₁ + x₂) + W.a₄ - W.a₁ * y₂).orderTop ∧
      (x₁ ^ 2 + x₁ * x₂ + x₂ ^ 2 + W.a₂ * (x₁ + x₂) + W.a₄ - W.a₁ * y₂).coeff 0 =
        (x₁.coeff 0) ^ 2 + x₁.coeff 0 * x₂.coeff 0 + (x₂.coeff 0) ^ 2
          + W.a₂.coeff 0 * (x₁.coeff 0 + x₂.coeff 0) + W.a₄.coeff 0
          - W.a₁.coeff 0 * y₂.coeff 0 := by
  obtain ⟨h₁, h₂, h₃, h₄, h₆⟩ := hW
  have hval : x₁ ^ 2 + x₁ * x₂ + x₂ ^ 2 + W.a₂ * (x₁ + x₂) + W.a₄ - W.a₁ * y₂ =
      ((⟨x₁, hx₁⟩ ^ 2 + ⟨x₁, hx₁⟩ * ⟨x₂, hx₂⟩ + ⟨x₂, hx₂⟩ ^ 2
        + ⟨W.a₂, h₂⟩ * (⟨x₁, hx₁⟩ + ⟨x₂, hx₂⟩) + ⟨W.a₄, h₄⟩
        - ⟨W.a₁, h₁⟩ * ⟨y₂, hy₂⟩ : integralO) : H) := by
    push_cast
    rfl
  constructor
  · rw [hval]
    exact mem_integralO.mp (SetLike.coe_mem _)
  · rw [hval, ← resO_apply]
    simp only [map_sub, map_add, map_mul, map_pow, resO_apply]

theorem lift_chordDen (W : WeierstrassCurve H) (hW : IntegralCoeffs W) {x₁ y₁ y₂ : H}
    (hx₁ : 0 ≤ x₁.orderTop) (hy₁ : 0 ≤ y₁.orderTop) (hy₂ : 0 ≤ y₂.orderTop) :
    0 ≤ (y₁ + y₂ + W.a₁ * x₁ + W.a₃).orderTop ∧
      (y₁ + y₂ + W.a₁ * x₁ + W.a₃).coeff 0 =
        y₁.coeff 0 + y₂.coeff 0 + W.a₁.coeff 0 * x₁.coeff 0 + W.a₃.coeff 0 := by
  obtain ⟨h₁, h₂, h₃, h₄, h₆⟩ := hW
  have hval : y₁ + y₂ + W.a₁ * x₁ + W.a₃ =
      ((⟨y₁, hy₁⟩ + ⟨y₂, hy₂⟩ + ⟨W.a₁, h₁⟩ * ⟨x₁, hx₁⟩ + ⟨W.a₃, h₃⟩ : integralO) : H) := by
    push_cast
    rfl
  constructor
  · rw [hval]
    exact mem_integralO.mp (SetLike.coe_mem _)
  · rw [hval, ← resO_apply]
    simp only [map_add, map_mul, resO_apply]

theorem lift_addX (W : WeierstrassCurve H) (hW : IntegralCoeffs W) {x₁ x₂ ℓ : H}
    (hx₁ : 0 ≤ x₁.orderTop) (hx₂ : 0 ≤ x₂.orderTop) (hℓ : 0 ≤ ℓ.orderTop) :
    0 ≤ (W.toAffine.addX x₁ x₂ ℓ).orderTop ∧
      (W.toAffine.addX x₁ x₂ ℓ).coeff 0 =
        (specialFibre W).toAffine.addX (x₁.coeff 0) (x₂.coeff 0) (ℓ.coeff 0) := by
  obtain ⟨h₁, h₂, h₃, h₄, h₆⟩ := hW
  have hval : W.toAffine.addX x₁ x₂ ℓ =
      ((⟨ℓ, hℓ⟩ ^ 2 + ⟨W.a₁, h₁⟩ * ⟨ℓ, hℓ⟩ - ⟨W.a₂, h₂⟩ - ⟨x₁, hx₁⟩
        - ⟨x₂, hx₂⟩ : integralO) : H) := by
    show ℓ ^ 2 + W.a₁ * ℓ - W.a₂ - x₁ - x₂ = _
    push_cast
    rfl
  constructor
  · rw [hval]
    exact mem_integralO.mp (SetLike.coe_mem _)
  · rw [hval, ← resO_apply]
    show _ = (ℓ.coeff 0) ^ 2 + W.a₁.coeff 0 * (ℓ.coeff 0) - W.a₂.coeff 0
      - x₁.coeff 0 - x₂.coeff 0
    simp only [map_sub, map_add, map_mul, map_pow, resO_apply]

theorem orderTop_slope_neg_of_bar_vertical (W : WeierstrassCurve H) (hW : IntegralCoeffs W)
    (hΔ : W.Δ.orderTop = 0) {x₁ y₁ x₂ y₂ : H}
    (h₁ : W.toAffine.Nonsingular x₁ y₁) (h₂ : W.toAffine.Nonsingular x₂ y₂)
    (hx₁ : 0 ≤ x₁.orderTop) (hy₁ : 0 ≤ y₁.orderTop)
    (hx₂ : 0 ≤ x₂.orderTop) (hy₂ : 0 ≤ y₂.orderTop)
    (hv : ¬(x₁ = x₂ ∧ y₁ = W.toAffine.negY x₂ y₂))
    (hvbx : x₁.coeff 0 = x₂.coeff 0)
    (hvby : y₁.coeff 0 = (specialFibre W).toAffine.negY (x₂.coeff 0) (y₂.coeff 0)) :
    (W.toAffine.slope x₁ x₂ y₁ y₂).orderTop < 0 := by
  have hb1 := nonsingular_specialFibre W hW hΔ hx₁ hy₁ h₁
  have hvby' : y₁.coeff 0 = -(y₂.coeff 0) - W.a₁.coeff 0 * x₂.coeff 0 - W.a₃.coeff 0 := hvby
  by_cases hx12 : x₁ = x₂
  ·
    have hy12 : y₁ ≠ W.toAffine.negY x₂ y₂ := fun h => hv ⟨hx12, h⟩
    have hy21 : y₁ = y₂ := WeierstrassCurve.Affine.Y_eq_of_Y_ne h₁.1 h₂.1 hx12 hy12
    have hy21c : y₁.coeff 0 = y₂.coeff 0 := by rw [hy21]
    rw [WeierstrassCurve.Affine.slope_of_Y_ne hx12 hy12]
    have hdead : 2 * y₁.coeff 0 + W.a₁.coeff 0 * x₁.coeff 0 + W.a₃.coeff 0 = 0 := by
      linear_combination hvby' + hy21c + W.a₁.coeff 0 * hvbx
    obtain ⟨hNint, hNcoeff⟩ := lift_tangentNum W hW hx₁ hy₁
    have hNbar : (3 * x₁ ^ 2 + 2 * W.a₂ * x₁ + W.a₄ - W.a₁ * y₁).coeff 0 ≠ 0 := by
      obtain ⟨-, hdisj⟩ := (WeierstrassCurve.Affine.nonsingular_iff' _ _).mp hb1
      rcases hdisj with hA | hB
      · have hA' : W.a₁.coeff 0 * y₁.coeff 0
            - (3 * (x₁.coeff 0) ^ 2 + 2 * W.a₂.coeff 0 * x₁.coeff 0 + W.a₄.coeff 0) ≠ 0 := hA
        rw [hNcoeff]
        intro h0
        exact hA' (by linear_combination -h0)
      · have hB' : 2 * y₁.coeff 0 + W.a₁.coeff 0 * x₁.coeff 0 + W.a₃.coeff 0 ≠ 0 := hB
        exact absurd hdead hB'
    have hNne : 3 * x₁ ^ 2 + 2 * W.a₂ * x₁ + W.a₄ - W.a₁ * y₁ ≠ 0 :=
      fun h => hNbar (by rw [h]; exact HahnSeries.coeff_zero)
    obtain ⟨hNord, -⟩ := order_eq_zero_of_coeff_zero_ne_zero hNint hNbar
    have hdne : y₁ - W.toAffine.negY x₁ y₁ ≠ 0 :=
      sub_ne_zero.mpr fun h => hy12 (by rw [← hx12, ← hy21]; exact h)
    have hdint : 0 ≤ (y₁ - W.toAffine.negY x₁ y₁).orderTop :=
      orderTop_sub_nonneg hy₁ (orderTop_negY_nonneg W hW hx₁ hy₁)
    have hdbar : (y₁ - W.toAffine.negY x₁ y₁).coeff 0 = 0 := by
      rw [HahnSeries.coeff_sub, coeff_zero_negY W hW hx₁]
      show y₁.coeff 0 - (-(y₁.coeff 0) - W.a₁.coeff 0 * x₁.coeff 0 - W.a₃.coeff 0) = 0
      linear_combination hdead
    have hdpos : 0 < (y₁ - W.toAffine.negY x₁ y₁).order :=
      order_pos_of_coeff_zero_eq_zero hdne hdint hdbar
    have hQne : (3 * x₁ ^ 2 + 2 * W.a₂ * x₁ + W.a₄ - W.a₁ * y₁)
        / (y₁ - W.toAffine.negY x₁ y₁) ≠ 0 := div_ne_zero hNne hdne
    rw [← HahnSeries.order_eq_orderTop_of_ne_zero hQne,
      order_div _ _ hNne hdne, hNord]
    exact_mod_cast (by linarith : (0 : ℚ) - (y₁ - W.toAffine.negY x₁ y₁).order < 0)
  ·
    rw [WeierstrassCurve.Affine.slope_of_X_ne hx12]
    have hsubne : x₁ - x₂ ≠ 0 := sub_ne_zero.mpr hx12
    have hsubint : 0 ≤ (x₁ - x₂).orderTop := orderTop_sub_nonneg hx₁ hx₂
    have hsubbar : (x₁ - x₂).coeff 0 = 0 := by
      rw [HahnSeries.coeff_sub, sub_eq_zero]; exact hvbx
    have hsubpos : 0 < (x₁ - x₂).order :=
      order_pos_of_coeff_zero_eq_zero hsubne hsubint hsubbar
    by_cases hyb : y₁.coeff 0 = y₂.coeff 0
    ·
      obtain ⟨hDint, hDcoeff⟩ := lift_chordDen W hW hx₁ hy₁ hy₂
      obtain ⟨hNint, hNcoeff⟩ := lift_chordNum W hW hx₁ hx₂ hy₂
      have hdead : 2 * y₁.coeff 0 + W.a₁.coeff 0 * x₁.coeff 0 + W.a₃.coeff 0 = 0 := by
        linear_combination hvby' + hyb + W.a₁.coeff 0 * hvbx
      have hNbar : (x₁ ^ 2 + x₁ * x₂ + x₂ ^ 2 + W.a₂ * (x₁ + x₂) + W.a₄
          - W.a₁ * y₂).coeff 0 ≠ 0 := by
        obtain ⟨-, hdisj⟩ := (WeierstrassCurve.Affine.nonsingular_iff' _ _).mp hb1
        rcases hdisj with hA | hB
        · have hA' : W.a₁.coeff 0 * y₁.coeff 0
              - (3 * (x₁.coeff 0) ^ 2 + 2 * W.a₂.coeff 0 * x₁.coeff 0 + W.a₄.coeff 0) ≠ 0 := hA
          rw [hNcoeff]
          intro h0
          exact hA' (by linear_combination -h0 + W.a₁.coeff 0 * hyb
            - (2 * x₁.coeff 0 + x₂.coeff 0 + W.a₂.coeff 0) * hvbx)
        · have hB' : 2 * y₁.coeff 0 + W.a₁.coeff 0 * x₁.coeff 0 + W.a₃.coeff 0 ≠ 0 := hB
          exact absurd hdead hB'
      have hNne : x₁ ^ 2 + x₁ * x₂ + x₂ ^ 2 + W.a₂ * (x₁ + x₂) + W.a₄ - W.a₁ * y₂ ≠ 0 :=
        fun h => hNbar (by rw [h]; exact HahnSeries.coeff_zero)
      obtain ⟨hNord, -⟩ := order_eq_zero_of_coeff_zero_ne_zero hNint hNbar
      have hDbar : (y₁ + y₂ + W.a₁ * x₁ + W.a₃).coeff 0 = 0 := by
        rw [hDcoeff]
        linear_combination hdead - hyb
      have hDne : y₁ + y₂ + W.a₁ * x₁ + W.a₃ ≠ 0 := by
        intro h0
        have hKEY := chord_cross_identity W h₁.1 h₂.1
        rw [h0, mul_zero] at hKEY
        exact hNne ((mul_eq_zero.mp hKEY.symm).resolve_left hsubne)
      have hDpos : 0 < (y₁ + y₂ + W.a₁ * x₁ + W.a₃).order :=
        order_pos_of_coeff_zero_eq_zero hDne hDint hDbar
      have hℓeq : (y₁ - y₂) / (x₁ - x₂) =
          (x₁ ^ 2 + x₁ * x₂ + x₂ ^ 2 + W.a₂ * (x₁ + x₂) + W.a₄ - W.a₁ * y₂)
            / (y₁ + y₂ + W.a₁ * x₁ + W.a₃) := by
        rw [div_eq_div_iff hsubne hDne]
        linear_combination chord_cross_identity W h₁.1 h₂.1
      rw [hℓeq]
      have hQne : (x₁ ^ 2 + x₁ * x₂ + x₂ ^ 2 + W.a₂ * (x₁ + x₂) + W.a₄ - W.a₁ * y₂)
          / (y₁ + y₂ + W.a₁ * x₁ + W.a₃) ≠ 0 := div_ne_zero hNne hDne
      rw [← HahnSeries.order_eq_orderTop_of_ne_zero hQne,
        order_div _ _ hNne hDne, hNord]
      exact_mod_cast (by linarith : (0 : ℚ) - (y₁ + y₂ + W.a₁ * x₁ + W.a₃).order < 0)
    ·
      have hnbar : (y₁ - y₂).coeff 0 ≠ 0 := by
        rw [HahnSeries.coeff_sub]; exact sub_ne_zero.mpr hyb
      have hnne : y₁ - y₂ ≠ 0 := fun h => hnbar (by rw [h]; exact HahnSeries.coeff_zero)
      obtain ⟨hnord, -⟩ :=
        order_eq_zero_of_coeff_zero_ne_zero (orderTop_sub_nonneg hy₁ hy₂) hnbar
      have hQne : (y₁ - y₂) / (x₁ - x₂) ≠ 0 := div_ne_zero hnne hsubne
      rw [← HahnSeries.order_eq_orderTop_of_ne_zero hQne,
        order_div _ _ hnne hsubne, hnord]
      exact_mod_cast (by linarith : (0 : ℚ) - (x₁ - x₂).order < 0)

theorem slope_lift (W : WeierstrassCurve H) (hW : IntegralCoeffs W) (hΔ : W.Δ.orderTop = 0)
    {x₁ y₁ x₂ y₂ : H}
    (h₁ : W.toAffine.Nonsingular x₁ y₁) (h₂ : W.toAffine.Nonsingular x₂ y₂)
    (hx₁ : 0 ≤ x₁.orderTop) (hy₁ : 0 ≤ y₁.orderTop)
    (hx₂ : 0 ≤ x₂.orderTop) (hy₂ : 0 ≤ y₂.orderTop)
    (hvb : ¬(x₁.coeff 0 = x₂.coeff 0 ∧
      y₁.coeff 0 = (specialFibre W).toAffine.negY (x₂.coeff 0) (y₂.coeff 0))) :
    0 ≤ (W.toAffine.slope x₁ x₂ y₁ y₂).orderTop ∧
      (W.toAffine.slope x₁ x₂ y₁ y₂).coeff 0 =
        (specialFibre W).toAffine.slope (x₁.coeff 0) (x₂.coeff 0)
          (y₁.coeff 0) (y₂.coeff 0) := by
  have hb1 := nonsingular_specialFibre W hW hΔ hx₁ hy₁ h₁
  have hb2 := nonsingular_specialFibre W hW hΔ hx₂ hy₂ h₂
  by_cases hxb : x₁.coeff 0 = x₂.coeff 0
  ·
    have hyb : y₁.coeff 0 ≠ (specialFibre W).toAffine.negY (x₂.coeff 0) (y₂.coeff 0) :=
      fun h => hvb ⟨hxb, h⟩
    have hfs := WeierstrassCurve.Affine.slope_of_Y_ne hxb hyb
    have hy21c : y₁.coeff 0 = y₂.coeff 0 :=
      WeierstrassCurve.Affine.Y_eq_of_Y_ne hb1.1 hb2.1 hxb hyb
    have hdbarne : y₁.coeff 0
        - (specialFibre W).toAffine.negY (x₁.coeff 0) (y₁.coeff 0) ≠ 0 :=
      sub_ne_zero.mpr fun h => hyb (by rw [← hxb, ← hy21c]; exact h)
    by_cases hx12 : x₁ = x₂
    ·
      have hyne : y₁ ≠ W.toAffine.negY x₂ y₂ := by
        intro h
        exact hyb (by rw [h, coeff_zero_negY W hW hx₂])
      rw [WeierstrassCurve.Affine.slope_of_Y_ne hx12 hyne, hfs]
      obtain ⟨hNint, hNcoeff⟩ := lift_tangentNum W hW hx₁ hy₁
      have hdint : 0 ≤ (y₁ - W.toAffine.negY x₁ y₁).orderTop :=
        orderTop_sub_nonneg hy₁ (orderTop_negY_nonneg W hW hx₁ hy₁)
      have hdbar : (y₁ - W.toAffine.negY x₁ y₁).coeff 0 =
          y₁.coeff 0 - (specialFibre W).toAffine.negY (x₁.coeff 0) (y₁.coeff 0) := by
        rw [HahnSeries.coeff_sub, coeff_zero_negY W hW hx₁]
      obtain ⟨hint, hcoeff⟩ := coeff_zero_div_of_unit hNint hdint (by rw [hdbar]; exact hdbarne)
      refine ⟨hint, ?_⟩
      rw [hcoeff, hNcoeff, hdbar]
      rfl
    ·
      obtain ⟨hDint, hDcoeff⟩ := lift_chordDen W hW hx₁ hy₁ hy₂
      obtain ⟨hNint, hNcoeff⟩ := lift_chordNum W hW hx₁ hx₂ hy₂
      have hsubne : x₁ - x₂ ≠ 0 := sub_ne_zero.mpr hx12
      have hDbarne : (y₁ + y₂ + W.a₁ * x₁ + W.a₃).coeff 0 ≠ 0 := by
        rw [hDcoeff]
        intro h0
        apply hyb
        show y₁.coeff 0 = -(y₂.coeff 0) - W.a₁.coeff 0 * x₂.coeff 0 - W.a₃.coeff 0
        linear_combination h0 - W.a₁.coeff 0 * hxb
      have hDne : y₁ + y₂ + W.a₁ * x₁ + W.a₃ ≠ 0 :=
        fun h => hDbarne (by rw [h]; exact HahnSeries.coeff_zero)
      have hℓeq : W.toAffine.slope x₁ x₂ y₁ y₂ =
          (x₁ ^ 2 + x₁ * x₂ + x₂ ^ 2 + W.a₂ * (x₁ + x₂) + W.a₄ - W.a₁ * y₂)
            / (y₁ + y₂ + W.a₁ * x₁ + W.a₃) := by
        rw [WeierstrassCurve.Affine.slope_of_X_ne hx12, div_eq_div_iff hsubne hDne]
        linear_combination chord_cross_identity W h₁.1 h₂.1
      rw [hℓeq, hfs]
      obtain ⟨hint, hcoeff⟩ := coeff_zero_div_of_unit hNint hDint hDbarne
      refine ⟨hint, ?_⟩
      rw [hcoeff, hNcoeff, hDcoeff]
      show _ = (3 * (x₁.coeff 0) ^ 2 + 2 * W.a₂.coeff 0 * (x₁.coeff 0) + W.a₄.coeff 0
          - W.a₁.coeff 0 * (y₁.coeff 0)) /
        (y₁.coeff 0 - (-(y₁.coeff 0) - W.a₁.coeff 0 * (x₁.coeff 0) - W.a₃.coeff 0))
      congr 1
      · linear_combination (-(2 * x₁.coeff 0 + x₂.coeff 0 + W.a₂.coeff 0)) * hxb
          + W.a₁.coeff 0 * hy21c
      · linear_combination hy21c.symm
  ·
    have hx12 : x₁ ≠ x₂ := fun h => hxb (by rw [h])
    rw [WeierstrassCurve.Affine.slope_of_X_ne hx12,
      WeierstrassCurve.Affine.slope_of_X_ne hxb]
    have hsubbar : (x₁ - x₂).coeff 0 ≠ 0 := by
      rw [HahnSeries.coeff_sub]; exact sub_ne_zero.mpr hxb
    obtain ⟨hint, hcoeff⟩ := coeff_zero_div_of_unit (orderTop_sub_nonneg hy₁ hy₂)
      (orderTop_sub_nonneg hx₁ hx₂) hsubbar
    refine ⟨hint, ?_⟩
    rw [hcoeff, HahnSeries.coeff_sub, HahnSeries.coeff_sub]

theorem some_point_ext {V : WeierstrassCurve.Affine Qbar} {x y x' y' : Qbar}
    {h : V.Nonsingular x y} {h' : V.Nonsingular x' y'} (hx : x = x') (hy : y = y') :
    WeierstrassCurve.Affine.Point.some x y h = WeierstrassCurve.Affine.Point.some x' y' h' := by
  subst hx; subst hy; rfl

theorem redPoint_add (W : WeierstrassCurve H) [W.IsElliptic] (hW : IntegralCoeffs W)
    (hΔ : W.Δ.orderTop = 0) {n : ℕ} (hn : n ≠ 0) {P Q : W.toAffine.Point}
    (hP : n • P = 0) (hQ : n • Q = 0) :
    redPoint W hW hΔ (P + Q) = redPoint W hW hΔ P + redPoint W hW hΔ Q := by
  cases P with
  | zero =>
    show redPoint W hW hΔ (0 + Q) = redPoint W hW hΔ 0 + redPoint W hW hΔ Q
    rw [zero_add, redPoint_zero, zero_add]
  | some x₁ y₁ h₁ =>
    cases Q with
    | zero =>
      show redPoint W hW hΔ (WeierstrassCurve.Affine.Point.some x₁ y₁ h₁ + 0) =
        redPoint W hW hΔ (WeierstrassCurve.Affine.Point.some x₁ y₁ h₁) + redPoint W hW hΔ 0
      rw [add_zero, redPoint_zero, add_zero]
    | some x₂ y₂ h₂ =>
      obtain ⟨hx₁, hy₁⟩ := torsion_coords_integral W hW hΔ h₁ hn hP
      obtain ⟨hx₂, hy₂⟩ := torsion_coords_integral W hW hΔ h₂ hn hQ
      by_cases hv : x₁ = x₂ ∧ y₁ = W.toAffine.negY x₂ y₂
      · rw [WeierstrassCurve.Affine.Point.add_of_Y_eq hv.1 hv.2, redPoint_zero,
          redPoint_some W hW hΔ hx₁ hy₁ h₁, redPoint_some W hW hΔ hx₂ hy₂ h₂]
        exact (WeierstrassCurve.Affine.Point.add_of_Y_eq (by rw [hv.1])
          (by rw [hv.2, coeff_zero_negY W hW hx₂])).symm
      · have htor₃ : n • (WeierstrassCurve.Affine.Point.some x₁ y₁ h₁
            + WeierstrassCurve.Affine.Point.some x₂ y₂ h₂) = 0 := by
          rw [nsmul_add, hP, hQ, add_zero]
        rw [WeierstrassCurve.Affine.Point.add_some hv] at htor₃ ⊢
        by_cases hvb : x₁.coeff 0 = x₂.coeff 0 ∧
            y₁.coeff 0 = (specialFibre W).toAffine.negY (x₂.coeff 0) (y₂.coeff 0)
        · exact absurd (torsion_coords_integral W hW hΔ _ hn htor₃).1
            (not_le.mpr (orderTop_addX_neg W hW hx₁ hx₂
              (orderTop_slope_neg_of_bar_vertical W hW hΔ h₁ h₂ hx₁ hy₁ hx₂ hy₂
                hv hvb.1 hvb.2)))
        · obtain ⟨hsint, hscoeff⟩ := slope_lift W hW hΔ h₁ h₂ hx₁ hy₁ hx₂ hy₂ hvb
          obtain ⟨hXint, hXcoeff⟩ := lift_addX W hW hx₁ hx₂ hsint
          have hnAYint : 0 ≤ (W.toAffine.negAddY x₁ x₂ y₁
              (W.toAffine.slope x₁ x₂ y₁ y₂)).orderTop := by
            show 0 ≤ (W.toAffine.slope x₁ x₂ y₁ y₂
              * (W.toAffine.addX x₁ x₂ (W.toAffine.slope x₁ x₂ y₁ y₂) - x₁) + y₁).orderTop
            exact orderTop_add_nonneg
              (orderTop_mul_nonneg hsint (orderTop_sub_nonneg hXint hx₁)) hy₁
          have hnAYcoeff : (W.toAffine.negAddY x₁ x₂ y₁
              (W.toAffine.slope x₁ x₂ y₁ y₂)).coeff 0 =
              (specialFibre W).toAffine.negAddY (x₁.coeff 0) (x₂.coeff 0) (y₁.coeff 0)
                ((W.toAffine.slope x₁ x₂ y₁ y₂).coeff 0) := by
            show (W.toAffine.slope x₁ x₂ y₁ y₂
              * (W.toAffine.addX x₁ x₂ (W.toAffine.slope x₁ x₂ y₁ y₂) - x₁) + y₁).coeff 0 = _
            rw [HahnSeries.coeff_add,
              coeff_zero_mul_of_integral hsint (orderTop_sub_nonneg hXint hx₁),
              HahnSeries.coeff_sub, hXcoeff]
            rfl
          have hYint : 0 ≤ (W.toAffine.addY x₁ x₂ y₁
              (W.toAffine.slope x₁ x₂ y₁ y₂)).orderTop :=
            orderTop_negY_nonneg W hW hXint hnAYint
          have hYcoeff : (W.toAffine.addY x₁ x₂ y₁
              (W.toAffine.slope x₁ x₂ y₁ y₂)).coeff 0 =
              (specialFibre W).toAffine.addY (x₁.coeff 0) (x₂.coeff 0) (y₁.coeff 0)
                ((W.toAffine.slope x₁ x₂ y₁ y₂).coeff 0) := by
            show (W.toAffine.negY (W.toAffine.addX x₁ x₂ (W.toAffine.slope x₁ x₂ y₁ y₂))
              (W.toAffine.negAddY x₁ x₂ y₁ (W.toAffine.slope x₁ x₂ y₁ y₂))).coeff 0 = _
            rw [coeff_zero_negY W hW hXint, hXcoeff, hnAYcoeff]
            rfl
          rw [redPoint_some W hW hΔ hXint hYint _,
            redPoint_some W hW hΔ hx₁ hy₁ h₁, redPoint_some W hW hΔ hx₂ hy₂ h₂,
            WeierstrassCurve.Affine.Point.add_some hvb]
          exact some_point_ext (by rw [hXcoeff, hscoeff]) (by rw [hYcoeff, hscoeff])

private theorem exists_torsionBy_reduction_addEquiv (W : WeierstrassCurve H) [W.IsElliptic]
    (hW : IntegralCoeffs W) (hΔ : W.Δ.orderTop = 0) [(specialFibre W).IsElliptic]
    (p : ℕ) [Fact p.Prime] :
    ∃ e : Submodule.torsionBy ℤ W.toAffine.Point (p : ℤ) ≃+
        Submodule.torsionBy ℤ (specialFibre W).toAffine.Point (p : ℤ),
      ∀ (P : Submodule.torsionBy ℤ W.toAffine.Point (p : ℤ)) (x y : H)
        (h : W.toAffine.Nonsingular x y),
        (P : W.toAffine.Point) = WeierstrassCurve.Affine.Point.some x y h →
          ∃ h₀ : (specialFibre W).toAffine.Nonsingular (x.coeff 0) (y.coeff 0),
            ((e P : Submodule.torsionBy ℤ (specialFibre W).toAffine.Point (p : ℤ)) :
                (specialFibre W).toAffine.Point) =
              WeierstrassCurve.Affine.Point.some (x.coeff 0) (y.coeff 0) h₀ := by
  have hpprime : p.Prime := Fact.out
  have hp : p ≠ 0 := hpprime.ne_zero

  have hmem : ∀ P : Submodule.torsionBy ℤ W.toAffine.Point (p : ℤ),
      p • (P : W.toAffine.Point) = 0 := fun P => by
    have h := (Submodule.mem_torsionBy_iff _ _).mp P.2
    rwa [natCast_zsmul] at h

  have key : ∀ (P : Submodule.torsionBy ℤ W.toAffine.Point (p : ℤ)) (k : ℕ),
      redPoint W hW hΔ (k • (P : W.toAffine.Point)) =
        k • redPoint W hW hΔ (P : W.toAffine.Point) := by
    intro P k
    induction k with
    | zero => rw [zero_nsmul, zero_nsmul, redPoint_zero]
    | succ k ih =>
      have hkP : p • (k • (P : W.toAffine.Point)) = 0 := by
        rw [← mul_nsmul, mul_comm, mul_nsmul, hmem P]
        simp
      rw [succ_nsmul, succ_nsmul, redPoint_add W hW hΔ hp hkP (hmem P), ih]
  have hred : ∀ P : Submodule.torsionBy ℤ W.toAffine.Point (p : ℤ),
      redPoint W hW hΔ (P : W.toAffine.Point) ∈
        Submodule.torsionBy ℤ (specialFibre W).toAffine.Point (p : ℤ) := fun P => by
    rw [Submodule.mem_torsionBy_iff, natCast_zsmul, ← key P p, hmem P, redPoint_zero]

  let f : Submodule.torsionBy ℤ W.toAffine.Point (p : ℤ) →+
      Submodule.torsionBy ℤ (specialFibre W).toAffine.Point (p : ℤ) :=
    AddMonoidHom.mk'
      (fun P => ⟨redPoint W hW hΔ (P : W.toAffine.Point), hred P⟩)
      (fun P Q => by
        apply Subtype.ext
        show redPoint W hW hΔ ((P : W.toAffine.Point) + (Q : W.toAffine.Point)) = _
        exact redPoint_add W hW hΔ hp (hmem P) (hmem Q))

  have hinj : Function.Injective f := by
    rw [injective_iff_map_eq_zero]
    intro P hP0
    have h0 : redPoint W hW hΔ (P : W.toAffine.Point) = 0 := congrArg Subtype.val hP0
    apply Subtype.ext
    show (P : W.toAffine.Point) = 0
    cases hPv : (P : W.toAffine.Point) with
    | zero => rfl
    | some x y hxy =>
      rw [hPv] at h0
      have htor := hmem P
      rw [hPv] at htor
      obtain ⟨hx, hy⟩ := torsion_coords_integral W hW hΔ hxy hp htor
      rw [redPoint_some W hW hΔ hx hy] at h0
      exact absurd h0 (WeierstrassCurve.Affine.Point.some_ne_zero _)

  haveI : IsAlgClosed H := HahnSeries.isAlgClosed_rat
  have hne : ∀ m : ℕ, m ≠ 0 → (m : H) ≠ 0 := fun m hm => by
    rw [(map_natCast (HahnSeries.C : Qbar →+* H) m).symm]
    show HahnSeries.single (0 : ℚ) ((m : ℕ) : Qbar) ≠ 0
    exact HahnSeries.single_ne_zero (Nat.cast_ne_zero.mpr hm)
  have h2H : (2 : H) ≠ 0 := by exact_mod_cast hne 2 (by norm_num)
  have hcard₁ : Nat.card (Submodule.torsionBy ℤ W.toAffine.Point (p : ℤ)) = p ^ 2 :=
    WeierstrassCurve.card_torsionBy_eq_sq_of_isAlgClosed W (hne p hp) h2H
  have hcard₂ :
      Nat.card (Submodule.torsionBy ℤ (specialFibre W).toAffine.Point (p : ℤ)) = p ^ 2 :=
    WeierstrassCurve.card_torsionBy_eq_sq_of_isAlgClosed (specialFibre W)
      (Nat.cast_ne_zero.mpr hp) (by norm_num)
  haveI : Finite (Submodule.torsionBy ℤ (specialFibre W).toAffine.Point (p : ℤ)) :=
    Nat.finite_of_card_ne_zero (by rw [hcard₂]; exact pow_ne_zero 2 hp)
  have hbij : Function.Bijective f :=
    (Nat.bijective_iff_injective_and_card f).mpr ⟨hinj, by rw [hcard₁, hcard₂]⟩
  refine ⟨AddEquiv.ofBijective f hbij, ?_⟩

  intro P x y h hPv
  have htor := hmem P
  rw [hPv] at htor
  obtain ⟨hx, hy⟩ := torsion_coords_integral W hW hΔ h hp htor
  refine ⟨nonsingular_specialFibre W hW hΔ hx hy h, ?_⟩
  show redPoint W hW hΔ (P : W.toAffine.Point) = _
  rw [hPv, redPoint_some W hW hΔ hx hy h]

end E3

universe u

def CycOf (A : Type u) [AddGroup A] (N : ℕ) : Type u :=
  {G : AddSubgroup A // ∃ g : A, addOrderOf g = N ∧ G = AddSubgroup.zmultiples g}

def cycOfCongr {A B : Type*} [AddCommGroup A] [AddCommGroup B] (e : A ≃+ B) (N : ℕ) :
    CycOf A N ≃ CycOf B N where
  toFun G := ⟨G.1.map (e : A →+ B), by
    obtain ⟨g, hg, hG⟩ := G.2
    exact ⟨(e : A →+ B) g, by rw [AddMonoidHom.coe_coe, AddEquiv.addOrderOf_eq, hg],
      by rw [hG, AddMonoidHom.map_zmultiples]⟩⟩
  invFun G := ⟨G.1.map (e.symm : B →+ A), by
    obtain ⟨g, hg, hG⟩ := G.2
    exact ⟨(e.symm : B →+ A) g, by rw [AddMonoidHom.coe_coe, AddEquiv.addOrderOf_eq, hg],
      by rw [hG, AddMonoidHom.map_zmultiples]⟩⟩
  left_inv G := Subtype.ext ((AddSubgroup.map_symm_eq_iff_map_eq (K := G.1)).mpr rfl)
  right_inv G := Subtype.ext ((AddSubgroup.map_symm_eq_iff_map_eq (K := G.1) (e := e.symm)).mpr rfl)

@[scoped simp] theorem cycOfCongr_apply_coe {A B : Type*} [AddCommGroup A] [AddCommGroup B] (e : A ≃+ B)
    (N : ℕ) (G : CycOf A N) : (cycOfCongr e N G).1 = G.1.map (e : A →+ B) := rfl

theorem mem_torsionBy_of_addOrderOf_eq {A : Type*} [AddCommGroup A] {N : ℕ} {g : A}
    (hg : addOrderOf g = N) : g ∈ Submodule.torsionBy ℤ A N := by
  rw [Submodule.mem_torsionBy_iff, natCast_zsmul, ← hg, addOrderOf_nsmul_eq_zero]

theorem comap_subtype_zmultiples {A : Type*} [AddCommGroup A] (S : Submodule ℤ A) {x : A}
    (hx : x ∈ S) :
    (AddSubgroup.zmultiples x).comap S.subtype.toAddMonoidHom = AddSubgroup.zmultiples ⟨x, hx⟩ := by
  rw [show AddSubgroup.zmultiples x =
      (AddSubgroup.zmultiples (⟨x, hx⟩ : S)).map S.subtype.toAddMonoidHom from
        (AddMonoidHom.map_zmultiples S.subtype.toAddMonoidHom ⟨x, hx⟩).symm,
    AddSubgroup.comap_map_eq_self_of_injective (Submodule.injective_subtype S)]

def cycOfTorsionBy (A : Type*) [AddCommGroup A] (N : ℕ) :
    CycOf A N ≃ CycOf (Submodule.torsionBy ℤ A N) N where
  toFun G := ⟨G.1.comap (Submodule.torsionBy ℤ A N).subtype.toAddMonoidHom, by
    obtain ⟨g, hg, hG⟩ := G.2
    refine ⟨⟨g, mem_torsionBy_of_addOrderOf_eq hg⟩, ?_, by rw [hG, comap_subtype_zmultiples]⟩
    rw [← addOrderOf_injective (Submodule.torsionBy ℤ A N).subtype.toAddMonoidHom
      (Submodule.injective_subtype _) ⟨g, mem_torsionBy_of_addOrderOf_eq hg⟩]
    exact hg⟩
  invFun G := ⟨G.1.map (Submodule.torsionBy ℤ A N).subtype.toAddMonoidHom, by
    obtain ⟨g, hg, hG⟩ := G.2
    exact ⟨(Submodule.torsionBy ℤ A N).subtype.toAddMonoidHom g,
      by rw [addOrderOf_injective _ (Submodule.injective_subtype _), hg],
      by rw [hG, AddMonoidHom.map_zmultiples]⟩⟩
  left_inv G := by
    apply Subtype.ext
    obtain ⟨g, hg, hG⟩ := G.2
    show (G.1.comap _).map _ = G.1
    apply AddSubgroup.map_comap_eq_self
    rw [hG, AddSubgroup.zmultiples_le]
    exact AddMonoidHom.mem_range.mpr ⟨⟨g, mem_torsionBy_of_addOrderOf_eq hg⟩, rfl⟩
  right_inv G :=
    Subtype.ext (AddSubgroup.comap_map_eq_self_of_injective (Submodule.injective_subtype _) _)

@[scoped simp] theorem cycOfTorsionBy_apply_coe (A : Type*) [AddCommGroup A] (N : ℕ) (G : CycOf A N) :
    (cycOfTorsionBy A N G).1 = G.1.comap (Submodule.torsionBy ℤ A N).subtype.toAddMonoidHom := rfl

@[scoped simp] theorem cycOfTorsionBy_symm_apply_coe (A : Type*) [AddCommGroup A] (N : ℕ)
    (G : CycOf (Submodule.torsionBy ℤ A N) N) :
    ((cycOfTorsionBy A N).symm G).1 = G.1.map (Submodule.torsionBy ℤ A N).subtype.toAddMonoidHom :=
  rfl

def vcAddEquiv {K : Type*} [Field K] [DecidableEq K] (C : VariableChange K)
    (W : WeierstrassCurve K) :
    W.toAffine.Point ≃+ (C • W).toAffine.Point :=
  AddEquiv.mk' (WeierstrassCurve.Affine.Point.variableChangeEquiv C W.toAffine).symm
    (WeierstrassCurve.Affine.Point.vcInvFun_add C W.toAffine)

@[scoped simp] theorem vcAddEquiv_apply {K : Type*} [Field K] [DecidableEq K] (C : VariableChange K)
    (W : WeierstrassCurve K) (P : W.toAffine.Point) :
    vcAddEquiv C W P = WeierstrassCurve.Affine.Point.vcInvFun C W.toAffine P := rfl

def pointAddEquivOfEq {K : Type*} [Field K] [DecidableEq K] {W V : WeierstrassCurve K} (h : W = V) :
    W.toAffine.Point ≃+ V.toAffine.Point := by
  subst h; exact AddEquiv.refl _

@[scoped simp] theorem pointAddEquivOfEq_rfl {K : Type*} [Field K] [DecidableEq K]
    (W : WeierstrassCurve K) :
    pointAddEquivOfEq (rfl : W = W) = AddEquiv.refl _ := rfl

scoped instance instIsElliptic_goodModel (j₀ : Qbar) : (goodModel j₀).IsElliptic := by
  unfold goodModel; infer_instance

private scoped instance isElliptic_specialFibre_goodModel (j₀ : Qbar) :
    (specialFibre (goodModel j₀)).IsElliptic := by
  by_cases h0 : j₀ = 0
  · subst h0; obtain ⟨hE, -⟩ := goodModel_zero_spec.2.2; exact hE
  · by_cases h1728 : j₀ = 1728
    · subst h1728; obtain ⟨hE, -⟩ := goodModel_1728_spec.2.2; exact hE
    · rw [(goodModel_generic_spec j₀ h0 h1728).2.2]; infer_instance

private theorem exists_variableChange_specialFibre_goodModel (j₀ : Qbar) :
    ∃ C : VariableChange Qbar, C • specialFibre (goodModel j₀) = WeierstrassCurve.ofJ j₀ := by
  by_cases h0 : j₀ = 0
  · subst h0
    obtain ⟨hE, hj⟩ := goodModel_zero_spec.2.2
    exact WeierstrassCurve.exists_variableChange_of_j_eq _ _
      (hj.trans (WeierstrassCurve.ofJ_j (0 : Qbar)).symm)
  · by_cases h1728 : j₀ = 1728
    · subst h1728
      obtain ⟨hE, hj⟩ := goodModel_1728_spec.2.2
      exact WeierstrassCurve.exists_variableChange_of_j_eq _ _
        (hj.trans (WeierstrassCurve.ofJ_j (1728 : Qbar)).symm)
    · exact ⟨1, by rw [(goodModel_generic_spec j₀ h0 h1728).2.2, one_smul]⟩

def scaleAddEquiv (j₀ : Qbar) : (nearCurve j₀).toAffine.Point ≃+ (goodModel j₀).toAffine.Point :=
  vcAddEquiv (scaleVC j₀) (nearCurve j₀)

@[scoped simp] theorem scaleAddEquiv_apply (j₀ : Qbar) (P : (nearCurve j₀).toAffine.Point) :
    scaleAddEquiv j₀ P =
      WeierstrassCurve.Affine.Point.vcInvFun (scaleVC j₀) (nearCurve j₀).toAffine P := rfl

variable {K : Type*} [Field K]

scoped instance isShortNF_a6Model (B : K) : (⟨0, 0, 0, 0, B⟩ : WeierstrassCurve K).IsShortNF :=
  ⟨rfl, rfl, rfl⟩

scoped instance isShortNF_a4Model (A : K) : (⟨0, 0, 0, A, 0⟩ : WeierstrassCurve K).IsShortNF :=
  ⟨rfl, rfl, rfl⟩

def negVC (W : WeierstrassCurve K) : VariableChange K := ⟨-1, 0, -W.a₁, -W.a₃⟩

@[scoped simp] theorem negVC_u (W : WeierstrassCurve K) : (negVC W).u = -1 := rfl
@[scoped simp] theorem negVC_r (W : WeierstrassCurve K) : (negVC W).r = 0 := rfl
@[scoped simp] theorem negVC_s (W : WeierstrassCurve K) : (negVC W).s = -W.a₁ := rfl
@[scoped simp] theorem negVC_t (W : WeierstrassCurve K) : (negVC W).t = -W.a₃ := rfl

section Points

end Points

section H6B

open WeierstrassCurve.Affine

end H6B

private theorem monodromy_full (e : ℕ) (he : 0 < e) (ζ : Qbar) (hζ : ζ ^ e = 1) :
    ∃ m ∈ HahnSeries.monodromy Qbar,
      (m : H ≃ₐ[Qbar] H) (HahnSeries.single ((e : ℚ)⁻¹) (1 : Qbar)) =
        HahnSeries.single ((e : ℚ)⁻¹) ζ :=
  HahnSeries.exists_mem_monodromy_single_eq (AlgebraicClosure ℚ) e he ζ hζ

end ModularCurve.B3
p2m_reactivate "P2MW.S_ModularCurve_B3_exists_variableChange_specialFibre_goodModel.ModularCurve P2MW.S_ModularCurve_B3_exists_variableChange_specialFibre_goodModel.ModularCurve.B3"
p2m_reactivate "P2MW.S_ModularCurve_B3_exists_variableChange_specialFibre_goodModel.ModularCurve"

end
p2m_reactivate "P2MW.S_ModularCurve_B3_exists_variableChange_specialFibre_goodModel.ModularCurve P2MW.S_ModularCurve_B3_exists_variableChange_specialFibre_goodModel.ModularCurve.B3"

namespace ModularCurve
p2m_export "ModularCurve" "CycSub SameOrbit"
namespace B3
p2m_export "ModularCurve.B3" "coeff_zero_mul_of_integral orderTop_pow_nonneg integralO mem_integralO resO resO_apply IntegralCoeffs specialFibre val_inv_sU scaleVC goodModel scaleVC_zero scaleVC_1728 scaleVC_of_ne goodModel_eq_nearCurve"
p2m_open "ModularCurve.B3 ModularCurve"

open ModularCurve.TatePoint

private theorem orderTop_coeff_PsiSq_nonneg (W : WeierstrassCurve H) (hW : IntegralCoeffs W) (n : ℤ)
    (k : ℕ) : 0 ≤ ((W.ΨSq n).coeff k).orderTop :=
  orderTop_coeff_ΨSq_nonneg W hW n k

private theorem orderTop_leadingCoeff_PsiSq_eq_zero (W : WeierstrassCurve H) (n : ℤ)
    (hn : (n : H) ≠ 0) : (W.ΨSq n).leadingCoeff.orderTop = 0 :=
  @orderTop_leadingCoeff_ΨSq_eq_zero W n hn

private theorem specialFibre_Delta (W : WeierstrassCurve H) (hW : IntegralCoeffs W) :
    (specialFibre W).Δ = W.Δ.coeff 0 :=
  specialFibre_Δ W hW

end ModularCurve.B3
p2m_reactivate "P2MW.S_ModularCurve_B3_exists_variableChange_specialFibre_goodModel.ModularCurve P2MW.S_ModularCurve_B3_exists_variableChange_specialFibre_goodModel.ModularCurve.B3"
p2m_reactivate "P2MW.S_ModularCurve_B3_exists_variableChange_specialFibre_goodModel.ModularCurve P2MW.S_ModularCurve_B3_exists_variableChange_specialFibre_goodModel.ModularCurve.B3"

open WeierstrassCurve
open ModularCurve.TatePoint
open _root_.ModularCurve _root_.P2MW.S_ModularCurve_B3_exists_variableChange_specialFibre_goodModel.ModularCurve _root_.ModularCurve.B3 _root_.P2MW.S_ModularCurve_B3_exists_variableChange_specialFibre_goodModel.ModularCurve.B3 in

theorem solution (j₀ : Qbar) :
    ∃ C : VariableChange Qbar,
      C • specialFibre (goodModel j₀) = WeierstrassCurve.ofJ j₀ :=
  ModularCurve.B3.exists_variableChange_specialFibre_goodModel j₀

