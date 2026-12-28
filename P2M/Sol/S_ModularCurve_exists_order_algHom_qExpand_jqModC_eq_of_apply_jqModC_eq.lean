module
public import Mathlib
public import Definitions.Def_ModularCurve_X0ModL
public import Definitions.Def_ModularCurve_GenusNumerics
public import Definitions.Def_AlgebraicCurve_Repartitions
public import Definitions.Def_ModularCurve_PhiGen
public import Definitions.Def_ModularCurve_AtkinLehner
public import Definitions.Def_AlgebraicCurve_DivisorPushPull
public import Definitions.Def_AlgebraicCurve_PlacesOverDVR
public import Theorems.Thm_ModularCurve_minpoly_jqNModC_map_eq_prod_slots
public import Theorems.Thm_ModularCurve_finrank_adjoin_jqNModC_eq_dedekindPsi_of_socket
public import Theorems.Thm_ModularCurve_modularFunctionFieldC_eq_modularFunctionFieldFullC
public import Theorems.Thm_AlgebraicCurve_Place_sum_ramificationIndex_mul_inertiaDeg_le_finrank
public import Theorems.Thm_AlgebraicCurve_Place_inertiaDeg_pos
public import Theorems.Thm_AlgebraicCurve_RationalFunctionField_subsingleton_setOf_forall_ne_ofHeightOneSpectrum
public import Theorems.Thm_AlgebraicCurve_Place_exists_ord_mul_eq_order_of_algHom_laurentSeries
public import Theorems.Thm_ModularCurve_order_qExpand
public import Theorems.Thm_ModularCurve_dedekindPsi_pos
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_exists_order_algHom_qExpand_jqModC_eq_of_apply_jqModC_eq
attribute [-instance] AlgebraicCurve.IsCurveOver.instNontrivialKaehler AlgebraicCurve.IsCurveOver.instFreeKaehler AlgebraicCurve.IsCurveOver.toHasPrincipalDivisors AlgebraicCurve.IsCurveOver.instFiniteResidue AlgebraicCurve.Place.instIsRankOneDiscreteWithZeroMultiplicativeIntAdicValuation AlgebraicCurve.Place.instIsTrivialOnWithZeroMultiplicativeIntAdicValuation instDecEqAlgebraicClosureRat WeierstrassCurve.Affine.Point.instDistribMulActionAlgEquiv WeierstrassCurve.Affine.Point.instModuleZModTorsionBy WeierstrassCurve.Affine.Point.instSMulTorsionBy WeierstrassCurve.Affine.Point.instDistribMulActionTorsionBy WeierstrassCurve.Affine.Point.instSMulAlgEquiv WeierstrassCurve.Affine.Point.instSMulCommClassAlgEquivZModTorsionBy
attribute [-simp] ModularForm.val_heckeDiagMatrix ModularForm.heckeU_zero ModularForm.heckeU_zero_left ModularForm.heckeT_zero ModularForm.val_heckeMatrix ModularForm.heckeMatrix_zero ModularForm.heckeT_zero_left ModularForm.heckeDiagMatrix_zero ModularForm.val_upperTriangularGL AlgebraicCurve.IsFrobeniusEndo.frobNormRingHom_apply ModularCurve.frobeniusPushforwardGeomLevelPic0_mk ModularCurve.coe_frobeniusGeomLevelEquiv_apply ModularCurve.coe_frobeniusPushforwardGeomLevelDegZero ModularCurve.heckeFibreGeomLevelPic0OfIsCurveOver_mk ModularCurve.frobeniusGeomLevel_apply_coe ModularCurve.frobeniusPullbackGeomLevelPic0OfIsCurveOver_mk ModularCurve.coe_heckeFibreGeomLevelDegZero ModularCurve.coe_frobeniusPullbackGeomLevelDegZero ModularCurve.frobeniusPullbackGeomLevelPic0_mk ModularCurve.frobeniusPullbackGeomLevel_single ModularCurve.heckeFibreGeomLevelPic0_mk ModularCurve.frobeniusPushforwardGeomLevelPic0OfIsCurveOver_mk ModularCurve.frobeniusPushforwardGeomLevel_single ModularCurve.qExpandAlgC_apply AlgebraicCurve.Place.congrEquiv_symm_apply AlgebraicCurve.RationalFunctionField.heightOneSpectrumOfIrreducible_asIdeal AlgebraicCurve.Place.congrRingEquiv_toValuationSubring AlgebraicCurve.Place.congrEquiv_apply AlgebraicCurve.Place.coe_comapSymmRingEquiv_apply AlgebraicCurve.RationalFunctionField.deg_placeOfPoint AlgebraicCurve.Divisor.degree_pushforwardAlong AlgebraicCurve.Pic0.coe_degZeroCorrespondence AlgebraicCurve.Place.mem_fiberAlong AlgebraicCurve.coe_frobeniusPushforwardDegZero AlgebraicCurve.IsFrobeniusEndo.coe_frobeniusPullbackDegZero ModularCurve.reduceModBivar_C_X ModularCurve.laurentMap_coeff ModularCurve.reduceModBivar_X ModularCurve.laurentMap_single ModularCurve.evalAtJInt_X
attribute [-simp] ModularCurve.evalAtJMod_X ModularCurve.jqNMod_one ModularCurve.aeval_heckeGen ModularCurve.coe_mTorsionGaloisRep_apply ModularCurve.eisensteinSystem_of_dvd ModularCurve.eisensteinSystem_of_not_dvd FreyPackage.mk.sizeOf_spec FreyPackage.mk.injEq WeierstrassCurve.Affine.Point.galoisRepModuleEnd_apply HahnSeries.ramScale_apply

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 320000
set_option maxHeartbeats 3200000

