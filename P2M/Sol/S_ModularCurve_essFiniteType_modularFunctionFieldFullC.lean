import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.PicardGroup
import Mathlib
import Definitions.Def_ModularCurve_X0ModL
import Theorems.Thm_ModularCurve_coeff_jqModC_pow_self
import Definitions.Def_AlgebraicCurve_DivisorClassGroup
import P2M.Sol.S_ModularCurve_coeff_jqModC_pow_self
import Theorems.Thm_ModularCurve_coeffMap_qExpand
import Theorems.Thm_ModularCurve_coeff_jqModC_neg_one
import Theorems.Thm_ModularCurve_coeff_jqModC_pow_of_lt
import Theorems.Thm_ModularCurve_nonempty_modularPolynomialData
import P2M.Sol.S_AlgebraicCurve_essFiniteType_of_transcendental_of_finiteDimensional
namespace P2MW.S_ModularCurve_essFiniteType_modularFunctionFieldFullC
attribute [-instance] ModularCurve.PhiGen.instNeZeroPhiGenCosetA
attribute [-simp] ModularCurve.evalAtJqN_X ModularCurve.qTwistFun_coeff ModularCurve.swapBivar_C_X ModularCurve.PhiGen.cosetA_succ ModularCurve.qTwist_coeff ModularCurve.PhiGen.cosetB_zero ModularCurve.PhiGen.cosetA_zero ModularCurve.qTwist_single ModularCurve.swapBivar_X ModularCurve.aeval_toRingHom_X ModularCurve.PhiGen.cosetB_succ ModularForm.val_heckeDiagMatrix ModularForm.heckeU_zero ModularForm.heckeU_zero_left ModularForm.heckeT_zero ModularForm.val_heckeMatrix ModularForm.heckeMatrix_zero ModularForm.heckeT_zero_left ModularForm.heckeDiagMatrix_zero ModularForm.val_upperTriangularGL

set_option autoImplicit false

noncomputable section

open Polynomial IntermediateField

namespace S20FullC

section Criterion

variable {K L : Type*} [Field K] [Field L] [Algebra K L]
variable (p : ℕ) [Fact p.Prime] [CharP K p] [CharP L p] [PerfectRing K p]

end Criterion

end S20FullC

end

set_option synthInstance.maxHeartbeats 1600000
set_option maxHeartbeats 3200000

noncomputable section

p2m_open "Polynomial IntermediateField HahnSeries ModularCurve~coeffMap_injective"

namespace S20FullC

section JBar

variable (K : Type*) [Field K]

theorem eq_zero_of_aeval_jqModC_eq_zero {p : K[X]} (hp : aeval (jqModC K) p = 0) : p = 0 := by
  by_contra hp0
  set n := p.natDegree with hn
  have hcoeff : (aeval (jqModC K) p).coeff (-(n : ℤ)) = p.coeff n := by
    rw [aeval_def, eval₂_eq_sum_range, HahnSeries.coeff_sum, Finset.sum_eq_single n]
    · rw [algebraMap_laurentSeries_eq_single, HahnSeries.coeff_single_zero_mul,
        coeff_jqModC_pow_self, mul_one]
    · intro i hi hin
      have hilt : i < n := lt_of_le_of_ne (Nat.lt_succ_iff.mp (Finset.mem_range.mp hi)) hin
      rw [algebraMap_laurentSeries_eq_single, HahnSeries.coeff_single_zero_mul,
        coeff_jqModC_pow_of_lt K (by omega), mul_zero]
    · intro hn'
      exact absurd (Finset.self_mem_range_succ n) hn'
  rw [hp, HahnSeries.coeff_zero] at hcoeff
  exact hp0 (leadingCoeff_eq_zero.mp hcoeff.symm)

theorem transcendental_jqModC : Transcendental K (jqModC K) :=
  transcendental_iff.mpr fun _ hp => eq_zero_of_aeval_jqModC_eq_zero K hp

end JBar

section ModularPolynomial

variable {R S : Type*} [CommRing R] [CommRing S]

variable (R) in

def evalAtJC : ℤ[X] →+* LaurentSeries R := eval₂RingHom (Int.castRingHom _) (jqModC R)

