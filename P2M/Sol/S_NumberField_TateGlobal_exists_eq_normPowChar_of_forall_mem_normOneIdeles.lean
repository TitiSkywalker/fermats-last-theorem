import Definitions.Def_NumberField_TateGlobalZeta
import Definitions.Def_NumberField_NormPowChar
import Definitions.Def_AutomorphicForm_HeckeEigenfunction
import Definitions.Def_AbstractHeckeOperator
import Definitions.Def_AutomorphicForm_HeckeEigensystem
import Definitions.Def_NumberField_AdelicBox
import Definitions.Def_AutomorphicForm_WhittakerCoefficient
import Definitions.Def_M4aHerbrand_IdeleClassVocab
import Definitions.Def_NumberField_Completion_Finite
import Definitions.Def_Mathlib_RingTheory_Ideal_Quotient_Basic
import Definitions.Def_LanglandsTunnell_TateLocalZeta
import Theorems.Thm_NumberField_AdelicFourier_comp_mul_mem_schwartzBruhat
import Theorems.Thm_NumberField_AdelicFourier_tsum_sub_inv_measure_mul_integral_eq_inv_measure_mul_tsum_fourierIntegral_ne_zero
import Theorems.Thm_NumberField_AdelicFourier_fourierIntegral_comp_mul_left
import Theorems.Thm_NumberField_TateGlobal_integrable_zetaIntegrand
import Theorems.Thm_NumberField_AdeleRing_distribHaarChar_algebraMap
import Theorems.Thm_NumberField_AdelicFourier_fourierIntegral_mem_schwartzBruhat_of_apply_eq_fourierChar_trace
import P2M.Sol.S_MeasureTheory_Measure_exists_eq_prod_of_forall_map_add_left
import P2M.Util
attribute [-ext] IsDedekindDomain.HeightOneSpectrum.adicCompletion.ext
namespace P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles

set_option autoImplicit false
set_option maxHeartbeats 3200000
set_option maxSynthPendingDepth 3
set_option synthInstance.maxHeartbeats 1600000

section WsInstances

scoped instance (F : Type) [Field F] [NumberField F] :
    LocallyCompactSpace (NumberField.AdeleRing (NumberField.RingOfIntegers F) F)ˣ :=
  inferInstance

end WsInstances

section Fold_TateSDecomp

set_option autoImplicit false

p2m_open "NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField NumberField.AdelicLevel IsDedekindDomain"

open scoped NNReal

noncomputable section

namespace NumberField
p2m_export "NumberField" "FinitePlace InfiniteAdeleRing AdeleRing.algebraMap_snd_apply AdeleRing.algebraMap_injective Units.rank mk AdeleRing.algebraMap_fst_apply InfinitePlace.Completion RingOfIntegers InfiniteAdeleRing.coe_norm_eq_abs_norm mixedEmbedding RingOfIntegers.coe_injective mixedEmbedding.mixedSpace InfiniteAdeleRing.ringEquiv_mixedSpace InfinitePlace.Completion.isometry_extensionEmbedding InfinitePlace AdeleRing InfinitePlace.Completion.norm_coe InfiniteAdeleRing.norm_def RingOfIntegers.ext FinitePlace.norm_def InfiniteAdeleRing.norm_eq_zero_of_not_isUnit TateGlobal.ideleNorm TateGlobal.zetaIntegral AdelicVolume.archCentralUnit isCompactAdicCompletionIntegers isOpenAdicCompletionIntegers TateGlobal.integrable_zetaIntegrand AdeleRing.distribHaarChar_algebraMap AdelicFourier.fourierIntegral_mem_schwartzBruhat_of_apply_eq_fourierChar_trace"
namespace TateGlobal
p2m_export "NumberField.TateGlobal" "normOneIdeles ideleNorm ideleNorm_pos zetaIntegral archUnitHom integralOutside ideleNorm_mul mem_normOneIdeles_iff archUnitHom_apply normPowChar coe_normPowChar_apply integrable_zetaIntegrand"
p2m_open "NumberField.TateGlobal NumberField"

variable {F : Type} [Field F] [NumberField F]

theorem one_mem_integralOutside (S : Finset (HeightOneSpectrum (𝓞 F))) :
    (1 : AdeleRing (𝓞 F) F) ∈ integralOutside S :=
  fun v _ => (v.adicCompletionIntegers F).one_mem

theorem mul_mem_integralOutside {S : Finset (HeightOneSpectrum (𝓞 F))} {x y : AdeleRing (𝓞 F) F}
    (hx : x ∈ integralOutside S) (hy : y ∈ integralOutside S) : x * y ∈ integralOutside S :=
  fun v hv => mul_mem (hx v hv) (hy v hv)

theorem isOpen_integralOutside (S : Finset (HeightOneSpectrum (𝓞 F))) :
    IsOpen (integralOutside (F := F) S) := by
  have h := RestrictedProduct.isOpen_forall_imp_mem
    (R := fun v : HeightOneSpectrum (𝓞 F) => v.adicCompletion F)
    (A := fun v : HeightOneSpectrum (𝓞 F) => (v.adicCompletionIntegers F : Set (v.adicCompletion F)))
    Fact.out (p := fun v => v ∉ S)
  exact h.preimage (continuous_adeleFin (𝓞 F) F)

def unitsOutside (S : Finset (HeightOneSpectrum (𝓞 F))) : Subgroup (AdeleRing (𝓞 F) F)ˣ where
  carrier := {x | (x : AdeleRing (𝓞 F) F) ∈ integralOutside S ∧
    ((x⁻¹ : (AdeleRing (𝓞 F) F)ˣ) : AdeleRing (𝓞 F) F) ∈ integralOutside S}
  one_mem' := ⟨by simpa using one_mem_integralOutside S, by simpa using one_mem_integralOutside S⟩
  mul_mem' := by
    rintro x y ⟨hx, hx'⟩ ⟨hy, hy'⟩
    refine ⟨?_, ?_⟩
    · simpa using mul_mem_integralOutside hx hy
    · simpa [mul_inv_rev] using mul_mem_integralOutside hy' hx'
  inv_mem' := by
    rintro x ⟨hx, hx'⟩
    exact ⟨hx', by simpa using hx⟩

theorem mem_unitsOutside_iff (S : Finset (HeightOneSpectrum (𝓞 F))) (x : (AdeleRing (𝓞 F) F)ˣ) :
    x ∈ unitsOutside S ↔
      (∀ v ∉ S, ((x : AdeleRing (𝓞 F) F).2 : FiniteAdeleRing (𝓞 F) F) v ∈ v.adicCompletionIntegers F) ∧
      (∀ v ∉ S, (((x⁻¹ : (AdeleRing (𝓞 F) F)ˣ) : AdeleRing (𝓞 F) F).2 : FiniteAdeleRing (𝓞 F) F) v
        ∈ v.adicCompletionIntegers F) :=
  Iff.rfl