noncomputable section

open ModularCurve AlgebraicCurve Polynomial IntermediateField

namespace CuspCountModC

section Numerics

private def slotFinset (N : ℕ) : Finset (Σ _ : ℕ, ℕ) :=
  N.divisors.sigma fun a => (Finset.range (N / a)).filter fun b => Nat.gcd (Nat.gcd a b) (N / a) = 1

private theorem mem_slotFinset {N : ℕ} [NeZero N] (s : Σ _ : ℕ, ℕ) :
    s ∈ slotFinset N ↔ s.1 ∣ N ∧ s.2 < N / s.1 ∧ Nat.gcd (Nat.gcd s.1 s.2) (N / s.1) = 1 := by
  cases s with
  | mk a b =>
    simp only [slotFinset, Finset.mem_sigma, Nat.mem_divisors, Finset.mem_filter,
      Finset.mem_range, and_assoc]
    exact ⟨fun ⟨h1, _, h2, h3⟩ => ⟨h1, h2, h3⟩, fun ⟨h1, h2, h3⟩ => ⟨h1, NeZero.ne N, h2, h3⟩⟩

end Numerics

section Laurent

variable (K : Type*) [Field K]

theorem order_eq_of_coeff {x : LaurentSeries K} {m : ℤ} (h1 : x.coeff m ≠ 0)
    (h2 : ∀ i < m, x.coeff i = 0) : x.order = m := by
  have hx : x ≠ 0 := fun h => h1 (by rw [h]; rfl)
  refine le_antisymm (HahnSeries.order_le_of_coeff_ne_zero h1) ?_
  by_contra! h
  exact hx (HahnSeries.coeff_order_eq_zero.mp (h2 _ h))

theorem coeff_slot_pow (v : Kˣ) (A : ℕ) [NeZero A] (n : ℕ) :
    ((qExpand K A (qTwist v (jqModC K))) ^ n).coeff (-((A * n : ℕ) : ℤ)) =
        ((v ^ (-(n : ℤ)) : Kˣ) : K) ∧
      ∀ i < -((A * n : ℕ) : ℤ), ((qExpand K A (qTwist v (jqModC K))) ^ n).coeff i = 0 := by
  rw [← map_pow, ← map_pow]
  constructor
  · rw [show -((A * n : ℕ) : ℤ) = (A : ℤ) * (-(n : ℤ)) by push_cast; ring, qExpand_coeff_mul,
      qTwist_coeff, coeff_jqModC_pow_self, mul_one]
  · intro i hi
    by_cases hdvd : (A : ℤ) ∣ i
    · obtain ⟨m, rfl⟩ := hdvd
      have hA : (0 : ℤ) < A := by exact_mod_cast Nat.pos_of_ne_zero (NeZero.ne A)
      have hm : m < -(n : ℤ) := by
        refine lt_of_mul_lt_mul_left ?_ hA.le
        rw [mul_neg]; exact_mod_cast hi
      rw [qExpand_coeff_mul, qTwist_coeff, coeff_jqModC_pow_of_lt K hm, mul_zero]
    · exact qExpand_coeff_of_not_dvd A _ hdvd