@[scoped simp]
theorem evalAtJC_X : evalAtJC R X = jqModC R := by simp [evalAtJC]

theorem coeffMap_comp_evalAtJC (f : R →+* S) : (coeffMap f).comp (evalAtJC R) = evalAtJC S :=
  Polynomial.ringHom_ext' (RingHom.ext_int _ _) (by simp [coeffMap_jqModC])

theorem coeffMap_eval₂_evalAtJC (f : R →+* S) (Φ : Polynomial (Polynomial ℤ)) (N : ℕ) [NeZero N] :
    coeffMap f (Φ.eval₂ (evalAtJC R) (jqNModC R N)) = Φ.eval₂ (evalAtJC S) (jqNModC S N) := by
  rw [hom_eval₂, coeffMap_comp_evalAtJC, coeffMap_jqNModC]

theorem coeffMap_injective {f : R →+* S} (hf : Function.Injective f) :
    Function.Injective (coeffMap f) := fun x y h => by
  ext k
  exact hf (by rw [← coeffMap_coeff, ← coeffMap_coeff, h])

theorem evalAtJ_eq : evalAtJ = evalAtJC ℚ := by
  refine Polynomial.ringHom_ext' (RingHom.ext_int _ _) ?_
  rw [evalAtJ_X, evalAtJC_X, jqModC_rat]

theorem modularPolynomial_eval₂_eq_zero {N : ℕ} [NeZero N] (data : ModularPolynomialData N)
    (R : Type*) [CommRing R] : data.Φ.eval₂ (evalAtJC R) (jqNModC R N) = 0 := by
  have hQ : data.Φ.eval₂ (evalAtJC ℚ) (jqNModC ℚ N) = 0 := by
    rw [← evalAtJ_eq, jqNModC_rat]; exact data.eval_eq_zero
  have hZ : data.Φ.eval₂ (evalAtJC ℤ) (jqNModC ℤ N) = 0 := by
    apply coeffMap_injective (f := Int.castRingHom ℚ) (RingHom.injective_int _)
    rw [coeffMap_eval₂_evalAtJC, hQ, map_zero]
  rw [← coeffMap_eval₂_evalAtJC (Int.castRingHom R), hZ, map_zero]

end ModularPolynomial

section FunctionField

variable (K : Type*) [Field K] (N : ℕ)

def jGen : modularFunctionFieldFullC K N := ⟨jqModC K, jqModC_mem_full K N⟩

@[scoped simp] theorem coe_jGen : (jGen K N : LaurentSeries K) = jqModC K := rfl

def jGenD (d : ℕ) [NeZero d] (hd : d ∣ N) : modularFunctionFieldFullC K N :=
  ⟨qExpand K d (jqModC K), jqModCd_mem_full K N hd⟩

@[scoped simp] theorem coe_jGenD (d : ℕ) [NeZero d] (hd : d ∣ N) :
    (jGenD K N d hd : LaurentSeries K) = qExpand K d (jqModC K) := rfl

theorem transcendental_jGen : Transcendental K (jGen K N) := by
  rw [← transcendental_algebraMap_iff
    (FaithfulSMul.algebraMap_injective (modularFunctionFieldFullC K N) (LaurentSeries K))]
  exact transcendental_jqModC K

def gensC : Set (modularFunctionFieldFullC K N) := Subtype.val ⁻¹' divisorExpansionsC K N

theorem image_gensC : Subtype.val '' gensC K N = divisorExpansionsC K N := by
  rw [gensC, Set.image_preimage_eq_iff]
  rintro x ⟨d, hne, hd, rfl⟩
  exact ⟨⟨_, @jqModCd_mem_full K _ N d hne hd⟩, rfl⟩

theorem gensC_finite [NeZero N] : (gensC K N).Finite := by
  classical
  let g : N.divisors → modularFunctionFieldFullC K N := fun d =>
    haveI : NeZero (d : ℕ) := ⟨Nat.pos_iff_ne_zero.mp (Nat.pos_of_mem_divisors d.2)⟩
    ⟨qExpand K d (jqModC K), jqModCd_mem_full K N (Nat.dvd_of_mem_divisors d.2)⟩
  refine (Set.finite_range g).subset ?_
  rintro ⟨x, hx⟩ ⟨d, hne, hd, rfl⟩
  refine ⟨⟨d, Nat.mem_divisors.mpr ⟨hd, NeZero.ne N⟩⟩, Subtype.ext ?_⟩
  exact qExpand_congr rfl _