theorem isOpen_unitsOutside (S : Finset (HeightOneSpectrum (𝓞 F))) :
    IsOpen (unitsOutside (F := F) S : Set (AdeleRing (𝓞 F) F)ˣ) := by
  have h1 : IsOpen ((fun x : (AdeleRing (𝓞 F) F)ˣ => (x : AdeleRing (𝓞 F) F)) ⁻¹' integralOutside S) :=
    (isOpen_integralOutside S).preimage Units.continuous_val
  have h2 : IsOpen ((fun x : (AdeleRing (𝓞 F) F)ˣ => ((x⁻¹ : (AdeleRing (𝓞 F) F)ˣ) : AdeleRing (𝓞 F) F))
      ⁻¹' integralOutside S) :=
    (isOpen_integralOutside S).preimage Units.continuous_coe_inv
  exact h1.inter h2

section CharTriviality

open Filter Topology

variable (x : (AdeleRing (𝓞 F) F)ˣ)

theorem inv_val_fst_eq_one (h1 : ((x : (AdeleRing (𝓞 F) F)ˣ) : AdeleRing (𝓞 F) F).1 = 1) :
    (((x⁻¹ : (AdeleRing (𝓞 F) F)ˣ) : AdeleRing (𝓞 F) F)).1 = 1 := by
  have h := congrArg Prod.fst x.mul_inv
  change (x : AdeleRing (𝓞 F) F).1 * ((x⁻¹ : (AdeleRing (𝓞 F) F)ˣ) : AdeleRing (𝓞 F) F).1
    = (1 : InfiniteAdeleRing F) at h
  rw [h1, one_mul] at h
  exact h

end CharTriviality

end NumberField.TateGlobal

end

end Fold_TateSDecomp

section Fold_ValuationOrd

set_option Elab.async false

set_option autoImplicit false

namespace M4aLocalCFT

namespace ValuationOrd

open Ideal IsLocalRing

variable {L : Type*} [Field L] (A : ValuationSubring L) [IsDiscreteValuationRing A]

private theorem exists_span_eq_pow {a : A} (ha : a ≠ 0) :
    ∃ n, span {a} = maximalIdeal A ^ n := by
  obtain ⟨ϖ, hϖ⟩ := IsDiscreteValuationRing.exists_irreducible A
  obtain ⟨n, hn⟩ := IsDiscreteValuationRing.associated_pow_irreducible ha hϖ
  refine ⟨n, ?_⟩
  rw [span_singleton_eq_span_singleton.mpr hn, ← span_singleton_pow, ← hϖ.maximalIdeal_eq]

private theorem pow_maximalIdeal_ne_of_lt {n k : ℕ} (h : n < k) :
    (maximalIdeal A) ^ n ≠ maximalIdeal A ^ k := by
  obtain ⟨ϖ, hϖ⟩ := IsDiscreteValuationRing.exists_irreducible A
  intro heq
  have hmem : ϖ ^ n ∈ maximalIdeal A ^ k := by
    rw [← heq, hϖ.maximalIdeal_eq, span_singleton_pow]
    exact mem_span_singleton_self _
  rw [hϖ.maximalIdeal_eq, span_singleton_pow, mem_span_singleton] at hmem
  obtain ⟨c, hc⟩ := hmem
  have h1 : (1 : A) = ϖ ^ (k - n) * c := by
    refine mul_left_cancel₀ (pow_ne_zero n hϖ.ne_zero) ?_
    rw [mul_one, ← mul_assoc, ← pow_add]
    rw [show n + (k - n) = k from by omega]
    exact hc
  have hkn : k - n - 1 + 1 = k - n := by omega
  exact hϖ.not_isUnit (isUnit_of_dvd_one ⟨ϖ ^ (k - n - 1) * c, by
    rw [h1, ← mul_assoc, ← pow_succ', hkn]⟩)

private theorem pow_maximalIdeal_injective {n k : ℕ}
    (h : (maximalIdeal A) ^ n = maximalIdeal A ^ k) : n = k := by
  rcases Nat.lt_trichotomy n k with hlt | heq | hgt
  · exact absurd h (pow_maximalIdeal_ne_of_lt A hlt)
  · exact heq
  · exact absurd h.symm (pow_maximalIdeal_ne_of_lt A hgt)

open Classical in
private noncomputable def ordA (a : A) : ℕ :=
  if h : a = 0 then 0 else (exists_span_eq_pow A h).choose

private theorem ordA_span {a : A} (ha : a ≠ 0) :
    span {a} = maximalIdeal A ^ ordA A a := by
  classical
  rw [ordA, dif_neg ha]
  exact (exists_span_eq_pow A ha).choose_spec

private theorem ordA_unique {a : A} (ha : a ≠ 0) {n : ℕ}
    (h : span {a} = maximalIdeal A ^ n) : ordA A a = n :=
  pow_maximalIdeal_injective A ((ordA_span A ha).symm.trans h)

private theorem ordA_mul {a b : A} (ha : a ≠ 0) (hb : b ≠ 0) :
    ordA A (a * b) = ordA A a + ordA A b := by
  refine ordA_unique A (mul_ne_zero ha hb) ?_
  rw [← span_singleton_mul_span_singleton, ordA_span A ha, ordA_span A hb, pow_add]

open Classical in
private noncomputable def ordZ (x : Lˣ) : ℤ :=
  if h : (x : L) ∈ A then (ordA A ⟨(x : L), h⟩ : ℤ)
  else -(ordA A ⟨((x⁻¹ : Lˣ) : L), by
    rw [Units.val_inv_eq_inv_val]
    exact (A.mem_or_inv_mem (x : L)).resolve_left h⟩ : ℤ)

omit [IsDiscreteValuationRing ↥A] in
private theorem coe_mk_ne_zero (x : Lˣ) {y : L} (hy : y ∈ A) (hxy : y = (x : L)) :
    (⟨y, hy⟩ : A) ≠ 0 := by
  intro h0
  have : y = 0 := congrArg Subtype.val h0
  exact x.ne_zero (hxy ▸ this)

private theorem ordZ_spec {x : Lˣ} {a b : A} (ha : a ≠ 0) (hb : b ≠ 0)
    (hx : (x : L) * (b : L) = (a : L)) : ordZ A x = (ordA A a : ℤ) - ordA A b := by
  classical
  by_cases h : (x : L) ∈ A
  · rw [ordZ, dif_pos h]
    have hab : (⟨(x : L), h⟩ : A) * b = a := Subtype.ext hx
    have hmul := ordA_mul A (coe_mk_ne_zero A x h rfl) hb
    rw [hab] at hmul
    omega
  · rw [ordZ, dif_neg h]
    set c : A := ⟨((x⁻¹ : Lˣ) : L), by
      rw [Units.val_inv_eq_inv_val]
      exact (A.mem_or_inv_mem (x : L)).resolve_left h⟩ with hc
    have hcx : (c : A) ≠ 0 := coe_mk_ne_zero A x⁻¹ _ rfl
    have hab : a * c = b := by
      refine Subtype.ext ?_
      push_cast
      have hcL : (c : L) = ((x : L))⁻¹ := by rw [hc]; exact Units.val_inv_eq_inv_val x
      rw [hcL, ← hx, mul_comm ((x : L)) ((b : L)), mul_assoc,
        mul_inv_cancel₀ x.ne_zero, mul_one]
    have hmul := ordA_mul A ha hcx
    rw [hab] at hmul
    omega

omit [IsDiscreteValuationRing ↥A] in
private theorem exists_rep (x : Lˣ) :
    ∃ a b : A, a ≠ 0 ∧ b ≠ 0 ∧ (x : L) * (b : L) = (a : L) := by
  rcases A.mem_or_inv_mem (x : L) with h | h
  · exact ⟨⟨(x : L), h⟩, 1, coe_mk_ne_zero A x h rfl, one_ne_zero, by
      push_cast; exact mul_one _⟩
  · refine ⟨1, ⟨((x⁻¹ : Lˣ) : L), by rwa [Units.val_inv_eq_inv_val]⟩,
      one_ne_zero, coe_mk_ne_zero A x⁻¹ _ rfl, ?_⟩
    show (x : L) * ((x⁻¹ : Lˣ) : L) = (1 : L)
    exact x.mul_inv

noncomputable def ord : Additive Lˣ →+ ℤ where
  toFun x := ordZ A x.toMul
  map_zero' := by
    show ordZ A (1 : Lˣ) = 0
    have h1 := ordZ_spec A (x := 1) (a := 1) (b := 1) one_ne_zero one_ne_zero
      (by rw [Units.val_one, one_mul])
    rw [h1]
    ring
  map_add' x y := by
    obtain ⟨a, b, ha, hb, hx⟩ := exists_rep A x.toMul
    obtain ⟨c, d, hc, hd, hy⟩ := exists_rep A y.toMul
    have hxy : (((x + y).toMul : Lˣ) : L) * ((b * d : A) : L) = ((a * c : A) : L) := by
      push_cast
      calc (x.toMul : L) * (y.toMul : L) * ((b : L) * (d : L))
          = ((x.toMul : L) * (b : L)) * ((y.toMul : L) * (d : L)) := by ring
        _ = (a : L) * (c : L) := by rw [hx, hy]
    show ordZ A (x + y).toMul = ordZ A x.toMul + ordZ A y.toMul
    rw [ordZ_spec A (mul_ne_zero ha hc) (mul_ne_zero hb hd) hxy,
      ordZ_spec A ha hb hx, ordZ_spec A hc hd hy, ordA_mul A ha hc, ordA_mul A hb hd]
    push_cast
    ring

theorem ord_spec {x : Lˣ} {a b : A} (ha : a ≠ 0) (hb : b ≠ 0)
    (hx : (x : L) * (b : L) = (a : L)) {na nb : ℕ}
    (hna : span {a} = maximalIdeal A ^ na) (hnb : span {b} = maximalIdeal A ^ nb) :
    ord A (.ofMul x) = (na : ℤ) - nb := by
  have := ordZ_spec A ha hb hx
  rw [ordA_unique A ha hna, ordA_unique A hb hnb] at this
  exact this

theorem ord_ofMul_of_mem {x : Lˣ} (hx : (x : L) ∈ A) {n : ℕ}
    (hspan : span {(⟨(x : L), hx⟩ : A)} = maximalIdeal A ^ n) :
    ord A (.ofMul x) = n := by
  have h := ord_spec A (coe_mk_ne_zero A x hx rfl) one_ne_zero
    (b := 1) (by push_cast; exact mul_one _) hspan
    (by rw [span_singleton_eq_top.mpr isUnit_one, pow_zero, one_eq_top])
  simpa using h

theorem ord_ofMul_mk0_of_irreducible {ϖ : A} (hϖ : Irreducible ϖ)
    (h0 : ((ϖ : A) : L) ≠ 0) :
    ord A (.ofMul (Units.mk0 ((ϖ : A) : L) h0)) = 1 := by
  refine ord_ofMul_of_mem A (x := Units.mk0 ((ϖ : A) : L) h0) (ϖ : A).2 ?_
  have hmk : (⟨((Units.mk0 ((ϖ : A) : L) h0 : Lˣ) : L), (ϖ : A).2⟩ : A) = ϖ :=
    Subtype.ext rfl
  rw [hmk, pow_one, ← hϖ.maximalIdeal_eq]

theorem ord_eq_zero_iff (x : Lˣ) :
    ord A (.ofMul x) = 0 ↔ x ∈ (Units.map (A.subtype.toMonoidHom)).range := by
  constructor
  · intro h
    obtain ⟨a, b, ha, hb, hx⟩ := exists_rep A x
    have hspec : ordZ A x = (ordA A a : ℤ) - ordA A b := ordZ_spec A ha hb hx
    have h0 : ordZ A x = 0 := h
    have hord : ordA A a = ordA A b := by omega
    have hassoc : Associated a b := span_singleton_eq_span_singleton.mp
      (by rw [ordA_span A ha, ordA_span A hb, hord])
    obtain ⟨u, hu⟩ := hassoc
    have haL : (a : L) ≠ 0 := fun hz => ha (Subtype.ext hz)
    have hab : (a : L) * (((u : Aˣ) : A) : L) = (b : L) := by
      exact_mod_cast congrArg (fun s : A => (s : L)) hu
    have h1 : (x : L) * (((u : Aˣ) : A) : L) = 1 := by
      have h2 : (x : L) * ((a : L) * (((u : Aˣ) : A) : L)) = (a : L) := by
        rw [hab]; exact hx
      have h3 : ((x : L) * (((u : Aˣ) : A) : L)) * (a : L) = 1 * (a : L) := by
        rw [one_mul]
        calc ((x : L) * (((u : Aˣ) : A) : L)) * (a : L)
            = (x : L) * ((a : L) * (((u : Aˣ) : A) : L)) := by ring
          _ = (a : L) := h2
      exact mul_right_cancel₀ haL h3
    have huL : (((u : Aˣ) : A) : L) * (((u⁻¹ : Aˣ) : A) : L) = 1 := by
      exact_mod_cast congrArg (fun s : A => (s : L)) u.mul_inv
    have hxinv : (x : L) = ((((u : Aˣ) : A) : L))⁻¹ := eq_inv_of_mul_eq_one_left h1
    have huinv : (((u⁻¹ : Aˣ) : A) : L) = ((((u : Aˣ) : A) : L))⁻¹ :=
      eq_inv_of_mul_eq_one_right huL
    refine ⟨u⁻¹, Units.ext ?_⟩
    show (((u⁻¹ : Aˣ) : A) : L) = (x : L)
    rw [huinv, hxinv]
  · rintro ⟨u, rfl⟩
    have hmem : ((Units.map (A.subtype.toMonoidHom) u : Lˣ) : L) ∈ A := by
      show ((A.subtype) ((u : Aˣ) : A) : L) ∈ A
      exact ((u : Aˣ) : A).2
    have hspan : span {(⟨((Units.map (A.subtype.toMonoidHom) u : Lˣ) : L), hmem⟩ : A)}
        = maximalIdeal A ^ 0 := by
      rw [show (⟨((Units.map (A.subtype.toMonoidHom) u : Lˣ) : L), hmem⟩ : A) = ((u : Aˣ) : A)
        from Subtype.ext rfl]
      rw [span_singleton_eq_top.mpr u.isUnit, pow_zero, one_eq_top]
    have := ord_ofMul_of_mem A hmem hspan
    simpa using this

end ValuationOrd

end M4aLocalCFT

end Fold_ValuationOrd

section Fold_TateSDecomp2

set_option autoImplicit false

p2m_open "NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField NumberField.AdelicLevel IsDedekindDomain"

open scoped NNReal

noncomputable section

namespace NumberField
p2m_export "NumberField" "FinitePlace InfiniteAdeleRing AdeleRing.algebraMap_snd_apply AdeleRing.algebraMap_injective Units.rank mk AdeleRing.algebraMap_fst_apply InfinitePlace.Completion RingOfIntegers InfiniteAdeleRing.coe_norm_eq_abs_norm mixedEmbedding RingOfIntegers.coe_injective mixedEmbedding.mixedSpace InfiniteAdeleRing.ringEquiv_mixedSpace InfinitePlace.Completion.isometry_extensionEmbedding InfinitePlace AdeleRing InfinitePlace.Completion.norm_coe InfiniteAdeleRing.norm_def RingOfIntegers.ext FinitePlace.norm_def InfiniteAdeleRing.norm_eq_zero_of_not_isUnit TateGlobal.ideleNorm TateGlobal.zetaIntegral AdelicVolume.archCentralUnit isCompactAdicCompletionIntegers isOpenAdicCompletionIntegers TateGlobal.integrable_zetaIntegrand AdeleRing.distribHaarChar_algebraMap AdelicFourier.fourierIntegral_mem_schwartzBruhat_of_apply_eq_fourierChar_trace"
namespace TateGlobal
p2m_export "NumberField.TateGlobal" "normOneIdeles ideleNorm ideleNorm_pos zetaIntegral archUnitHom integralOutside ideleNorm_mul mem_normOneIdeles_iff archUnitHom_apply normPowChar coe_normPowChar_apply integrable_zetaIntegrand"
p2m_open "NumberField.TateGlobal NumberField"

variable {F : Type} [Field F] [NumberField F]

def unitAtHom (w : HeightOneSpectrum (𝓞 F)) : (AdeleRing (𝓞 F) F)ˣ →* (w.adicCompletion F)ˣ :=
  Units.map (((finAdeleEval (𝓞 F) F w).comp (adeleFin (𝓞 F) F)).toMonoidHom)

def embUnit (v : HeightOneSpectrum (𝓞 F)) : (v.adicCompletion F)ˣ →* (AdeleRing (𝓞 F) F)ˣ :=
  (Units.map (finIncl (𝓞 F) F)).comp (localUnit (𝓞 F) F v)

theorem embUnit_val_fst (v : HeightOneSpectrum (𝓞 F)) (t : (v.adicCompletion F)ˣ) :
    ((embUnit v t : (AdeleRing (𝓞 F) F)ˣ) : AdeleRing (𝓞 F) F).1 = 1 := rfl

theorem unitAtHom_embUnit_self (v : HeightOneSpectrum (𝓞 F)) (t : (v.adicCompletion F)ˣ) :
    unitAtHom v (embUnit v t) = t :=
  Units.ext (localUnit_apply_self (𝓞 F) F v t)

theorem unitAtHom_embUnit_of_ne {v w : HeightOneSpectrum (𝓞 F)} (hw : w ≠ v) (t : (v.adicCompletion F)ˣ) :
    unitAtHom w (embUnit v t) = 1 :=
  Units.ext (localUnit_apply_of_ne (𝓞 F) F v t hw)

def ordAt (v : HeightOneSpectrum (𝓞 F)) (t : (v.adicCompletion F)ˣ) : ℤ :=
  M4aLocalCFT.ValuationOrd.ord (v.adicCompletionIntegers F) (Additive.ofMul t)

structure Uniformizers (F : Type) [Field F] [NumberField F] where
  ϖ : (v : HeightOneSpectrum (𝓞 F)) → (v.adicCompletion F)ˣ
  ordAt_eq_one : ∀ v, ordAt v (ϖ v) = 1

def archUnits : (AdeleRing (𝓞 F) F)ˣ →* (InfiniteAdeleRing F)ˣ := Units.map (adeleArch (𝓞 F) F).toMonoidHom

end NumberField.TateGlobal

end

end Fold_TateSDecomp2

section Fold_LocalHaarModulus

set_option autoImplicit false

p2m_open "MeasureTheory NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField IsDedekindDomain IsDedekindDomain.HeightOneSpectrum IsLocalRing Set"

open scoped NNReal ENNReal Pointwise

namespace M4aLocalCFT

namespace LocalHaarModulus

noncomputable section

variable (F : Type) [Field F] [NumberField F] (v : HeightOneSpectrum (𝓞 F))

theorem card_residueField_eq_absNorm :
    Nat.card (ResidueField (v.adicCompletionIntegers F)) = Ideal.absNorm v.asIdeal := by
  rw [Ideal.absNorm_apply, Submodule.cardQuot_apply]
  exact Nat.card_congr (HeightOneSpectrum.ResidueFieldEquivCompletionResidueField F v).toEquiv.symm

section CosetStep

variable {F v}

theorem exists_out_add_mul {ϖ : v.adicCompletionIntegers F} (hϖ : Irreducible ϖ)
    (Y : v.adicCompletionIntegers F) :
    ∃ z : v.adicCompletionIntegers F,
      Y = Quotient.out (residue (v.adicCompletionIntegers F) Y) + ϖ * z := by
  have hout : residue (v.adicCompletionIntegers F)
      (Quotient.out (residue (v.adicCompletionIntegers F) Y))
      = residue (v.adicCompletionIntegers F) Y := Quotient.out_eq _
  have hzero : residue (v.adicCompletionIntegers F)
      (Y - Quotient.out (residue (v.adicCompletionIntegers F) Y)) = 0 := by
    rw [map_sub, hout, sub_self]
  set w : v.adicCompletionIntegers F
      := Y - Quotient.out (residue (v.adicCompletionIntegers F) Y) with hw
  have hmem : w ∈ maximalIdeal (v.adicCompletionIntegers F) :=
    Ideal.Quotient.eq_zero_iff_mem.mp hzero
  rw [hϖ.maximalIdeal_eq, Ideal.mem_span_singleton] at hmem
  obtain ⟨z, hz⟩ := hmem
  refine ⟨z, ?_⟩
  have hsub : Y - Quotient.out (residue (v.adicCompletionIntegers F) Y) = ϖ * z := by
    rw [← hw]; exact hz
  exact sub_eq_iff_eq_add'.mp hsub

theorem residue_out_add_mul {ϖ : v.adicCompletionIntegers F} (hϖ : Irreducible ϖ)
    (k : ResidueField (v.adicCompletionIntegers F)) (z : v.adicCompletionIntegers F) :
    residue (v.adicCompletionIntegers F) (Quotient.out k + ϖ * z) = k := by
  have hϖ0 : residue (v.adicCompletionIntegers F) ϖ = 0 := by
    refine Ideal.Quotient.eq_zero_iff_mem.mpr ?_
    rw [hϖ.maximalIdeal_eq]
    exact Ideal.mem_span_singleton_self ϖ
  have hout : residue (v.adicCompletionIntegers F) (Quotient.out k) = k := Quotient.out_eq _
  rw [map_add, map_mul, hϖ0, zero_mul, add_zero, hout]

abbrev cosetMap (ϖ : v.adicCompletionIntegers F)
    (k : ResidueField (v.adicCompletionIntegers F)) (y : v.adicCompletion F) :
    v.adicCompletion F :=
  ((Quotient.out k : v.adicCompletionIntegers F) : v.adicCompletion F)
    + ((ϖ : v.adicCompletionIntegers F) : v.adicCompletion F) * y

set_option maxHeartbeats 6400000 in
set_option maxSynthPendingDepth 3 in
theorem integers_eq_iUnion_image {ϖ : v.adicCompletionIntegers F} (hϖ : Irreducible ϖ) :
    (v.adicCompletionIntegers F : Set (v.adicCompletion F))
      = ⋃ k : ResidueField (v.adicCompletionIntegers F),
          cosetMap ϖ k '' (v.adicCompletionIntegers F : Set (v.adicCompletion F)) := by
  ext y
  constructor
  · intro hy
    obtain ⟨z, hz⟩ := exists_out_add_mul hϖ (⟨y, hy⟩ : v.adicCompletionIntegers F)
    refine mem_iUnion.mpr ⟨residue (v.adicCompletionIntegers F) ⟨y, hy⟩, ?_⟩
    refine ⟨(z : v.adicCompletion F), z.2, ?_⟩
    have hco := congrArg
      (fun w : v.adicCompletionIntegers F => (w : v.adicCompletion F)) hz
    push_cast at hco
    exact hco.symm
  · intro hy
    obtain ⟨k, hk⟩ := mem_iUnion.mp hy
    obtain ⟨z, hz, hzy⟩ := hk
    obtain ⟨X, hXy⟩ : ∃ X : v.adicCompletionIntegers F, (X : v.adicCompletion F) = y :=
      ⟨Quotient.out k + ϖ * ⟨z, hz⟩, by push_cast; exact hzy⟩
    rw [← hXy]
    exact X.2

set_option maxHeartbeats 6400000 in
set_option maxSynthPendingDepth 3 in
theorem pairwise_disjoint_image {ϖ : v.adicCompletionIntegers F} (hϖ : Irreducible ϖ) :
    Pairwise (Function.onFun Disjoint fun k : ResidueField (v.adicCompletionIntegers F) =>
      cosetMap ϖ k '' (v.adicCompletionIntegers F : Set (v.adicCompletion F))) := by
  intro k k' hkk'
  refine Set.disjoint_left.mpr fun y hy hy' => hkk' ?_
  obtain ⟨z, hz, hzy⟩ := hy
  obtain ⟨z', hz', hzy'⟩ := hy'
  have hKeq : ((Quotient.out k + ϖ * ⟨z, hz⟩ : v.adicCompletionIntegers F) :
      v.adicCompletion F)
      = ((Quotient.out k' + ϖ * ⟨z', hz'⟩ : v.adicCompletionIntegers F) :
          v.adicCompletion F) := by
    push_cast
    rw [show ((Quotient.out k : v.adicCompletionIntegers F) : v.adicCompletion F)
          + ((ϖ : v.adicCompletionIntegers F) : v.adicCompletion F) * z = y from hzy,
        show ((Quotient.out k' : v.adicCompletionIntegers F) : v.adicCompletion F)
          + ((ϖ : v.adicCompletionIntegers F) : v.adicCompletion F) * z' = y from hzy']
  have hAeq : (Quotient.out k + ϖ * ⟨z, hz⟩ : v.adicCompletionIntegers F)
      = (Quotient.out k' + ϖ * ⟨z', hz'⟩ : v.adicCompletionIntegers F) :=
    Subtype.coe_injective hKeq
  have := congrArg (residue (v.adicCompletionIntegers F)) hAeq
  rwa [residue_out_add_mul hϖ, residue_out_add_mul hϖ] at this

set_option maxHeartbeats 6400000 in
set_option maxSynthPendingDepth 3 in
theorem cosetMap_image_eq {ϖ : v.adicCompletionIntegers F}
    (k : ResidueField (v.adicCompletionIntegers F)) :
    cosetMap ϖ k '' (v.adicCompletionIntegers F : Set (v.adicCompletion F))
      = ((Quotient.out k : v.adicCompletionIntegers F) : v.adicCompletion F) +ᵥ
          (((ϖ : v.adicCompletionIntegers F) : v.adicCompletion F) •
            (v.adicCompletionIntegers F : Set (v.adicCompletion F))) := by
  rw [← Set.image_vadd, ← Set.image_smul, ← Set.image_comp]
  rfl

end CosetStep

section Measure

variable {F v}

set_option maxHeartbeats 6400000 in
set_option maxSynthPendingDepth 3 in
theorem measure_integers_eq_card_mul [MeasurableSpace (v.adicCompletion F)]
    [BorelSpace (v.adicCompletion F)] (μ : Measure (v.adicCompletion F))
    [μ.IsAddHaarMeasure] {ϖ : v.adicCompletionIntegers F} (hϖ : Irreducible ϖ) :
    μ (v.adicCompletionIntegers F : Set (v.adicCompletion F))
      = (Nat.card (ResidueField (v.adicCompletionIntegers F)) : ℝ≥0∞)
        * μ (((ϖ : v.adicCompletionIntegers F) : v.adicCompletion F) •
            (v.adicCompletionIntegers F : Set (v.adicCompletion F))) := by
  have hϖ0 : ((ϖ : v.adicCompletionIntegers F) : v.adicCompletion F) ≠ 0 := by
    simpa using (Subtype.coe_injective.ne_iff.mpr hϖ.ne_zero)
  have hTopen : IsOpen (((ϖ : v.adicCompletionIntegers F) : v.adicCompletion F) •
      (v.adicCompletionIntegers F : Set (v.adicCompletion F))) :=
    (NumberField.isOpenAdicCompletionIntegers F v).smul₀ hϖ0
  have hTmeas := hTopen.measurableSet
  have hbridge : ∀ k : ResidueField (v.adicCompletionIntegers F),
      cosetMap ϖ k '' (v.adicCompletionIntegers F : Set (v.adicCompletion F))
        = ((Quotient.out k : v.adicCompletionIntegers F) : v.adicCompletion F) +ᵥ
            (((ϖ : v.adicCompletionIntegers F) : v.adicCompletion F) •
              (v.adicCompletionIntegers F : Set (v.adicCompletion F))) :=
    fun k => cosetMap_image_eq k
  calc μ (v.adicCompletionIntegers F : Set (v.adicCompletion F))
      = μ (⋃ k : ResidueField (v.adicCompletionIntegers F),
          cosetMap ϖ k '' (v.adicCompletionIntegers F : Set (v.adicCompletion F))) := by
        rw [← integers_eq_iUnion_image hϖ]
    _ = ∑' k : ResidueField (v.adicCompletionIntegers F),
          μ (cosetMap ϖ k '' (v.adicCompletionIntegers F : Set (v.adicCompletion F))) := by
        refine measure_iUnion ?_ fun k => ?_
        · intro k k' hkk'
          exact pairwise_disjoint_image hϖ hkk'
        · rw [hbridge k]
          exact hTmeas.const_vadd _
    _ = ∑' k : ResidueField (v.adicCompletionIntegers F),
          μ (((Quotient.out k : v.adicCompletionIntegers F) : v.adicCompletion F) +ᵥ
            (((ϖ : v.adicCompletionIntegers F) : v.adicCompletion F) •
              (v.adicCompletionIntegers F : Set (v.adicCompletion F)))) := by
        exact tsum_congr fun k => by rw [hbridge k]
    _ = ∑' _ : ResidueField (v.adicCompletionIntegers F),
          μ (((ϖ : v.adicCompletionIntegers F) : v.adicCompletion F) •
            (v.adicCompletionIntegers F : Set (v.adicCompletion F))) := by
        refine tsum_congr fun k => ?_
        exact measure_vadd _ _ _
    _ = (Nat.card (ResidueField (v.adicCompletionIntegers F)) : ℝ≥0∞)
        * μ (((ϖ : v.adicCompletionIntegers F) : v.adicCompletion F) •
            (v.adicCompletionIntegers F : Set (v.adicCompletion F))) := by
        haveI : Fintype (ResidueField (v.adicCompletionIntegers F)) := Fintype.ofFinite _
        rw [tsum_fintype, Finset.sum_const, Finset.card_univ, nsmul_eq_mul,
          Nat.card_eq_fintype_card]

end Measure

section MainTheorem

variable {F v}

theorem distribHaarChar_eq_one_of_mem_range (x : (v.adicCompletion F)ˣ)
    (hx : x ∈ (Units.map ((v.adicCompletionIntegers F).subtype.toMonoidHom)).range) :
    distribHaarChar (v.adicCompletion F) x = 1 := by
  letI : MeasurableSpace (v.adicCompletion F) := borel _
  haveI : BorelSpace (v.adicCompletion F) := ⟨rfl⟩
  obtain ⟨u, rfl⟩ := hx
  set S := (v.adicCompletionIntegers F : Set (v.adicCompletion F)) with hS
  have hK : IsCompact S := NumberField.isCompactAdicCompletionIntegers F v
  have hO : IsOpen S := NumberField.isOpenAdicCompletionIntegers F v
  obtain ⟨μ⟩ : Nonempty {μ : Measure (v.adicCompletion F) // μ.IsAddHaarMeasure ∧ μ.Regular} :=
    ⟨⟨(MeasureTheory.Measure.addHaarMeasure
        ⟨⟨S, hK⟩, by
          rw [interior_eq_iff_isOpen.mpr hO]
          exact ⟨0, Subring.zero_mem _⟩⟩),
      inferInstance, inferInstance⟩⟩
  obtain ⟨μ, hHaar, hReg⟩ := μ
  haveI := hHaar; haveI := hReg
  refine distribHaarChar_eq_of_measure_smul_eq_mul (μ := μ) (s := S)
    (hO.measure_ne_zero μ ⟨0, Subring.zero_mem _⟩) (hK.measure_lt_top.ne) ?_
  have hset : ((Units.map ((v.adicCompletionIntegers F).subtype.toMonoidHom)) u : _) • S = S := by
    ext y
    constructor
    · rintro ⟨z, hz, rfl⟩
      exact mul_mem ((u : v.adicCompletionIntegers F).2) hz
    · intro hy
      set w : v.adicCompletionIntegers F := ((u⁻¹ : (v.adicCompletionIntegers F)ˣ) :
        v.adicCompletionIntegers F) with hw
      refine ⟨(w : v.adicCompletion F) * y, mul_mem w.2 hy, ?_⟩
      have hcancel : ((u : v.adicCompletionIntegers F) : v.adicCompletion F)
          * (w : v.adicCompletion F) = 1 := by
        have : ((u : v.adicCompletionIntegers F) * w : v.adicCompletionIntegers F)
            = (1 : v.adicCompletionIntegers F) := by
          rw [hw]
          exact_mod_cast u.mul_inv
        calc ((u : v.adicCompletionIntegers F) : v.adicCompletion F) * (w : v.adicCompletion F)
            = (((u : v.adicCompletionIntegers F) * w : v.adicCompletionIntegers F) :
                v.adicCompletion F) := by rw [Subring.coe_mul]
          _ = 1 := by rw [this]; rfl
      show ((u : v.adicCompletionIntegers F) : v.adicCompletion F)
          * ((w : v.adicCompletion F) * y) = y
      rw [← mul_assoc, hcancel, one_mul]
  rw [hset, ENNReal.coe_one, one_mul]

theorem distribHaarChar_mk0_irreducible {ϖ : v.adicCompletionIntegers F} (hϖ : Irreducible ϖ)
    (h0 : ((ϖ : v.adicCompletionIntegers F) : v.adicCompletion F) ≠ 0) :
    distribHaarChar (v.adicCompletion F) (Units.mk0 _ h0)
      = ((Nat.card (ResidueField (v.adicCompletionIntegers F)) : ℝ≥0))⁻¹ := by
  letI : MeasurableSpace (v.adicCompletion F) := borel _
  haveI : BorelSpace (v.adicCompletion F) := ⟨rfl⟩
  set S := (v.adicCompletionIntegers F : Set (v.adicCompletion F)) with hS
  have hK : IsCompact S := NumberField.isCompactAdicCompletionIntegers F v
  have hO : IsOpen S := NumberField.isOpenAdicCompletionIntegers F v
  set μ : Measure (v.adicCompletion F) := MeasureTheory.Measure.addHaarMeasure
    ⟨⟨S, hK⟩, by
      rw [interior_eq_iff_isOpen.mpr hO]
      exact ⟨0, Subring.zero_mem _⟩⟩ with hμ
  have hq0 : (Nat.card (ResidueField (v.adicCompletionIntegers F)) : ℝ≥0∞) ≠ 0 := by
    exact_mod_cast Nat.pos_iff_ne_zero.mp Nat.card_pos
  have hS0 : μ S ≠ 0 := hO.measure_ne_zero μ ⟨0, Subring.zero_mem _⟩
  have hSfin : μ S ≠ ⊤ := hK.measure_lt_top.ne
  refine distribHaarChar_eq_of_measure_smul_eq_mul (μ := μ) (s := S) hS0 hSfin ?_
  have hcount := measure_integers_eq_card_mul μ hϖ
  show μ (((ϖ : v.adicCompletionIntegers F) : v.adicCompletion F) • S)
      = ((Nat.card (ResidueField (v.adicCompletionIntegers F)) : ℝ≥0))⁻¹ * μ S
  rw [ENNReal.coe_inv (by exact_mod_cast Nat.pos_iff_ne_zero.mp Nat.card_pos), ENNReal.coe_natCast]
  rw [hcount]
  rw [← mul_assoc, ENNReal.inv_mul_cancel hq0 (ENNReal.natCast_ne_top _), one_mul]

theorem distribHaarChar_adicCompletion (x : (v.adicCompletion F)ˣ) :
    distribHaarChar (v.adicCompletion F) x
      = ((Ideal.absNorm v.asIdeal : ℝ≥0))
          ^ (-(ValuationOrd.ord (v.adicCompletionIntegers F) (Additive.ofMul x))) := by
  obtain ⟨ϖ, hϖ⟩ := IsDiscreteValuationRing.exists_irreducible (v.adicCompletionIntegers F)
  have h0 : ((ϖ : v.adicCompletionIntegers F) : v.adicCompletion F) ≠ 0 := by
    simpa using (Subtype.coe_injective.ne_iff.mpr hϖ.ne_zero)
  set w : (v.adicCompletion F)ˣ := Units.mk0 _ h0 with hw
  set k : ℤ := ValuationOrd.ord (v.adicCompletionIntegers F) (Additive.ofMul x) with hk
  set y : (v.adicCompletion F)ˣ := x * w ^ (-k) with hy
  have hordw : ValuationOrd.ord (v.adicCompletionIntegers F) (Additive.ofMul w) = 1 :=
    ValuationOrd.ord_ofMul_mk0_of_irreducible (v.adicCompletionIntegers F) hϖ h0
  have hordy : ValuationOrd.ord (v.adicCompletionIntegers F) (Additive.ofMul y) = 0 := by
    have hmul : Additive.ofMul y = Additive.ofMul x + (-k) • Additive.ofMul w := rfl
    rw [hmul, map_add, map_zsmul, hordw, smul_eq_mul, mul_one, ← hk, add_neg_cancel]
  have hyunit : distribHaarChar (v.adicCompletion F) y = 1 :=
    distribHaarChar_eq_one_of_mem_range y
      ((ValuationOrd.ord_eq_zero_iff (v.adicCompletionIntegers F) y).mp hordy)
  have hxy : x = y * w ^ k := by
    rw [hy, mul_assoc, ← zpow_add, neg_add_cancel, zpow_zero, mul_one]
  have hqw : distribHaarChar (v.adicCompletion F) w
      = ((Nat.card (ResidueField (v.adicCompletionIntegers F)) : ℝ≥0))⁻¹ :=
    distribHaarChar_mk0_irreducible hϖ h0
  rw [hxy, map_mul, map_zpow, hyunit, one_mul, hqw, inv_zpow, ← zpow_neg,
    card_residueField_eq_absNorm]

theorem measure_smul_integers [MeasurableSpace (v.adicCompletion F)]
    [BorelSpace (v.adicCompletion F)] (μ : Measure (v.adicCompletion F))
    [μ.IsAddHaarMeasure] [μ.Regular] (x : (v.adicCompletion F)ˣ) :
    μ ((x : v.adicCompletion F) • (v.adicCompletionIntegers F : Set (v.adicCompletion F)))
      = (((Ideal.absNorm v.asIdeal : ℝ≥0))
          ^ (-(ValuationOrd.ord (v.adicCompletionIntegers F) (Additive.ofMul x))) : ℝ≥0)
        * μ (v.adicCompletionIntegers F : Set (v.adicCompletion F)) := by
  rw [← distribHaarChar_adicCompletion, distribHaarChar_mul]
  rfl

end MainTheorem

end

end LocalHaarModulus

end M4aLocalCFT

end Fold_LocalHaarModulus

section Fold_LocalGlobalModulus

set_option autoImplicit false

p2m_open "NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField NumberField.AdelicLevel IsDedekindDomain MeasureTheory MeasureTheory.Measure Set Filter TopologicalSpace"

open scoped NNReal ENNReal Pointwise Topology

noncomputable section

namespace NumberField
p2m_export "NumberField" "FinitePlace InfiniteAdeleRing AdeleRing.algebraMap_snd_apply AdeleRing.algebraMap_injective Units.rank mk AdeleRing.algebraMap_fst_apply InfinitePlace.Completion RingOfIntegers InfiniteAdeleRing.coe_norm_eq_abs_norm mixedEmbedding RingOfIntegers.coe_injective mixedEmbedding.mixedSpace InfiniteAdeleRing.ringEquiv_mixedSpace InfinitePlace.Completion.isometry_extensionEmbedding InfinitePlace AdeleRing InfinitePlace.Completion.norm_coe InfiniteAdeleRing.norm_def RingOfIntegers.ext FinitePlace.norm_def InfiniteAdeleRing.norm_eq_zero_of_not_isUnit TateGlobal.ideleNorm TateGlobal.zetaIntegral AdelicVolume.archCentralUnit isCompactAdicCompletionIntegers isOpenAdicCompletionIntegers TateGlobal.integrable_zetaIntegrand AdeleRing.distribHaarChar_algebraMap AdelicFourier.fourierIntegral_mem_schwartzBruhat_of_apply_eq_fourierChar_trace"
namespace TateGlobal
p2m_export "NumberField.TateGlobal" "normOneIdeles ideleNorm ideleNorm_pos zetaIntegral archUnitHom integralOutside ideleNorm_mul mem_normOneIdeles_iff archUnitHom_apply normPowChar coe_normPowChar_apply integrable_zetaIntegrand"
p2m_open "NumberField.TateGlobal NumberField"

variable {F : Type} [Field F] [NumberField F]

section LG

variable (v : HeightOneSpectrum (𝓞 F))

def coordAt (x : AdeleRing (𝓞 F) F) : v.adicCompletion F := (x.2 : FiniteAdeleRing (𝓞 F) F) v

theorem continuous_coordAt : Continuous (coordAt (F := F) v) :=
  (continuous_finAdeleEval (𝓞 F) F v).comp (continuous_adeleFin (𝓞 F) F)

open scoped Classical in
def finSingle (c : v.adicCompletion F) : FiniteAdeleRing (𝓞 F) F :=
  ⟨Function.update 0 v c,
    Filter.eventually_cofinite.mpr ((Set.finite_singleton v).subset fun w hw => by
      by_contra hwv
      exact hw (by rw [Function.update_of_ne hwv]; exact zero_mem _))⟩

open scoped Classical in
theorem finSingle_apply_self (c : v.adicCompletion F) : (finSingle v c : FiniteAdeleRing (𝓞 F) F) v = c := by
  show Function.update (0 : ∀ w : HeightOneSpectrum (𝓞 F), w.adicCompletion F) v c v = c
  simp

open scoped Classical in
theorem finSingle_apply_of_ne (c : v.adicCompletion F) {w : HeightOneSpectrum (𝓞 F)} (hw : w ≠ v) :
    (finSingle v c : FiniteAdeleRing (𝓞 F) F) w = 0 := by
  show Function.update (0 : ∀ w : HeightOneSpectrum (𝓞 F), w.adicCompletion F) v c w = 0
  simp [Function.update_of_ne hw]

def adeleSingle (c : v.adicCompletion F) : AdeleRing (𝓞 F) F := ((0 : InfiniteAdeleRing F), finSingle v c)

theorem coordAt_adeleSingle_add (c : v.adicCompletion F) (x : AdeleRing (𝓞 F) F) :
    coordAt v (adeleSingle v c + x) = c + coordAt v x := by
  show (finSingle v c : FiniteAdeleRing (𝓞 F) F) v + (x.2 : FiniteAdeleRing (𝓞 F) F) v = c + _
  rw [finSingle_apply_self]
  rfl

theorem adeleSingle_add_fst (c : v.adicCompletion F) (x : AdeleRing (𝓞 F) F) :
    (adeleSingle v c + x).1 = x.1 := by
  show (0 : InfiniteAdeleRing F) + x.1 = x.1
  rw [zero_add]

theorem adeleSingle_add_snd_apply_of_ne (c : v.adicCompletion F) (x : AdeleRing (𝓞 F) F)
    {w : HeightOneSpectrum (𝓞 F)} (hw : w ≠ v) :
    ((adeleSingle v c + x).2 : FiniteAdeleRing (𝓞 F) F) w = (x.2 : FiniteAdeleRing (𝓞 F) F) w := by
  show (finSingle v c : FiniteAdeleRing (𝓞 F) F) w + (x.2 : FiniteAdeleRing (𝓞 F) F) w = _
  rw [finSingle_apply_of_ne v c hw, zero_add]

def slab (B : Set (InfiniteAdeleRing F)) : Set (AdeleRing (𝓞 F) F) :=
  {x | x.1 ∈ B ∧ ∀ w : HeightOneSpectrum (𝓞 F), w ≠ v → (x.2 : FiniteAdeleRing (𝓞 F) F) w ∈ w.adicCompletionIntegers F}

def box (B : Set (InfiniteAdeleRing F)) : Set (AdeleRing (𝓞 F) F) :=
  {x | x.1 ∈ B ∧ ∀ w : HeightOneSpectrum (𝓞 F), (x.2 : FiniteAdeleRing (𝓞 F) F) w ∈ w.adicCompletionIntegers F}

theorem preimage_adeleSingle_add_slab (B : Set (InfiniteAdeleRing F)) (c : v.adicCompletion F) :
    (fun x => adeleSingle v c + x) ⁻¹' slab v B = slab v B := by
  ext x
  simp only [Set.mem_preimage, slab, Set.mem_setOf_eq, adeleSingle_add_fst]
  refine and_congr Iff.rfl (forall₂_congr fun w hw => ?_)
  rw [adeleSingle_add_snd_apply_of_ne v c x hw]

theorem preimage_adeleSingle_add_coordAt (c : v.adicCompletion F) (E : Set (v.adicCompletion F)) :
    (fun x => adeleSingle v c + x) ⁻¹' (coordAt v ⁻¹' E) = coordAt v ⁻¹' ((fun y => c + y) ⁻¹' E) := by
  ext x
  simp only [Set.mem_preimage, coordAt_adeleSingle_add]

theorem coordAt_preimage_integers_inter_slab (B : Set (InfiniteAdeleRing F)) :
    coordAt v ⁻¹' (v.adicCompletionIntegers F : Set (v.adicCompletion F)) ∩ slab v B = box B := by
  ext x
  simp only [Set.mem_inter_iff, Set.mem_preimage, slab, box, Set.mem_setOf_eq, coordAt]
  constructor
  · rintro ⟨hv, hB, hw⟩
    refine ⟨hB, fun w => ?_⟩
    by_cases h : w = v
    · subst h; exact hv
    · exact hw w h
  · rintro ⟨hB, hw⟩
    exact ⟨hw v, hB, fun w _ => hw w⟩

theorem isCompact_box {B : Set (InfiniteAdeleRing F)} (hB : IsCompact B) : IsCompact (box (F := F) B) := by
  have h := hB.prod (isCompact_integralFiniteAdeles (𝓞 F) F)
  exact h

theorem isOpen_openBox (B : Set (InfiniteAdeleRing F)) :
    IsOpen {x : AdeleRing (𝓞 F) F | x.1 ∈ interior B ∧
      ∀ w : HeightOneSpectrum (𝓞 F), (x.2 : FiniteAdeleRing (𝓞 F) F) w ∈ w.adicCompletionIntegers F} := by
  have h1 : IsOpen {x : AdeleRing (𝓞 F) F | x.1 ∈ interior B} :=
    isOpen_interior.preimage (continuous_adeleArch (𝓞 F) F)
  have h2 : IsOpen {x : AdeleRing (𝓞 F) F | ∀ w : HeightOneSpectrum (𝓞 F),
      (x.2 : FiniteAdeleRing (𝓞 F) F) w ∈ w.adicCompletionIntegers F} :=
    (isOpen_integralFiniteAdeles (𝓞 F) F).preimage (continuous_adeleFin (𝓞 F) F)
  exact h1.inter h2

theorem isOpen_openSlab (B : Set (InfiniteAdeleRing F)) :
    IsOpen {x : AdeleRing (𝓞 F) F | x.1 ∈ interior B ∧
      ∀ w : HeightOneSpectrum (𝓞 F), w ≠ v → (x.2 : FiniteAdeleRing (𝓞 F) F) w ∈ w.adicCompletionIntegers F} := by
  have h1 : IsOpen {x : AdeleRing (𝓞 F) F | x.1 ∈ interior B} :=
    isOpen_interior.preimage (continuous_adeleArch (𝓞 F) F)
  have h2 : IsOpen {x : AdeleRing (𝓞 F) F | ∀ w : HeightOneSpectrum (𝓞 F), w ≠ v →
      (x.2 : FiniteAdeleRing (𝓞 F) F) w ∈ w.adicCompletionIntegers F} := by
    have h := RestrictedProduct.isOpen_forall_imp_mem
      (R := fun w : HeightOneSpectrum (𝓞 F) => w.adicCompletion F)
      (A := fun w : HeightOneSpectrum (𝓞 F) => (w.adicCompletionIntegers F : Set (w.adicCompletion F)))
      Fact.out (p := fun w => w ≠ v)
    exact h.preimage (continuous_adeleFin (𝓞 F) F)
  exact h1.inter h2

section Measure

variable [MeasurableSpace (AdeleRing (𝓞 F) F)] [BorelSpace (AdeleRing (𝓞 F) F)]
  [MeasurableSpace (v.adicCompletion F)] [BorelSpace (v.adicCompletion F)]

def slabPush (μ : Measure (AdeleRing (𝓞 F) F)) (B : Set (InfiniteAdeleRing F)) : Measure (v.adicCompletion F) :=
  Measure.map (coordAt v) (μ.restrict (slab v B))

theorem slabPush_apply (μ : Measure (AdeleRing (𝓞 F) F)) (B : Set (InfiniteAdeleRing F))
    {E : Set (v.adicCompletion F)} (hE : MeasurableSet E) :
    slabPush v μ B E = μ (coordAt v ⁻¹' E ∩ slab v B) := by
  rw [slabPush, Measure.map_apply (continuous_coordAt v).measurable hE,
    Measure.restrict_apply ((continuous_coordAt v).measurable hE)]

theorem isAddLeftInvariant_slabPush (μ : Measure (AdeleRing (𝓞 F) F)) [μ.IsAddLeftInvariant]
    (B : Set (InfiniteAdeleRing F)) : (slabPush v μ B).IsAddLeftInvariant := by
  refine (forall_measure_preimage_add_iff _).mp fun c E hE => ?_
  rw [slabPush_apply v μ B hE, slabPush_apply v μ B (measurable_const_add c hE),
    ← preimage_adeleSingle_add_coordAt v c E]
  conv_lhs => rw [← preimage_adeleSingle_add_slab v B c]
  rw [← Set.preimage_inter]
  exact measure_preimage_add μ (adeleSingle v c) _

theorem slabPush_integers_lt_top (μ : Measure (AdeleRing (𝓞 F) F)) [IsFiniteMeasureOnCompacts μ]
    {B : Set (InfiniteAdeleRing F)} (hB : IsCompact B) :
    slabPush v μ B (v.adicCompletionIntegers F : Set (v.adicCompletion F)) < ∞ := by
  rw [slabPush_apply v μ B (isClosed_adicCompletionIntegers v).measurableSet,
    coordAt_preimage_integers_inter_slab]
  exact (isCompact_box hB).measure_lt_top

theorem isFiniteMeasureOnCompacts_slabPush (μ : Measure (AdeleRing (𝓞 F) F)) [IsFiniteMeasureOnCompacts μ]
    [μ.IsAddLeftInvariant] {B : Set (InfiniteAdeleRing F)} (hB : IsCompact B) :
    IsFiniteMeasureOnCompacts (slabPush v μ B) := by
  haveI := isAddLeftInvariant_slabPush v μ B
  refine ⟨fun K hK => ?_⟩
  have hO : IsOpen (v.adicCompletionIntegers F : Set (v.adicCompletion F)) := NumberField.isOpenAdicCompletionIntegers F v
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover
    (fun c : v.adicCompletion F => c +ᵥ (v.adicCompletionIntegers F : Set (v.adicCompletion F)))
    (fun c => hO.vadd c)
    (fun c hc => Set.mem_iUnion.mpr ⟨c, Set.mem_vadd_set.mpr ⟨0, zero_mem _, by simp⟩⟩)
  calc slabPush v μ B K
      ≤ slabPush v μ B (⋃ c ∈ t, c +ᵥ (v.adicCompletionIntegers F : Set (v.adicCompletion F))) := measure_mono ht
    _ ≤ ∑ c ∈ t, slabPush v μ B (c +ᵥ (v.adicCompletionIntegers F : Set (v.adicCompletion F))) :=
        measure_biUnion_finset_le t _
    _ = ∑ _c ∈ t, slabPush v μ B (v.adicCompletionIntegers F : Set (v.adicCompletion F)) := by
        refine Finset.sum_congr rfl fun c _ => ?_
        exact measure_vadd _ c _
    _ < ∞ := by
        rw [Finset.sum_const, nsmul_eq_mul]
        exact ENNReal.mul_lt_top (ENNReal.natCast_lt_top _) (slabPush_integers_lt_top v μ hB)

theorem isOpenPosMeasure_slabPush (μ : Measure (AdeleRing (𝓞 F) F)) [IsOpenPosMeasure μ]
    {B : Set (InfiniteAdeleRing F)} (hB : (interior B).Nonempty) : IsOpenPosMeasure (slabPush v μ B) := by
  refine ⟨fun U hU hne => ?_⟩
  obtain ⟨c, hc⟩ := hne
  obtain ⟨b, hb⟩ := hB
  rw [slabPush_apply v μ B hU.measurableSet]
  have hsub : {x : AdeleRing (𝓞 F) F | x.1 ∈ interior B ∧
        ∀ w : HeightOneSpectrum (𝓞 F), w ≠ v → (x.2 : FiniteAdeleRing (𝓞 F) F) w ∈ w.adicCompletionIntegers F}
      ∩ coordAt v ⁻¹' U ⊆ coordAt v ⁻¹' U ∩ slab v B := by
    rintro x ⟨⟨h1, h2⟩, h3⟩
    exact ⟨h3, interior_subset h1, h2⟩
  have hopen : IsOpen ({x : AdeleRing (𝓞 F) F | x.1 ∈ interior B ∧
        ∀ w : HeightOneSpectrum (𝓞 F), w ≠ v → (x.2 : FiniteAdeleRing (𝓞 F) F) w ∈ w.adicCompletionIntegers F}
      ∩ coordAt v ⁻¹' U) :=
    (isOpen_openSlab v B).inter (hU.preimage (continuous_coordAt v))
  have hne' : ({x : AdeleRing (𝓞 F) F | x.1 ∈ interior B ∧
        ∀ w : HeightOneSpectrum (𝓞 F), w ≠ v → (x.2 : FiniteAdeleRing (𝓞 F) F) w ∈ w.adicCompletionIntegers F}
      ∩ coordAt v ⁻¹' U).Nonempty := by
    refine ⟨((b, finSingle v c) : AdeleRing (𝓞 F) F), ⟨hb, fun w hw => ?_⟩, ?_⟩
    · show (finSingle v c : FiniteAdeleRing (𝓞 F) F) w ∈ w.adicCompletionIntegers F
      rw [finSingle_apply_of_ne v c hw]
      exact zero_mem _
    · show (finSingle v c : FiniteAdeleRing (𝓞 F) F) v ∈ U
      rw [finSingle_apply_self]
      exact hc
  exact ne_of_gt (lt_of_lt_of_le (hopen.measure_pos μ hne') (measure_mono hsub))

end Measure

theorem embUnit_val_mul_fst (t : (v.adicCompletion F)ˣ) (x : AdeleRing (𝓞 F) F) :
    (((embUnit v t : (AdeleRing (𝓞 F) F)ˣ) : AdeleRing (𝓞 F) F) * x).1 = x.1 := by
  show ((embUnit v t : (AdeleRing (𝓞 F) F)ˣ) : AdeleRing (𝓞 F) F).1 * x.1 = x.1
  rw [embUnit_val_fst, one_mul]

theorem embUnit_val_mul_snd_apply_self (t : (v.adicCompletion F)ˣ) (x : AdeleRing (𝓞 F) F) :
    (((((embUnit v t : (AdeleRing (𝓞 F) F)ˣ) : AdeleRing (𝓞 F) F) * x).2 : FiniteAdeleRing (𝓞 F) F)) v
      = (t : v.adicCompletion F) * (x.2 : FiniteAdeleRing (𝓞 F) F) v := by
  show ((localUnit (𝓞 F) F v t : (FiniteAdeleRing (𝓞 F) F)ˣ) : FiniteAdeleRing (𝓞 F) F) v
      * (x.2 : FiniteAdeleRing (𝓞 F) F) v = _
  rw [localUnit_apply_self]

theorem embUnit_val_mul_snd_apply_of_ne (t : (v.adicCompletion F)ˣ) (x : AdeleRing (𝓞 F) F)
    {w : HeightOneSpectrum (𝓞 F)} (hw : w ≠ v) :
    (((((embUnit v t : (AdeleRing (𝓞 F) F)ˣ) : AdeleRing (𝓞 F) F) * x).2 : FiniteAdeleRing (𝓞 F) F)) w
      = (x.2 : FiniteAdeleRing (𝓞 F) F) w := by
  show ((localUnit (𝓞 F) F v t : (FiniteAdeleRing (𝓞 F) F)ˣ) : FiniteAdeleRing (𝓞 F) F) w
      * (x.2 : FiniteAdeleRing (𝓞 F) F) w = _
  rw [localUnit_apply_of_ne (𝓞 F) F v t hw, one_mul]

theorem embUnit_smul_box (t : (v.adicCompletion F)ˣ) (B : Set (InfiniteAdeleRing F)) :
    (embUnit v t) • box (F := F) B
      = coordAt v ⁻¹' ((t : v.adicCompletion F) • (v.adicCompletionIntegers F : Set (v.adicCompletion F))) ∩ slab v B := by
  ext y
  constructor
  · rintro ⟨x, ⟨hxB, hxint⟩, rfl⟩
    refine ⟨?_, ?_, fun w hw => ?_⟩
    · show (((((embUnit v t : (AdeleRing (𝓞 F) F)ˣ) : AdeleRing (𝓞 F) F) * x).2 : FiniteAdeleRing (𝓞 F) F)) v
        ∈ (t : v.adicCompletion F) • (v.adicCompletionIntegers F : Set (v.adicCompletion F))
      rw [embUnit_val_mul_snd_apply_self]
      exact Set.smul_mem_smul_set (hxint v)
    · show (((embUnit v t : (AdeleRing (𝓞 F) F)ˣ) : AdeleRing (𝓞 F) F) * x).1 ∈ B
      rw [embUnit_val_mul_fst]; exact hxB
    · show (((((embUnit v t : (AdeleRing (𝓞 F) F)ˣ) : AdeleRing (𝓞 F) F) * x).2 : FiniteAdeleRing (𝓞 F) F)) w
        ∈ w.adicCompletionIntegers F
      rw [embUnit_val_mul_snd_apply_of_ne v t x hw]; exact hxint w
  · rintro ⟨hv, hB, hw⟩
    obtain ⟨z, hz, hvz⟩ := Set.mem_smul_set.mp hv
    refine ⟨(embUnit v t⁻¹) • y, ⟨?_, fun w => ?_⟩, ?_⟩
    · show (((embUnit v t⁻¹ : (AdeleRing (𝓞 F) F)ˣ) : AdeleRing (𝓞 F) F) * y).1 ∈ B
      rw [embUnit_val_mul_fst]; exact hB
    · by_cases hwv : w = v
      · subst hwv
        show (((((embUnit w t⁻¹ : (AdeleRing (𝓞 F) F)ˣ) : AdeleRing (𝓞 F) F) * y).2 : FiniteAdeleRing (𝓞 F) F)) w
          ∈ w.adicCompletionIntegers F
        rw [embUnit_val_mul_snd_apply_self]
        have hyv : (y.2 : FiniteAdeleRing (𝓞 F) F) w = (t : w.adicCompletion F) * z := by
          show coordAt w y = (t : w.adicCompletion F) * z
          rw [← hvz]; rfl
        rw [hyv, ← mul_assoc, Units.inv_mul, one_mul]
        exact hz
      · show (((((embUnit v t⁻¹ : (AdeleRing (𝓞 F) F)ˣ) : AdeleRing (𝓞 F) F) * y).2 : FiniteAdeleRing (𝓞 F) F)) w
          ∈ w.adicCompletionIntegers F
        rw [embUnit_val_mul_snd_apply_of_ne v t⁻¹ y hwv]; exact hw w hwv
    · show (embUnit v t) • ((embUnit v t⁻¹) • y) = y
      rw [map_inv, smul_inv_smul]

theorem distribHaarChar_embUnit (t : (v.adicCompletion F)ˣ) :
    distribHaarChar (AdeleRing (𝓞 F) F) (embUnit v t)
      = ((Ideal.absNorm v.asIdeal : ℝ≥0)) ^ (-(ordAt v t)) := by
  borelize (AdeleRing (𝓞 F) F)
  borelize (v.adicCompletion F)
  obtain ⟨B⟩ : Nonempty (PositiveCompacts (InfiniteAdeleRing F)) := inferInstance
  obtain ⟨K₀⟩ : Nonempty (PositiveCompacts (AdeleRing (𝓞 F) F)) := inferInstance
  set μ : Measure (AdeleRing (𝓞 F) F) := addHaarMeasure K₀ with hμ
  have hBc : IsCompact (B : Set (InfiniteAdeleRing F)) := B.isCompact
  have hBi : (interior (B : Set (InfiniteAdeleRing F))).Nonempty := B.interior_nonempty
  have hs_top : μ (box (F := F) (B : Set (InfiniteAdeleRing F))) ≠ ∞ := (isCompact_box hBc).measure_lt_top.ne
  have hs0 : μ (box (F := F) (B : Set (InfiniteAdeleRing F))) ≠ 0 := by
    obtain ⟨b, hb⟩ := hBi
    have hsub : {x : AdeleRing (𝓞 F) F | x.1 ∈ interior (B : Set (InfiniteAdeleRing F)) ∧
        ∀ w : HeightOneSpectrum (𝓞 F), (x.2 : FiniteAdeleRing (𝓞 F) F) w ∈ w.adicCompletionIntegers F}
        ⊆ box (F := F) (B : Set (InfiniteAdeleRing F)) := fun x hx => ⟨interior_subset hx.1, hx.2⟩
    have hne : ({x : AdeleRing (𝓞 F) F | x.1 ∈ interior (B : Set (InfiniteAdeleRing F)) ∧
        ∀ w : HeightOneSpectrum (𝓞 F), (x.2 : FiniteAdeleRing (𝓞 F) F) w ∈ w.adicCompletionIntegers F}).Nonempty :=
      ⟨((b, (0 : FiniteAdeleRing (𝓞 F) F)) : AdeleRing (𝓞 F) F), hb, fun w => zero_mem _⟩
    exact ne_of_gt (lt_of_lt_of_le ((isOpen_openBox (F := F) _).measure_pos μ hne) (measure_mono hsub))
  haveI := isAddLeftInvariant_slabPush v μ (B : Set (InfiniteAdeleRing F))
  haveI := isFiniteMeasureOnCompacts_slabPush v μ hBc
  haveI := isOpenPosMeasure_slabPush v μ hBi
  haveI : (slabPush v μ (B : Set (InfiniteAdeleRing F))).IsAddHaarMeasure := {}
  have hO : IsOpen (v.adicCompletionIntegers F : Set (v.adicCompletion F)) := NumberField.isOpenAdicCompletionIntegers F v
  haveI : (slabPush v μ (B : Set (InfiniteAdeleRing F))).Regular :=
    Measure.regular_of_isAddLeftInvariant (NumberField.isCompactAdicCompletionIntegers F v)
      (by rw [hO.interior_eq]; exact ⟨0, zero_mem _⟩) (slabPush_integers_lt_top v μ hBc).ne
  have hlam := M4aLocalCFT.LocalHaarModulus.measure_smul_integers (slabPush v μ (B : Set (InfiniteAdeleRing F))) t
  rw [slabPush_apply v μ _ ((hO.smul₀ t.ne_zero).measurableSet),
    slabPush_apply v μ _ (isClosed_adicCompletionIntegers v).measurableSet,
    coordAt_preimage_integers_inter_slab] at hlam
  refine distribHaarChar_eq_of_measure_smul_eq_mul (μ := μ) hs0 hs_top ?_
  rw [embUnit_smul_box]
  exact hlam

theorem distribHaarChar_embUnit_eq_local (t : (v.adicCompletion F)ˣ) :
    distribHaarChar (AdeleRing (𝓞 F) F) (embUnit v t) = distribHaarChar (v.adicCompletion F) t := by
  rw [distribHaarChar_embUnit, M4aLocalCFT.LocalHaarModulus.distribHaarChar_adicCompletion]
  rfl

theorem distribHaarChar_eq_one_of_integral {g : (AdeleRing (𝓞 F) F)ˣ} (h1 : ((g : (AdeleRing (𝓞 F) F)ˣ) : AdeleRing (𝓞 F) F).1 = 1)
    (hint : ∀ w : HeightOneSpectrum (𝓞 F), ((g : AdeleRing (𝓞 F) F).2 : FiniteAdeleRing (𝓞 F) F) w ∈ w.adicCompletionIntegers F)
    (hint' : ∀ w : HeightOneSpectrum (𝓞 F), (((g⁻¹ : (AdeleRing (𝓞 F) F)ˣ) : AdeleRing (𝓞 F) F).2 : FiniteAdeleRing (𝓞 F) F) w
      ∈ w.adicCompletionIntegers F) :
    distribHaarChar (AdeleRing (𝓞 F) F) g = 1 := by
  borelize (AdeleRing (𝓞 F) F)
  obtain ⟨B⟩ : Nonempty (PositiveCompacts (InfiniteAdeleRing F)) := inferInstance
  obtain ⟨K₀⟩ : Nonempty (PositiveCompacts (AdeleRing (𝓞 F) F)) := inferInstance
  set μ : Measure (AdeleRing (𝓞 F) F) := addHaarMeasure K₀ with hμ
  have hBc : IsCompact (B : Set (InfiniteAdeleRing F)) := B.isCompact
  have hs_top : μ (box (F := F) (B : Set (InfiniteAdeleRing F))) ≠ ∞ := (isCompact_box hBc).measure_lt_top.ne
  have hs0 : μ (box (F := F) (B : Set (InfiniteAdeleRing F))) ≠ 0 := by
    obtain ⟨b, hb⟩ := B.interior_nonempty
    have hsub : {x : AdeleRing (𝓞 F) F | x.1 ∈ interior (B : Set (InfiniteAdeleRing F)) ∧
        ∀ w : HeightOneSpectrum (𝓞 F), (x.2 : FiniteAdeleRing (𝓞 F) F) w ∈ w.adicCompletionIntegers F}
        ⊆ box (F := F) (B : Set (InfiniteAdeleRing F)) := fun x hx => ⟨interior_subset hx.1, hx.2⟩
    have hne : ({x : AdeleRing (𝓞 F) F | x.1 ∈ interior (B : Set (InfiniteAdeleRing F)) ∧
        ∀ w : HeightOneSpectrum (𝓞 F), (x.2 : FiniteAdeleRing (𝓞 F) F) w ∈ w.adicCompletionIntegers F}).Nonempty :=
      ⟨((b, (0 : FiniteAdeleRing (𝓞 F) F)) : AdeleRing (𝓞 F) F), hb, fun w => zero_mem _⟩
    exact ne_of_gt (lt_of_lt_of_le ((isOpen_openBox (F := F) _).measure_pos μ hne) (measure_mono hsub))
  have h1' : (((g⁻¹ : (AdeleRing (𝓞 F) F)ˣ) : AdeleRing (𝓞 F) F)).1 = 1 := inv_val_fst_eq_one g h1
  have hfix : ∀ (k : (AdeleRing (𝓞 F) F)ˣ), ((k : AdeleRing (𝓞 F) F).1 = 1) →
      (∀ w : HeightOneSpectrum (𝓞 F), ((k : AdeleRing (𝓞 F) F).2 : FiniteAdeleRing (𝓞 F) F) w ∈ w.adicCompletionIntegers F) →
      ∀ x ∈ box (F := F) (B : Set (InfiniteAdeleRing F)), k • x ∈ box (F := F) (B : Set (InfiniteAdeleRing F)) := by
    intro k hk1 hkint x hx
    refine ⟨?_, fun w => ?_⟩
    · show ((k : AdeleRing (𝓞 F) F).1 * x.1) ∈ (B : Set (InfiniteAdeleRing F))
      rw [hk1, one_mul]; exact hx.1
    · show ((k : AdeleRing (𝓞 F) F).2 : FiniteAdeleRing (𝓞 F) F) w * (x.2 : FiniteAdeleRing (𝓞 F) F) w ∈ _
      exact mul_mem (hkint w) (hx.2 w)
  have hset : g • box (F := F) (B : Set (InfiniteAdeleRing F)) = box (F := F) (B : Set (InfiniteAdeleRing F)) := by
    ext y
    constructor
    · rintro ⟨x, hx, rfl⟩
      exact hfix g h1 hint x hx
    · intro hy
      exact ⟨g⁻¹ • y, hfix g⁻¹ h1' hint' y hy, smul_inv_smul g y⟩
  refine distribHaarChar_eq_of_measure_smul_eq_mul (μ := μ) hs0 hs_top ?_
  rw [hset, ENNReal.coe_one, one_mul]

end LG

end NumberField.TateGlobal

end

end Fold_LocalGlobalModulus

section Fold_TateSDecomp3

set_option autoImplicit false

p2m_open "NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField NumberField.AdelicLevel IsDedekindDomain MeasureTheory Set Filter Topology"

open scoped NNReal Pointwise

noncomputable section

namespace NumberField
p2m_export "NumberField" "FinitePlace InfiniteAdeleRing AdeleRing.algebraMap_snd_apply AdeleRing.algebraMap_injective Units.rank mk AdeleRing.algebraMap_fst_apply InfinitePlace.Completion RingOfIntegers InfiniteAdeleRing.coe_norm_eq_abs_norm mixedEmbedding RingOfIntegers.coe_injective mixedEmbedding.mixedSpace InfiniteAdeleRing.ringEquiv_mixedSpace InfinitePlace.Completion.isometry_extensionEmbedding InfinitePlace AdeleRing InfinitePlace.Completion.norm_coe InfiniteAdeleRing.norm_def RingOfIntegers.ext FinitePlace.norm_def InfiniteAdeleRing.norm_eq_zero_of_not_isUnit TateGlobal.ideleNorm TateGlobal.zetaIntegral AdelicVolume.archCentralUnit isCompactAdicCompletionIntegers isOpenAdicCompletionIntegers TateGlobal.integrable_zetaIntegrand AdeleRing.distribHaarChar_algebraMap AdelicFourier.fourierIntegral_mem_schwartzBruhat_of_apply_eq_fourierChar_trace"
namespace TateGlobal
p2m_export "NumberField.TateGlobal" "normOneIdeles ideleNorm ideleNorm_pos zetaIntegral archUnitHom integralOutside ideleNorm_mul mem_normOneIdeles_iff archUnitHom_apply normPowChar coe_normPowChar_apply integrable_zetaIntegrand"
p2m_open "NumberField.TateGlobal NumberField"

variable {F : Type} [Field F] [NumberField F]

theorem countable_numberField (F : Type) [Field F] [NumberField F] : Countable F := by
  have e := (Module.finBasis ℚ F).equivFun.toEquiv
  exact (Equiv.countable_iff e).mpr inferInstance

theorem countable_heightOneSpectrum (F : Type) [Field F] [NumberField F] : Countable (HeightOneSpectrum (𝓞 F)) := by
  haveI : Countable F := countable_numberField F
  haveI : Countable (𝓞 F) :=
    Function.Injective.countable (f := ((↑) : 𝓞 F → F)) NumberField.RingOfIntegers.coe_injective
  haveI : Countable (List (𝓞 F)) := inferInstance
  have hsurj : Function.Surjective (fun l : List (𝓞 F) => Ideal.span {x | x ∈ l}) := by
    intro I
    obtain ⟨s, hs⟩ := (IsNoetherian.noetherian I : I.FG)
    refine ⟨s.toList, ?_⟩
    have hset : {x : 𝓞 F | x ∈ s.toList} = (s : Set (𝓞 F)) := Set.ext fun x => Finset.mem_toList
    show Ideal.span {x | x ∈ s.toList} = I
    rw [hset]
    exact hs
  haveI : Countable (Ideal (𝓞 F)) := hsurj.countable
  exact Function.Injective.countable (f := fun v : HeightOneSpectrum (𝓞 F) => v.asIdeal)
    fun v w h => HeightOneSpectrum.ext h

attribute [local instance] countable_heightOneSpectrum

def ExpIndex (S : Finset (HeightOneSpectrum (𝓞 F))) : Type :=
  {k : HeightOneSpectrum (𝓞 F) →₀ ℤ // ∀ v ∈ S, k v = 0}

scoped instance (S : Finset (HeightOneSpectrum (𝓞 F))) : Countable (ExpIndex (F := F) S) := by
  unfold ExpIndex; infer_instance

section Integral

variable [MeasurableSpace (AdeleRing (𝓞 F) F)ˣ] [BorelSpace (AdeleRing (𝓞 F) F)ˣ]

end Integral

end NumberField.TateGlobal
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal"
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField"

end
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal"

end Fold_TateSDecomp3
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal"

section Fold_TateAssembly

set_option autoImplicit false

p2m_open "NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField NumberField.AdelicLevel IsDedekindDomain Topology TopologicalSpace Set"

noncomputable section

namespace NumberField
p2m_export "NumberField" "FinitePlace InfiniteAdeleRing AdeleRing.algebraMap_snd_apply AdeleRing.algebraMap_injective Units.rank mk AdeleRing.algebraMap_fst_apply InfinitePlace.Completion RingOfIntegers InfiniteAdeleRing.coe_norm_eq_abs_norm mixedEmbedding RingOfIntegers.coe_injective mixedEmbedding.mixedSpace InfiniteAdeleRing.ringEquiv_mixedSpace InfinitePlace.Completion.isometry_extensionEmbedding InfinitePlace AdeleRing InfinitePlace.Completion.norm_coe InfiniteAdeleRing.norm_def RingOfIntegers.ext FinitePlace.norm_def InfiniteAdeleRing.norm_eq_zero_of_not_isUnit TateGlobal.ideleNorm TateGlobal.zetaIntegral AdelicVolume.archCentralUnit isCompactAdicCompletionIntegers isOpenAdicCompletionIntegers TateGlobal.integrable_zetaIntegrand AdeleRing.distribHaarChar_algebraMap AdelicFourier.fourierIntegral_mem_schwartzBruhat_of_apply_eq_fourierChar_trace"
namespace TateGlobal
p2m_export "NumberField.TateGlobal" "normOneIdeles ideleNorm ideleNorm_pos zetaIntegral archUnitHom integralOutside ideleNorm_mul mem_normOneIdeles_iff archUnitHom_apply normPowChar coe_normPowChar_apply integrable_zetaIntegrand"
p2m_open "NumberField.TateGlobal NumberField"

variable {F : Type} [Field F] [NumberField F]

scoped instance instSecondCountableCompletion (w : InfinitePlace F) : SecondCountableTopology w.Completion :=
  (InfinitePlace.Completion.isometry_extensionEmbedding w).isEmbedding.secondCountableTopology

section Assembly

variable (S : Finset (HeightOneSpectrum (𝓞 F)))

abbrev DeepUnits : Type := (v : {v : HeightOneSpectrum (𝓞 F) // v ∉ S}) → (v.1.adicCompletionIntegers F)ˣ

abbrev SUnits : Type := (v : S) → (v.1.adicCompletion F)ˣ

scoped instance instCompactSpaceDeepUnits : CompactSpace (DeepUnits (F := F) S) := by infer_instance

open scoped Classical in
def extendUnits : DeepUnits (F := F) S →* ((v : HeightOneSpectrum (𝓞 F)) → (v.adicCompletionIntegers F)ˣ) where
  toFun o v := if h : v ∈ S then 1 else o ⟨v, h⟩
  map_one' := by
    funext v
    by_cases h : v ∈ S
    · rw [dif_pos h]; rfl
    · rw [dif_neg h]; rfl
  map_mul' o o' := by
    funext v
    by_cases h : v ∈ S
    · rw [Pi.mul_apply, dif_pos h, dif_pos h, dif_pos h, one_mul]
    · rw [Pi.mul_apply, dif_neg h, dif_neg h, dif_neg h]; rfl

open scoped Classical in
theorem extendUnits_apply_of_mem (o : DeepUnits (F := F) S) {v : HeightOneSpectrum (𝓞 F)} (hv : v ∈ S) :
    extendUnits S o v = 1 := by
  show (if h : v ∈ S then (1 : (v.adicCompletionIntegers F)ˣ) else o ⟨v, h⟩) = 1
  rw [dif_pos hv]

open scoped Classical in
theorem extendUnits_apply_of_not_mem (o : DeepUnits (F := F) S) {v : HeightOneSpectrum (𝓞 F)} (hv : v ∉ S) :
    extendUnits S o v = o ⟨v, hv⟩ := by
  show (if h : v ∈ S then (1 : (v.adicCompletionIntegers F)ˣ) else o ⟨v, h⟩) = o ⟨v, hv⟩
  rw [dif_neg hv]

def structureRingHom : ((v : HeightOneSpectrum (𝓞 F)) → v.adicCompletionIntegers F) →+* FiniteAdeleRing (𝓞 F) F where
  toFun x := RestrictedProduct.structureMap
    (fun v : HeightOneSpectrum (𝓞 F) => v.adicCompletion F)
    (fun v : HeightOneSpectrum (𝓞 F) => (v.adicCompletionIntegers F : Set (v.adicCompletion F))) Filter.cofinite x
  map_one' := RestrictedProduct.ext _ _ fun _ => rfl
  map_mul' _ _ := RestrictedProduct.ext _ _ fun _ => rfl
  map_zero' := RestrictedProduct.ext _ _ fun _ => rfl
  map_add' _ _ := RestrictedProduct.ext _ _ fun _ => rfl

def piUnitsInv : ((v : HeightOneSpectrum (𝓞 F)) → (v.adicCompletionIntegers F)ˣ)
    →* ((v : HeightOneSpectrum (𝓞 F)) → v.adicCompletionIntegers F)ˣ :=
  MulEquiv.piUnits.symm.toMonoidHom

def deepAsm : DeepUnits (F := F) S →* (AdeleRing (𝓞 F) F)ˣ :=
  ((Units.map ((finIncl (𝓞 F) F).comp (structureRingHom (F := F)).toMonoidHom)).comp piUnitsInv).comp (extendUnits S)

theorem deepAsm_val_fst (o : DeepUnits (F := F) S) : ((deepAsm S o : (AdeleRing (𝓞 F) F)ˣ) : AdeleRing (𝓞 F) F).1 = 1 :=
  rfl

theorem deepAsm_val_snd_apply (o : DeepUnits (F := F) S) (v : HeightOneSpectrum (𝓞 F)) :
    (((deepAsm S o : (AdeleRing (𝓞 F) F)ˣ) : AdeleRing (𝓞 F) F).2 : FiniteAdeleRing (𝓞 F) F) v
      = ((extendUnits S o v : (v.adicCompletionIntegers F)ˣ) : v.adicCompletionIntegers F) :=
  rfl

theorem unitAtHom_deepAsm_of_not_mem (o : DeepUnits (F := F) S) {v : HeightOneSpectrum (𝓞 F)} (hv : v ∉ S) :
    unitAtHom v (deepAsm S o) = Units.map (v.adicCompletionIntegers F).subtype.toMonoidHom (o ⟨v, hv⟩) := by
  refine Units.ext ?_
  show (((deepAsm S o : (AdeleRing (𝓞 F) F)ˣ) : AdeleRing (𝓞 F) F).2 : FiniteAdeleRing (𝓞 F) F) v = _
  rw [deepAsm_val_snd_apply, extendUnits_apply_of_not_mem S o hv]
  rfl

theorem unitAtHom_deepAsm_of_mem (o : DeepUnits (F := F) S) {v : HeightOneSpectrum (𝓞 F)} (hv : v ∈ S) :
    unitAtHom v (deepAsm S o) = 1 := by
  refine Units.ext ?_
  show (((deepAsm S o : (AdeleRing (𝓞 F) F)ˣ) : AdeleRing (𝓞 F) F).2 : FiniteAdeleRing (𝓞 F) F) v = _
  rw [deepAsm_val_snd_apply, extendUnits_apply_of_mem S o hv]
  rfl

end Assembly
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal"

end NumberField.TateGlobal
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal"
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal"

end
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal"

end Fold_TateAssembly
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal"

section Fold_ArchLocalGlobalModulus

set_option autoImplicit false

p2m_open "NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField NumberField.AdelicLevel NumberField.AdelicVolume IsDedekindDomain MeasureTheory MeasureTheory.Measure Set Filter TopologicalSpace"

open scoped NNReal ENNReal Pointwise Topology

noncomputable section

namespace NumberField
p2m_export "NumberField" "FinitePlace InfiniteAdeleRing AdeleRing.algebraMap_snd_apply AdeleRing.algebraMap_injective Units.rank mk AdeleRing.algebraMap_fst_apply InfinitePlace.Completion RingOfIntegers InfiniteAdeleRing.coe_norm_eq_abs_norm mixedEmbedding RingOfIntegers.coe_injective mixedEmbedding.mixedSpace InfiniteAdeleRing.ringEquiv_mixedSpace InfinitePlace.Completion.isometry_extensionEmbedding InfinitePlace AdeleRing InfinitePlace.Completion.norm_coe InfiniteAdeleRing.norm_def RingOfIntegers.ext FinitePlace.norm_def InfiniteAdeleRing.norm_eq_zero_of_not_isUnit TateGlobal.ideleNorm TateGlobal.zetaIntegral AdelicVolume.archCentralUnit isCompactAdicCompletionIntegers isOpenAdicCompletionIntegers TateGlobal.integrable_zetaIntegrand AdeleRing.distribHaarChar_algebraMap AdelicFourier.fourierIntegral_mem_schwartzBruhat_of_apply_eq_fourierChar_trace"
namespace TateGlobal
p2m_export "NumberField.TateGlobal" "normOneIdeles ideleNorm ideleNorm_pos zetaIntegral archUnitHom integralOutside ideleNorm_mul mem_normOneIdeles_iff archUnitHom_apply normPowChar coe_normPowChar_apply integrable_zetaIntegrand"
p2m_open "NumberField.TateGlobal NumberField"

variable {F : Type} [Field F] [NumberField F]

section LGArch

variable (w : InfinitePlace F)

def archCoord (x : AdeleRing (𝓞 F) F) : w.Completion := x.1 w

theorem continuous_archCoord : Continuous (archCoord (F := F) w) := by
  show Continuous fun x : AdeleRing (𝓞 F) F => (fun y : InfiniteAdeleRing F => y w) (adeleArch (𝓞 F) F x)
  exact (continuous_apply w).comp (continuous_adeleArch (𝓞 F) F)

open scoped Classical in
def archSingle (c : w.Completion) : AdeleRing (𝓞 F) F :=
  ((Function.update (0 : InfiniteAdeleRing F) w c), (0 : FiniteAdeleRing (𝓞 F) F))

open scoped Classical in
theorem archCoord_archSingle_add (c : w.Completion) (x : AdeleRing (𝓞 F) F) :
    archCoord w (archSingle w c + x) = c + archCoord w x := by
  show Function.update (0 : InfiniteAdeleRing F) w c w + x.1 w = c + x.1 w
  rw [Function.update_self]

open scoped Classical in
theorem archSingle_add_fst_of_ne (c : w.Completion) (x : AdeleRing (𝓞 F) F) {w' : InfinitePlace F}
    (hw : w' ≠ w) : (archSingle w c + x).1 w' = x.1 w' := by
  show Function.update (0 : InfiniteAdeleRing F) w c w' + x.1 w' = x.1 w'
  rw [Function.update_of_ne hw]
  exact zero_add _

theorem archSingle_add_snd (c : w.Completion) (x : AdeleRing (𝓞 F) F) : (archSingle w c + x).2 = x.2 := by
  show (0 : FiniteAdeleRing (𝓞 F) F) + x.2 = x.2
  exact zero_add _

def archSlab (B : (w' : InfinitePlace F) → Set (w'.Completion)) : Set (AdeleRing (𝓞 F) F) :=
  {x | (∀ w' : InfinitePlace F, w' ≠ w → x.1 w' ∈ B w') ∧
    ∀ v : HeightOneSpectrum (𝓞 F), (x.2 : FiniteAdeleRing (𝓞 F) F) v ∈ v.adicCompletionIntegers F}

def archBox (B : (w' : InfinitePlace F) → Set (w'.Completion)) : Set (AdeleRing (𝓞 F) F) :=
  box (F := F) (Set.pi Set.univ B)

theorem mem_archBox_iff (B : (w' : InfinitePlace F) → Set (w'.Completion)) (x : AdeleRing (𝓞 F) F) :
    x ∈ archBox B ↔ (∀ w' : InfinitePlace F, x.1 w' ∈ B w') ∧
      ∀ v : HeightOneSpectrum (𝓞 F), (x.2 : FiniteAdeleRing (𝓞 F) F) v ∈ v.adicCompletionIntegers F := by
  constructor
  · rintro ⟨h1, h2⟩
    exact ⟨fun w' => h1 w' (Set.mem_univ _), h2⟩
  · rintro ⟨h1, h2⟩
    exact ⟨fun w' _ => h1 w', h2⟩

theorem preimage_archSingle_add_archSlab (B : (w' : InfinitePlace F) → Set (w'.Completion)) (c : w.Completion) :
    (fun x => archSingle w c + x) ⁻¹' archSlab w B = archSlab w B := by
  ext x
  simp only [Set.mem_preimage, archSlab, Set.mem_setOf_eq, archSingle_add_snd]
  refine and_congr (forall₂_congr fun w' hw => ?_) Iff.rfl
  rw [archSingle_add_fst_of_ne w c x hw]

theorem preimage_archSingle_add_archCoord (c : w.Completion) (E : Set (w.Completion)) :
    (fun x => archSingle w c + x) ⁻¹' (archCoord w ⁻¹' E) = archCoord w ⁻¹' ((fun y => c + y) ⁻¹' E) := by
  ext x
  simp only [Set.mem_preimage, archCoord_archSingle_add]

theorem archCoord_preimage_inter_archSlab (B : (w' : InfinitePlace F) → Set (w'.Completion)) :
    archCoord w ⁻¹' (B w) ∩ archSlab w B = archBox B := by
  ext x
  rw [mem_archBox_iff]
  simp only [Set.mem_inter_iff, Set.mem_preimage, archSlab, Set.mem_setOf_eq, archCoord]
  constructor
  · rintro ⟨hw, hB, hv⟩
    refine ⟨fun w' => ?_, hv⟩
    by_cases h : w' = w
    · subst h; exact hw
    · exact hB w' h
  · rintro ⟨hB, hv⟩
    exact ⟨hB w, fun w' _ => hB w', hv⟩

theorem isCompact_archBox {B : (w' : InfinitePlace F) → Set (w'.Completion)} (hB : ∀ w', IsCompact (B w')) :
    IsCompact (archBox (F := F) B) :=
  isCompact_box (isCompact_univ_pi hB)

theorem isOpen_openArchSlab (B : (w' : InfinitePlace F) → Set (w'.Completion)) :
    IsOpen {x : AdeleRing (𝓞 F) F | (∀ w' : InfinitePlace F, w' ≠ w → x.1 w' ∈ interior (B w')) ∧
      ∀ v : HeightOneSpectrum (𝓞 F), (x.2 : FiniteAdeleRing (𝓞 F) F) v ∈ v.adicCompletionIntegers F} := by
  have h1 : IsOpen {x : AdeleRing (𝓞 F) F | ∀ w' : InfinitePlace F, w' ≠ w → x.1 w' ∈ interior (B w')} := by
    have : {x : AdeleRing (𝓞 F) F | ∀ w' : InfinitePlace F, w' ≠ w → x.1 w' ∈ interior (B w')}
        = ⋂ w' : InfinitePlace F, ⋂ (_ : w' ≠ w), archCoord w' ⁻¹' interior (B w') := by
      ext x; simp [archCoord]
    rw [this]
    exact isOpen_iInter_of_finite fun w' => isOpen_iInter_of_finite fun _ =>
      isOpen_interior.preimage (continuous_archCoord w')
  have h2 : IsOpen {x : AdeleRing (𝓞 F) F | ∀ v : HeightOneSpectrum (𝓞 F),
      (x.2 : FiniteAdeleRing (𝓞 F) F) v ∈ v.adicCompletionIntegers F} :=
    (isOpen_integralFiniteAdeles (𝓞 F) F).preimage (continuous_adeleFin (𝓞 F) F)
  exact h1.inter h2

theorem isOpen_openArchBox (B : (w' : InfinitePlace F) → Set (w'.Completion)) :
    IsOpen {x : AdeleRing (𝓞 F) F | (∀ w' : InfinitePlace F, x.1 w' ∈ interior (B w')) ∧
      ∀ v : HeightOneSpectrum (𝓞 F), (x.2 : FiniteAdeleRing (𝓞 F) F) v ∈ v.adicCompletionIntegers F} := by
  have h1 : IsOpen {x : AdeleRing (𝓞 F) F | ∀ w' : InfinitePlace F, x.1 w' ∈ interior (B w')} := by
    have : {x : AdeleRing (𝓞 F) F | ∀ w' : InfinitePlace F, x.1 w' ∈ interior (B w')}
        = ⋂ w' : InfinitePlace F, archCoord w' ⁻¹' interior (B w') := by
      ext x; simp [archCoord]
    rw [this]
    exact isOpen_iInter_of_finite fun w' => isOpen_interior.preimage (continuous_archCoord w')
  have h2 : IsOpen {x : AdeleRing (𝓞 F) F | ∀ v : HeightOneSpectrum (𝓞 F),
      (x.2 : FiniteAdeleRing (𝓞 F) F) v ∈ v.adicCompletionIntegers F} :=
    (isOpen_integralFiniteAdeles (𝓞 F) F).preimage (continuous_adeleFin (𝓞 F) F)
  exact h1.inter h2

section Measure

variable [MeasurableSpace (AdeleRing (𝓞 F) F)] [BorelSpace (AdeleRing (𝓞 F) F)]
  [MeasurableSpace (w.Completion)] [BorelSpace (w.Completion)]

def archSlabPush (μ : Measure (AdeleRing (𝓞 F) F)) (B : (w' : InfinitePlace F) → Set (w'.Completion)) :
    Measure (w.Completion) :=
  Measure.map (archCoord w) (μ.restrict (archSlab w B))

theorem archSlabPush_apply (μ : Measure (AdeleRing (𝓞 F) F)) (B : (w' : InfinitePlace F) → Set (w'.Completion))
    {E : Set (w.Completion)} (hE : MeasurableSet E) :
    archSlabPush w μ B E = μ (archCoord w ⁻¹' E ∩ archSlab w B) := by
  rw [archSlabPush, Measure.map_apply (continuous_archCoord w).measurable hE,
    Measure.restrict_apply ((continuous_archCoord w).measurable hE)]

theorem isAddLeftInvariant_archSlabPush (μ : Measure (AdeleRing (𝓞 F) F)) [μ.IsAddLeftInvariant]
    (B : (w' : InfinitePlace F) → Set (w'.Completion)) : (archSlabPush w μ B).IsAddLeftInvariant := by
  refine (forall_measure_preimage_add_iff _).mp fun c E hE => ?_
  rw [archSlabPush_apply w μ B hE, archSlabPush_apply w μ B (measurable_const_add c hE),
    ← preimage_archSingle_add_archCoord w c E]
  conv_lhs => rw [← preimage_archSingle_add_archSlab w B c]
  rw [← Set.preimage_inter]
  exact measure_preimage_add μ (archSingle w c) _

theorem archSlabPush_self_lt_top (μ : Measure (AdeleRing (𝓞 F) F)) [IsFiniteMeasureOnCompacts μ]
    {B : (w' : InfinitePlace F) → Set (w'.Completion)} (hB : ∀ w', IsCompact (B w')) :
    archSlabPush w μ B (B w) < ∞ := by
  rw [archSlabPush_apply w μ B (hB w).measurableSet, archCoord_preimage_inter_archSlab]
  exact (isCompact_archBox hB).measure_lt_top

theorem isFiniteMeasureOnCompacts_archSlabPush (μ : Measure (AdeleRing (𝓞 F) F)) [IsFiniteMeasureOnCompacts μ]
    [μ.IsAddLeftInvariant] {B : (w' : InfinitePlace F) → Set (w'.Completion)} (hB : ∀ w', IsCompact (B w'))
    (hBi : (interior (B w)).Nonempty) :
    IsFiniteMeasureOnCompacts (archSlabPush w μ B) := by
  haveI := isAddLeftInvariant_archSlabPush w μ B
  obtain ⟨b₀, hb₀⟩ := hBi
  refine ⟨fun K hK => ?_⟩
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover
    (fun c : w.Completion => (c - b₀) +ᵥ interior (B w))
    (fun c => isOpen_interior.vadd (c - b₀))
    (fun c _ => Set.mem_iUnion.mpr ⟨c, Set.mem_vadd_set.mpr ⟨b₀, hb₀, by simp⟩⟩)
  calc archSlabPush w μ B K
      ≤ archSlabPush w μ B (⋃ c ∈ t, (c - b₀) +ᵥ interior (B w)) := measure_mono ht
    _ ≤ ∑ c ∈ t, archSlabPush w μ B ((c - b₀) +ᵥ interior (B w)) := measure_biUnion_finset_le t _
    _ ≤ ∑ c ∈ t, archSlabPush w μ B ((c - b₀) +ᵥ B w) :=
        Finset.sum_le_sum fun c _ => measure_mono (Set.vadd_set_mono interior_subset)
    _ = ∑ _c ∈ t, archSlabPush w μ B (B w) := by
        refine Finset.sum_congr rfl fun c _ => ?_
        exact measure_vadd _ (c - b₀) _
    _ < ∞ := by
        rw [Finset.sum_const, nsmul_eq_mul]
        exact ENNReal.mul_lt_top (ENNReal.natCast_lt_top _) (archSlabPush_self_lt_top w μ hB)

theorem isOpenPosMeasure_archSlabPush (μ : Measure (AdeleRing (𝓞 F) F)) [IsOpenPosMeasure μ]
    {B : (w' : InfinitePlace F) → Set (w'.Completion)} (hBi : ∀ w', (interior (B w')).Nonempty) :
    IsOpenPosMeasure (archSlabPush w μ B) := by
  classical
  refine ⟨fun U hU hne => ?_⟩
  obtain ⟨c, hc⟩ := hne
  choose b hb using hBi
  rw [archSlabPush_apply w μ B hU.measurableSet]
  have hsub : {x : AdeleRing (𝓞 F) F | (∀ w' : InfinitePlace F, w' ≠ w → x.1 w' ∈ interior (B w')) ∧
        ∀ v : HeightOneSpectrum (𝓞 F), (x.2 : FiniteAdeleRing (𝓞 F) F) v ∈ v.adicCompletionIntegers F}
      ∩ archCoord w ⁻¹' U ⊆ archCoord w ⁻¹' U ∩ archSlab w B := by
    rintro x ⟨⟨h1, h2⟩, h3⟩
    exact ⟨h3, fun w' hw => interior_subset (h1 w' hw), h2⟩
  have hopen := (isOpen_openArchSlab w B).inter (hU.preimage (continuous_archCoord w))
  have hne' : ({x : AdeleRing (𝓞 F) F | (∀ w' : InfinitePlace F, w' ≠ w → x.1 w' ∈ interior (B w')) ∧
        ∀ v : HeightOneSpectrum (𝓞 F), (x.2 : FiniteAdeleRing (𝓞 F) F) v ∈ v.adicCompletionIntegers F}
      ∩ archCoord w ⁻¹' U).Nonempty := by
    refine ⟨((Function.update b w c, (0 : FiniteAdeleRing (𝓞 F) F)) : AdeleRing (𝓞 F) F),
      ⟨fun w' hw => ?_, fun v => zero_mem _⟩, ?_⟩
    · show Function.update b w c w' ∈ interior (B w')
      rw [Function.update_of_ne hw]
      exact hb w'
    · show Function.update b w c w ∈ U
      rw [Function.update_self]
      exact hc
  exact ne_of_gt (lt_of_lt_of_le (hopen.measure_pos μ hne') (measure_mono hsub))

end Measure
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal"

theorem archCentralUnit_val_mul_fst_self (a : (w.Completion)ˣ) (x : AdeleRing (𝓞 F) F) :
    (((archCentralUnit F w a : (AdeleRing (𝓞 F) F)ˣ) : AdeleRing (𝓞 F) F) * x).1 w = (a : w.Completion) * x.1 w := by
  show ((archCentralUnit F w a : (AdeleRing (𝓞 F) F)ˣ) : AdeleRing (𝓞 F) F).1 w * x.1 w = _
  rw [archCentralUnit_fst_self]

theorem archCentralUnit_val_mul_fst_of_ne (a : (w.Completion)ˣ) (x : AdeleRing (𝓞 F) F) {w' : InfinitePlace F}
    (hw : w' ≠ w) :
    (((archCentralUnit F w a : (AdeleRing (𝓞 F) F)ˣ) : AdeleRing (𝓞 F) F) * x).1 w' = x.1 w' := by
  show ((archCentralUnit F w a : (AdeleRing (𝓞 F) F)ˣ) : AdeleRing (𝓞 F) F).1 w' * x.1 w' = _
  rw [archCentralUnit_fst_of_ne w a hw, one_mul]

theorem archCentralUnit_val_mul_snd (a : (w.Completion)ˣ) (x : AdeleRing (𝓞 F) F) :
    (((archCentralUnit F w a : (AdeleRing (𝓞 F) F)ˣ) : AdeleRing (𝓞 F) F) * x).2 = x.2 := by
  show ((archCentralUnit F w a : (AdeleRing (𝓞 F) F)ˣ) : AdeleRing (𝓞 F) F).2 * x.2 = _
  rw [archCentralUnit_snd, one_mul]

theorem archCentralUnit_smul_archBox (a : (w.Completion)ˣ) (B : (w' : InfinitePlace F) → Set (w'.Completion)) :
    (archCentralUnit F w a) • archBox (F := F) B = archCoord w ⁻¹' (a • B w) ∩ archSlab w B := by
  ext x
  rw [Set.mem_smul_set]
  constructor
  · rintro ⟨y, hy, rfl⟩
    rw [mem_archBox_iff] at hy
    obtain ⟨hB, hv⟩ := hy
    refine ⟨?_, fun w' hw => ?_, fun v => ?_⟩
    · show (((archCentralUnit F w a : (AdeleRing (𝓞 F) F)ˣ) : AdeleRing (𝓞 F) F) * y).1 w ∈ a • B w
      rw [archCentralUnit_val_mul_fst_self]
      exact Set.smul_mem_smul_set (hB w)
    · show (((archCentralUnit F w a : (AdeleRing (𝓞 F) F)ˣ) : AdeleRing (𝓞 F) F) * y).1 w' ∈ B w'
      rw [archCentralUnit_val_mul_fst_of_ne w a y hw]
      exact hB w'
    · show ((((archCentralUnit F w a : (AdeleRing (𝓞 F) F)ˣ) : AdeleRing (𝓞 F) F) * y).2 :
          FiniteAdeleRing (𝓞 F) F) v ∈ v.adicCompletionIntegers F
      rw [archCentralUnit_val_mul_snd]
      exact hv v
  · rintro ⟨hw, hB, hv⟩
    refine ⟨(archUnitHom w a⁻¹) • x, ?_, ?_⟩
    · rw [mem_archBox_iff]
      refine ⟨fun w' => ?_, fun v => ?_⟩
      · by_cases h : w' = w
        · subst h
          show (((archCentralUnit F w' a⁻¹ : (AdeleRing (𝓞 F) F)ˣ) : AdeleRing (𝓞 F) F) * x).1 w' ∈ B w'
          rw [archCentralUnit_val_mul_fst_self]
          obtain ⟨b, hb, hbx⟩ := Set.mem_smul_set.mp hw
          have : x.1 w' = (a : w'.Completion) * b := hbx.symm
          rw [this, ← mul_assoc, Units.inv_mul, one_mul]
          exact hb
        · show (((archCentralUnit F w a⁻¹ : (AdeleRing (𝓞 F) F)ˣ) : AdeleRing (𝓞 F) F) * x).1 w' ∈ B w'
          rw [archCentralUnit_val_mul_fst_of_ne w a⁻¹ x h]
          exact hB w' h
      · show ((((archCentralUnit F w a⁻¹ : (AdeleRing (𝓞 F) F)ˣ) : AdeleRing (𝓞 F) F) * x).2 :
            FiniteAdeleRing (𝓞 F) F) v ∈ v.adicCompletionIntegers F
        rw [archCentralUnit_val_mul_snd]
        exact hv v
    · show (archUnitHom w a) • ((archUnitHom w a⁻¹) • x) = x
      rw [map_inv, smul_inv_smul]

theorem distribHaarChar_archCentralUnit (a : (w.Completion)ˣ) :
    distribHaarChar (AdeleRing (𝓞 F) F) (archCentralUnit F w a) = distribHaarChar (w.Completion) a := by
  borelize (AdeleRing (𝓞 F) F)
  borelize (w.Completion)
  set B : (w' : InfinitePlace F) → PositiveCompacts (w'.Completion) := fun w' => Classical.arbitrary _ with hBdef
  obtain ⟨K₀⟩ : Nonempty (PositiveCompacts (AdeleRing (𝓞 F) F)) := inferInstance
  set μ : Measure (AdeleRing (𝓞 F) F) := addHaarMeasure K₀ with hμ
  set Bs : (w' : InfinitePlace F) → Set (w'.Completion) := fun w' => (B w' : Set (w'.Completion)) with hBs
  have hBc : ∀ w', IsCompact (Bs w') := fun w' => (B w').isCompact
  have hBi : ∀ w', (interior (Bs w')).Nonempty := fun w' => (B w').interior_nonempty
  have hs_top : μ (archBox (F := F) Bs) ≠ ∞ := (isCompact_archBox hBc).measure_lt_top.ne
  have hs0 : μ (archBox (F := F) Bs) ≠ 0 := by
    classical
    choose b hb using hBi
    have hsub : {x : AdeleRing (𝓞 F) F | (∀ w' : InfinitePlace F, x.1 w' ∈ interior (Bs w')) ∧
        ∀ v : HeightOneSpectrum (𝓞 F), (x.2 : FiniteAdeleRing (𝓞 F) F) v ∈ v.adicCompletionIntegers F}
        ⊆ archBox (F := F) Bs := by
      intro x hx
      rw [mem_archBox_iff]
      exact ⟨fun w' => interior_subset (hx.1 w'), hx.2⟩
    have hne : ({x : AdeleRing (𝓞 F) F | (∀ w' : InfinitePlace F, x.1 w' ∈ interior (Bs w')) ∧
        ∀ v : HeightOneSpectrum (𝓞 F), (x.2 : FiniteAdeleRing (𝓞 F) F) v ∈ v.adicCompletionIntegers F}).Nonempty :=
      ⟨((b, (0 : FiniteAdeleRing (𝓞 F) F)) : AdeleRing (𝓞 F) F), fun w' => hb w', fun v => zero_mem _⟩
    exact ne_of_gt (lt_of_lt_of_le ((isOpen_openArchBox (F := F) Bs).measure_pos μ hne) (measure_mono hsub))
  haveI := isAddLeftInvariant_archSlabPush w μ Bs
  haveI := isFiniteMeasureOnCompacts_archSlabPush w μ hBc (hBi w)
  haveI := isOpenPosMeasure_archSlabPush w μ hBi
  haveI : (archSlabPush w μ Bs).IsAddHaarMeasure := {}
  haveI : (archSlabPush w μ Bs).Regular :=
    Measure.regular_of_isAddLeftInvariant (hBc w) (hBi w) (archSlabPush_self_lt_top w μ hBc).ne
  have key := distribHaarChar_mul (archSlabPush w μ Bs) a (Bs w)
  rw [archSlabPush_apply w μ Bs ((hBc w).smul (a : (w.Completion)ˣ)).measurableSet,
    archSlabPush_apply w μ Bs (hBc w).measurableSet, archCoord_preimage_inter_archSlab] at key
  refine distribHaarChar_eq_of_measure_smul_eq_mul (μ := μ) hs0 hs_top ?_
  rw [archCentralUnit_smul_archBox]
  exact key.symm

theorem distribHaarChar_archUnitHom (a : (w.Completion)ˣ) :
    distribHaarChar (AdeleRing (𝓞 F) F) (archUnitHom w a) = distribHaarChar (w.Completion) a :=
  distribHaarChar_archCentralUnit w a

end LGArch
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal"

end NumberField.TateGlobal
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal"
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal"

end
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal"

end Fold_ArchLocalGlobalModulus
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal"

section Fold_LocalZetaUnramified

set_option autoImplicit false

p2m_open "MeasureTheory NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField IsDedekindDomain IsDedekindDomain.HeightOneSpectrum IsLocalRing Set"

open LanglandsTunnell.TateLocal

open scoped NNReal ENNReal Pointwise

noncomputable section

namespace M4aLocalCFT

namespace LocalZetaUnramified

variable {F : Type} [Field F] [NumberField F] {v : HeightOneSpectrum (𝓞 F)}

section Shells

variable {ϖ : v.adicCompletionIntegers F}

theorem coe_ne_zero_of_irreducible (hϖ : Irreducible ϖ) :
    ((ϖ : v.adicCompletionIntegers F) : v.adicCompletion F) ≠ 0 :=
  fun h => hϖ.ne_zero (Subtype.ext h)

def piUnit (hϖ : Irreducible ϖ) : (v.adicCompletion F)ˣ := Units.mk0 _ (coe_ne_zero_of_irreducible hϖ)

@[scoped simp] theorem piUnit_val (hϖ : Irreducible ϖ) :
    ((piUnit hϖ : (v.adicCompletion F)ˣ) : v.adicCompletion F)
      = ((ϖ : v.adicCompletionIntegers F) : v.adicCompletion F) := rfl

theorem ord_piUnit (hϖ : Irreducible ϖ) :
    ValuationOrd.ord (v.adicCompletionIntegers F) (Additive.ofMul (piUnit hϖ)) = 1 :=
  ValuationOrd.ord_ofMul_mk0_of_irreducible _ hϖ _

end Shells
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal"

section Measures

variable [MeasurableSpace (v.adicCompletion F)] [BorelSpace (v.adicCompletion F)]

variable {ϖ : v.adicCompletionIntegers F}

variable (μ : Measure (v.adicCompletion F)) [μ.IsAddHaarMeasure] [μ.Regular]

end Measures
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal"

section Integrand

variable {ϖ : v.adicCompletionIntegers F}

end Integrand
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal"

section Zeta

variable [MeasurableSpace (v.adicCompletion F)] [BorelSpace (v.adicCompletion F)]

variable {ϖ : v.adicCompletionIntegers F}

variable (μ : Measure (v.adicCompletion F)) [μ.IsAddHaarMeasure] [μ.Regular]

end Zeta
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal"

end LocalZetaUnramified
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified"

end M4aLocalCFT
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT"

end
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT"

end Fold_LocalZetaUnramified
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT"

section Fold_MulHaarFromAdditive

set_option autoImplicit false

p2m_open "MeasureTheory NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField IsDedekindDomain IsDedekindDomain.HeightOneSpectrum IsLocalRing Set"

open LanglandsTunnell.TateLocal

open scoped NNReal ENNReal Pointwise

noncomputable section

namespace M4aLocalCFT

namespace MulHaarFromAdditive

open LocalZetaUnramified

variable {F : Type} [Field F] [NumberField F] {v : HeightOneSpectrum (𝓞 F)}

variable {ϖ : v.adicCompletionIntegers F}

theorem ord_ofMul_mul (u w : (v.adicCompletion F)ˣ) :
    ValuationOrd.ord (v.adicCompletionIntegers F) (Additive.ofMul (u * w))
      = ValuationOrd.ord (v.adicCompletionIntegers F) (Additive.ofMul u)
        + ValuationOrd.ord (v.adicCompletionIntegers F) (Additive.ofMul w) := by
  have h : Additive.ofMul (u * w) = Additive.ofMul u + Additive.ofMul w := rfl
  rw [h, map_add]

theorem ord_ofMul_zpow_piUnit (hϖ : Irreducible ϖ) (k : ℤ) :
    ValuationOrd.ord (v.adicCompletionIntegers F) (Additive.ofMul (piUnit hϖ ^ k)) = k := by
  have h : Additive.ofMul (piUnit hϖ ^ k) = k • Additive.ofMul (piUnit hϖ) := rfl
  rw [h, map_zsmul, ord_piUnit hϖ, smul_eq_mul, mul_one]

variable [MeasurableSpace (v.adicCompletion F)] [BorelSpace (v.adicCompletion F)]

variable (μ : Measure (v.adicCompletion F)) [μ.IsAddHaarMeasure] [μ.Regular]

variable [MeasurableSpace ((v.adicCompletion F)ˣ)] [BorelSpace ((v.adicCompletion F)ˣ)]

end MulHaarFromAdditive
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT"

end M4aLocalCFT
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT"

end
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT"

section Foot

end Foot
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT"

end Fold_MulHaarFromAdditive
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT"

section Fold_ValuedOrdBridge

set_option autoImplicit false

p2m_open "MeasureTheory NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField IsDedekindDomain IsDedekindDomain.HeightOneSpectrum IsLocalRing Set"

open WithZero Multiplicative

open scoped NNReal ENNReal

noncomputable section

namespace M4aLocalCFT

namespace ValuedOrdBridge

open LocalZetaUnramified MulHaarFromAdditive

variable {F : Type} [Field F] [NumberField F] {v : HeightOneSpectrum (𝓞 F)}

theorem valued_ne_zero_of_ne_zero {x : v.adicCompletion F} (hx : x ≠ 0) :
    Valued.v x ≠ 0 := by
  intro h0
  have h1 : Valued.v x * Valued.v x⁻¹ = 1 := by
    rw [← map_mul, mul_inv_cancel₀ hx, map_one]
  rw [h0, zero_mul] at h1
  exact zero_ne_one h1

theorem valued_le_one_of_mem {x : v.adicCompletion F} (hx : x ∈ v.adicCompletionIntegers F) :
    Valued.v x ≤ 1 :=
  hx

theorem integers_adicCompletionIntegers :
    (Valued.v : Valuation (v.adicCompletion F) ℤᵐ⁰).Integers (v.adicCompletionIntegers F) :=
  Valuation.valuationSubring.integers _

theorem exists_irreducible_valued :
    ∃ ϖ : v.adicCompletionIntegers F, Irreducible ϖ ∧
      Valued.v ((ϖ : v.adicCompletionIntegers F) : v.adicCompletion F)
        = WithZero.exp (-1 : ℤ) := by
  obtain ⟨y, hy⟩ := valuedAdicCompletion_surjective (K := F) (v := v) (WithZero.exp (-1 : ℤ))
  have hy1 : y ∈ v.adicCompletionIntegers F := by
    rw [mem_adicCompletionIntegers, hy, ← WithZero.exp_zero]
    exact WithZero.exp_le_exp.mpr (by norm_num)
  have hy0 : y ≠ 0 := by
    intro h
    rw [h, map_zero] at hy
    exact WithZero.exp_ne_zero hy.symm
  refine ⟨⟨y, hy1⟩, ⟨?_, ?_⟩, hy⟩
  ·
    intro hu
    have h1 := (integers_adicCompletionIntegers (v := v)).one_of_isUnit hu
    rw [show (algebraMap (v.adicCompletionIntegers F) (v.adicCompletion F)) ⟨y, hy1⟩ = y
      from rfl, hy] at h1
    exact absurd ((WithZero.exp_eq_one).mp h1) (by norm_num)
  ·
    rintro a b hab
    have hane : (a : v.adicCompletion F) ≠ 0 := by
      intro h0
      apply hy0
      have : y = (a : v.adicCompletion F) * (b : v.adicCompletion F) := by
        simpa using congrArg Subtype.val hab
      rw [this, h0, zero_mul]
    have hbne : (b : v.adicCompletion F) ≠ 0 := by
      intro h0
      apply hy0
      have : y = (a : v.adicCompletion F) * (b : v.adicCompletion F) := by
        simpa using congrArg Subtype.val hab
      rw [this, h0, mul_zero]
    have hmul : Valued.v ((a : v.adicCompletion F)) * Valued.v ((b : v.adicCompletion F))
        = WithZero.exp (-1 : ℤ) := by
      rw [← map_mul]
      have : (a : v.adicCompletion F) * (b : v.adicCompletion F) = y := by
        simpa using (congrArg Subtype.val hab).symm
      rw [this, hy]
    have hva0 : Valued.v ((a : v.adicCompletion F)) ≠ 0 := by
      exact valued_ne_zero_of_ne_zero hane
    have hvb0 : Valued.v ((b : v.adicCompletion F)) ≠ 0 := by
      exact valued_ne_zero_of_ne_zero hbne
    set s : ℤ := WithZero.log (Valued.v ((a : v.adicCompletion F))) with hs
    set t : ℤ := WithZero.log (Valued.v ((b : v.adicCompletion F))) with ht
    have hexps : Valued.v ((a : v.adicCompletion F)) = WithZero.exp s :=
      (WithZero.exp_log hva0).symm
    have hexpt : Valued.v ((b : v.adicCompletion F)) = WithZero.exp t :=
      (WithZero.exp_log hvb0).symm
    have hsum : s + t = -1 := by
      have := hmul
      rw [hexps, hexpt, ← WithZero.exp_add] at this
      exact WithZero.exp_inj.mp this
    have hsle : s ≤ 0 := by
      have := valued_le_one_of_mem a.2
      rw [hexps, ← WithZero.exp_zero] at this
      exact WithZero.exp_le_exp.mp this
    have htle : t ≤ 0 := by
      have := valued_le_one_of_mem b.2
      rw [hexpt, ← WithZero.exp_zero] at this
      exact WithZero.exp_le_exp.mp this
    rcases (by omega : s = 0 ∨ t = 0) with h0 | h0
    · left
      refine (integers_adicCompletionIntegers (v := v)).isUnit_of_one' (x := a) ?_
      rw [show (algebraMap (v.adicCompletionIntegers F) (v.adicCompletion F)) a
        = (a : v.adicCompletion F) from rfl, hexps, h0, WithZero.exp_zero]
    · right
      refine (integers_adicCompletionIntegers (v := v)).isUnit_of_one' (x := b) ?_
      rw [show (algebraMap (v.adicCompletionIntegers F) (v.adicCompletion F)) b
        = (b : v.adicCompletion F) from rfl, hexpt, h0, WithZero.exp_zero]

variable {ϖ : v.adicCompletionIntegers F}

theorem valued_coe_of_irreducible (hϖ : Irreducible ϖ) :
    Valued.v ((ϖ : v.adicCompletionIntegers F) : v.adicCompletion F)
      = WithZero.exp (-1 : ℤ) := by
  obtain ⟨π₀, hπ₀, hv₀⟩ := exists_irreducible_valued (v := v)
  have hϖK : ((ϖ : v.adicCompletionIntegers F) : v.adicCompletion F) ≠ 0 :=
    coe_ne_zero_of_irreducible hϖ
  have hϖv0 : Valued.v ((ϖ : v.adicCompletionIntegers F) : v.adicCompletion F) ≠ 0 := by
    exact valued_ne_zero_of_ne_zero hϖK
  have hle : Valued.v ((ϖ : v.adicCompletionIntegers F) : v.adicCompletion F) ≤ 1 :=
    valued_le_one_of_mem ϖ.2
  have hne1 : Valued.v ((ϖ : v.adicCompletionIntegers F) : v.adicCompletion F) ≠ 1 := by
    intro h1
    exact hϖ.not_isUnit ((integers_adicCompletionIntegers (v := v)).isUnit_of_one' (x := ϖ) h1)
  set s : ℤ := WithZero.log
    (Valued.v ((ϖ : v.adicCompletionIntegers F) : v.adicCompletion F)) with hs
  have hexps : Valued.v ((ϖ : v.adicCompletionIntegers F) : v.adicCompletion F)
      = WithZero.exp s := (WithZero.exp_log hϖv0).symm
  have hsle : s ≤ 0 := by
    have := hle
    rw [hexps, ← WithZero.exp_zero] at this
    exact WithZero.exp_le_exp.mp this
  have hsne : s ≠ 0 := by
    intro h0
    exact hne1 (by rw [hexps, h0, WithZero.exp_zero])
  have hlev : Valued.v ((ϖ : v.adicCompletionIntegers F) : v.adicCompletion F)
      ≤ Valued.v ((π₀ : v.adicCompletionIntegers F) : v.adicCompletion F) := by
    rw [hexps, hv₀]
    exact WithZero.exp_le_exp.mpr (by omega)
  have hdvd : π₀ ∣ ϖ :=
    ((integers_adicCompletionIntegers (v := v)).le_iff_dvd (x := ϖ) (y := π₀)).mp hlev
  obtain ⟨c, hc⟩ := hdvd
  rcases hϖ.isUnit_or_isUnit hc with hu | hu
  · exact absurd hu hπ₀.not_isUnit
  · have h1 : Valued.v ((c : v.adicCompletionIntegers F) : v.adicCompletion F) = 1 := by
      have := (integers_adicCompletionIntegers (v := v)).one_of_isUnit hu
      rwa [show (algebraMap (v.adicCompletionIntegers F) (v.adicCompletion F)) c
        = (c : v.adicCompletion F) from rfl] at this
    have hcoe : ((ϖ : v.adicCompletionIntegers F) : v.adicCompletion F)
        = ((π₀ : v.adicCompletionIntegers F) : v.adicCompletion F)
          * ((c : v.adicCompletionIntegers F) : v.adicCompletion F) := by
      simpa using congrArg Subtype.val hc
    rw [hcoe, map_mul, hv₀, h1, mul_one]

theorem valued_coe_units_eq_exp_neg_ord (x : (v.adicCompletion F)ˣ) :
    Valued.v ((x : (v.adicCompletion F)ˣ) : v.adicCompletion F)
      = WithZero.exp (-(ValuationOrd.ord (v.adicCompletionIntegers F) (Additive.ofMul x))) := by
  obtain ⟨π₀, hπ₀, hv₀⟩ := exists_irreducible_valued (v := v)
  set n : ℤ := ValuationOrd.ord (v.adicCompletionIntegers F) (Additive.ofMul x) with hn
  set u : (v.adicCompletion F)ˣ := (piUnit hπ₀ ^ n)⁻¹ * x with hu
  have hordu : ValuationOrd.ord (v.adicCompletionIntegers F) (Additive.ofMul u) = 0 := by
    rw [hu, ord_ofMul_mul,
      show ((piUnit hπ₀ ^ n)⁻¹ : (v.adicCompletion F)ˣ) = piUnit hπ₀ ^ (-n) from
        (zpow_neg _ _).symm,
      ord_ofMul_zpow_piUnit hπ₀, ← hn]
    omega
  obtain ⟨w, hw⟩ := (ValuationOrd.ord_eq_zero_iff (v.adicCompletionIntegers F) u).mp hordu
  have hvu : Valued.v ((u : (v.adicCompletion F)ˣ) : v.adicCompletion F) = 1 := by
    have hiso : ((u : (v.adicCompletion F)ˣ) : v.adicCompletion F)
        = (algebraMap (v.adicCompletionIntegers F) (v.adicCompletion F)) (w : _) := by
      rw [← hw]; rfl
    rw [hiso]
    exact (integers_adicCompletionIntegers (v := v)).one_of_isUnit w.isUnit
  have hx : (x : (v.adicCompletion F)ˣ) = piUnit hπ₀ ^ n * u := by
    rw [hu, mul_inv_cancel_left]
  have hvpi : Valued.v (((piUnit hπ₀ ^ n : (v.adicCompletion F)ˣ)) : v.adicCompletion F)
      = WithZero.exp (-n) := by
    have hzpow : (((piUnit hπ₀ ^ n : (v.adicCompletion F)ˣ)) : v.adicCompletion F)
        = (((piUnit hπ₀ : (v.adicCompletion F)ˣ)) : v.adicCompletion F) ^ n := by
      push_cast
      rfl
    rw [hzpow, map_zpow₀, piUnit_val, valued_coe_of_irreducible hπ₀,
      ← WithZero.exp_zsmul, smul_eq_mul, mul_neg_one]
  calc Valued.v ((x : (v.adicCompletion F)ˣ) : v.adicCompletion F)
      = Valued.v ((((piUnit hπ₀ ^ n * u : (v.adicCompletion F)ˣ)) : v.adicCompletion F)) := by
        rw [← hx]
    _ = Valued.v (((piUnit hπ₀ ^ n : (v.adicCompletion F)ˣ)) : v.adicCompletion F)
        * Valued.v ((u : (v.adicCompletion F)ˣ) : v.adicCompletion F) := by
        rw [Units.val_mul, map_mul]
    _ = WithZero.exp (-n) := by rw [hvpi, hvu, mul_one]

end ValuedOrdBridge
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT"

end M4aLocalCFT
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT"

end
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT"

section Foot

end Foot
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT"

end Fold_ValuedOrdBridge
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT"

section Fold_IdeleIdealClass

set_option autoImplicit false

set_option maxHeartbeats 3200000

set_option maxSynthPendingDepth 3

p2m_open "NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal IsDedekindDomain FractionalIdeal"

open scoped nonZeroDivisors

noncomputable section

namespace NumberField
p2m_export "NumberField" "FinitePlace InfiniteAdeleRing AdeleRing.algebraMap_snd_apply AdeleRing.algebraMap_injective Units.rank mk AdeleRing.algebraMap_fst_apply InfinitePlace.Completion RingOfIntegers InfiniteAdeleRing.coe_norm_eq_abs_norm mixedEmbedding RingOfIntegers.coe_injective mixedEmbedding.mixedSpace InfiniteAdeleRing.ringEquiv_mixedSpace InfinitePlace.Completion.isometry_extensionEmbedding InfinitePlace AdeleRing InfinitePlace.Completion.norm_coe InfiniteAdeleRing.norm_def RingOfIntegers.ext FinitePlace.norm_def InfiniteAdeleRing.norm_eq_zero_of_not_isUnit TateGlobal.ideleNorm TateGlobal.zetaIntegral AdelicVolume.archCentralUnit isCompactAdicCompletionIntegers isOpenAdicCompletionIntegers TateGlobal.integrable_zetaIntegrand AdeleRing.distribHaarChar_algebraMap AdelicFourier.fourierIntegral_mem_schwartzBruhat_of_apply_eq_fourierChar_trace"
namespace TateGlobal
p2m_export "NumberField.TateGlobal" "normOneIdeles ideleNorm ideleNorm_pos zetaIntegral archUnitHom integralOutside ideleNorm_mul mem_normOneIdeles_iff archUnitHom_apply normPowChar coe_normPowChar_apply integrable_zetaIntegrand"
p2m_open "NumberField.TateGlobal NumberField"

variable {F : Type} [Field F] [NumberField F]

end NumberField.TateGlobal
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT"
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT"

end
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT"

end Fold_IdeleIdealClass
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT"

section Fold_IdeleIdealClass2

set_option autoImplicit false

p2m_open "NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal IsDedekindDomain FractionalIdeal WithZero"

open scoped nonZeroDivisors

noncomputable section

namespace NumberField
p2m_export "NumberField" "FinitePlace InfiniteAdeleRing AdeleRing.algebraMap_snd_apply AdeleRing.algebraMap_injective Units.rank mk AdeleRing.algebraMap_fst_apply InfinitePlace.Completion RingOfIntegers InfiniteAdeleRing.coe_norm_eq_abs_norm mixedEmbedding RingOfIntegers.coe_injective mixedEmbedding.mixedSpace InfiniteAdeleRing.ringEquiv_mixedSpace InfinitePlace.Completion.isometry_extensionEmbedding InfinitePlace AdeleRing InfinitePlace.Completion.norm_coe InfiniteAdeleRing.norm_def RingOfIntegers.ext FinitePlace.norm_def InfiniteAdeleRing.norm_eq_zero_of_not_isUnit TateGlobal.ideleNorm TateGlobal.zetaIntegral AdelicVolume.archCentralUnit isCompactAdicCompletionIntegers isOpenAdicCompletionIntegers TateGlobal.integrable_zetaIntegrand AdeleRing.distribHaarChar_algebraMap AdelicFourier.fourierIntegral_mem_schwartzBruhat_of_apply_eq_fourierChar_trace"
namespace TateGlobal
p2m_export "NumberField.TateGlobal" "normOneIdeles ideleNorm ideleNorm_pos zetaIntegral archUnitHom integralOutside ideleNorm_mul mem_normOneIdeles_iff archUnitHom_apply normPowChar coe_normPowChar_apply integrable_zetaIntegrand"
p2m_open "NumberField.TateGlobal NumberField"

variable {F : Type} [Field F] [NumberField F]

end NumberField.TateGlobal
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT"
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT"

end
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT"

end Fold_IdeleIdealClass2
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT"

section Fold_ArchLogEmbedding

set_option autoImplicit false

p2m_open "NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal IsDedekindDomain FractionalIdeal M4aHerbrand"

open scoped nonZeroDivisors

noncomputable section

namespace NumberField
p2m_export "NumberField" "FinitePlace InfiniteAdeleRing AdeleRing.algebraMap_snd_apply AdeleRing.algebraMap_injective Units.rank mk AdeleRing.algebraMap_fst_apply InfinitePlace.Completion RingOfIntegers InfiniteAdeleRing.coe_norm_eq_abs_norm mixedEmbedding RingOfIntegers.coe_injective mixedEmbedding.mixedSpace InfiniteAdeleRing.ringEquiv_mixedSpace InfinitePlace.Completion.isometry_extensionEmbedding InfinitePlace AdeleRing InfinitePlace.Completion.norm_coe InfiniteAdeleRing.norm_def RingOfIntegers.ext FinitePlace.norm_def InfiniteAdeleRing.norm_eq_zero_of_not_isUnit TateGlobal.ideleNorm TateGlobal.zetaIntegral AdelicVolume.archCentralUnit isCompactAdicCompletionIntegers isOpenAdicCompletionIntegers TateGlobal.integrable_zetaIntegrand AdeleRing.distribHaarChar_algebraMap AdelicFourier.fourierIntegral_mem_schwartzBruhat_of_apply_eq_fourierChar_trace"
namespace TateGlobal
p2m_export "NumberField.TateGlobal" "normOneIdeles ideleNorm ideleNorm_pos zetaIntegral archUnitHom integralOutside ideleNorm_mul mem_normOneIdeles_iff archUnitHom_apply normPowChar coe_normPowChar_apply integrable_zetaIntegrand"
p2m_open "NumberField.TateGlobal NumberField"

variable {F : Type} [Field F] [NumberField F]

end NumberField.TateGlobal
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT"
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT"

end
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT"

end Fold_ArchLogEmbedding
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT"

section Fold_ArchMulHaarReal

set_option autoImplicit false

open MeasureTheory Set Filter Topology

open LanglandsTunnell.TateLocal

open scoped NNReal ENNReal Pointwise

noncomputable section

namespace M4aLocalCFT

namespace ArchMulHaarReal

variable (μ : Measure ℝ) [μ.IsAddHaarMeasure]

theorem distribHaarChar_real (t : ℝˣ) : distribHaarChar ℝ t = ‖(t : ℝ)‖₊ := by
  refine distribHaarChar_eq_of_measure_smul_eq_mul (μ := volume) (s := Icc (0 : ℝ) 1)
    (by simp [Real.volume_Icc]) (by simp [Real.volume_Icc]) ?_
  have hset : t • Icc (0 : ℝ) 1 = (t : ℝ) • Icc (0 : ℝ) 1 := by
    ext x
    simp only [Set.mem_smul_set, Units.smul_def]
  rw [hset, Measure.addHaar_smul volume (t : ℝ) (Icc (0 : ℝ) 1),
    Module.finrank_self, pow_one, Real.volume_Icc]
  rw [← Real.norm_eq_abs, ofReal_norm]
  rfl

variable [MeasurableSpace ℝˣ] [BorelSpace ℝˣ]

end ArchMulHaarReal
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT"

end M4aLocalCFT
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT"

end
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT"

section Foot

end Foot
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT"

end Fold_ArchMulHaarReal
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT"

section Fold_ArchMulHaarComplex

set_option autoImplicit false

open MeasureTheory Set

open LanglandsTunnell.TateLocal

open scoped NNReal ENNReal Pointwise

noncomputable section

namespace M4aLocalCFT

namespace ArchMulHaarComplex

theorem det_lmul_complex (c : ℂ) :
    LinearMap.det (Algebra.lmul ℝ ℂ c) = Complex.normSq c := by
  have hap : ∀ x : ℂ, (Algebra.lmul ℝ ℂ c) x = c * x := fun _ => rfl
  rw [← LinearMap.det_toMatrix Complex.basisOneI]
  rw [Matrix.det_fin_two]
  simp only [LinearMap.toMatrix_apply, Complex.coe_basisOneI_repr, hap]
  simp [Complex.normSq_apply, Complex.mul_re, Complex.mul_im]

theorem smul_set_eq_image_lmul (c : ℂ) (s : Set ℂ) :
    c • s = (Algebra.lmul ℝ ℂ c) '' s := by
  ext x
  simp [Set.mem_smul_set]

theorem measure_smul_complex (μ : Measure ℂ) [μ.IsAddHaarMeasure] (c : ℂ)
    (s : Set ℂ) :
    μ (c • s) = (‖c‖₊ ^ 2 : ℝ≥0∞) * μ s := by
  rw [smul_set_eq_image_lmul, Measure.addHaar_image_linearMap μ _ s, det_lmul_complex]
  congr 1
  rw [abs_of_nonneg (Complex.normSq_nonneg c), ← Complex.norm_mul_self_eq_normSq,
    ENNReal.ofReal_mul (norm_nonneg c), ofReal_norm, sq]
  rfl

theorem distribHaarChar_complex (t : ℂˣ) : distribHaarChar ℂ t = ‖(t : ℂ)‖₊ ^ 2 := by
  refine distribHaarChar_eq_of_measure_smul_eq_mul (μ := volume)
    (s := Metric.ball (0 : ℂ) 1)
    (ne_of_gt (Metric.measure_ball_pos volume 0 one_pos)) measure_ball_lt_top.ne ?_
  have hset : t • Metric.ball (0 : ℂ) 1 = ((t : ℂ)) • Metric.ball (0 : ℂ) 1 := by
    ext x
    simp only [Set.mem_smul_set, Units.smul_def]
  rw [hset, measure_smul_complex volume (t : ℂ)]
  norm_cast

variable (μ : Measure ℂ) [μ.IsAddHaarMeasure]

variable [MeasurableSpace ℂˣ] [BorelSpace ℂˣ]

end ArchMulHaarComplex
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT"

end M4aLocalCFT
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT"

end
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT"

section Foot

end Foot
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT"

end Fold_ArchMulHaarComplex
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT"

section Fold_ArchMulHaarCompletion

set_option autoImplicit false

p2m_open "MeasureTheory NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField NumberField.InfinitePlace NumberField.InfinitePlace.Completion"

open LanglandsTunnell.TateLocal

open scoped NNReal ENNReal Pointwise

noncomputable section

namespace M4aLocalCFT

namespace ArchMulHaarCompletion

theorem distribHaarChar_eq_of_ringEquiv {K L : Type} [Field K] [Field L]
    [TopologicalSpace K] [IsTopologicalRing K] [LocallyCompactSpace K]
    [MeasurableSpace K] [BorelSpace K]
    [TopologicalSpace L] [IsTopologicalRing L] [LocallyCompactSpace L]
    [MeasurableSpace L] [BorelSpace L]
    (Φ : K ≃+* L) (hΦ : Continuous Φ) (hΦs : Continuous Φ.symm)
    (μL : Measure L) [μL.IsAddHaarMeasure] [μL.Regular]
    {B : Set L} (hB : MeasurableSet B) (hB0 : μL B ≠ 0) (hBt : μL B ≠ ∞)
    (t : Kˣ) :
    distribHaarChar K t = distribHaarChar L (Units.map (Φ : K →+* L).toMonoidHom t) := by
  set e : L ≃+ K := Φ.symm.toAddEquiv with he
  have hecont : Continuous e := hΦs
  have hescont : Continuous e.symm := hΦ
  letI μK : Measure K := μL.map e
  haveI : μK.IsAddHaarMeasure := AddEquiv.isAddHaarMeasure_map μL e hecont hescont
  haveI : μK.Regular :=
    Measure.Regular.map (⟨e.toEquiv, hecont, hescont⟩ : L ≃ₜ K)
  have key : ∀ (S : Set L), MeasurableSet S → μK (⇑Φ ⁻¹' S) = μL S := by
    intro S hS
    have hpre : ⇑e ⁻¹' (⇑Φ ⁻¹' S) = S := by
      ext x
      simp only [Set.mem_preimage, he]
      rw [show (Φ.symm.toAddEquiv x : K) = Φ.symm x from rfl, RingEquiv.apply_symm_apply]
    rw [show μK = μL.map e from rfl,
      Measure.map_apply hecont.measurable (hΦ.measurable hS), hpre]
  have hsmeas : MeasurableSet (⇑Φ ⁻¹' B) := hΦ.measurable hB
  have hs0 : μK (⇑Φ ⁻¹' B) ≠ 0 := by rw [key B hB]; exact hB0
  have hst : μK (⇑Φ ⁻¹' B) ≠ ∞ := by rw [key B hB]; exact hBt
  have hcomm : ∀ (u : Kˣ) (y : K),
      Φ ((u : K) * y) = ((Units.map (Φ : K →+* L).toMonoidHom u : Lˣ) : L) * Φ y := by
    intro u y
    rw [map_mul]
    rfl
  have hts : (t • (⇑Φ ⁻¹' B) : Set K)
      = ⇑Φ ⁻¹' ((Units.map (Φ : K →+* L).toMonoidHom t) • B) := by
    ext x
    constructor
    · rintro ⟨y, hy, rfl⟩
      refine Set.mem_preimage.mpr ?_
      have hfwd : Φ (t • y) = (Units.map (Φ : K →+* L).toMonoidHom t) • Φ y := by
        rw [Units.smul_def, Units.smul_def, smul_eq_mul, smul_eq_mul]
        exact hcomm t y
      show Φ (t • y) ∈ (Units.map (Φ : K →+* L).toMonoidHom t) • B
      rw [hfwd]
      exact Set.smul_mem_smul_set hy
    · intro hx
      have hx' : Φ x ∈ (Units.map (Φ : K →+* L).toMonoidHom t) • B := Set.mem_preimage.mp hx
      refine ⟨(t⁻¹ : Kˣ) • x, Set.mem_preimage.mpr ?_, smul_inv_smul t x⟩
      have hbwd : Φ ((t⁻¹ : Kˣ) • x)
          = ((Units.map (Φ : K →+* L).toMonoidHom t)⁻¹ : Lˣ) • Φ x := by
        rw [Units.smul_def, Units.smul_def, smul_eq_mul, smul_eq_mul, hcomm t⁻¹ x, map_inv]
      rw [hbwd]
      exact Set.mem_smul_set_iff_inv_smul_mem.mp hx'
  have hmul : μK (t • (⇑Φ ⁻¹' B))
      = distribHaarChar L (Units.map (Φ : K →+* L).toMonoidHom t) * μK (⇑Φ ⁻¹' B) := by
    have hBs : MeasurableSet ((Units.map (Φ : K →+* L).toMonoidHom t) • B) := by
      have : ((Units.map (Φ : K →+* L).toMonoidHom t) • B : Set L)
          = (fun y => (((Units.map (Φ : K →+* L).toMonoidHom t)⁻¹ : Lˣ) : L) * y) ⁻¹' B := by
        ext y
        rw [Set.mem_smul_set_iff_inv_smul_mem]
        rfl
      rw [this]
      exact hB.preimage (measurable_const_mul _)
    rw [hts, key _ hBs, key B hB, ← distribHaarChar_mul (μ := μL)]
  exact distribHaarChar_eq_of_measure_smul_eq_mul hs0 hst hmul

variable {F : Type} [Field F]

theorem nnnorm_ringEquivReal {w : InfinitePlace F} (hv : w.IsReal)
    (x : w.Completion) : ‖ringEquivRealOfIsReal hv x‖₊ = ‖x‖₊ := by
  ext
  exact (isometry_extensionEmbeddingOfIsReal hv).norm_map_of_map_zero (map_zero _) x

theorem nnnorm_ringEquivComplex {w : InfinitePlace F} (hv : w.IsComplex)
    (x : w.Completion) : ‖ringEquivComplexOfIsComplex hv x‖₊ = ‖x‖₊ := by
  ext
  exact (isometry_extensionEmbedding w).norm_map_of_map_zero (map_zero _) x

variable (w : InfinitePlace F) [MeasurableSpace w.Completion] [BorelSpace w.Completion]

theorem distribHaarChar_completion_of_isReal (hv : w.IsReal) (t : (w.Completion)ˣ) :
    distribHaarChar w.Completion t = ‖(t : w.Completion)‖₊ ^ 1 := by
  have hiso := isometry_extensionEmbeddingOfIsReal hv
  have hcont : Continuous (ringEquivRealOfIsReal hv) := hiso.continuous
  have hconts : Continuous (ringEquivRealOfIsReal hv).symm := by
    have : Isometry (isometryEquivRealOfIsReal hv).symm := (isometryEquivRealOfIsReal hv).symm.isometry
    exact this.continuous
  rw [distribHaarChar_eq_of_ringEquiv (ringEquivRealOfIsReal hv) hcont hconts volume
    (B := Metric.ball 0 1) measurableSet_ball
    ((Metric.isOpen_ball.measure_pos volume (Metric.nonempty_ball.mpr one_pos)).ne')
    measure_ball_lt_top.ne t, ArchMulHaarReal.distribHaarChar_real, pow_one]
  simp only [Units.coe_map, RingHom.toMonoidHom_eq_coe, MonoidHom.coe_coe]
  exact nnnorm_ringEquivReal hv _

theorem distribHaarChar_completion_of_isComplex (hv : w.IsComplex) (t : (w.Completion)ˣ) :
    distribHaarChar w.Completion t = ‖(t : w.Completion)‖₊ ^ 2 := by
  have hcont : Continuous (ringEquivComplexOfIsComplex hv) := (isometry_extensionEmbedding w).continuous
  have hconts : Continuous (ringEquivComplexOfIsComplex hv).symm := by
    have : Isometry (isometryEquivComplexOfIsComplex hv).symm :=
      (isometryEquivComplexOfIsComplex hv).symm.isometry
    exact this.continuous
  rw [distribHaarChar_eq_of_ringEquiv (ringEquivComplexOfIsComplex hv) hcont hconts volume
    (B := Metric.ball 0 1) measurableSet_ball
    ((Metric.isOpen_ball.measure_pos volume (Metric.nonempty_ball.mpr one_pos)).ne')
    measure_ball_lt_top.ne t, ArchMulHaarComplex.distribHaarChar_complex]
  simp only [Units.coe_map, RingHom.toMonoidHom_eq_coe, MonoidHom.coe_coe]
  exact congrArg (fun a => a ^ 2) (nnnorm_ringEquivComplex hv _)

variable {μ : Measure w.Completion} [μ.IsAddHaarMeasure] [μ.Regular]

variable [MeasurableSpace (w.Completion)ˣ] [BorelSpace (w.Completion)ˣ]

end ArchMulHaarCompletion
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT"

end M4aLocalCFT
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT"

end
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT"

section Foot

end Foot
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT"

end Fold_ArchMulHaarCompletion
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT"

section Fold_Countability

noncomputable section

p2m_open "IsDedekindDomain IsDedekindDomain.HeightOneSpectrum NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField TopologicalSpace Filter"

namespace NumberField
p2m_export "NumberField" "FinitePlace InfiniteAdeleRing AdeleRing.algebraMap_snd_apply AdeleRing.algebraMap_injective Units.rank mk AdeleRing.algebraMap_fst_apply InfinitePlace.Completion RingOfIntegers InfiniteAdeleRing.coe_norm_eq_abs_norm mixedEmbedding RingOfIntegers.coe_injective mixedEmbedding.mixedSpace InfiniteAdeleRing.ringEquiv_mixedSpace InfinitePlace.Completion.isometry_extensionEmbedding InfinitePlace AdeleRing InfinitePlace.Completion.norm_coe InfiniteAdeleRing.norm_def RingOfIntegers.ext FinitePlace.norm_def InfiniteAdeleRing.norm_eq_zero_of_not_isUnit TateGlobal.ideleNorm TateGlobal.zetaIntegral AdelicVolume.archCentralUnit isCompactAdicCompletionIntegers isOpenAdicCompletionIntegers TateGlobal.integrable_zetaIntegrand AdeleRing.distribHaarChar_algebraMap AdelicFourier.fourierIntegral_mem_schwartzBruhat_of_apply_eq_fourierChar_trace"
namespace AdelicCountability
p2m_open "NumberField"

scoped instance instCountableNumberField (K : Type*) [Field K] [NumberField K] : Countable K :=
  (Module.finBasis ℚ K).equivFun.toEquiv.injective.countable

scoped instance instCountableIdeal (R : Type*) [CommRing R] [Countable R] [IsNoetherianRing R] :
    Countable (Ideal R) := by
  have hsurj : Function.Surjective (fun s : Finset R => Ideal.span (s : Set R)) := by
    intro I
    obtain ⟨s, hs⟩ := (IsNoetherian.noetherian I)
    exact ⟨s, hs⟩
  exact hsurj.countable

scoped instance instCountableHeightOneSpectrum (R : Type*) [CommRing R] [IsDedekindDomain R]
    [Countable R] : Countable (HeightOneSpectrum R) := by
  have hinj : Function.Injective (fun v : HeightOneSpectrum R => v.asIdeal) := by
    intro v w h
    exact HeightOneSpectrum.ext h
  exact hinj.countable

scoped instance instCountableUnits {M : Type*} [Monoid M] [Countable M] : Countable Mˣ :=
  Units.val_injective.countable

scoped instance instCountableWithZero {α : Type*} [Countable α] : Countable (WithZero α) := by
  classical
  obtain ⟨f, hf⟩ := Countable.exists_injective_nat α
  refine ⟨⟨fun x => if h : x = 0 then 0 else f (WithZero.unzero h) + 1, fun a b hab => ?_⟩⟩
  dsimp only [] at hab
  by_cases ha : a = 0 <;> by_cases hb : b = 0
  · rw [ha, hb]
  · rw [dif_pos ha, dif_neg hb] at hab
    exact absurd hab.symm (Nat.succ_ne_zero _)
  · rw [dif_neg ha, dif_pos hb] at hab
    exact absurd hab (Nat.succ_ne_zero _)
  · rw [dif_neg ha, dif_neg hb] at hab
    rw [← WithZero.coe_unzero ha, ← WithZero.coe_unzero hb, hf (Nat.add_right_cancel hab)]

theorem isCountablyGenerated_uniformity_of_valued (R : Type*) (Γ₀ : Type*) [Ring R]
    [LinearOrderedCommGroupWithZero Γ₀] [Countable Γ₀] [vR : Valued R Γ₀] :
    (uniformity R).IsCountablyGenerated :=
  (Valued.hasBasis_uniformity R Γ₀).isCountablyGenerated

scoped instance instSecondCountableAdicCompletion (R K : Type*) [CommRing R] [IsDedekindDomain R]
    [Field K] [Algebra R K] [IsFractionRing R K] [Countable K] (v : HeightOneSpectrum R) :
    SecondCountableTopology (v.adicCompletion K) := by
  have hcg : (uniformity (v.adicCompletion K)).IsCountablyGenerated :=
    isCountablyGenerated_uniformity_of_valued _ (WithZero (Multiplicative ℤ))
  have hsep : SeparableSpace (v.adicCompletion K) := by
    have : Countable (WithVal (v.valuation K)) :=
      (WithVal.equiv (v.valuation K)).toEquiv.injective.countable
    infer_instance
  exact UniformSpace.secondCountable_of_separable _

open RestrictedProduct Topology in
theorem secondCountableTopology_restrictedProduct {ι : Type*} [Countable ι]
    {R : ι → Type*} {B : ∀ i, Set (R i)}
    [∀ i, TopologicalSpace (R i)] [∀ i, SecondCountableTopology (R i)]
    (hBo : ∀ i, IsOpen (B i)) :
    SecondCountableTopology (Πʳ i, [R i, B i]_[Filter.cofinite]) := by
  have hprin : ∀ t : Finset ι, Filter.cofinite ≤ Filter.principal ((↑t : Set ι)ᶜ) := fun t =>
    Filter.le_principal_iff.mpr (Filter.mem_cofinite.mpr (by simp))
  have hpiece : ∀ t : Finset ι,
      SecondCountableTopology (Πʳ i, [R i, B i]_[Filter.principal ((↑t : Set ι)ᶜ)]) := fun t =>
    (isEmbedding_coe_of_principal).secondCountableTopology
  set U : Finset ι → Set (Πʳ i, [R i, B i]_[Filter.cofinite]) :=
    fun t => Set.range (inclusion R B (hprin t)) with hU
  have hUopen : ∀ t, IsOpen (U t) := fun t =>
    (isOpenEmbedding_inclusion_principal hBo (hprin t)).isOpen_range
  have hUsc : ∀ t, SecondCountableTopology (U t) := by
    intro t
    haveI := hpiece t
    exact (((isOpenEmbedding_inclusion_principal hBo (hprin t)).isEmbedding.toHomeomorph).symm).isEmbedding.secondCountableTopology
  have hcover : ⋃ t : Finset ι, U t = Set.univ := by
    ext x
    simp only [Set.mem_iUnion, Set.mem_univ, iff_true]
    have hfin : {i | x.1 i ∉ B i}.Finite := Filter.eventually_cofinite.mp x.2
    refine ⟨hfin.toFinset, ⟨x.1, ?_⟩, rfl⟩
    rw [Filter.eventually_principal]
    intro i hi
    by_contra hmem
    exact hi (by simpa using hfin.mem_toFinset.mpr hmem)
  exact TopologicalSpace.secondCountableTopology_of_countable_cover hUopen hcover

open IsDedekindDomain in
open scoped RestrictedProduct in
scoped instance instSecondCountableFiniteAdeleRing (R K : Type*) [CommRing R] [IsDedekindDomain R]
    [Field K] [Algebra R K] [IsFractionRing R K] [Countable R] [Countable K] :
    SecondCountableTopology (FiniteAdeleRing R K) := by
  haveI : SecondCountableTopology
      (Πʳ v : HeightOneSpectrum R, [v.adicCompletion K, v.adicCompletionIntegers K]) :=
    secondCountableTopology_restrictedProduct fun v => Valued.isOpen_valuationSubring _
  exact inferInstanceAs <| SecondCountableTopology <|
    Πʳ v : HeightOneSpectrum R, [v.adicCompletion K, v.adicCompletionIntegers K]

scoped instance instSecondCountableInfiniteAdeleRing (K : Type*) [Field K] [NumberField K] :
    SecondCountableTopology (InfiniteAdeleRing K) := by
  haveI : ∀ v : InfinitePlace K, SecondCountableTopology v.Completion := by
    intro v
    haveI : Countable (WithAbs v.1) := (WithAbs.equiv v.1).toEquiv.injective.countable
    haveI : SecondCountableTopology v.1.Completion := UniformSpace.secondCountable_of_separable _
    exact (NumberField.InfinitePlace.Completion.isometryEquivCompletion v).toHomeomorph.secondCountableTopology
  exact inferInstanceAs <| SecondCountableTopology <| (v : InfinitePlace K) → v.Completion

scoped instance instSecondCountableAdeleRing (R K : Type*) [CommRing R] [IsDedekindDomain R]
    [Field K] [NumberField K] [Algebra R K] [IsFractionRing R K] [Countable R] :
    SecondCountableTopology (AdeleRing R K) :=
  inferInstanceAs <| SecondCountableTopology (InfiniteAdeleRing K × FiniteAdeleRing R K)

end NumberField.AdelicCountability
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT"

end
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

end Fold_Countability
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

section Fold_FujisakiC1

p2m_open "MeasureTheory NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal M4aHerbrand"

namespace M4aLocalCFT
namespace FujisakiC1

variable (F : Type) [Field F] [NumberField F]
    [MeasurableSpace (AdeleRing (𝓞 F) F)] [BorelSpace (AdeleRing (𝓞 F) F)]

end M4aLocalCFT.FujisakiC1
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

end Fold_FujisakiC1
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

section Fold_FujisakiC3

set_option autoImplicit false

set_option maxHeartbeats 3200000

set_option maxSynthPendingDepth 3

p2m_open "MeasureTheory NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal NumberField.InfinitePlace NumberField.InfinitePlace.Completion M4aHerbrand P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT"

open scoped NNReal

noncomputable section

namespace M4aLocalCFT
namespace FujisakiC3

variable (F : Type) [Field F] [NumberField F]

theorem ideleNorm_archCentralUnit (w : InfinitePlace F) (a : (w.Completion)ˣ) :
    ideleNorm F (NumberField.AdelicVolume.archCentralUnit F w a) =
      ((distribHaarChar (w.Completion) a : ℝ≥0) : ℝ) := by
  unfold ideleNorm
  rw [distribHaarChar_archCentralUnit]

end M4aLocalCFT.FujisakiC3
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

end
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

end Fold_FujisakiC3
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

section Fold_FujisakiC3b

set_option autoImplicit false

set_option maxHeartbeats 3200000

set_option maxSynthPendingDepth 3

p2m_open "MeasureTheory NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal NumberField.InfinitePlace NumberField.InfinitePlace.Completion M4aHerbrand P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT"

open scoped NNReal

noncomputable section

namespace M4aLocalCFT
namespace FujisakiC3

variable {F : Type} [Field F] [NumberField F]

omit [NumberField F] in
theorem distribHaarChar_completion_eq_pow_mult (w : InfinitePlace F)
    [MeasurableSpace w.Completion] [BorelSpace w.Completion] (t : (w.Completion)ˣ) :
    distribHaarChar w.Completion t = ‖(t : w.Completion)‖₊ ^ w.mult := by
  rcases isReal_or_isComplex w with hv | hv
  · rw [ArchMulHaarCompletion.distribHaarChar_completion_of_isReal w hv, mult_isReal ⟨w, hv⟩]
  · rw [ArchMulHaarCompletion.distribHaarChar_completion_of_isComplex w hv, mult_isComplex ⟨w, hv⟩]

theorem ideleNorm_archUnitHom (w : InfinitePlace F) (a : (w.Completion)ˣ) :
    ideleNorm F (archUnitHom w a) = ‖(a : w.Completion)‖ ^ w.mult := by
  borelize (w.Completion)
  rw [archUnitHom_apply, ideleNorm_archCentralUnit, distribHaarChar_completion_eq_pow_mult]
  push_cast
  rfl

end M4aLocalCFT.FujisakiC3
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

end
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

end Fold_FujisakiC3b
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

section Fold_TateAssembly2

set_option autoImplicit false

p2m_open "NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField NumberField.AdelicLevel IsDedekindDomain Topology TopologicalSpace Set Filter"

noncomputable section

namespace NumberField
p2m_export "NumberField" "FinitePlace InfiniteAdeleRing AdeleRing.algebraMap_snd_apply AdeleRing.algebraMap_injective Units.rank mk AdeleRing.algebraMap_fst_apply InfinitePlace.Completion RingOfIntegers InfiniteAdeleRing.coe_norm_eq_abs_norm mixedEmbedding RingOfIntegers.coe_injective mixedEmbedding.mixedSpace InfiniteAdeleRing.ringEquiv_mixedSpace InfinitePlace.Completion.isometry_extensionEmbedding InfinitePlace AdeleRing InfinitePlace.Completion.norm_coe InfiniteAdeleRing.norm_def RingOfIntegers.ext FinitePlace.norm_def InfiniteAdeleRing.norm_eq_zero_of_not_isUnit TateGlobal.ideleNorm TateGlobal.zetaIntegral AdelicVolume.archCentralUnit isCompactAdicCompletionIntegers isOpenAdicCompletionIntegers TateGlobal.integrable_zetaIntegrand AdeleRing.distribHaarChar_algebraMap AdelicFourier.fourierIntegral_mem_schwartzBruhat_of_apply_eq_fourierChar_trace"
namespace TateGlobal
p2m_export "NumberField.TateGlobal" "normOneIdeles ideleNorm ideleNorm_pos zetaIntegral archUnitHom integralOutside ideleNorm_mul mem_normOneIdeles_iff archUnitHom_apply normPowChar coe_normPowChar_apply integrable_zetaIntegrand"
p2m_open "NumberField.TateGlobal NumberField"

variable {F : Type} [Field F] [NumberField F]

theorem idele_ext {x y : (AdeleRing (𝓞 F) F)ˣ} (harch : archUnits x = archUnits y)
    (hfin : ∀ v : HeightOneSpectrum (𝓞 F), unitAtHom v x = unitAtHom v y) : x = y := by
  refine Units.ext (Prod.ext ?_ ?_)
  · exact congrArg Units.val harch
  · refine RestrictedProduct.ext (fun v : HeightOneSpectrum (𝓞 F) => v.adicCompletion F)
      (fun v : HeightOneSpectrum (𝓞 F) => (v.adicCompletionIntegers F : Set (v.adicCompletion F))) fun v => ?_
    exact congrArg Units.val (hfin v)

section EmbUnitContinuity

variable (v : HeightOneSpectrum (𝓞 F))

end EmbUnitContinuity
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

section Assembly2

variable (S : Finset (HeightOneSpectrum (𝓞 F)))

def archAsm : (InfiniteAdeleRing F)ˣ →* (AdeleRing (𝓞 F) F)ˣ where
  toFun a :=
    { val := ((a : InfiniteAdeleRing F), 1)
      inv := (((a⁻¹ : (InfiniteAdeleRing F)ˣ) : InfiniteAdeleRing F), 1)
      val_inv := Prod.ext a.mul_inv (one_mul 1)
      inv_val := Prod.ext a.inv_mul (one_mul 1) }
  map_one' := Units.ext rfl
  map_mul' _ _ := Units.ext (Prod.ext rfl (one_mul 1).symm)

theorem archUnits_archAsm (a : (InfiniteAdeleRing F)ˣ) : archUnits (archAsm (F := F) a) = a := Units.ext rfl

theorem unitAtHom_archAsm (a : (InfiniteAdeleRing F)ˣ) (v : HeightOneSpectrum (𝓞 F)) :
    unitAtHom v (archAsm (F := F) a) = 1 :=
  Units.ext rfl

def sAsm : SUnits (F := F) S →* (AdeleRing (𝓞 F) F)ˣ where
  toFun t := ∏ v : S, embUnit v.1 (t v)
  map_one' := by simp only [Pi.one_apply, map_one, Finset.prod_const_one]
  map_mul' t t' := by simp only [Pi.mul_apply, map_mul, Finset.prod_mul_distrib]

theorem sAsm_apply (t : SUnits (F := F) S) : sAsm S t = ∏ v : S, embUnit v.1 (t v) := rfl

theorem archUnits_sAsm (t : SUnits (F := F) S) : archUnits (sAsm S t) = 1 := by
  rw [sAsm_apply, map_prod]
  refine Finset.prod_eq_one fun v _ => ?_
  exact Units.ext (embUnit_val_fst v.1 (t v))

theorem unitAtHom_sAsm_of_mem (t : SUnits (F := F) S) {v : HeightOneSpectrum (𝓞 F)} (hv : v ∈ S) :
    unitAtHom v (sAsm S t) = t ⟨v, hv⟩ := by
  rw [sAsm_apply, map_prod]
  rw [Finset.prod_eq_single (⟨v, hv⟩ : S)]
  · exact unitAtHom_embUnit_self v (t ⟨v, hv⟩)
  · intro w _ hw
    have hwv : (w.1 : HeightOneSpectrum (𝓞 F)) ≠ v := fun h => hw (Subtype.ext h)
    exact unitAtHom_embUnit_of_ne (Ne.symm hwv) (t w)
  · intro h
    exact absurd (Finset.mem_univ _) h

theorem unitAtHom_sAsm_of_not_mem (t : SUnits (F := F) S) {v : HeightOneSpectrum (𝓞 F)} (hv : v ∉ S) :
    unitAtHom v (sAsm S t) = 1 := by
  rw [sAsm_apply, map_prod]
  refine Finset.prod_eq_one fun w _ => ?_
  have hwv : (w.1 : HeightOneSpectrum (𝓞 F)) ≠ v := fun h => hv (h ▸ w.2)
  exact unitAtHom_embUnit_of_ne (Ne.symm hwv) (t w)

abbrev Q : Type := (InfiniteAdeleRing F)ˣ × (SUnits (F := F) S × DeepUnits (F := F) S)

def asm : Q (F := F) S →* (AdeleRing (𝓞 F) F)ˣ :=
  MonoidHom.coprod archAsm (MonoidHom.coprod (sAsm S) (deepAsm S))

theorem asm_apply (q : Q (F := F) S) : asm S q = archAsm q.1 * (sAsm S q.2.1 * deepAsm S q.2.2) := rfl

theorem archUnits_deepAsm (o : DeepUnits (F := F) S) : archUnits (deepAsm S o) = 1 :=
  Units.ext (deepAsm_val_fst S o)

theorem archUnits_asm (q : Q (F := F) S) : archUnits (asm S q) = q.1 := by
  rw [asm_apply, map_mul, map_mul, archUnits_archAsm, archUnits_sAsm, archUnits_deepAsm, mul_one, mul_one]

theorem unitAtHom_asm_of_mem (q : Q (F := F) S) {v : HeightOneSpectrum (𝓞 F)} (hv : v ∈ S) :
    unitAtHom v (asm S q) = q.2.1 ⟨v, hv⟩ := by
  rw [asm_apply, map_mul, map_mul, unitAtHom_archAsm, unitAtHom_sAsm_of_mem S q.2.1 hv,
    unitAtHom_deepAsm_of_mem S q.2.2 hv, one_mul, mul_one]

theorem unitAtHom_asm_of_not_mem (q : Q (F := F) S) {v : HeightOneSpectrum (𝓞 F)} (hv : v ∉ S) :
    unitAtHom v (asm S q) = Units.map (v.adicCompletionIntegers F).subtype.toMonoidHom (q.2.2 ⟨v, hv⟩) := by
  rw [asm_apply, map_mul, map_mul, unitAtHom_archAsm, unitAtHom_sAsm_of_not_mem S q.2.1 hv,
    unitAtHom_deepAsm_of_not_mem S q.2.2 hv, one_mul, one_mul]

open scoped Classical in
def deepCoordAt (v : HeightOneSpectrum (𝓞 F)) (x : (AdeleRing (𝓞 F) F)ˣ) : (v.adicCompletionIntegers F)ˣ :=
  if h : (unitAtHom v x : v.adicCompletion F) ∈ v.adicCompletionIntegers F ∧
      (((unitAtHom v x)⁻¹ : (v.adicCompletion F)ˣ) : v.adicCompletion F) ∈ v.adicCompletionIntegers F then
    { val := ⟨(unitAtHom v x : v.adicCompletion F), h.1⟩
      inv := ⟨(((unitAtHom v x)⁻¹ : (v.adicCompletion F)ˣ) : v.adicCompletion F), h.2⟩
      val_inv := Subtype.ext (unitAtHom v x).mul_inv
      inv_val := Subtype.ext (unitAtHom v x).inv_mul }
  else 1

open scoped Classical in
theorem deepCoordAt_spec (v : HeightOneSpectrum (𝓞 F)) (x : (AdeleRing (𝓞 F) F)ˣ)
    (h : (unitAtHom v x : v.adicCompletion F) ∈ v.adicCompletionIntegers F ∧
      (((unitAtHom v x)⁻¹ : (v.adicCompletion F)ˣ) : v.adicCompletion F) ∈ v.adicCompletionIntegers F) :
    Units.map (v.adicCompletionIntegers F).subtype.toMonoidHom (deepCoordAt v x) = unitAtHom v x := by
  refine Units.ext ?_
  show (((deepCoordAt v x : (v.adicCompletionIntegers F)ˣ) : v.adicCompletionIntegers F) : v.adicCompletion F) = _
  rw [deepCoordAt, dif_pos h]

def coord (x : (AdeleRing (𝓞 F) F)ˣ) : Q (F := F) S :=
  (archUnits x, (fun v => unitAtHom v.1 x, fun v => deepCoordAt v.1 x))

theorem asm_coord {u : (AdeleRing (𝓞 F) F)ˣ} (hu : u ∈ unitsOutside S) : asm S (coord S u) = u := by
  refine idele_ext (archUnits_asm S _) fun v => ?_
  by_cases hv : v ∈ S
  · exact (unitAtHom_asm_of_mem S (coord S u) hv).trans rfl
  · rw [unitAtHom_asm_of_not_mem S _ hv]
    show Units.map (v.adicCompletionIntegers F).subtype.toMonoidHom (deepCoordAt v u) = unitAtHom v u
    rw [mem_unitsOutside_iff] at hu
    refine deepCoordAt_spec v u ⟨?_, ?_⟩
    · exact hu.1 v hv
    · rw [← map_inv]; exact hu.2 v hv

theorem continuous_unitAtHom (v : HeightOneSpectrum (𝓞 F)) : Continuous (unitAtHom (F := F) v) :=
  Units.continuous_map ((continuous_finAdeleEval (𝓞 F) F v).comp (continuous_adeleFin (𝓞 F) F))

theorem continuous_archUnits : Continuous (archUnits (F := F)) :=
  Units.continuous_map (continuous_adeleArch (𝓞 F) F)

theorem continuousOn_deepCoordAt {v : HeightOneSpectrum (𝓞 F)} (hv : v ∉ S) :
    ContinuousOn (deepCoordAt (F := F) v) (unitsOutside S) := by
  classical
  have key : ∀ u ∈ (unitsOutside S : Set (AdeleRing (𝓞 F) F)ˣ),
      (unitAtHom v u : v.adicCompletion F) ∈ v.adicCompletionIntegers F ∧
        (((unitAtHom v u)⁻¹ : (v.adicCompletion F)ˣ) : v.adicCompletion F) ∈ v.adicCompletionIntegers F := by
    intro u hu
    have hu' := (mem_unitsOutside_iff S u).mp hu
    refine ⟨hu'.1 v hv, ?_⟩
    rw [← map_inv]; exact hu'.2 v hv
  rw [continuousOn_iff_continuous_restrict]
  have c1 : Continuous fun u : (unitsOutside S : Set (AdeleRing (𝓞 F) F)ˣ) =>
      (⟨(unitAtHom v (u : (AdeleRing (𝓞 F) F)ˣ) : v.adicCompletion F), (key u u.2).1⟩ : v.adicCompletionIntegers F) :=
    (Units.continuous_val.comp ((continuous_unitAtHom v).comp continuous_subtype_val)).subtype_mk _
  have c2 : Continuous fun u : (unitsOutside S : Set (AdeleRing (𝓞 F) F)ˣ) =>
      (⟨(((unitAtHom v (u : (AdeleRing (𝓞 F) F)ˣ))⁻¹ : (v.adicCompletion F)ˣ) : v.adicCompletion F), (key u u.2).2⟩ :
        v.adicCompletionIntegers F) :=
    (Units.continuous_coe_inv.comp ((continuous_unitAtHom v).comp continuous_subtype_val)).subtype_mk _
  refine Units.continuous_iff.mpr ⟨c1.congr fun u => ?_, c2.congr fun u => ?_⟩
  · refine Subtype.ext ?_
    show (unitAtHom v (u : (AdeleRing (𝓞 F) F)ˣ) : v.adicCompletion F)
      = (((deepCoordAt v (u : (AdeleRing (𝓞 F) F)ˣ) : (v.adicCompletionIntegers F)ˣ) : v.adicCompletionIntegers F)
          : v.adicCompletion F)
    rw [deepCoordAt, dif_pos (key u u.2)]
  · refine Subtype.ext ?_
    have e : ((deepCoordAt v (u : (AdeleRing (𝓞 F) F)ˣ))⁻¹ : (v.adicCompletionIntegers F)ˣ)
        = (deepCoordAt v (u : (AdeleRing (𝓞 F) F)ˣ))⁻¹ := rfl
    show (((unitAtHom v (u : (AdeleRing (𝓞 F) F)ˣ))⁻¹ : (v.adicCompletion F)ˣ) : v.adicCompletion F)
      = ((((deepCoordAt v (u : (AdeleRing (𝓞 F) F)ˣ))⁻¹ : (v.adicCompletionIntegers F)ˣ) : v.adicCompletionIntegers F)
          : v.adicCompletion F)
    rw [deepCoordAt, dif_pos (key u u.2)]
    rfl

theorem continuousOn_coord : ContinuousOn (coord (F := F) S) (unitsOutside S) := by
  have h1 : ContinuousOn (fun x : (AdeleRing (𝓞 F) F)ˣ => archUnits x) (unitsOutside S) :=
    continuous_archUnits.continuousOn
  have h2 : ContinuousOn (fun x : (AdeleRing (𝓞 F) F)ˣ => fun v : S => unitAtHom v.1 x) (unitsOutside S) :=
    (continuous_pi fun v : S => continuous_unitAtHom (F := F) v.1).continuousOn
  have h3 : ContinuousOn (fun x : (AdeleRing (𝓞 F) F)ˣ => fun v : {v : HeightOneSpectrum (𝓞 F) // v ∉ S} =>
      deepCoordAt v.1 x) (unitsOutside S) :=
    continuousOn_pi.mpr fun v => continuousOn_deepCoordAt S v.2
  exact h1.prodMk (h2.prodMk h3)

end Assembly2
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

end NumberField.TateGlobal
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

end
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

end Fold_TateAssembly2
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

section Fold_TateAssembly3

set_option autoImplicit false

p2m_open "NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField IsDedekindDomain MeasureTheory Topology Set"

noncomputable section

namespace NumberField
p2m_export "NumberField" "FinitePlace InfiniteAdeleRing AdeleRing.algebraMap_snd_apply AdeleRing.algebraMap_injective Units.rank mk AdeleRing.algebraMap_fst_apply InfinitePlace.Completion RingOfIntegers InfiniteAdeleRing.coe_norm_eq_abs_norm mixedEmbedding RingOfIntegers.coe_injective mixedEmbedding.mixedSpace InfiniteAdeleRing.ringEquiv_mixedSpace InfinitePlace.Completion.isometry_extensionEmbedding InfinitePlace AdeleRing InfinitePlace.Completion.norm_coe InfiniteAdeleRing.norm_def RingOfIntegers.ext FinitePlace.norm_def InfiniteAdeleRing.norm_eq_zero_of_not_isUnit TateGlobal.ideleNorm TateGlobal.zetaIntegral AdelicVolume.archCentralUnit isCompactAdicCompletionIntegers isOpenAdicCompletionIntegers TateGlobal.integrable_zetaIntegrand AdeleRing.distribHaarChar_algebraMap AdelicFourier.fourierIntegral_mem_schwartzBruhat_of_apply_eq_fourierChar_trace"
namespace TateGlobal
p2m_export "NumberField.TateGlobal" "normOneIdeles ideleNorm ideleNorm_pos zetaIntegral archUnitHom integralOutside ideleNorm_mul mem_normOneIdeles_iff archUnitHom_apply normPowChar coe_normPowChar_apply integrable_zetaIntegrand"
p2m_open "NumberField.TateGlobal NumberField"

variable {F : Type} [Field F] [NumberField F]

section Pullback

variable (S : Finset (HeightOneSpectrum (𝓞 F)))

variable [MeasurableSpace (AdeleRing (𝓞 F) F)ˣ] [BorelSpace (AdeleRing (𝓞 F) F)ˣ]

variable [MeasurableSpace (Q (F := F) S)] [BorelSpace (Q (F := F) S)]

end Pullback
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

end NumberField.TateGlobal
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

end
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

end Fold_TateAssembly3
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

section Fold_TateReference

set_option autoImplicit false

p2m_open "NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField IsDedekindDomain MeasureTheory MeasureTheory.Measure Topology TopologicalSpace Set"

open M4aLocalCFT LanglandsTunnell.TateLocal

open scoped NNReal ENNReal

noncomputable section

namespace NumberField
p2m_export "NumberField" "FinitePlace InfiniteAdeleRing AdeleRing.algebraMap_snd_apply AdeleRing.algebraMap_injective Units.rank mk AdeleRing.algebraMap_fst_apply InfinitePlace.Completion RingOfIntegers InfiniteAdeleRing.coe_norm_eq_abs_norm mixedEmbedding RingOfIntegers.coe_injective mixedEmbedding.mixedSpace InfiniteAdeleRing.ringEquiv_mixedSpace InfinitePlace.Completion.isometry_extensionEmbedding InfinitePlace AdeleRing InfinitePlace.Completion.norm_coe InfiniteAdeleRing.norm_def RingOfIntegers.ext FinitePlace.norm_def InfiniteAdeleRing.norm_eq_zero_of_not_isUnit TateGlobal.ideleNorm TateGlobal.zetaIntegral AdelicVolume.archCentralUnit isCompactAdicCompletionIntegers isOpenAdicCompletionIntegers TateGlobal.integrable_zetaIntegrand AdeleRing.distribHaarChar_algebraMap AdelicFourier.fourierIntegral_mem_schwartzBruhat_of_apply_eq_fourierChar_trace"
namespace TateGlobal
p2m_export "NumberField.TateGlobal" "normOneIdeles ideleNorm ideleNorm_pos zetaIntegral archUnitHom integralOutside ideleNorm_mul mem_normOneIdeles_iff archUnitHom_apply normPowChar coe_normPowChar_apply integrable_zetaIntegrand"
p2m_open "NumberField.TateGlobal NumberField"

section RangeVal

variable {K : Type*} [GroupWithZero K]

end RangeVal
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

section CompVal

variable {K : Type*} [Field K] [TopologicalSpace K] [IsTopologicalRing K] [LocallyCompactSpace K]
  [MeasurableSpace K] [MeasurableSingletonClass K]

variable [MeasurableSpace Kˣ]

end CompVal
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

variable {F : Type} [Field F] [NumberField F]

attribute [local instance] countable_heightOneSpectrum

section Instances

variable (S : Finset (HeightOneSpectrum (𝓞 F)))

variable [∀ v : HeightOneSpectrum (𝓞 F), MeasurableSpace (v.adicCompletionIntegers F)ˣ]
  [∀ v : HeightOneSpectrum (𝓞 F), BorelSpace (v.adicCompletionIntegers F)ˣ]

variable [∀ v : HeightOneSpectrum (𝓞 F), MeasurableSpace (v.adicCompletion F)ˣ]
  [∀ v : HeightOneSpectrum (𝓞 F), BorelSpace (v.adicCompletion F)ˣ]

variable [MeasurableSpace (InfiniteAdeleRing F)ˣ] [BorelSpace (InfiniteAdeleRing F)ˣ]

end Instances
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

section Deep

variable (S : Finset (HeightOneSpectrum (𝓞 F)))

variable [∀ v : HeightOneSpectrum (𝓞 F), MeasurableSpace (v.adicCompletionIntegers F)ˣ]
  [∀ v : HeightOneSpectrum (𝓞 F), BorelSpace (v.adicCompletionIntegers F)ˣ]

end Deep
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

section SFactor

variable (S : Finset (HeightOneSpectrum (𝓞 F)))

variable [∀ v : HeightOneSpectrum (𝓞 F), MeasurableSpace (v.adicCompletion F)]
  [∀ v : HeightOneSpectrum (𝓞 F), BorelSpace (v.adicCompletion F)]
  [∀ v : HeightOneSpectrum (𝓞 F), MeasurableSpace (v.adicCompletion F)ˣ]
  [∀ v : HeightOneSpectrum (𝓞 F), BorelSpace (v.adicCompletion F)ˣ]

end SFactor
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

section Arch

def archPiUnits : (InfiniteAdeleRing F)ˣ ≃ₜ* ((w : InfinitePlace F) → (w.Completion)ˣ) :=
  ContinuousMulEquiv.piUnits

omit [NumberField F] in
theorem archPiUnits_apply (a : (InfiniteAdeleRing F)ˣ) (w : InfinitePlace F) :
    ((archPiUnits a w : (w.Completion)ˣ) : w.Completion) = (a : InfiniteAdeleRing F) w := rfl

variable [∀ w : InfinitePlace F, MeasurableSpace (w.Completion)] [∀ w : InfinitePlace F, BorelSpace (w.Completion)]
  [∀ w : InfinitePlace F, MeasurableSpace (w.Completion)ˣ] [∀ w : InfinitePlace F, BorelSpace (w.Completion)ˣ]

variable [MeasurableSpace (InfiniteAdeleRing F)ˣ] [BorelSpace (InfiniteAdeleRing F)ˣ]

end Arch
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

section Reference

variable (S : Finset (HeightOneSpectrum (𝓞 F)))

variable [∀ v : HeightOneSpectrum (𝓞 F), MeasurableSpace (v.adicCompletionIntegers F)ˣ]
  [∀ v : HeightOneSpectrum (𝓞 F), BorelSpace (v.adicCompletionIntegers F)ˣ]
  [∀ v : HeightOneSpectrum (𝓞 F), MeasurableSpace (v.adicCompletion F)]
  [∀ v : HeightOneSpectrum (𝓞 F), BorelSpace (v.adicCompletion F)]
  [∀ v : HeightOneSpectrum (𝓞 F), MeasurableSpace (v.adicCompletion F)ˣ]
  [∀ v : HeightOneSpectrum (𝓞 F), BorelSpace (v.adicCompletion F)ˣ]
  [∀ w : InfinitePlace F, MeasurableSpace (w.Completion)] [∀ w : InfinitePlace F, BorelSpace (w.Completion)]
  [∀ w : InfinitePlace F, MeasurableSpace (w.Completion)ˣ] [∀ w : InfinitePlace F, BorelSpace (w.Completion)ˣ]
  [MeasurableSpace (InfiniteAdeleRing F)ˣ] [BorelSpace (InfiniteAdeleRing F)ˣ]
  (μa : (w : InfinitePlace F) → Measure (w.Completion)) [∀ w, (μa w).IsAddHaarMeasure]
  (μf : (v : HeightOneSpectrum (𝓞 F)) → Measure (v.adicCompletion F)) [∀ v, (μf v).IsAddHaarMeasure]

variable [MeasurableSpace (AdeleRing (𝓞 F) F)ˣ] [BorelSpace (AdeleRing (𝓞 F) F)ˣ]
  (ν : Measure (AdeleRing (𝓞 F) F)ˣ) [ν.IsHaarMeasure]

end Reference
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

section Factorwise

variable (S : Finset (HeightOneSpectrum (𝓞 F)))

section DeepConst

variable [∀ v : HeightOneSpectrum (𝓞 F), MeasurableSpace (v.adicCompletionIntegers F)ˣ]
  [∀ v : HeightOneSpectrum (𝓞 F), BorelSpace (v.adicCompletionIntegers F)ˣ]

end DeepConst
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

section SProd

variable [∀ v : HeightOneSpectrum (𝓞 F), MeasurableSpace (v.adicCompletion F)]
  [∀ v : HeightOneSpectrum (𝓞 F), BorelSpace (v.adicCompletion F)]
  [∀ v : HeightOneSpectrum (𝓞 F), MeasurableSpace (v.adicCompletion F)ˣ]
  [∀ v : HeightOneSpectrum (𝓞 F), BorelSpace (v.adicCompletion F)ˣ]

end SProd
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

section ArchProd

variable [∀ w : InfinitePlace F, MeasurableSpace (w.Completion)] [∀ w : InfinitePlace F, BorelSpace (w.Completion)]
  [∀ w : InfinitePlace F, MeasurableSpace (w.Completion)ˣ] [∀ w : InfinitePlace F, BorelSpace (w.Completion)ˣ]
  [MeasurableSpace (InfiniteAdeleRing F)ˣ] [BorelSpace (InfiniteAdeleRing F)ˣ]

end ArchProd
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

end Factorwise
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

end NumberField.TateGlobal
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

end
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

section Foot

end Foot
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

end Fold_TateReference
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

section Fold_TateFubini

set_option autoImplicit false

p2m_open "NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField IsDedekindDomain MeasureTheory MeasureTheory.Measure Topology TopologicalSpace Set Filter"

open M4aLocalCFT LanglandsTunnell.TateLocal

open scoped NNReal ENNReal

noncomputable section

namespace NumberField
p2m_export "NumberField" "FinitePlace InfiniteAdeleRing AdeleRing.algebraMap_snd_apply AdeleRing.algebraMap_injective Units.rank mk AdeleRing.algebraMap_fst_apply InfinitePlace.Completion RingOfIntegers InfiniteAdeleRing.coe_norm_eq_abs_norm mixedEmbedding RingOfIntegers.coe_injective mixedEmbedding.mixedSpace InfiniteAdeleRing.ringEquiv_mixedSpace InfinitePlace.Completion.isometry_extensionEmbedding InfinitePlace AdeleRing InfinitePlace.Completion.norm_coe InfiniteAdeleRing.norm_def RingOfIntegers.ext FinitePlace.norm_def InfiniteAdeleRing.norm_eq_zero_of_not_isUnit TateGlobal.ideleNorm TateGlobal.zetaIntegral AdelicVolume.archCentralUnit isCompactAdicCompletionIntegers isOpenAdicCompletionIntegers TateGlobal.integrable_zetaIntegrand AdeleRing.distribHaarChar_algebraMap AdelicFourier.fourierIntegral_mem_schwartzBruhat_of_apply_eq_fourierChar_trace"
namespace TateGlobal
p2m_export "NumberField.TateGlobal" "normOneIdeles ideleNorm ideleNorm_pos zetaIntegral archUnitHom integralOutside ideleNorm_mul mem_normOneIdeles_iff archUnitHom_apply normPowChar coe_normPowChar_apply integrable_zetaIntegrand"
p2m_open "NumberField.TateGlobal NumberField"

variable {F : Type} [Field F] [NumberField F]

open scoped Classical in
theorem archPiUnits_archUnits_archUnitHom (w : InfinitePlace F) (u : (w.Completion)ˣ) :
    archPiUnits (archUnits (archUnitHom w u)) = Pi.mulSingle w u := by
  funext w'
  refine Units.ext ?_
  rw [archPiUnits_apply]
  show Function.update (1 : InfiniteAdeleRing F) w (u : w.Completion) w'
    = ((Pi.mulSingle w u : (w' : InfinitePlace F) → (w'.Completion)ˣ) w' : w'.Completion)
  by_cases h : w' = w
  · subst h
    rw [Function.update_self, Pi.mulSingle_eq_same]
  · rw [Function.update_of_ne h, Pi.mulSingle_eq_of_ne h]
    rfl

open scoped Classical in
theorem archAsm_eq_prod_archUnitHom (a : (InfiniteAdeleRing F)ˣ) :
    archAsm a = ∏ w, archUnitHom w (archPiUnits a w) := by
  refine idele_ext ?_ (fun v => ?_)
  · apply (archPiUnits (F := F)).injective
    rw [archUnits_archAsm, map_prod, map_prod]
    simp_rw [archPiUnits_archUnits_archUnitHom]
    exact (Finset.univ_prod_mulSingle _).symm
  · rw [unitAtHom_archAsm, map_prod]
    exact (Finset.prod_eq_one fun w _ => Units.ext rfl).symm

section AlongAsm

variable (S : Finset (HeightOneSpectrum (𝓞 F)))

theorem distribHaarChar_deepAsm (o : DeepUnits (F := F) S) :
    distribHaarChar (AdeleRing (𝓞 F) F) (deepAsm S o) = 1 := by
  refine distribHaarChar_eq_one_of_integral (deepAsm_val_fst S o) (fun w => ?_) (fun w => ?_)
  · rw [deepAsm_val_snd_apply]
    exact SetLike.coe_mem _
  · rw [← map_inv, deepAsm_val_snd_apply]
    exact SetLike.coe_mem _

theorem ideleNorm_asm (q : Q (F := F) S) :
    ideleNorm F (asm S q) = (∏ w, ((distribHaarChar (w.Completion) (archPiUnits q.1 w) : ℝ≥0) : ℝ))
      * ∏ v : S, ((distribHaarChar (v.1.adicCompletion F) (q.2.1 v) : ℝ≥0) : ℝ) := by
  unfold ideleNorm
  rw [asm_apply, map_mul, map_mul, archAsm_eq_prod_archUnitHom, map_prod, sAsm_apply, map_prod,
    distribHaarChar_deepAsm, mul_one]
  simp_rw [distribHaarChar_archUnitHom, distribHaarChar_embUnit_eq_local]
  push_cast
  rfl

end AlongAsm
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

section DeepTrivial

variable (S : Finset (HeightOneSpectrum (𝓞 F)))

end DeepTrivial
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

section Integrands

variable (S : Finset (HeightOneSpectrum (𝓞 F)))

end Integrands
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

section LocalIntegrals

section ArchLocal

variable [∀ w : InfinitePlace F, MeasurableSpace (w.Completion)] [∀ w : InfinitePlace F, BorelSpace (w.Completion)]
  [∀ w : InfinitePlace F, MeasurableSpace (w.Completion)ˣ] [∀ w : InfinitePlace F, BorelSpace (w.Completion)ˣ]
  (μa : (w : InfinitePlace F) → Measure (w.Completion))

end ArchLocal
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

section FinLocal

variable [∀ v : HeightOneSpectrum (𝓞 F), MeasurableSpace (v.adicCompletion F)]
  [∀ v : HeightOneSpectrum (𝓞 F), BorelSpace (v.adicCompletion F)]
  [∀ v : HeightOneSpectrum (𝓞 F), MeasurableSpace (v.adicCompletion F)ˣ]
  [∀ v : HeightOneSpectrum (𝓞 F), BorelSpace (v.adicCompletion F)ˣ]
  (μf : (v : HeightOneSpectrum (𝓞 F)) → Measure (v.adicCompletion F))

end FinLocal
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

end LocalIntegrals
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

section Master

variable (S : Finset (HeightOneSpectrum (𝓞 F)))

variable [∀ v : HeightOneSpectrum (𝓞 F), MeasurableSpace (v.adicCompletionIntegers F)ˣ]
  [∀ v : HeightOneSpectrum (𝓞 F), BorelSpace (v.adicCompletionIntegers F)ˣ]
  [∀ v : HeightOneSpectrum (𝓞 F), MeasurableSpace (v.adicCompletion F)]
  [∀ v : HeightOneSpectrum (𝓞 F), BorelSpace (v.adicCompletion F)]
  [∀ v : HeightOneSpectrum (𝓞 F), MeasurableSpace (v.adicCompletion F)ˣ]
  [∀ v : HeightOneSpectrum (𝓞 F), BorelSpace (v.adicCompletion F)ˣ]
  [∀ w : InfinitePlace F, MeasurableSpace (w.Completion)] [∀ w : InfinitePlace F, BorelSpace (w.Completion)]
  [∀ w : InfinitePlace F, MeasurableSpace (w.Completion)ˣ] [∀ w : InfinitePlace F, BorelSpace (w.Completion)ˣ]
  [MeasurableSpace (InfiniteAdeleRing F)ˣ] [BorelSpace (InfiniteAdeleRing F)ˣ]
  (μa : (w : InfinitePlace F) → Measure (w.Completion)) [∀ w, (μa w).IsAddHaarMeasure]
  (μf : (v : HeightOneSpectrum (𝓞 F)) → Measure (v.adicCompletion F)) [∀ v, (μf v).IsAddHaarMeasure]

variable [MeasurableSpace (AdeleRing (𝓞 F) F)ˣ] [BorelSpace (AdeleRing (𝓞 F) F)ˣ]
  (ν : Measure (AdeleRing (𝓞 F) F)ˣ) [ν.IsHaarMeasure]

end Master
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

end NumberField.TateGlobal
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

end
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

section Foot

end Foot
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

end Fold_TateFubini
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

section Fold_FujisakiC2a

set_option autoImplicit false

p2m_open "NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal NumberField.InfinitePlace IsDedekindDomain M4aHerbrand"

open NumberField.Units NumberField.Units.dirichletUnitTheorem MeasureTheory Topology

open scoped NNReal Classical

noncomputable section

namespace M4aLocalCFT
namespace FujisakiC2a

variable {F : Type} [Field F] [NumberField F]

end M4aLocalCFT.FujisakiC2a
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

end
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

end Fold_FujisakiC2a
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

section Fold_FujisakiC2c

set_option autoImplicit false

p2m_open "NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal NumberField.InfinitePlace NumberField.InfinitePlace.Completion"

open IsDedekindDomain FractionalIdeal M4aHerbrand MeasureTheory Topology M4aLocalCFT

open scoped NNReal nonZeroDivisors

noncomputable section

namespace M4aLocalCFT
namespace FujisakiC2c

variable {F : Type} [Field F] [NumberField F]

end M4aLocalCFT.FujisakiC2c
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

end
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

end Fold_FujisakiC2c
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

section Fold_FujisakiC3c

set_option autoImplicit false

p2m_open "NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal"

noncomputable section

namespace M4aLocalCFT
namespace FujisakiC3

variable {F : Type} [Field F] [NumberField F]

open scoped Classical in
theorem continuous_archUnitHom_val (w : InfinitePlace F) :
    Continuous (fun a : (w.Completion)ˣ =>
      ((archUnitHom w a : (AdeleRing (𝓞 F) F)ˣ) : AdeleRing (𝓞 F) F)) := by
  refine continuous_prodMk.mpr ⟨?_, continuous_const⟩
  show Continuous fun a : (w.Completion)ˣ =>
    Function.update (1 : InfiniteAdeleRing F) w (a : w.Completion)
  exact continuous_const.update w Units.continuous_val

theorem continuous_archUnitHom (w : InfinitePlace F) :
    Continuous (archUnitHom (F := F) w) := by
  classical
  refine Units.continuous_iff.mpr ⟨continuous_archUnitHom_val w, ?_⟩
  have key : (fun a : (w.Completion)ˣ => ↑(archUnitHom w a)⁻¹) =
      (fun a => ((archUnitHom w a⁻¹ : (AdeleRing (𝓞 F) F)ˣ) : AdeleRing (𝓞 F) F)) := by
    funext a; rw [← map_inv]
  rw [key]
  exact (continuous_archUnitHom_val w).comp continuous_inv

end M4aLocalCFT.FujisakiC3
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

end
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

end Fold_FujisakiC3c
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

section Fold_TateFubiniNorm

set_option autoImplicit false

p2m_open "NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField IsDedekindDomain MeasureTheory MeasureTheory.Measure Topology TopologicalSpace Set Filter"

open M4aLocalCFT LanglandsTunnell.TateLocal

open scoped NNReal ENNReal

noncomputable section

namespace NumberField
p2m_export "NumberField" "FinitePlace InfiniteAdeleRing AdeleRing.algebraMap_snd_apply AdeleRing.algebraMap_injective Units.rank mk AdeleRing.algebraMap_fst_apply InfinitePlace.Completion RingOfIntegers InfiniteAdeleRing.coe_norm_eq_abs_norm mixedEmbedding RingOfIntegers.coe_injective mixedEmbedding.mixedSpace InfiniteAdeleRing.ringEquiv_mixedSpace InfinitePlace.Completion.isometry_extensionEmbedding InfinitePlace AdeleRing InfinitePlace.Completion.norm_coe InfiniteAdeleRing.norm_def RingOfIntegers.ext FinitePlace.norm_def InfiniteAdeleRing.norm_eq_zero_of_not_isUnit TateGlobal.ideleNorm TateGlobal.zetaIntegral AdelicVolume.archCentralUnit isCompactAdicCompletionIntegers isOpenAdicCompletionIntegers TateGlobal.integrable_zetaIntegrand AdeleRing.distribHaarChar_algebraMap AdelicFourier.fourierIntegral_mem_schwartzBruhat_of_apply_eq_fourierChar_trace"
namespace TateGlobal
p2m_export "NumberField.TateGlobal" "normOneIdeles ideleNorm ideleNorm_pos zetaIntegral archUnitHom integralOutside ideleNorm_mul mem_normOneIdeles_iff archUnitHom_apply normPowChar coe_normPowChar_apply integrable_zetaIntegrand"
p2m_open "NumberField.TateGlobal NumberField"

variable {F : Type} [Field F] [NumberField F]

section NormIntegrands

variable (S : Finset (HeightOneSpectrum (𝓞 F)))

end NormIntegrands
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

section ArchOnly

variable [∀ w : InfinitePlace F, MeasurableSpace (w.Completion)] [∀ w : InfinitePlace F, BorelSpace (w.Completion)]
  [∀ w : InfinitePlace F, MeasurableSpace (w.Completion)ˣ] [∀ w : InfinitePlace F, BorelSpace (w.Completion)ˣ]
  [MeasurableSpace (InfiniteAdeleRing F)ˣ] [BorelSpace (InfiniteAdeleRing F)ˣ]
  (μa : (w : InfinitePlace F) → Measure (w.Completion))

variable [∀ w, (μa w).IsAddHaarMeasure]

end ArchOnly
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

section SOnly

variable (S : Finset (HeightOneSpectrum (𝓞 F)))

variable [∀ v : HeightOneSpectrum (𝓞 F), MeasurableSpace (v.adicCompletion F)]
  [∀ v : HeightOneSpectrum (𝓞 F), BorelSpace (v.adicCompletion F)]
  [∀ v : HeightOneSpectrum (𝓞 F), MeasurableSpace (v.adicCompletion F)ˣ]
  [∀ v : HeightOneSpectrum (𝓞 F), BorelSpace (v.adicCompletion F)ˣ]
  (μf : (v : HeightOneSpectrum (𝓞 F)) → Measure (v.adicCompletion F)) [∀ v, (μf v).IsAddHaarMeasure]

end SOnly
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

section DeepOnly

variable (S : Finset (HeightOneSpectrum (𝓞 F)))

variable [∀ v : HeightOneSpectrum (𝓞 F), MeasurableSpace (v.adicCompletionIntegers F)ˣ]
  [∀ v : HeightOneSpectrum (𝓞 F), BorelSpace (v.adicCompletionIntegers F)ˣ]

end DeepOnly
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

section AssemblyOnly

variable (S : Finset (HeightOneSpectrum (𝓞 F)))

variable [∀ v : HeightOneSpectrum (𝓞 F), MeasurableSpace (v.adicCompletionIntegers F)ˣ]
  [∀ v : HeightOneSpectrum (𝓞 F), BorelSpace (v.adicCompletionIntegers F)ˣ]
  [∀ v : HeightOneSpectrum (𝓞 F), MeasurableSpace (v.adicCompletion F)]
  [∀ v : HeightOneSpectrum (𝓞 F), MeasurableSpace (v.adicCompletion F)ˣ]
  [∀ w : InfinitePlace F, MeasurableSpace (w.Completion)] [∀ w : InfinitePlace F, MeasurableSpace (w.Completion)ˣ]
  [MeasurableSpace (InfiniteAdeleRing F)ˣ]
  (μa : (w : InfinitePlace F) → Measure (w.Completion))
  (μf : (v : HeightOneSpectrum (𝓞 F)) → Measure (v.adicCompletion F))

end AssemblyOnly
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

section Full

variable (S : Finset (HeightOneSpectrum (𝓞 F)))

variable [∀ v : HeightOneSpectrum (𝓞 F), MeasurableSpace (v.adicCompletionIntegers F)ˣ]
  [∀ v : HeightOneSpectrum (𝓞 F), BorelSpace (v.adicCompletionIntegers F)ˣ]
  [∀ v : HeightOneSpectrum (𝓞 F), MeasurableSpace (v.adicCompletion F)]
  [∀ v : HeightOneSpectrum (𝓞 F), BorelSpace (v.adicCompletion F)]
  [∀ v : HeightOneSpectrum (𝓞 F), MeasurableSpace (v.adicCompletion F)ˣ]
  [∀ v : HeightOneSpectrum (𝓞 F), BorelSpace (v.adicCompletion F)ˣ]
  [∀ w : InfinitePlace F, MeasurableSpace (w.Completion)] [∀ w : InfinitePlace F, BorelSpace (w.Completion)]
  [∀ w : InfinitePlace F, MeasurableSpace (w.Completion)ˣ] [∀ w : InfinitePlace F, BorelSpace (w.Completion)ˣ]
  [MeasurableSpace (InfiniteAdeleRing F)ˣ] [BorelSpace (InfiniteAdeleRing F)ˣ]
  (μa : (w : InfinitePlace F) → Measure (w.Completion)) [∀ w, (μa w).IsAddHaarMeasure]
  (μf : (v : HeightOneSpectrum (𝓞 F)) → Measure (v.adicCompletion F)) [∀ v, (μf v).IsAddHaarMeasure]

variable [MeasurableSpace (AdeleRing (𝓞 F) F)ˣ] [BorelSpace (AdeleRing (𝓞 F) F)ˣ]
  (ν : Measure (AdeleRing (𝓞 F) F)ˣ) [ν.IsHaarMeasure]

end Full
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

end NumberField.TateGlobal
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

end
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

section Foot

end Foot
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

end Fold_TateFubiniNorm
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

section Fold_LocalBoxIntegrable

set_option autoImplicit false

p2m_open "NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField IsDedekindDomain MeasureTheory MeasureTheory.Measure Topology TopologicalSpace Set Filter"

open M4aLocalCFT LanglandsTunnell.TateLocal

open scoped NNReal ENNReal

noncomputable section

namespace NumberField
p2m_export "NumberField" "FinitePlace InfiniteAdeleRing AdeleRing.algebraMap_snd_apply AdeleRing.algebraMap_injective Units.rank mk AdeleRing.algebraMap_fst_apply InfinitePlace.Completion RingOfIntegers InfiniteAdeleRing.coe_norm_eq_abs_norm mixedEmbedding RingOfIntegers.coe_injective mixedEmbedding.mixedSpace InfiniteAdeleRing.ringEquiv_mixedSpace InfinitePlace.Completion.isometry_extensionEmbedding InfinitePlace AdeleRing InfinitePlace.Completion.norm_coe InfiniteAdeleRing.norm_def RingOfIntegers.ext FinitePlace.norm_def InfiniteAdeleRing.norm_eq_zero_of_not_isUnit TateGlobal.ideleNorm TateGlobal.zetaIntegral AdelicVolume.archCentralUnit isCompactAdicCompletionIntegers isOpenAdicCompletionIntegers TateGlobal.integrable_zetaIntegrand AdeleRing.distribHaarChar_algebraMap AdelicFourier.fourierIntegral_mem_schwartzBruhat_of_apply_eq_fourierChar_trace"
namespace TateGlobal
p2m_export "NumberField.TateGlobal" "normOneIdeles ideleNorm ideleNorm_pos zetaIntegral archUnitHom integralOutside ideleNorm_mul mem_normOneIdeles_iff archUnitHom_apply normPowChar coe_normPowChar_apply integrable_zetaIntegrand"
p2m_open "NumberField.TateGlobal NumberField"

variable {F : Type} [Field F] [NumberField F] {v : HeightOneSpectrum (𝓞 F)}

theorem toNNReal_exp {e : ℝ≥0} (he : e ≠ 0) (a : ℤ) :
    WithZeroMulInt.toNNReal he (WithZero.exp a) = e ^ a := by
  rw [WithZeroMulInt.toNNReal_neg_apply he WithZero.exp_ne_zero]
  congr 1

theorem coe_distribHaarChar_adicCompletion_eq_norm (t : (v.adicCompletion F)ˣ) :
    ((distribHaarChar (v.adicCompletion F) t : ℝ≥0) : ℝ) = ‖(t : v.adicCompletion F)‖ := by
  rw [NumberField.FinitePlace.norm_def, ValuedOrdBridge.valued_coe_units_eq_exp_neg_ord, toNNReal_exp,
    LocalHaarModulus.distribHaarChar_adicCompletion]

section CompVal

variable {K : Type*} [Field K] [TopologicalSpace K] [IsTopologicalRing K] [LocallyCompactSpace K]
  [MeasurableSpace K] [MeasurableSingletonClass K] [MeasurableSpace Kˣ]

end CompVal
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

section FinLeg

variable [MeasurableSpace (v.adicCompletion F)] [BorelSpace (v.adicCompletion F)]
  (μ : Measure (v.adicCompletion F)) [μ.IsAddHaarMeasure]

variable [MeasurableSpace (v.adicCompletion F)ˣ] [BorelSpace (v.adicCompletion F)ˣ]

end FinLeg
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

end NumberField.TateGlobal
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

end
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

section Foot

end Foot
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

end Fold_LocalBoxIntegrable
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

section Fold_FujisakiC3d

set_option autoImplicit false

p2m_open "NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal NumberField.InfinitePlace IsDedekindDomain MeasureTheory Topology"

open scoped NNReal

noncomputable section

namespace M4aLocalCFT
namespace FujisakiC3

variable {F : Type} [Field F] [NumberField F]

theorem exists_mem_unitsOutside (x : (AdeleRing (𝓞 F) F)ˣ) :
    ∃ S : Finset (HeightOneSpectrum (𝓞 F)), x ∈ unitsOutside (F := F) S := by
  classical
  have h1 : {v : HeightOneSpectrum (𝓞 F) |
      ¬ ((((x : (AdeleRing (𝓞 F) F)ˣ) : AdeleRing (𝓞 F) F).2 : FiniteAdeleRing (𝓞 F) F) v
        ∈ v.adicCompletionIntegers F)}.Finite :=
    Filter.eventually_cofinite.mp (((x : (AdeleRing (𝓞 F) F)ˣ) : AdeleRing (𝓞 F) F).2).2
  have h2 : {v : HeightOneSpectrum (𝓞 F) |
      ¬ ((((x⁻¹ : (AdeleRing (𝓞 F) F)ˣ) : AdeleRing (𝓞 F) F).2 : FiniteAdeleRing (𝓞 F) F) v
        ∈ v.adicCompletionIntegers F)}.Finite :=
    Filter.eventually_cofinite.mp (((x⁻¹ : (AdeleRing (𝓞 F) F)ˣ) : AdeleRing (𝓞 F) F).2).2
  refine ⟨h1.toFinset ∪ h2.toFinset, (mem_unitsOutside_iff _ x).mpr ⟨fun v hv => ?_, fun v hv => ?_⟩⟩
  · by_contra hnot
    exact hv (Finset.mem_union_left _ (h1.mem_toFinset.mpr hnot))
  · by_contra hnot
    exact hv (Finset.mem_union_right _ (h2.mem_toFinset.mpr hnot))

section NormQ

variable (S : Finset (HeightOneSpectrum (𝓞 F)))

def normQ (q : Q (F := F) S) : ℝ :=
  (∏ w : InfinitePlace F, ‖((q.1 : (InfiniteAdeleRing F)ˣ) : InfiniteAdeleRing F) w‖ ^ w.mult) *
    ∏ v : S, ‖((q.2.1 v : (v.1.adicCompletion F)ˣ) : v.1.adicCompletion F)‖

theorem continuous_normQ : Continuous (normQ (F := F) S) := by
  refine Continuous.mul ?_ ?_
  · refine continuous_finsetProd _ fun w _ => ?_
    exact (((continuous_apply w).comp (Units.continuous_val.comp continuous_fst)).norm).pow _
  · refine continuous_finsetProd _ fun v _ => ?_
    exact (Units.continuous_val.comp ((continuous_apply v).comp (continuous_fst.comp continuous_snd))).norm

theorem ideleNorm_asm_eq_normQ (q : Q (F := F) S) : ideleNorm F (asm S q) = normQ S q := by
  rw [ideleNorm_asm]
  refine congrArg₂ (· * ·) (Finset.prod_congr rfl fun w _ => ?_) (Finset.prod_congr rfl fun v _ => ?_)
  · borelize (w.Completion)
    rw [FujisakiC3.distribHaarChar_completion_eq_pow_mult]
    push_cast
    rfl
  · exact coe_distribHaarChar_adicCompletion_eq_norm (q.2.1 v)

theorem continuousOn_ideleNorm : ContinuousOn (ideleNorm F) (unitsOutside (F := F) S) := by
  have h : Set.EqOn (ideleNorm F) (normQ S ∘ coord S) (unitsOutside (F := F) S) := fun x hx => by
    show ideleNorm F x = normQ S (coord S x)
    rw [← ideleNorm_asm_eq_normQ, asm_coord S hx]
  exact ((continuous_normQ S).comp_continuousOn (continuousOn_coord S)).congr h

end NormQ
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

theorem continuous_ideleNorm : Continuous (ideleNorm F) := by
  refine continuous_iff_continuousAt.mpr fun x => ?_
  obtain ⟨S, hS⟩ := exists_mem_unitsOutside x
  exact (continuousOn_ideleNorm S).continuousAt ((isOpen_unitsOutside S).mem_nhds hS)

theorem isClosed_normOneIdeles : IsClosed (normOneIdeles F : Set (AdeleRing (𝓞 F) F)ˣ) := by
  have h : (normOneIdeles F : Set (AdeleRing (𝓞 F) F)ˣ) = ideleNorm F ⁻¹' {1} := by
    ext x
    exact mem_normOneIdeles_iff x
  rw [h]
  exact isClosed_singleton.preimage continuous_ideleNorm

end M4aLocalCFT.FujisakiC3
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

end
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

end Fold_FujisakiC3d
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

section Fold_FujisakiC3e

set_option autoImplicit false

p2m_open "MeasureTheory NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal NumberField.InfinitePlace NumberField.InfinitePlace.Completion P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT"

open scoped NNReal

noncomputable section

namespace M4aLocalCFT
namespace FujisakiC3

variable {F : Type} [Field F] [NumberField F]

variable (F) in

def ideleNormU : (AdeleRing (𝓞 F) F)ˣ →* ℝ≥0ˣ :=
  (distribHaarChar (AdeleRing (𝓞 F) F)).toHomUnits

theorem val_ideleNormU (x : (AdeleRing (𝓞 F) F)ˣ) :
    ((ideleNormU F x : ℝ≥0ˣ) : ℝ≥0) = distribHaarChar (AdeleRing (𝓞 F) F) x := rfl

theorem coe_val_ideleNormU (x : (AdeleRing (𝓞 F) F)ˣ) :
    (((ideleNormU F x : ℝ≥0ˣ) : ℝ≥0) : ℝ) = ideleNorm F x := rfl

theorem ideleNormU_eq_one_iff (x : (AdeleRing (𝓞 F) F)ˣ) : ideleNormU F x = 1 ↔ x ∈ normOneIdeles F := by
  rw [← Units.val_eq_one, val_ideleNormU, normOneIdeles, MonoidHom.mem_ker]

theorem ideleNormU_of_mem {x : (AdeleRing (𝓞 F) F)ˣ} (hx : x ∈ normOneIdeles F) : ideleNormU F x = 1 :=
  (ideleNormU_eq_one_iff x).mpr hx

theorem continuous_distribHaarChar_idele :
    Continuous fun x : (AdeleRing (𝓞 F) F)ˣ => distribHaarChar (AdeleRing (𝓞 F) F) x :=
  continuous_induced_rng.2 continuous_ideleNorm

theorem continuous_ideleNormU : Continuous (ideleNormU F) := by
  refine Units.continuous_iff.mpr ⟨continuous_distribHaarChar_idele, ?_⟩
  show Continuous fun x : (AdeleRing (𝓞 F) F)ˣ => distribHaarChar (AdeleRing (𝓞 F) F) x⁻¹
  exact continuous_distribHaarChar_idele.comp continuous_inv

section LocalSection

variable {w : InfinitePlace F}

omit [NumberField F] in
theorem norm_ringEquivRealOfIsReal_symm (hv : IsReal w) (t : ℝ) : ‖(ringEquivRealOfIsReal hv).symm t‖ = ‖t‖ := by
  have h := ArchMulHaarCompletion.nnnorm_ringEquivReal hv ((ringEquivRealOfIsReal hv).symm t)
  rw [RingEquiv.apply_symm_apply] at h
  simpa only [coe_nnnorm] using congrArg NNReal.toReal h.symm

omit [NumberField F] in
theorem norm_ringEquivComplexOfIsComplex_symm (hv : IsComplex w) (z : ℂ) :
    ‖(ringEquivComplexOfIsComplex hv).symm z‖ = ‖z‖ := by
  have h := ArchMulHaarCompletion.nnnorm_ringEquivComplex hv ((ringEquivComplexOfIsComplex hv).symm z)
  rw [RingEquiv.apply_symm_apply] at h
  simpa only [coe_nnnorm] using congrArg NNReal.toReal h.symm

omit [NumberField F] in
theorem continuous_ringEquivRealOfIsReal_symm (hv : IsReal w) : Continuous (ringEquivRealOfIsReal hv).symm :=
  (isometryEquivRealOfIsReal hv).symm.continuous

omit [NumberField F] in
theorem continuous_ringEquivComplexOfIsComplex_symm (hv : IsComplex w) :
    Continuous (ringEquivComplexOfIsComplex hv).symm :=
  (isometryEquivComplexOfIsComplex hv).symm.continuous

def realSectionOfIsReal (hv : IsReal w) : ℝ≥0ˣ →* (w.Completion)ˣ :=
  (Units.map (ringEquivRealOfIsReal hv).symm.toRingHom.toMonoidHom).comp (Units.map NNReal.toRealHom.toMonoidHom)

def realSectionOfIsComplex (hv : IsComplex w) : ℝ≥0ˣ →* (w.Completion)ˣ :=
  (Units.map (ringEquivComplexOfIsComplex hv).symm.toRingHom.toMonoidHom).comp <|
    (Units.map Complex.ofRealHom.toMonoidHom).comp <|
      (Units.map NNReal.toRealHom.toMonoidHom).comp (Units.map NNReal.sqrtHom.toMonoidHom)

omit [NumberField F] in
theorem val_realSectionOfIsReal (hv : IsReal w) (r : ℝ≥0ˣ) :
    ((realSectionOfIsReal hv r : (w.Completion)ˣ) : w.Completion) =
      (ringEquivRealOfIsReal hv).symm ((r : ℝ≥0) : ℝ) := rfl

omit [NumberField F] in
theorem val_realSectionOfIsComplex (hv : IsComplex w) (r : ℝ≥0ˣ) :
    ((realSectionOfIsComplex hv r : (w.Completion)ˣ) : w.Completion) =
      (ringEquivComplexOfIsComplex hv).symm (((NNReal.sqrt (r : ℝ≥0) : ℝ≥0) : ℝ) : ℂ) := rfl

omit [NumberField F] in
theorem continuous_realSectionOfIsReal (hv : IsReal w) : Continuous (realSectionOfIsReal hv) :=
  (Continuous.units_map _ (continuous_ringEquivRealOfIsReal_symm hv)).comp
    (Continuous.units_map _ NNReal.continuous_coe)

omit [NumberField F] in
theorem continuous_realSectionOfIsComplex (hv : IsComplex w) : Continuous (realSectionOfIsComplex hv) :=
  (Continuous.units_map _ (continuous_ringEquivComplexOfIsComplex_symm hv)).comp <|
    (Continuous.units_map _ Complex.continuous_ofReal).comp <|
      (Continuous.units_map _ NNReal.continuous_coe).comp (Continuous.units_map _ NNReal.continuous_sqrt)

variable (w)

open scoped Classical in
def localSection : ℝ≥0ˣ →* (w.Completion)ˣ :=
  if hv : IsReal w then realSectionOfIsReal hv else realSectionOfIsComplex (not_isReal_iff_isComplex.mp hv)

omit [NumberField F] in
theorem continuous_localSection : Continuous (localSection w) := by
  by_cases hv : IsReal w
  · rw [localSection, dif_pos hv]; exact continuous_realSectionOfIsReal hv
  · rw [localSection, dif_neg hv]; exact continuous_realSectionOfIsComplex _

omit [NumberField F] in
theorem norm_localSection_pow_mult (r : ℝ≥0ˣ) :
    ‖((localSection w r : (w.Completion)ˣ) : w.Completion)‖ ^ w.mult = ((r : ℝ≥0) : ℝ) := by
  by_cases hv : IsReal w
  · rw [localSection, dif_pos hv, val_realSectionOfIsReal, norm_ringEquivRealOfIsReal_symm, mult_isReal ⟨w, hv⟩,
      pow_one, NNReal.norm_eq]
  · rw [localSection, dif_neg hv, val_realSectionOfIsComplex, norm_ringEquivComplexOfIsComplex_symm,
      mult_isComplex ⟨w, not_isReal_iff_isComplex.mp hv⟩, Complex.norm_real, NNReal.norm_eq, ← NNReal.coe_pow,
      NNReal.sq_sqrt]

def normSectionAt : ℝ≥0ˣ →* (AdeleRing (𝓞 F) F)ˣ :=
  (archUnitHom w).comp (localSection w)

theorem normSectionAt_apply (r : ℝ≥0ˣ) : normSectionAt w r = archUnitHom w (localSection w r) := rfl

theorem continuous_normSectionAt : Continuous (normSectionAt (F := F) w) :=
  (continuous_archUnitHom w).comp (continuous_localSection w)

theorem ideleNorm_normSectionAt (r : ℝ≥0ˣ) : ideleNorm F (normSectionAt w r) = ((r : ℝ≥0) : ℝ) := by
  rw [normSectionAt_apply, ideleNorm_archUnitHom, norm_localSection_pow_mult]

theorem ideleNormU_normSectionAt (r : ℝ≥0ˣ) : ideleNormU F (normSectionAt w r) = r :=
  Units.ext (NNReal.coe_injective (ideleNorm_normSectionAt w r))

end LocalSection
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

section Split

variable (w : InfinitePlace F)

def normOnePart (x : (AdeleRing (𝓞 F) F)ˣ) : (AdeleRing (𝓞 F) F)ˣ :=
  x * (normSectionAt w (ideleNormU F x))⁻¹

theorem normOnePart_mem (x : (AdeleRing (𝓞 F) F)ˣ) : normOnePart w x ∈ normOneIdeles F := by
  rw [← ideleNormU_eq_one_iff, normOnePart, map_mul, map_inv, ideleNormU_normSectionAt, mul_inv_cancel]

theorem normOnePart_mul (x y : (AdeleRing (𝓞 F) F)ˣ) :
    normOnePart w (x * y) = normOnePart w x * normOnePart w y := by
  simp only [normOnePart, map_mul, mul_inv]
  exact mul_mul_mul_comm _ _ _ _

theorem continuous_normOnePart : Continuous (normOnePart (F := F) w) :=
  continuous_id.mul ((continuous_normSectionAt w).comp continuous_ideleNormU).inv

def splitFun (x : (AdeleRing (𝓞 F) F)ˣ) : ↥(normOneIdeles F) × ℝ≥0ˣ :=
  (⟨normOnePart w x, normOnePart_mem w x⟩, ideleNormU F x)

def splitInv (p : ↥(normOneIdeles F) × ℝ≥0ˣ) : (AdeleRing (𝓞 F) F)ˣ :=
  (p.1 : (AdeleRing (𝓞 F) F)ˣ) * normSectionAt w p.2

theorem splitInv_splitFun (x : (AdeleRing (𝓞 F) F)ˣ) : splitInv w (splitFun w x) = x := by
  show x * (normSectionAt w (ideleNormU F x))⁻¹ * normSectionAt w (ideleNormU F x) = x
  rw [inv_mul_cancel_right]

theorem ideleNormU_splitInv (p : ↥(normOneIdeles F) × ℝ≥0ˣ) : ideleNormU F (splitInv w p) = p.2 := by
  rw [splitInv, map_mul, ideleNormU_of_mem p.1.2, ideleNormU_normSectionAt, one_mul]

theorem splitFun_splitInv (p : ↥(normOneIdeles F) × ℝ≥0ˣ) : splitFun w (splitInv w p) = p := by
  refine Prod.ext (Subtype.ext ?_) (ideleNormU_splitInv w p)
  show splitInv w p * (normSectionAt w (ideleNormU F (splitInv w p)))⁻¹ = p.1
  rw [ideleNormU_splitInv, splitInv, mul_inv_cancel_right]

def idelesSplitAt : (AdeleRing (𝓞 F) F)ˣ ≃ₜ* ↥(normOneIdeles F) × ℝ≥0ˣ where
  toFun := splitFun w
  invFun := splitInv w
  left_inv := splitInv_splitFun w
  right_inv := splitFun_splitInv w
  map_mul' x y := Prod.ext (Subtype.ext (normOnePart_mul w x y)) (map_mul (ideleNormU F) x y)
  continuous_toFun := ((continuous_normOnePart w).subtype_mk _).prodMk continuous_ideleNormU
  continuous_invFun :=
    (continuous_subtype_val.comp continuous_fst).mul ((continuous_normSectionAt w).comp continuous_snd)

theorem idelesSplitAt_apply_fst (x : (AdeleRing (𝓞 F) F)ˣ) :
    ((idelesSplitAt w x).1 : (AdeleRing (𝓞 F) F)ˣ) = x * (normSectionAt w (ideleNormU F x))⁻¹ := rfl

theorem idelesSplitAt_apply_snd (x : (AdeleRing (𝓞 F) F)ˣ) : (idelesSplitAt w x).2 = ideleNormU F x := rfl

end Split
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

variable (F) in

def idelesSplit : (AdeleRing (𝓞 F) F)ˣ ≃ₜ* ↥(normOneIdeles F) × ℝ≥0ˣ :=
  idelesSplitAt (Classical.arbitrary (InfinitePlace F))

end M4aLocalCFT.FujisakiC3
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

end
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

end Fold_FujisakiC3e
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

section Fold_NNRealUnitsBorel

set_option autoImplicit false

open MeasureTheory Topology

open scoped NNReal

namespace M4aLocalCFT
namespace NNRealUnitsBorel

scoped instance instSecondCountableTopologyNNRealUnits : SecondCountableTopology ℝ≥0ˣ :=
  Units.isEmbedding_val₀.toIsInducing.secondCountableTopology

scoped instance instBorelSpaceNNRealUnits : BorelSpace ℝ≥0ˣ where
  measurable_eq := by
    have h2 := (Units.isEmbedding_val₀ (G₀ := ℝ≥0)).toIsInducing.eq_induced
    have hb : (borel ℝ≥0ˣ : MeasurableSpace ℝ≥0ˣ) =
        MeasurableSpace.comap Units.val (borel ℝ≥0) := by
      rw [h2]; exact borel_comap
    have hm : (Units.instMeasurableSpace : MeasurableSpace ℝ≥0ˣ) =
        MeasurableSpace.comap Units.val (inferInstance : MeasurableSpace ℝ≥0) := rfl
    rw [hm, hb]
    exact congrArg (MeasurableSpace.comap Units.val) (BorelSpace.measurable_eq (α := ℝ≥0))

end M4aLocalCFT.NNRealUnitsBorel
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.NNRealUnitsBorel"
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability"

section Prints

set_option pp.funBinderTypes true

end Prints
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.NNRealUnitsBorel"

end Fold_NNRealUnitsBorel
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.NNRealUnitsBorel"

section Fold_PrincipalIdelesDiscrete

set_option autoImplicit false

p2m_open "NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField IsDedekindDomain"

noncomputable section

namespace NumberField
p2m_export "NumberField" "FinitePlace InfiniteAdeleRing AdeleRing.algebraMap_snd_apply AdeleRing.algebraMap_injective Units.rank mk AdeleRing.algebraMap_fst_apply InfinitePlace.Completion RingOfIntegers InfiniteAdeleRing.coe_norm_eq_abs_norm mixedEmbedding RingOfIntegers.coe_injective mixedEmbedding.mixedSpace InfiniteAdeleRing.ringEquiv_mixedSpace InfinitePlace.Completion.isometry_extensionEmbedding InfinitePlace AdeleRing InfinitePlace.Completion.norm_coe InfiniteAdeleRing.norm_def RingOfIntegers.ext FinitePlace.norm_def InfiniteAdeleRing.norm_eq_zero_of_not_isUnit TateGlobal.ideleNorm TateGlobal.zetaIntegral AdelicVolume.archCentralUnit isCompactAdicCompletionIntegers isOpenAdicCompletionIntegers TateGlobal.integrable_zetaIntegrand AdeleRing.distribHaarChar_algebraMap AdelicFourier.fourierIntegral_mem_schwartzBruhat_of_apply_eq_fourierChar_trace"
namespace FujisakiVocab
p2m_open "NumberField"

variable (F : Type) [Field F] [NumberField F]

end NumberField.FujisakiVocab
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.NNRealUnitsBorel"
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.NNRealUnitsBorel"

end
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.NNRealUnitsBorel"

end Fold_PrincipalIdelesDiscrete
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.NNRealUnitsBorel"

section Fold_ProdHaar

set_option autoImplicit false

p2m_open "NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField IsDedekindDomain MeasureTheory MeasureTheory.Measure TopologicalSpace"

noncomputable section

namespace NumberField
p2m_export "NumberField" "FinitePlace InfiniteAdeleRing AdeleRing.algebraMap_snd_apply AdeleRing.algebraMap_injective Units.rank mk AdeleRing.algebraMap_fst_apply InfinitePlace.Completion RingOfIntegers InfiniteAdeleRing.coe_norm_eq_abs_norm mixedEmbedding RingOfIntegers.coe_injective mixedEmbedding.mixedSpace InfiniteAdeleRing.ringEquiv_mixedSpace InfinitePlace.Completion.isometry_extensionEmbedding InfinitePlace AdeleRing InfinitePlace.Completion.norm_coe InfiniteAdeleRing.norm_def RingOfIntegers.ext FinitePlace.norm_def InfiniteAdeleRing.norm_eq_zero_of_not_isUnit TateGlobal.ideleNorm TateGlobal.zetaIntegral AdelicVolume.archCentralUnit isCompactAdicCompletionIntegers isOpenAdicCompletionIntegers TateGlobal.integrable_zetaIntegrand AdeleRing.distribHaarChar_algebraMap AdelicFourier.fourierIntegral_mem_schwartzBruhat_of_apply_eq_fourierChar_trace"
namespace AdelicFourier
p2m_export "NumberField.AdelicFourier" "fourierIntegral fourierIntegral_def schwartzBruhat comp_mul_mem_schwartzBruhat tsum_sub_inv_measure_mul_integral_eq_inv_measure_mul_tsum_fourierIntegral_ne_zero fourierIntegral_comp_mul_left fourierIntegral_mem_schwartzBruhat_of_apply_eq_fourierChar_trace"
p2m_open "NumberField.AdelicFourier NumberField"

variable (F : Type) [Field F] [NumberField F]

local notation "𝔸" => AdeleRing (𝓞 F) F

local notation "𝔸∞" => InfiniteAdeleRing F

local notation "𝔸f" => FiniteAdeleRing (𝓞 F) F

scoped instance countable_ringOfIntegers : Countable (𝓞 F) :=
  Function.Injective.countable (f := ((↑) : 𝓞 F → F)) fun _ _ h => RingOfIntegers.ext h

scoped instance secondCountableTopology_adeleRing : SecondCountableTopology 𝔸 :=
  NumberField.AdelicCountability.instSecondCountableAdeleRing (𝓞 F) F

section ProdType

end ProdType
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.NNRealUnitsBorel"

section Synonym

end Synonym
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.NNRealUnitsBorel"

end NumberField.AdelicFourier
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.NNRealUnitsBorel P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicFourier"
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.NNRealUnitsBorel"

end
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.NNRealUnitsBorel P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicFourier"

end Fold_ProdHaar
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.NNRealUnitsBorel P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicFourier"

section Fold_WeilDomain1

set_option autoImplicit false

p2m_open "MeasureTheory NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal NumberField.InfinitePlace P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT"

noncomputable section

namespace M4aLocalCFT
namespace WeilDomain

private theorem exists_symm_box {G : Type*} [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] {V : Set G} (hVopen : IsOpen V) (hV1 : (1 : G) ∈ V) :
    ∃ U : Set G, IsOpen U ∧ (1 : G) ∈ U ∧ ∀ a ∈ U, ∀ b ∈ U, a * b⁻¹ ∈ V := by
  have hcont : Continuous fun q : G × G => q.1 * q.2⁻¹ :=
    continuous_mul.comp (continuous_fst.prodMk (continuous_inv.comp continuous_snd))
  have hnhds : (fun q : G × G => q.1 * q.2⁻¹) ⁻¹' V ∈ nhds ((1 : G), (1 : G)) := by
    refine hcont.continuousAt.preimage_mem_nhds ?_
    show V ∈ nhds ((1 : G) * (1 : G)⁻¹)
    rw [inv_one, mul_one]
    exact hVopen.mem_nhds hV1
  rw [nhds_prod_eq, Filter.mem_prod_iff] at hnhds
  obtain ⟨W₁, hW₁, W₂, hW₂, hU₁₂⟩ := hnhds
  obtain ⟨W₁', hW₁sub, hW₁open, hW₁mem⟩ := mem_nhds_iff.mp hW₁
  obtain ⟨W₂', hW₂sub, hW₂open, hW₂mem⟩ := mem_nhds_iff.mp hW₂
  refine ⟨W₁' ∩ W₂', hW₁open.inter hW₂open, ⟨hW₁mem, hW₂mem⟩, fun a ha b hb => ?_⟩
  exact hU₁₂ (Set.mk_mem_prod (hW₁sub ha.1) (hW₂sub hb.2))

variable (F : Type) [Field F] [NumberField F]

theorem locallyCompactSpace_normOneIdeles : LocallyCompactSpace ↥(normOneIdeles F) :=
  (FujisakiC3.isClosed_normOneIdeles (F := F)).locallyCompactSpace

end M4aLocalCFT.WeilDomain
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.NNRealUnitsBorel P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicFourier"
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.NNRealUnitsBorel P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicFourier"

end
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.NNRealUnitsBorel P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicFourier"

section Prints

set_option pp.funBinderTypes true

end Prints
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.NNRealUnitsBorel P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicFourier"

end Fold_WeilDomain1
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.NNRealUnitsBorel P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicFourier"

section Fold_WeilDomain2

set_option autoImplicit false

p2m_open "MeasureTheory NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal NumberField.InfinitePlace P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT"

open scoped Pointwise

noncomputable section

namespace M4aLocalCFT
namespace WeilDomain

variable (F : Type) [Field F] [NumberField F]

scoped instance countable_principalIdeles :
    Countable ↥(M4aHerbrand.principalIdeles (𝓞 F) F) := by
  have hFu : Countable Fˣ :=
    Function.Injective.countable (f := (Units.val : Fˣ → F)) Units.val_injective
  exact (MonoidHom.rangeRestrict_surjective
    (Units.map (algebraMap F (AdeleRing (𝓞 F) F) : F →* AdeleRing (𝓞 F) F))).countable

section MeasureFurniture

variable [MeasurableSpace (AdeleRing (𝓞 F) F)ˣ] [BorelSpace (AdeleRing (𝓞 F) F)ˣ]

variable (ν : Measure (AdeleRing (𝓞 F) F)ˣ) [ν.IsHaarMeasure]

scoped instance measurableConstSMul_principalIdeles :
    MeasurableConstSMul ↥(M4aHerbrand.principalIdeles (𝓞 F) F) (AdeleRing (𝓞 F) F)ˣ :=
  inferInstance

scoped instance smulInvariantMeasure_principalIdeles :
    SMulInvariantMeasure ↥(M4aHerbrand.principalIdeles (𝓞 F) F) (AdeleRing (𝓞 F) F)ˣ ν :=
  inferInstance

end MeasureFurniture
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.NNRealUnitsBorel P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicFourier"

end M4aLocalCFT.WeilDomain
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.NNRealUnitsBorel P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicFourier P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.WeilDomain"
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.NNRealUnitsBorel P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicFourier"

section B4Prints

set_option pp.funBinderTypes true

end B4Prints
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.NNRealUnitsBorel P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicFourier P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.WeilDomain"

end
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.NNRealUnitsBorel P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicFourier P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.WeilDomain"

end Fold_WeilDomain2
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.NNRealUnitsBorel P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicFourier P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.WeilDomain"

section Fold_WeilDomain3

set_option autoImplicit false

p2m_open "MeasureTheory NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal NumberField.InfinitePlace P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT"

open scoped Pointwise

noncomputable section

namespace M4aLocalCFT
namespace WeilDomain

variable (F : Type) [Field F] [NumberField F]

end M4aLocalCFT.WeilDomain
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.NNRealUnitsBorel P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicFourier P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.WeilDomain"
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.NNRealUnitsBorel P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicFourier P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.WeilDomain"

end
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.NNRealUnitsBorel P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicFourier P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.WeilDomain"

section Prints

set_option pp.funBinderTypes true

end Prints
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.NNRealUnitsBorel P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicFourier P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.WeilDomain"

end Fold_WeilDomain3
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.NNRealUnitsBorel P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicFourier P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.WeilDomain"

section Fold_WeilDomain4

set_option autoImplicit false

p2m_open "MeasureTheory NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal NumberField.InfinitePlace P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT"

open scoped NNReal

noncomputable section

namespace M4aLocalCFT
namespace WeilDomain

variable (F : Type) [Field F] [NumberField F]

section Transport

variable [MeasurableSpace (AdeleRing (𝓞 F) F)] [BorelSpace (AdeleRing (𝓞 F) F)]

variable [MeasurableSpace (AdeleRing (𝓞 F) F)ˣ] [BorelSpace (AdeleRing (𝓞 F) F)ˣ]

variable (ν : Measure (AdeleRing (𝓞 F) F)ˣ)

end Transport
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.NNRealUnitsBorel P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicFourier P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.WeilDomain"

end M4aLocalCFT.WeilDomain
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.NNRealUnitsBorel P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicFourier P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.WeilDomain"
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.NNRealUnitsBorel P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicFourier P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.WeilDomain"

end
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.NNRealUnitsBorel P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicFourier P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.WeilDomain"

section B4Prints

set_option pp.funBinderTypes true

end B4Prints
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.NNRealUnitsBorel P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicFourier P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.WeilDomain"

end Fold_WeilDomain4
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.NNRealUnitsBorel P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicFourier P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.WeilDomain"

section Fold_WeilDomain5

set_option autoImplicit false

p2m_open "MeasureTheory NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal NumberField.InfinitePlace P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT"

open scoped NNReal Pointwise

noncomputable section

namespace M4aLocalCFT
namespace WeilDomain

variable (F : Type) [Field F] [NumberField F]

private theorem idelesSplit_normSectionAt (r : ℝ≥0ˣ) :
    FujisakiC3.idelesSplit F
      (FujisakiC3.normSectionAt (Classical.arbitrary (InfinitePlace F)) r) = (1, r) := by
  refine Prod.ext (Subtype.ext ?_) ?_
  · show ((FujisakiC3.idelesSplitAt (Classical.arbitrary (InfinitePlace F))
        (FujisakiC3.normSectionAt (Classical.arbitrary (InfinitePlace F)) r)).1 :
          (AdeleRing (𝓞 F) F)ˣ)
      = ((1 : ↥(normOneIdeles F)) : (AdeleRing (𝓞 F) F)ˣ)
    rw [FujisakiC3.idelesSplitAt_apply_fst, FujisakiC3.ideleNormU_normSectionAt,
      mul_inv_cancel, OneMemClass.coe_one]
  · show (FujisakiC3.idelesSplitAt (Classical.arbitrary (InfinitePlace F))
        (FujisakiC3.normSectionAt (Classical.arbitrary (InfinitePlace F)) r)).2 = r
    rw [FujisakiC3.idelesSplitAt_apply_snd, FujisakiC3.ideleNormU_normSectionAt]

private theorem swap_split_section_mul (s : ℝ≥0ˣ) :
    (fun p : ℝ≥0ˣ × ↥(normOneIdeles F) => (s * p.1, p.2)) ∘
        (Prod.swap ∘ ⇑(FujisakiC3.idelesSplit F)) =
      (Prod.swap ∘ ⇑(FujisakiC3.idelesSplit F)) ∘
        (fun x => FujisakiC3.normSectionAt (Classical.arbitrary (InfinitePlace F)) s * x) := by
  funext x
  have h1 : FujisakiC3.idelesSplit F
      (FujisakiC3.normSectionAt (Classical.arbitrary (InfinitePlace F)) s * x)
      = ((FujisakiC3.idelesSplit F x).1, s * (FujisakiC3.idelesSplit F x).2) := by
    rw [map_mul, idelesSplit_normSectionAt]
    exact Prod.ext (one_mul _) rfl
  simp only [Function.comp_apply, h1, Prod.swap_prod_mk, Prod.fst_swap, Prod.snd_swap]

end M4aLocalCFT.WeilDomain
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.NNRealUnitsBorel P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicFourier P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.WeilDomain"
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.NNRealUnitsBorel P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicFourier P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.WeilDomain"

end
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.NNRealUnitsBorel P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicFourier P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.WeilDomain"

section Prints

set_option pp.funBinderTypes true

end Prints
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.NNRealUnitsBorel P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicFourier P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.WeilDomain"

end Fold_WeilDomain5
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.NNRealUnitsBorel P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicFourier P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.WeilDomain"

section Fold_E6v20self

p2m_open "MeasureTheory intervalIntegral Set NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField NumberField.AdelicFourier P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicFourier"

p2m_open "NumberField.AdelicBox AutomorphicForm NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT IsDedekindDomain"

open scoped NNReal ENNReal Pointwise

namespace M4aD2Glue

noncomputable def expUnit (x : ℝ) : ℝ≥0ˣ :=
  Units.mk (Real.exp x).toNNReal (Real.exp (-x)).toNNReal
    (by
      rw [← Real.toNNReal_mul (Real.exp_pos x).le, ← Real.exp_add, add_neg_cancel,
        Real.exp_zero, Real.toNNReal_one])
    (by
      rw [← Real.toNNReal_mul (Real.exp_pos (-x)).le, ← Real.exp_add, neg_add_cancel,
        Real.exp_zero, Real.toNNReal_one])

@[scoped simp] theorem coe_val_expUnit (x : ℝ) : (((expUnit x : ℝ≥0ˣ) : ℝ≥0) : ℝ) = Real.exp x := by
  show (((Real.exp x).toNNReal : ℝ≥0) : ℝ) = Real.exp x
  rw [Real.coe_toNNReal _ (Real.exp_pos x).le]

theorem expUnit_zero : expUnit 0 = 1 := by
  ext
  simp [Real.exp_zero]

theorem expUnit_add (x y : ℝ) : expUnit (x + y) = expUnit x * expUnit y := by
  ext
  simp [Units.val_mul, Real.exp_add]

theorem pos_val_units (t : ℝ≥0ˣ) : (0 : ℝ) < ((t : ℝ≥0) : ℝ) := by
  have h0 : (t : ℝ≥0) ≠ 0 := t.ne_zero
  exact_mod_cast pos_iff_ne_zero.mpr h0

theorem expUnit_log (t : ℝ≥0ˣ) : expUnit (Real.log ((t : ℝ≥0) : ℝ)) = t := by
  ext
  simp [Real.exp_log (pos_val_units t)]

theorem log_expUnit (x : ℝ) : Real.log (((expUnit x : ℝ≥0ˣ) : ℝ≥0) : ℝ) = x := by
  rw [coe_val_expUnit, Real.log_exp]

theorem continuous_expUnit : Continuous expUnit := by
  rw [Units.isEmbedding_val₀.continuous_iff]
  exact continuous_real_toNNReal.comp Real.continuous_exp

theorem measurable_expUnit : Measurable expUnit := continuous_expUnit.measurable

theorem continuous_logUnit : Continuous fun t : ℝ≥0ˣ => Real.log ((t : ℝ≥0) : ℝ) := by
  have hcoe : Continuous fun t : ℝ≥0ˣ => ((t : ℝ≥0) : ℝ) :=
    NNReal.continuous_coe.comp Units.isEmbedding_val₀.continuous
  rw [continuous_iff_continuousAt]
  intro t
  show ContinuousAt (Real.log ∘ fun t : ℝ≥0ˣ => ((t : ℝ≥0) : ℝ)) t
  exact ContinuousAt.comp (Real.continuousAt_log (pos_val_units t).ne') hcoe.continuousAt

noncomputable def expHomeo : ℝ ≃ₜ ℝ≥0ˣ where
  toFun := expUnit
  invFun t := Real.log ((t : ℝ≥0) : ℝ)
  left_inv := log_expUnit
  right_inv := expUnit_log
  continuous_toFun := continuous_expUnit
  continuous_invFun := continuous_logUnit

theorem unitary_char_eq_exp (η : ℝ≥0ˣ →* ℂˣ)
    (hc : Continuous fun t : ℝ≥0ˣ => ((η t : ℂˣ) : ℂ))
    (hu : ∀ t : ℝ≥0ˣ, ‖((η t : ℂˣ) : ℂ)‖ = 1) :
    ∃ θ : ℝ, ∀ t : ℝ≥0ˣ,
      ((η t : ℂˣ) : ℂ) = Complex.exp ((θ : ℂ) * Complex.I * Real.log ((t : ℝ≥0) : ℝ)) := by
  classical
  set L : ℝ → ℂ := fun x => ((η (expUnit x) : ℂˣ) : ℂ) with hLdef
  have L_add : ∀ x y : ℝ, L (x + y) = L x * L y := fun x y => by
    simp only [hLdef, expUnit_add, map_mul, Units.val_mul]
  have L_zero : L 0 = 1 := by simp only [hLdef, expUnit_zero, map_one, Units.val_one]
  have L_cont : Continuous L := hc.comp continuous_expUnit
  obtain ⟨δ₀, hδ₀pos, hδ₀⟩ :
      ∃ δ₀ > (0:ℝ), ∀ y : ℝ, dist y 0 < δ₀ → dist (L y) (L 0) < 1 / 2 :=
    Metric.continuous_iff.mp L_cont 0 (1 / 2) (by norm_num)
  set δ : ℝ := δ₀ / 2 with hδdef
  have hδpos : 0 < δ := by positivity
  have hLnear : ∀ y ∈ Set.Icc (0 : ℝ) δ, ‖L y - 1‖ ≤ 1 / 2 := by
    intro y hy
    have hyd : dist y 0 < δ₀ := by
      rw [Real.dist_eq, sub_zero, abs_of_nonneg hy.1]
      have h2 : y ≤ δ₀ / 2 := by rw [← hδdef]; exact hy.2
      linarith
    have h3 := hδ₀ y hyd
    rw [dist_eq_norm, L_zero] at h3
    exact h3.le
  have L_int : ∀ a b : ℝ, IntervalIntegrable L MeasureTheory.volume a b := fun a b =>
    L_cont.intervalIntegrable a b
  set c : ℂ := ∫ y in (0:ℝ)..δ, L y with hcdef
  have hc_ne : c ≠ 0 := by
    intro h0
    have hsub : (∫ y in (0:ℝ)..δ, (L y - 1)) = c - δ := by
      rw [intervalIntegral.integral_sub (L_int 0 δ) intervalIntegrable_const,
        intervalIntegral.integral_const]
      simp [hcdef]
    have hbound : ‖∫ y in (0:ℝ)..δ, (L y - 1)‖ ≤ 1 / 2 * |δ - 0| := by
      apply intervalIntegral.norm_integral_le_of_norm_le_const
      intro y hy
      rw [Set.uIoc_of_le hδpos.le] at hy
      exact hLnear y (Set.Ioc_subset_Icc_self hy)
    rw [hsub, h0, zero_sub, norm_neg, sub_zero, abs_of_pos hδpos] at hbound
    have hδnorm : ‖(δ : ℂ)‖ = δ := by
      rw [Complex.norm_real, Real.norm_eq_abs, abs_of_pos hδpos]
    rw [hδnorm] at hbound
    linarith
  have Akey : ∀ x : ℝ, L x * c = ∫ y in x..(x + δ), L y := by
    intro x
    have h2 : (∫ t in (0:ℝ)..δ, L (x + t)) = ∫ t in (0:ℝ)..δ, L x * L t :=
      intervalIntegral.integral_congr fun t _ => L_add x t
    rw [intervalIntegral.integral_const_mul, ← hcdef] at h2
    rw [← h2]
    rw [intervalIntegral.integral_comp_add_left]
    norm_num
  set P : ℝ → ℂ := fun u => ∫ y in (0:ℝ)..u, L y with hPdef
  have hP : ∀ u : ℝ, HasDerivAt P (L u) u := by
    intro u
    exact intervalIntegral.integral_hasDerivAt_right (L_int 0 u)
      (L_cont.stronglyMeasurableAtFilter _ _) L_cont.continuousAt
  have hLP : ∀ x : ℝ, L x = c⁻¹ * (P (x + δ) - P x) := by
    intro x
    have hPP : P (x + δ) - P x = ∫ y in x..(x + δ), L y := by
      rw [hPdef]
      exact intervalIntegral.integral_interval_sub_left (L_int 0 (x + δ)) (L_int 0 x)
    rw [hPP, ← Akey x]
    field_simp
  set lam : ℂ := c⁻¹ * (L δ - 1) with hlamdef
  have hLderiv : ∀ x : ℝ, HasDerivAt L (L x * lam) x := by
    intro x
    have hshift : HasDerivAt (fun u : ℝ => P (u + δ)) (L (x + δ)) x := by
      exact (hP (x + δ)).comp_add_const
    have hrhs : HasDerivAt (fun u => c⁻¹ * (P (u + δ) - P u)) (c⁻¹ * (L (x + δ) - L x)) x :=
      (hshift.sub (hP x)).const_mul (c⁻¹)
    have hval : c⁻¹ * (L (x + δ) - L x) = L x * lam := by
      rw [L_add x δ, hlamdef]
      ring
    have h6 : HasDerivAt (fun u => c⁻¹ * (P (u + δ) - P u)) (L x * lam) x := by
      rw [← hval]
      exact hrhs
    exact h6.congr_of_eventuallyEq (Filter.Eventually.of_forall hLP)
  have hLexp : ∀ x : ℝ, L x = Complex.exp (lam * x) := by
    have hg : ∀ x : ℝ, HasDerivAt (fun u : ℝ => L u * Complex.exp (-(lam * u))) 0 x := by
      intro x
      have hid : HasDerivAt (fun u : ℝ => ((u : ℝ) : ℂ)) 1 x := by
        exact (hasDerivAt_id x).ofReal_comp
      have hinner : HasDerivAt (fun u : ℝ => -(lam * (u : ℂ))) (-lam) x := by
        have h7 := (hid.const_mul lam).fun_neg
        simpa using h7
      have he : HasDerivAt (fun u : ℝ => Complex.exp (-(lam * u)))
          (Complex.exp (-(lam * x)) * -lam) x :=
        (Complex.hasDerivAt_exp (-(lam * x))).comp x hinner
      have hprod := (hLderiv x).mul he
      refine hprod.congr_deriv (Eq.symm ?_)
      ring
    have hconst : ∀ x : ℝ, L x * Complex.exp (-(lam * x)) = 1 := by
      have hdiff : Differentiable ℝ fun u : ℝ => L u * Complex.exp (-(lam * u)) := fun x =>
        (hg x).differentiableAt
      have hzero : ∀ x : ℝ, deriv (fun u : ℝ => L u * Complex.exp (-(lam * u))) x = 0 :=
        fun x => (hg x).deriv
      have hcst := is_const_of_deriv_eq_zero hdiff hzero
      intro x
      have h4 := hcst x 0
      rw [h4]
      simp [L_zero]
    intro x
    have h1 := hconst x
    rw [Complex.exp_neg] at h1
    have h5 : Complex.exp (lam * x) ≠ 0 := Complex.exp_ne_zero _
    field_simp at h1
    exact h1
  have hre : lam.re = 0 := by
    have h1 : ‖L 1‖ = 1 := hu (expUnit 1)
    rw [hLexp 1] at h1
    rw [Complex.norm_exp] at h1
    have h3 := congrArg Real.log h1
    rw [Real.log_exp, Real.log_one] at h3
    simpa using h3
  refine ⟨lam.im, fun t => ?_⟩
  have hlamI : lam = (lam.im : ℂ) * Complex.I := by
    apply Complex.ext
    · simp [hre]
    · simp
  have ht : ((η t : ℂˣ) : ℂ) = L (Real.log ((t : ℝ≥0) : ℝ)) := by
    simp only [hLdef, expUnit_log]
  rw [ht, hLexp]
  conv_lhs => rw [hlamI]

noncomputable def tauLog : Measure ℝ≥0ˣ := Measure.map expUnit MeasureTheory.volume

theorem tauLog_apply {s : Set ℝ≥0ˣ} (hs : MeasurableSet s) :
    tauLog s = MeasureTheory.volume (expUnit ⁻¹' s) :=
  Measure.map_apply measurable_expUnit hs

theorem tauLog_map_mul_left (t : ℝ≥0ˣ) :
    Measure.map (fun s : ℝ≥0ˣ => t * s) tauLog = tauLog := by
  rw [tauLog, Measure.map_map (measurable_const_mul t) measurable_expUnit]
  have hcomp : (fun s : ℝ≥0ˣ => t * s) ∘ expUnit
      = expUnit ∘ (fun x : ℝ => Real.log ((t : ℝ≥0) : ℝ) + x) := by
    funext x
    simp only [Function.comp_apply, expUnit_add, expUnit_log]
  rw [hcomp, ← Measure.map_map measurable_expUnit (measurable_const_add _)]
  congr 1
  exact (measurePreserving_add_left MeasureTheory.volume _).map_eq

scoped instance : tauLog.IsMulLeftInvariant := ⟨tauLog_map_mul_left⟩

scoped instance : IsFiniteMeasureOnCompacts tauLog := by
  constructor
  intro K hK
  rw [tauLog_apply hK.measurableSet]
  have hcoeh : ⇑expHomeo = expUnit := rfl
  have hKpre : IsCompact (expUnit ⁻¹' K) := by
    rw [← hcoeh]
    exact expHomeo.isCompact_preimage.mpr hK
  exact hKpre.measure_lt_top

scoped instance : tauLog.IsOpenPosMeasure := by
  constructor
  intro U hU hne
  rw [tauLog_apply hU.measurableSet]
  have hUpre : IsOpen (expUnit ⁻¹' U) := hU.preimage continuous_expUnit
  have hne2 : (expUnit ⁻¹' U).Nonempty := by
    obtain ⟨t, ht⟩ := hne
    exact ⟨Real.log ((t : ℝ≥0) : ℝ), by simp [Set.mem_preimage, expUnit_log, ht]⟩
  exact (hUpre.measure_pos MeasureTheory.volume hne2).ne'

scoped instance : tauLog.IsHaarMeasure := ⟨⟩

end M4aD2Glue
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.NNRealUnitsBorel P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicFourier P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.WeilDomain P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aD2Glue"

namespace M4aD2Glue

section Unfold

variable {G : Type*} {α : Type*} [Group G] [Countable G] [MulAction G α]
  [MeasurableSpace α] {μ : Measure α} [MeasurableConstSMul G α] [SMulInvariantMeasure G α μ]

end Unfold
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.NNRealUnitsBorel P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicFourier P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.WeilDomain P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aD2Glue"

section Entire

end Entire
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.NNRealUnitsBorel P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicFourier P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.WeilDomain P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aD2Glue"

end M4aD2Glue
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.NNRealUnitsBorel P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicFourier P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.WeilDomain P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aD2Glue"

namespace M4aD2Glue

section FD

variable {P α : Type*} [Group P] [MulAction P α] [MeasurableSpace α] {μ : Measure α}
  [MeasurableConstSMul P α] [SMulInvariantMeasure P α μ] [Countable P]

end FD
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.NNRealUnitsBorel P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicFourier P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.WeilDomain P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aD2Glue"

section Orthogonality

variable {G P : Type*} [CommGroup G] [Group P] [MulAction P G] [MeasurableSpace G]
  {μ : Measure G} [MeasurableConstSMul P G] [SMulInvariantMeasure P G μ] [Countable P]
  [MeasurableMul G] [μ.IsMulLeftInvariant]

end Orthogonality
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.NNRealUnitsBorel P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicFourier P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.WeilDomain P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aD2Glue"

end M4aD2Glue
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.NNRealUnitsBorel P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicFourier P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.WeilDomain P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aD2Glue"

namespace M4aD2Glue

section Instances

variable (F : Type) [Field F] [NumberField F]

scoped instance : Nontrivial (AdeleRing (𝓞 F) F) :=
  inferInstanceAs (Nontrivial (InfiniteAdeleRing F × FiniteAdeleRing (𝓞 F) F))

scoped instance : SecondCountableTopology (AdeleRing (𝓞 F) F)ᵐᵒᵖ :=
  MulOpposite.opHomeomorph.symm.secondCountableTopology

scoped instance : SecondCountableTopology (AdeleRing (𝓞 F) F)ˣ :=
  Units.isEmbedding_embedProduct.secondCountableTopology

scoped instance : LocallyCompactSpace ℝ≥0ˣ := inferInstance

scoped instance : LocallyCompactSpace (AdeleRing (𝓞 F) F)ˣ := by
  haveI := WeilDomain.locallyCompactSpace_normOneIdeles F
  exact (FujisakiC3.idelesSplit F).toHomeomorph.locallyCompactSpace_iff.mpr inferInstance

scoped instance : SigmaCompactSpace (AdeleRing (𝓞 F) F)ˣ :=
  sigmaCompactSpace_of_locallyCompact_secondCountable

end Instances
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.NNRealUnitsBorel P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicFourier P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.WeilDomain P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aD2Glue"

section Probes

variable (F : Type) [Field F] [NumberField F]
  [MeasurableSpace (AdeleRing (𝓞 F) F)ˣ] [BorelSpace (AdeleRing (𝓞 F) F)ˣ]

end Probes
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.NNRealUnitsBorel P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicFourier P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.WeilDomain P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aD2Glue"

section Reindex

variable (F : Type) [Field F] [NumberField F]

end Reindex
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.NNRealUnitsBorel P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicFourier P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.WeilDomain P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aD2Glue"

section FourierZero

variable (F : Type) [Field F] [NumberField F]
  [MeasurableSpace (AdeleRing (𝓞 F) F)] [BorelSpace (AdeleRing (𝓞 F) F)]

end FourierZero
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.NNRealUnitsBorel P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicFourier P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.WeilDomain P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aD2Glue"

section Domination

variable (F : Type) [Field F] [NumberField F]
  [MeasurableSpace (AdeleRing (𝓞 F) F)ˣ] [BorelSpace (AdeleRing (𝓞 F) F)ˣ]

end Domination
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.NNRealUnitsBorel P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicFourier P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.WeilDomain P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aD2Glue"

end M4aD2Glue
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.NNRealUnitsBorel P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicFourier P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.WeilDomain P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aD2Glue"

namespace M4aD2GlueC

variable (F : Type) [Field F] [NumberField F]

scoped instance : Nontrivial (AdeleRing (𝓞 F) F) :=
  inferInstanceAs (Nontrivial (InfiniteAdeleRing F × FiniteAdeleRing (𝓞 F) F))

section TI

variable [MeasurableSpace (AdeleRing (𝓞 F) F)] [BorelSpace (AdeleRing (𝓞 F) F)]
  (μ : Measure (AdeleRing (𝓞 F) F)) [μ.IsAddHaarMeasure]

end TI
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.NNRealUnitsBorel P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicFourier P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.WeilDomain P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aD2Glue"

end M4aD2GlueC
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.NNRealUnitsBorel P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicFourier P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.WeilDomain P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aD2Glue P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aD2GlueC"

namespace M4aD2Skeleton

open M4aD2Glue M4aD2GlueC

end M4aD2Skeleton
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.NNRealUnitsBorel P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicFourier P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.WeilDomain P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aD2Glue P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aD2GlueC"

end Fold_E6v20self
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.NNRealUnitsBorel P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicFourier P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.WeilDomain P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aD2Glue P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aD2GlueC"

section N1c
p2m_open "NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal AutomorphicForm P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.FujisakiC3"
open scoped NNReal

theorem Ws41.exists_eq_normPowChar (K : Type) [Field K] [NumberField K]
    (χ : (AdeleRing (𝓞 K) K)ˣ →* ℂˣ) (hχc : Continuous χ) (hχu : IsUnitaryChar (𝓞 K) K χ)
    (hχ1 : ∀ x ∈ normOneIdeles K, χ x = 1) :
    ∃ t : ℝ, χ = normPowChar K t := by
  classical
  let w : InfinitePlace K := Classical.arbitrary _
  let η : ℝ≥0ˣ →* ℂˣ := χ.comp (normSectionAt w)
  have hηc : Continuous fun t : ℝ≥0ˣ => ((η t : ℂˣ) : ℂ) :=
    Units.continuous_val.comp (hχc.comp (continuous_normSectionAt w))
  have hηu : ∀ t : ℝ≥0ˣ, ‖((η t : ℂˣ) : ℂ)‖ = 1 := fun t => hχu _
  obtain ⟨θ, hθ⟩ := M4aD2Glue.unitary_char_eq_exp η hηc hηu
  refine ⟨θ, MonoidHom.ext fun x => Units.ext ?_⟩
  have hmem : x * (normSectionAt w (ideleNormU K x))⁻¹ ∈ normOneIdeles K := normOnePart_mem w x
  have hsplit : x = x * (normSectionAt w (ideleNormU K x))⁻¹ * normSectionAt w (ideleNormU K x) := by
    rw [inv_mul_cancel_right]
  have h1 : χ x = η (ideleNormU K x) := by
    conv_lhs => rw [hsplit]
    rw [map_mul, hχ1 _ hmem, one_mul]
    rfl
  rw [h1, hθ, coe_val_ideleNormU, coe_normPowChar_apply,
    Complex.cpow_def_of_ne_zero (Complex.ofReal_ne_zero.mpr (ideleNorm_pos x).ne'),
    ← Complex.ofReal_log (ideleNorm_pos x).le]
  congr 1
  ring

end N1c
p2m_reactivate "P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.LocalZetaUnramified P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicCountability P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.NNRealUnitsBorel P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.AdelicFourier P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aLocalCFT.WeilDomain P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aD2Glue P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.M4aD2GlueC"

open _root_.NumberField _root_.P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField _root_.NumberField.TateGlobal _root_.P2MW.S_NumberField_TateGlobal_exists_eq_normPowChar_of_forall_mem_normOneIdeles.NumberField.TateGlobal AutomorphicForm in
theorem solution (K : Type) [Field K] [NumberField K]
    (χ : (AdeleRing (𝓞 K) K)ˣ →* ℂˣ) (hχc : Continuous χ) (hχu : IsUnitaryChar (𝓞 K) K χ)
    (hχ1 : ∀ x ∈ normOneIdeles K, χ x = 1) :
    ∃ t : ℝ, χ = normPowChar K t :=
  Ws41.exists_eq_normPowChar K χ hχc hχu hχ1