theorem order_slot (v : Kˣ) (A : ℕ) [NeZero A] :
    (qExpand K A (qTwist v (jqModC K))).order = -(A : ℤ) := by
  obtain ⟨h1, h2⟩ := coeff_slot_pow K v A 1
  rw [pow_one, mul_one] at h1 h2
  exact order_eq_of_coeff K (by rw [h1]; exact Units.ne_zero _) h2

theorem socket (p : ℕ) [Fact p.Prime] (hpK : (p : K) ≠ 0) : jqNModC K p ∉ K⟮jqModC K⟯ := by
  rcases CharP.exists' K with hK | ⟨ℓ, hℓ, hKℓ⟩
  · haveI := hK; exact jqNModC_prime_not_mem_adjoin_of_charZero p
  · haveI := hℓ; haveI := hKℓ
    refine StarBank.starBank (ℓ := ℓ) ?_
    rintro rfl
    exact hpK (CharP.cast_eq_zero K p)

theorem natCast_ne_zero_of_dvd {M d : ℕ} (hM : (M : K) ≠ 0) (h : d ∣ M) : (d : K) ≠ 0 := by
  obtain ⟨c, rfl⟩ := h
  intro hd
  apply hM
  rw [Nat.cast_mul, hd, zero_mul]

theorem not_ringChar_dvd {M : ℕ} (hM : (M : K) ≠ 0) : ¬ ringChar K ∣ M :=
  fun h => hM ((ringChar.spec K M).mpr h)

theorem finrank_level (d : ℕ) [NeZero d] (hd : (d : K) ≠ 0) :
    Module.finrank K⟮jqModC K⟯ K⟮jqModC K⟯⟮jqNModC K d⟯ = dedekindPsi d :=
  finrank_adjoin_jqNModC_eq_dedekindPsi_of_socket d fun p _ hp =>
    socket K p (natCast_ne_zero_of_dvd K hd hp)

theorem gen_level (d : ℕ) [NeZero d] (hd : (d : K) ≠ 0) :
    modularFunctionFieldC K d = adjoin K {x | ∃ (d' : ℕ) (_ : NeZero d'), d' ∣ d ∧ x = jqNModC K d'} :=
  (modularFunctionFieldC_eq_modularFunctionFieldFullC K (ringChar K) d (not_ringChar_dvd K hd)).trans rfl

theorem hall {M : ℕ} (hM : (M : K) ≠ 0) :
    ∀ d : ℕ, d ∣ M → ∀ [NeZero d],
      Module.finrank K⟮jqModC K⟯ K⟮jqModC K⟯⟮jqNModC K d⟯ = dedekindPsi d ∧
        modularFunctionFieldC K d = adjoin K {x | ∃ (d' : ℕ) (_ : NeZero d'), d' ∣ d ∧ x = jqNModC K d'} :=
  fun d hd _ => ⟨finrank_level K d (natCast_ne_zero_of_dvd K hM hd),
    gen_level K d (natCast_ne_zero_of_dvd K hM hd)⟩

end Laurent

section WithChar

variable (K : Type*) [Field K] (N : ℕ) [NeZero N]

def jF : modularFunctionFieldFullC K N := ⟨jqModC K, jqModC_mem_full K N⟩

def jNF : modularFunctionFieldFullC K N := ⟨jqNModC K N, jqModCd_mem_full K N dvd_rfl⟩

omit [NeZero N] in
@[scoped simp] theorem coe_jF : ((jF K N : modularFunctionFieldFullC K N) : LaurentSeries K) = jqModC K := rfl

@[scoped simp] theorem coe_jNF :
    ((jNF K N : modularFunctionFieldFullC K N) : LaurentSeries K) = jqNModC K N := rfl

variable [NeZero (N : K)]

theorem full_eq_adjoin_pair :
    modularFunctionFieldFullC K N = adjoin K {jqModC K, jqNModC K N} :=
  (modularFunctionFieldC_eq_modularFunctionFieldFullC K (ringChar K) N
    (not_ringChar_dvd K (NeZero.ne (N : K)))).symm

theorem full_eq_adjoin_adjoin :
    modularFunctionFieldFullC K N = (K⟮jqModC K⟯⟮jqNModC K N⟯).restrictScalars K := by
  rw [full_eq_adjoin_pair]
  exact (adjoin_simple_adjoin_simple K (jqModC K) (jqNModC K N)).symm