theorem adjoin_gensC_eq_top : adjoin K (gensC K N) = ⊤ := by
  apply lift_injective
  have h1 := IntermediateField.lift_adjoin K (modularFunctionFieldFullC K N) (gensC K N)
  have h2 := IntermediateField.lift_top K (modularFunctionFieldFullC K N)
  rw [image_gensC] at h1
  exact h1.trans h2.symm

theorem adjoin_adjoin_gensC_eq_top : adjoin K⟮jGen K N⟯ (gensC K N) = ⊤ := by
  apply IntermediateField.restrictScalars_injective K
  rw [restrictScalars_adjoin, restrictScalars_top]
  refine le_antisymm le_top ?_
  rw [← adjoin_gensC_eq_top]
  exact adjoin.mono K _ _ Set.subset_union_right

theorem isIntegral_jGenD (d : ℕ) [NeZero d] (hd : d ∣ N) : IsIntegral K⟮jGen K N⟯ (jGenD K N d hd) := by
  obtain ⟨data⟩ := ModularCurve.nonempty_modularPolynomialData d
  let e : ℤ[X] →+* K⟮jGen K N⟯ := eval₂RingHom (Int.castRingHom _) (AdjoinSimple.gen K (jGen K N))
  refine ⟨data.Φ.map e, data.monic.map e, ?_⟩
  rw [eval₂_map]
  apply FaithfulSMul.algebraMap_injective (modularFunctionFieldFullC K N) (LaurentSeries K)
  rw [map_zero, hom_eval₂]
  have hcomp : ((algebraMap (modularFunctionFieldFullC K N) (LaurentSeries K)).comp
      ((algebraMap K⟮jGen K N⟯ (modularFunctionFieldFullC K N)).comp e)) = evalAtJC K := by
    refine Polynomial.ringHom_ext' (RingHom.ext_int _ _) ?_
    simp [e, evalAtJC]
  rw [hcomp]
  exact modularPolynomial_eval₂_eq_zero data K

theorem isIntegral_of_mem_gensC {y : modularFunctionFieldFullC K N} (hy : y ∈ gensC K N) :
    IsIntegral K⟮jGen K N⟯ y := by
  obtain ⟨d, hne, hd, hyd⟩ := hy
  have : y = jGenD K N d hd := Subtype.ext hyd
  rw [this]
  exact isIntegral_jGenD K N d hd

theorem finiteDimensional_adjoin_jGen [NeZero N] :
    FiniteDimensional K⟮jGen K N⟯ (modularFunctionFieldFullC K N) := by
  haveI : Finite (gensC K N) := (gensC_finite K N).to_subtype
  haveI : FiniteDimensional K⟮jGen K N⟯ (adjoin K⟮jGen K N⟯ (gensC K N)) :=
    finiteDimensional_adjoin fun y hy => isIntegral_of_mem_gensC K N hy
  rw [adjoin_adjoin_gensC_eq_top] at this
  exact LinearEquiv.finiteDimensional
    (IntermediateField.topEquiv (F := K⟮jGen K N⟯) (E := modularFunctionFieldFullC K N)).toLinearEquiv

variable {ℓ : ℕ} [Fact ℓ.Prime] [CharP K ℓ] [PerfectRing K ℓ]

end FunctionField

end S20FullC
p2m_reactivate "P2MW.S_ModularCurve_essFiniteType_modularFunctionFieldFullC.S20FullC"

end
p2m_reactivate "P2MW.S_ModularCurve_essFiniteType_modularFunctionFieldFullC.S20FullC"

set_option synthInstance.maxHeartbeats 1600000 in

theorem solution (K : Type*) [Field K] (N : ℕ) [NeZero N] :
    Algebra.EssFiniteType K ↥(ModularCurve.modularFunctionFieldFullC K N) :=
  AlgebraicCurve.essFiniteType_of_transcendental_of_finiteDimensional
    (S20FullC.transcendental_jGen K N) (S20FullC.finiteDimensional_adjoin_jGen K N)