theorem finrank_adjoin_jqNModC :
    Module.finrank K⟮jqModC K⟯ K⟮jqModC K⟯⟮jqNModC K N⟯ = dedekindPsi N :=
  finrank_level K N (NeZero.ne (N : K))

theorem isIntegral_jqNModC : IsIntegral K⟮jqModC K⟯ (jqNModC K N) := by
  have hfin : FiniteDimensional K⟮jqModC K⟯ K⟮jqModC K⟯⟮jqNModC K N⟯ :=
    Module.finite_of_finrank_pos
      (by rw [finrank_adjoin_jqNModC]; exact dedekindPsi_pos N (NeZero.ne N))
  have h := IsIntegral.of_finite K⟮jqModC K⟯ (AdjoinSimple.gen K⟮jqModC K⟯ (jqNModC K N))
  rwa [isIntegral_iff, AdjoinSimple.coe_gen] at h

private theorem separable_minpoly (ζ : Kˣ) (hζ : IsPrimitiveRoot (ζ : K) N) :
    (minpoly K⟮jqModC K⟯ (jqNModC K N)).Separable := by
  have hζu : IsPrimitiveRoot ζ N := IsPrimitiveRoot.coe_units_iff.mp hζ
  rw [← Polynomial.separable_map ((qExpand K N).comp (algebraMap K⟮jqModC K⟯ (LaurentSeries K))),
    minpoly_jqNModC_map_eq_prod_slots N ζ hζ (hall K (NeZero.ne (N : K)))]
  have hprod : ∏ s ∈ slotFinset N, (X - C (if h : s.1 = 0 then 0 else
      letI : NeZero s.1 := ⟨h⟩; qExpand K (s.1 * s.1) (qTwist (ζ ^ (s.2 * s.1)) (jqModC K)))) =
      ∏ a ∈ N.divisors, ∏ b ∈ (Finset.range (N / a)).filter
        (fun b => Nat.gcd (Nat.gcd a b) (N / a) = 1), (X - C (if h : a = 0 then 0 else
          letI : NeZero a := ⟨h⟩; qExpand K (a * a) (qTwist (ζ ^ (b * a)) (jqModC K)))) :=
    Finset.prod_sigma _ _ _
  rw [← hprod]
  refine Polynomial.separable_prod_X_sub_C_iff'.mpr ?_
  rintro ⟨a, b⟩ hs ⟨a', b'⟩ hs' heq
  have hs1 := (mem_slotFinset (N := N) ⟨a, b⟩).mp hs
  have hs1' := (mem_slotFinset (N := N) ⟨a', b'⟩).mp hs'
  simp only at hs1 hs1' heq
  have ha0 : a ≠ 0 := fun h => NeZero.ne N (Nat.eq_zero_of_zero_dvd (h ▸ hs1.1))
  have ha0' : a' ≠ 0 := fun h => NeZero.ne N (Nat.eq_zero_of_zero_dvd (h ▸ hs1'.1))
  rw [dif_neg ha0, dif_neg ha0'] at heq
  haveI : NeZero a := ⟨ha0⟩
  haveI : NeZero a' := ⟨ha0'⟩
  haveI : NeZero (a * a) := ⟨Nat.mul_ne_zero ha0 ha0⟩
  haveI : NeZero (a' * a') := ⟨Nat.mul_ne_zero ha0' ha0'⟩
  have hord := congrArg HahnSeries.order heq
  rw [order_slot, order_slot, neg_inj] at hord
  have haa : a * a = a' * a' := by exact_mod_cast hord
  obtain rfl : a = a' := Nat.mul_self_inj.mp haa
  obtain ⟨h1, -⟩ := coeff_slot_pow K (ζ ^ (b * a)) (a * a) 1
  obtain ⟨h1', -⟩ := coeff_slot_pow K (ζ ^ (b' * a)) (a * a) 1
  rw [pow_one] at h1 h1'
  rw [heq, h1'] at h1
  have hu : (ζ ^ (b' * a)) ^ (-((1 : ℕ) : ℤ)) = (ζ ^ (b * a)) ^ (-((1 : ℕ) : ℤ)) := Units.ext h1
  rw [zpow_neg, zpow_neg, inv_inj, Nat.cast_one, zpow_one, zpow_one, pow_eq_pow_iff_modEq,
    ← hζu.eq_orderOf] at hu
  obtain ⟨d, hd⟩ := hs1.1
  have ha0p : 0 < a := Nat.pos_of_ne_zero ha0
  have hNa : N / a = d := by rw [hd, Nat.mul_div_cancel_left d ha0p]
  rw [hd, show a * d = d * a by ring] at hu
  have hbb : b' ≡ b [MOD d] := Nat.ModEq.mul_right_cancel' ha0 hu
  have hb : b < d := hNa ▸ hs1.2.1
  have hb' : b' < d := hNa ▸ hs1'.2.1
  have := (Nat.ModEq.eq_of_lt_of_lt hbb hb' hb).symm
  subst this
  rfl

private theorem isSeparable_adjoin (ζ : Kˣ) (hζ : IsPrimitiveRoot (ζ : K) N) :
    Algebra.IsSeparable K⟮jqModC K⟯ K⟮jqModC K⟯⟮jqNModC K N⟯ :=
  (isSeparable_adjoin_simple_iff_isSeparable _ _).2 (separable_minpoly K N ζ hζ)

def sigmaA : RatFunc K ≃ₐ[K] K⟮jqModC K⟯ :=
  RatFunc.algEquivOfTranscendental _ (transcendental_jqModC K)

theorem mem_full_iff (x : LaurentSeries K) :
    x ∈ modularFunctionFieldFullC K N ↔ x ∈ K⟮jqModC K⟯⟮jqNModC K N⟯ := by
  rw [full_eq_adjoin_adjoin K N, mem_restrictScalars]

def jTr : K⟮jqModC K⟯⟮jqNModC K N⟯ ≃+* modularFunctionFieldFullC K N where
  toFun x := ⟨x, (mem_full_iff K N _).mpr x.2⟩
  invFun y := ⟨y, (mem_full_iff K N _).mp y.2⟩
  left_inv _ := rfl
  right_inv _ := rfl
  map_mul' _ _ := rfl
  map_add' _ _ := rfl

private theorem coe_jTr (x : K⟮jqModC K⟯⟮jqNModC K N⟯) :
    ((jTr K N x : modularFunctionFieldFullC K N) : LaurentSeries K) = x := by
  unfold jTr; rfl

def phiRF : RatFunc K →+* modularFunctionFieldFullC K N :=
  (jTr K N).toRingHom.comp
    ((algebraMap (K⟮jqModC K⟯) (K⟮jqModC K⟯⟮jqNModC K N⟯)).comp (sigmaA K).toRingEquiv.toRingHom)

private theorem phiRF_apply (x : RatFunc K) :
    phiRF K N x = jTr K N (algebraMap (K⟮jqModC K⟯) (K⟮jqModC K⟯⟮jqNModC K N⟯) (sigmaA K x)) :=
  rfl

omit [NeZero (N : K)] in
private theorem coe_algebraMap_tower (y : K⟮jqModC K⟯) :
    ((algebraMap (K⟮jqModC K⟯) (K⟮jqModC K⟯⟮jqNModC K N⟯) y : K⟮jqModC K⟯⟮jqNModC K N⟯) :
      LaurentSeries K) = y := by
  rw [IntermediateField.coe_algebraMap_apply]
  rfl

private theorem coe_phiRF (x : RatFunc K) :
    ((phiRF K N x : modularFunctionFieldFullC K N) : LaurentSeries K) = (sigmaA K x : LaurentSeries K) := by
  rw [phiRF_apply, coe_jTr, coe_algebraMap_tower]

private theorem phiRF_algebraMap (k : K) :
    phiRF K N (algebraMap K (RatFunc K) k) = algebraMap K (modularFunctionFieldFullC K N) k := by
  apply Subtype.ext
  rw [coe_phiRF, AlgEquiv.commutes]
  rfl

abbrev algRatFunc : Algebra (RatFunc K) (modularFunctionFieldFullC K N) := (phiRF K N).toAlgebra

attribute [local instance] algRatFunc

private theorem isScalarTower_ratFunc : IsScalarTower K (RatFunc K) (modularFunctionFieldFullC K N) :=
  IsScalarTower.of_algebraMap_eq fun k => (phiRF_algebraMap K N k).symm

attribute [local instance] isScalarTower_ratFunc

private theorem he_compat :
    (algebraMap (RatFunc K) (modularFunctionFieldFullC K N)).comp
        ((sigmaA K).symm.toRingEquiv : K⟮jqModC K⟯ ≃+* RatFunc K).toRingHom
      = (jTr K N).toRingHom.comp (algebraMap (K⟮jqModC K⟯) (K⟮jqModC K⟯⟮jqNModC K N⟯)) := by
  apply RingHom.ext
  intro y
  show phiRF K N ((sigmaA K).symm y) = jTr K N (algebraMap _ _ y)
  rw [phiRF_apply, AlgEquiv.apply_symm_apply]

private theorem finite_ratFunc : Module.Finite (RatFunc K) (modularFunctionFieldFullC K N) := by
  haveI : FiniteDimensional (K⟮jqModC K⟯) (K⟮jqModC K⟯⟮jqNModC K N⟯) :=
    Module.finite_of_finrank_pos
      (by rw [finrank_adjoin_jqNModC K N]; exact dedekindPsi_pos N (NeZero.ne N))
  exact Module.Finite.of_equiv_equiv
    ((sigmaA K).symm.toRingEquiv : K⟮jqModC K⟯ ≃+* RatFunc K) (jTr K N) (he_compat K N)

attribute [local instance] finite_ratFunc

private theorem isSeparable_ratFunc (ζ : Kˣ) (hζ : IsPrimitiveRoot (ζ : K) N) :
    Algebra.IsSeparable (RatFunc K) (modularFunctionFieldFullC K N) := by
  haveI := isSeparable_adjoin K N ζ hζ
  exact Algebra.IsSeparable.of_equiv_equiv
    ((sigmaA K).symm.toRingEquiv : K⟮jqModC K⟯ ≃+* RatFunc K) (jTr K N) (he_compat K N)

end WithChar

end CuspCountModC
p2m_reactivate "P2MW.S_ModularCurve_exists_order_algHom_qExpand_jqModC_eq_of_apply_jqModC_eq.CuspCountModC"

end
p2m_reactivate "P2MW.S_ModularCurve_exists_order_algHom_qExpand_jqModC_eq_of_apply_jqModC_eq.CuspCountModC"

namespace SlotOrdersE4
open ModularCurve

theorem qExpand_congr (K : Type*) [CommRing K] {m n : ℕ} [NeZero m] [NeZero n] (h : m = n) (f : LaurentSeries K) :
    qExpand K m f = qExpand K n f := by
  subst h
  rfl
end SlotOrdersE4
p2m_reactivate "P2MW.S_ModularCurve_exists_order_algHom_qExpand_jqModC_eq_of_apply_jqModC_eq.CuspCountModC"

open ModularCurve AlgebraicCurve CuspCountModC IntermediateField Polynomial SlotOrdersE4 in

theorem solution
    (K : Type*) [Field K] [IsAlgClosed K] (N : ℕ) [NeZero N] (hN : (N : K) ≠ 0)
    (ι : ↥(modularFunctionFieldFullC K N) →ₐ[K] LaurentSeries K)
    (hι : ι ⟨jqModC K, jqModC_mem_full K N⟩ = qExpand K N (jqModC K))
    (d : ℕ) [NeZero d] (hd : d ∣ N) :
    ∃ a' : ℕ, a' ∣ d ∧ 0 < a' ∧
      (ι ⟨qExpand K d (jqModC K), jqModCd_mem_full K N hd⟩).order = -((N / d * (a' * a') : ℕ) : ℤ) := by
  classical
  haveI : NeZero (N : K) := ⟨hN⟩
  have hdK : (d : K) ≠ 0 := natCast_ne_zero_of_dvd K hN hd
  haveI : NeZero (d : K) := ⟨hdK⟩
  have hNd : 0 < N / d := Nat.div_pos (Nat.le_of_dvd (NeZero.pos N) hd) (NeZero.pos d)
  haveI : NeZero (N / d) := ⟨hNd.ne'⟩

  obtain ⟨z, hz⟩ := HasEnoughRootsOfUnity.exists_primitiveRoot K d
  set ζ : Kˣ := (hz.isUnit (NeZero.ne d)).unit with hζdef
  have hζ : IsPrimitiveRoot (ζ : K) d := by
    rw [hζdef, IsUnit.unit_spec]
    exact hz

  have hEle : K⟮jqModC K⟯ ≤ modularFunctionFieldFullC K N := by
    rw [adjoin_simple_le_iff]
    exact jqModC_mem_full K N

  have hιE : ∀ (y : LaurentSeries K) (hy : y ∈ K⟮jqModC K⟯), ι ⟨y, hEle hy⟩ = qExpand K N y := by

    let φ₁ : ↥K⟮jqModC K⟯ →+* LaurentSeries K := (ι : ↥(modularFunctionFieldFullC K N) →+* LaurentSeries K).comp
      (IntermediateField.inclusion hEle : ↥K⟮jqModC K⟯ →ₐ[K] ↥(modularFunctionFieldFullC K N))
    let φ₂ : ↥K⟮jqModC K⟯ →+* LaurentSeries K := (qExpand K N).comp (algebraMap ↥K⟮jqModC K⟯ (LaurentSeries K))
    let S : IntermediateField K (LaurentSeries K) :=
      { carrier := {y | ∃ hy : y ∈ K⟮jqModC K⟯, φ₁ ⟨y, hy⟩ = φ₂ ⟨y, hy⟩}
        mul_mem' := by
          rintro u w ⟨hu, hu'⟩ ⟨hw, hw'⟩
          refine ⟨mul_mem hu hw, ?_⟩
          have : (⟨u * w, mul_mem hu hw⟩ : ↥K⟮jqModC K⟯) = ⟨u, hu⟩ * ⟨w, hw⟩ := rfl
          rw [this, map_mul, map_mul, hu', hw']
        one_mem' := ⟨one_mem _, by rw [show (⟨1, one_mem _⟩ : ↥K⟮jqModC K⟯) = 1 from rfl, map_one, map_one]⟩
        add_mem' := by
          rintro u w ⟨hu, hu'⟩ ⟨hw, hw'⟩
          refine ⟨add_mem hu hw, ?_⟩
          have : (⟨u + w, add_mem hu hw⟩ : ↥K⟮jqModC K⟯) = ⟨u, hu⟩ + ⟨w, hw⟩ := rfl
          rw [this, map_add, map_add, hu', hw']
        zero_mem' := ⟨zero_mem _, by rw [show (⟨0, zero_mem _⟩ : ↥K⟮jqModC K⟯) = 0 from rfl, map_zero, map_zero]⟩
        algebraMap_mem' := fun c => ⟨IntermediateField.algebraMap_mem _ c, by
          have h1 : φ₁ (algebraMap K ↥K⟮jqModC K⟯ c) = algebraMap K (LaurentSeries K) c := by
            show ι (IntermediateField.inclusion hEle (algebraMap K ↥K⟮jqModC K⟯ c)) = _
            have hinc : IntermediateField.inclusion hEle (algebraMap K ↥K⟮jqModC K⟯ c)
                = algebraMap K ↥(modularFunctionFieldFullC K N) c := Subtype.ext rfl
            rw [hinc]
            exact ι.commutes c
          have h2 : φ₂ (algebraMap K ↥K⟮jqModC K⟯ c) = algebraMap K (LaurentSeries K) c := by
            show qExpand K N (algebraMap ↥K⟮jqModC K⟯ (LaurentSeries K) (algebraMap K ↥K⟮jqModC K⟯ c)) = _
            rw [← IsScalarTower.algebraMap_apply, algebraMap_laurentSeries_eq_single, qExpand_single, mul_zero]
          have : (⟨algebraMap K (LaurentSeries K) c, IntermediateField.algebraMap_mem _ c⟩ : ↥K⟮jqModC K⟯)
              = algebraMap K ↥K⟮jqModC K⟯ c := rfl
          rw [this, h1, h2]⟩
        inv_mem' := by
          rintro u ⟨hu, hu'⟩
          refine ⟨inv_mem hu, ?_⟩
          have : (⟨u⁻¹, inv_mem hu⟩ : ↥K⟮jqModC K⟯) = (⟨u, hu⟩ : ↥K⟮jqModC K⟯)⁻¹ := rfl
          rw [this, map_inv₀, map_inv₀, hu'] }
    have hS : K⟮jqModC K⟯ ≤ S := by
      rw [adjoin_simple_le_iff]
      exact ⟨mem_adjoin_simple_self K _, hι⟩
    intro y hy
    obtain ⟨hy', h⟩ := hS hy
    exact h

  have hint : IsIntegral ↥K⟮jqModC K⟯ (jqNModC K d) := isIntegral_jqNModC K d
  have hxmem : jqNModC K d ∈ modularFunctionFieldFullC K N := jqModCd_mem_full K N hd
  have hroot0 : ((minpoly ↥K⟮jqModC K⟯ (jqNModC K d)).map
      ((algebraMap ↥(modularFunctionFieldFullC K N) (LaurentSeries K)).comp
        (IntermediateField.inclusion hEle : ↥K⟮jqModC K⟯ →+* ↥(modularFunctionFieldFullC K N)))).eval (jqNModC K d) = 0 := by
    have := minpoly.aeval ↥K⟮jqModC K⟯ (jqNModC K d)
    rwa [aeval_def, ← eval_map] at this
  have hrootF : ((minpoly ↥K⟮jqModC K⟯ (jqNModC K d)).map
      (IntermediateField.inclusion hEle : ↥K⟮jqModC K⟯ →+* ↥(modularFunctionFieldFullC K N))).eval ⟨jqNModC K d, hxmem⟩ = 0 := by
    apply (algebraMap ↥(modularFunctionFieldFullC K N) (LaurentSeries K)).injective
    rw [eval_map, hom_eval₂, map_zero]
    rw [eval_map] at hroot0
    exact hroot0
  have hrootι : ((minpoly ↥K⟮jqModC K⟯ (jqNModC K d)).map
      ((qExpand K N).comp (algebraMap ↥K⟮jqModC K⟯ (LaurentSeries K)))).eval (ι ⟨jqNModC K d, hxmem⟩) = 0 := by
    have h1 : (ι : ↥(modularFunctionFieldFullC K N) →+* LaurentSeries K)
        ((minpoly ↥K⟮jqModC K⟯ (jqNModC K d)).eval₂
          (IntermediateField.inclusion hEle : ↥K⟮jqModC K⟯ →+* ↥(modularFunctionFieldFullC K N)) ⟨jqNModC K d, hxmem⟩) = 0 := by
      rw [← eval_map, hrootF, map_zero]
    rw [hom_eval₂] at h1
    have hfun : (ι : ↥(modularFunctionFieldFullC K N) →+* LaurentSeries K).comp
        (IntermediateField.inclusion hEle : ↥K⟮jqModC K⟯ →+* ↥(modularFunctionFieldFullC K N))
        = (qExpand K N).comp (algebraMap ↥K⟮jqModC K⟯ (LaurentSeries K)) :=
      RingHom.ext fun y => hιE y.1 y.2
    rw [hfun] at h1
    rw [eval_map]
    exact h1

  have hfac := minpoly_jqNModC_map_eq_prod_slots d ζ hζ (hall K hdK)
  have hcomp : (qExpand K N).comp (algebraMap ↥K⟮jqModC K⟯ (LaurentSeries K))
      = (qExpand K (N / d)).comp ((qExpand K d).comp (algebraMap ↥K⟮jqModC K⟯ (LaurentSeries K))) := by
    refine RingHom.ext fun y => ?_
    simp only [RingHom.comp_apply]
    rw [qExpand_qExpand]
    exact qExpand_congr K (Nat.div_mul_cancel hd).symm _
  rw [hcomp, ← Polynomial.map_map, hfac] at hrootι

  rw [Polynomial.map_prod, eval_prod, Finset.prod_eq_zero_iff] at hrootι
  obtain ⟨a, ha, hrootι⟩ := hrootι
  rw [Polynomial.map_prod, eval_prod, Finset.prod_eq_zero_iff] at hrootι
  obtain ⟨b, hb, hrootι⟩ := hrootι
  have ha0 : a ≠ 0 := (Nat.mem_divisors.mp ha).2 ∘ fun h => Nat.eq_zero_of_zero_dvd (h ▸ (Nat.mem_divisors.mp ha).1)
  haveI : NeZero a := ⟨ha0⟩
  haveI : NeZero (a * a) := ⟨mul_ne_zero ha0 ha0⟩
  rw [dif_neg ha0, Polynomial.map_sub, Polynomial.map_X, Polynomial.map_C, eval_sub, eval_X, eval_C, sub_eq_zero] at hrootι
  refine ⟨a, Nat.dvd_of_mem_divisors ha, Nat.pos_of_ne_zero ha0, ?_⟩
  have hx : (⟨qExpand K d (jqModC K), jqModCd_mem_full K N hd⟩ : ↥(modularFunctionFieldFullC K N)) = ⟨jqNModC K d, hxmem⟩ := rfl
  rw [hx, hrootι, order_qExpand, order_slot]
  push_cast
  ring
