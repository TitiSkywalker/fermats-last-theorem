import Definitions.Def_ModularCurve_X0
import Definitions.Def_ModularCurve_LaurentCoeff
import Definitions.Def_ModularCurve_PhiGen
import Theorems.Thm_ModularCurve_coeffMap_qExpand
import Theorems.Thm_ModularCurve_PhiGen_splits_prime_at_slot
import Theorems.Thm_ModularCurve_minpoly_jqN_map_eq_prod_slots
import Theorems.Thm_ModularCurve_jqN_prime_not_mem_full
import Theorems.Thm_ModularCurve_jqN_pow_not_mem_adjoin_full
import Theorems.Thm_ModularCurve_full_eq_adjoin_full_div_prime
import Theorems.Thm_ModularCurve_relfinrank_full_eq_mul
import Theorems.Thm_ModularCurve_jqN_div_mem_modularFunctionField
import Theorems.Thm_ModularCurve_modularFunctionField_eq_full_of
import Theorems.Thm_ModularCurve_relfinrank_modularFunctionField
import Theorems.Thm_ModularCurve_dedekindPsi_mul_of_coprime
import Theorems.Thm_ModularCurve_dedekindPsi_prime_pow
import Theorems.Thm_ModularCurve_exists_phiIrreducible_of_finrank_eq
import Theorems.Thm_ModularCurve_functionFieldGeneration_iff_full_eq
import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
import Mathlib.NumberTheory.Cyclotomic.Basic
import Mathlib.FieldTheory.Relrank
import Mathlib.Data.Nat.Factorization.Basic
import P2M.Util
namespace P2MW.S_ModularCurve_finrank_adjoin_jqN_eq_dedekindPsi
attribute [-simp] ModularForm.val_heckeDiagMatrix ModularForm.heckeU_zero ModularForm.heckeU_zero_left ModularForm.heckeT_zero ModularForm.val_heckeMatrix ModularForm.heckeMatrix_zero ModularForm.heckeT_zero_left ModularForm.heckeDiagMatrix_zero ModularForm.val_upperTriangularGL

set_option autoImplicit false

noncomputable section

p2m_open "ModularCurve~coeffEmb_qExpand P2MW.S_ModularCurve_finrank_adjoin_jqN_eq_dedekindPsi.ModularCurve ModularCurve.PhiGen"

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_qExpand jq coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi dedekindPsi_one evalAtJ_X ModularPolynomialData FunctionFieldGeneration modularFunctionField jq_mem jGen modularFunctionFieldFull jqd_mem_full modularFunctionField_le_full full_degeneracy_le coeffEmb coeffEmb_coeff qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand PhiIrreducible coeffMap_qExpand PhiGen.splits_prime_at_slot minpoly_jqN_map_eq_prod_slots jqN_prime_not_mem_full jqN_pow_not_mem_adjoin_full full_eq_adjoin_full_div_prime relfinrank_full_eq_mul jqN_div_mem_modularFunctionField modularFunctionField_eq_full_of relfinrank_modularFunctionField dedekindPsi_mul_of_coprime dedekindPsi_prime_pow exists_phiIrreducible_of_finrank_eq functionFieldGeneration_iff_full_eq"
namespace W1
p2m_open "ModularCurve~coeffEmb_qExpand"

variable {K : Type*} [Field K] [Algebra ℚ K]

def TS (K : Type*) [Field K] [Algebra ℚ K] (e : ℕ) [NeZero e] (u : Kˣ) : LaurentSeries K :=
  qExpand K e (qTwist u (coeffEmb K jq))

theorem TS_coeff_mul (e : ℕ) [NeZero e] (u : Kˣ) (n : ℤ) :
    (TS K e u).coeff ((e : ℤ) * n) = ((u ^ n : Kˣ) : K) * algebraMap ℚ K (jq.coeff n) := by
  rw [TS, qExpand_coeff_mul, qTwist_coeff, coeffEmb_coeff]

theorem TS_coeff_of_not_dvd (e : ℕ) [NeZero e] (u : Kˣ) {k : ℤ} (hk : ¬ (e : ℤ) ∣ k) :
    (TS K e u).coeff k = 0 := by
  exact qExpand_coeff_of_not_dvd (R := K) (N := e) _ hk

theorem TS_coeff_neg (e : ℕ) [NeZero e] (u : Kˣ) : (TS K e u).coeff (-(e : ℤ)) = ((u⁻¹ : Kˣ) : K) := by
  have h := TS_coeff_mul (K := K) e u (-1)
  rw [mul_neg_one] at h
  rw [h, coeff_jq_neg_one, map_one, mul_one, zpow_neg_one]

theorem TS_coeff_of_lt (e : ℕ) [NeZero e] (u : Kˣ) {k : ℤ} (hk : k < -(e : ℤ)) : (TS K e u).coeff k = 0 := by
  by_cases hd : (e : ℤ) ∣ k
  · obtain ⟨n, rfl⟩ := hd
    have he : (0 : ℤ) < e := by exact_mod_cast Nat.pos_of_ne_zero (NeZero.ne e)
    have hn : n < -1 := by
      by_contra hcon
      push Not at hcon
      have : -(e : ℤ) ≤ (e : ℤ) * n := by nlinarith
      exact absurd hk (not_lt.mpr this)
    rw [TS_coeff_mul, coeff_jq_of_lt hn, map_zero, mul_zero]
  · exact TS_coeff_of_not_dvd e u hd

theorem TS_injective {e e' : ℕ} [NeZero e] [NeZero e'] {u u' : Kˣ} (h : TS K e u = TS K e' u') :
    e = e' ∧ u = u' := by
  have key : ∀ {a a' : ℕ} [NeZero a] [NeZero a'] {v v' : Kˣ}, TS K a v = TS K a' v' → a ≤ a' := by
    intro a a' _ _ v v' hh
    by_contra hlt
    push Not at hlt
    have h1 := TS_coeff_neg (K := K) a v
    have hlt' : (-(a : ℤ)) < -(a' : ℤ) := by
      have : (a' : ℤ) < a := by exact_mod_cast hlt
      omega
    have h2 : (TS K a' v').coeff (-(a : ℤ)) = 0 := TS_coeff_of_lt a' v' hlt'
    rw [← hh, h1] at h2
    exact (v⁻¹).ne_zero h2
  have hee : e = e' := le_antisymm (key h) (key h.symm)
  subst hee
  refine ⟨rfl, ?_⟩
  have h1 := TS_coeff_neg (K := K) e u
  rw [h, TS_coeff_neg] at h1
  exact (inv_injective (Units.val_injective h1)).symm

theorem qExpand_TS (m e : ℕ) [NeZero m] [NeZero e] (u : Kˣ) : qExpand K m (TS K e u) = TS K (m * e) u := by
  rw [TS, qExpand_qExpand]; rfl

theorem coeffEmb_qExpand (n : ℕ) [NeZero n] (x : LaurentSeries ℚ) :
    coeffEmb K (qExpand ℚ n x) = qExpand K n (coeffEmb K x) :=
  coeffMap_qExpand (algebraMap ℚ K) n x

theorem iota_jqN (N d : ℕ) [NeZero N] [NeZero d] :
    coeffEmb K (qExpand ℚ N (jqN d)) = TS K (N * d) 1 := by
  rw [jqN, coeffEmb_qExpand, coeffEmb_qExpand, qExpand_qExpand, TS, qTwist_one_apply]

end ModularCurve.W1

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_qExpand jq coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi dedekindPsi_one evalAtJ_X ModularPolynomialData FunctionFieldGeneration modularFunctionField jq_mem jGen modularFunctionFieldFull jqd_mem_full modularFunctionField_le_full full_degeneracy_le coeffEmb coeffEmb_coeff qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand PhiIrreducible coeffMap_qExpand PhiGen.splits_prime_at_slot minpoly_jqN_map_eq_prod_slots jqN_prime_not_mem_full jqN_pow_not_mem_adjoin_full full_eq_adjoin_full_div_prime relfinrank_full_eq_mul jqN_div_mem_modularFunctionField modularFunctionField_eq_full_of relfinrank_modularFunctionField dedekindPsi_mul_of_coprime dedekindPsi_prime_pow exists_phiIrreducible_of_finrank_eq functionFieldGeneration_iff_full_eq"
namespace W1
p2m_open "ModularCurve~coeffEmb_qExpand"

variable {K : Type*} [Field K] [Algebra ℚ K]

def qTwistEquiv (u : Kˣ) : LaurentSeries K ≃+* LaurentSeries K where
  toFun := qTwist u
  invFun := qTwist u⁻¹
  left_inv := fun f => by
    show qTwist u⁻¹ (qTwist u f) = f
    rw [qTwist_qTwist, inv_mul_cancel, qTwist_one_apply]
  right_inv := fun f => by
    show qTwist u (qTwist u⁻¹ f) = f
    rw [qTwist_qTwist, mul_inv_cancel, qTwist_one_apply]
  map_mul' := map_mul _
  map_add' := map_add _

omit [Algebra ℚ K] in
@[scoped simp] theorem qTwistEquiv_apply (u : Kˣ) (f : LaurentSeries K) : qTwistEquiv u f = qTwist u f := rfl

theorem exists_isPrimitiveRoot_cyclotomicField (N : ℕ) [NeZero N] :
    ∃ z : CyclotomicField N ℚ, IsPrimitiveRoot z N := by
  haveI : NeZero ((N : ℕ) : ℚ) := ⟨Nat.cast_ne_zero.mpr (NeZero.ne N)⟩
  haveI : IsCyclotomicExtension {N} ℚ (CyclotomicField N ℚ) := CyclotomicField.isCyclotomicExtension N ℚ
  exact IsCyclotomicExtension.exists_isPrimitiveRoot ℚ (CyclotomicField N ℚ) (Set.mem_singleton N) (NeZero.ne N)

def cycUnit (N : ℕ) [NeZero N] : (CyclotomicField N ℚ)ˣ :=
  ((exists_isPrimitiveRoot_cyclotomicField N).choose_spec.isUnit (NeZero.ne N)).unit

theorem cycUnit_spec (N : ℕ) [NeZero N] :
    IsPrimitiveRoot ((cycUnit N : (CyclotomicField N ℚ)ˣ) : CyclotomicField N ℚ) N := by
  rw [cycUnit, IsUnit.unit_spec]
  exact (exists_isPrimitiveRoot_cyclotomicField N).choose_spec

end ModularCurve.W1
p2m_reactivate "P2MW.S_ModularCurve_finrank_adjoin_jqN_eq_dedekindPsi.ModularCurve P2MW.S_ModularCurve_finrank_adjoin_jqN_eq_dedekindPsi.ModularCurve.W1"
p2m_reactivate "P2MW.S_ModularCurve_finrank_adjoin_jqN_eq_dedekindPsi.ModularCurve"

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_qExpand jq coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi dedekindPsi_one evalAtJ_X ModularPolynomialData FunctionFieldGeneration modularFunctionField jq_mem jGen modularFunctionFieldFull jqd_mem_full modularFunctionField_le_full full_degeneracy_le coeffEmb coeffEmb_coeff qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand PhiIrreducible coeffMap_qExpand PhiGen.splits_prime_at_slot minpoly_jqN_map_eq_prod_slots jqN_prime_not_mem_full jqN_pow_not_mem_adjoin_full full_eq_adjoin_full_div_prime relfinrank_full_eq_mul jqN_div_mem_modularFunctionField modularFunctionField_eq_full_of relfinrank_modularFunctionField dedekindPsi_mul_of_coprime dedekindPsi_prime_pow exists_phiIrreducible_of_finrank_eq functionFieldGeneration_iff_full_eq"
namespace W1
p2m_open "ModularCurve~coeffEmb_qExpand"

variable {K : Type*} [Field K] [Algebra ℚ K]

omit [Algebra ℚ K] in

theorem isPrimitiveRoot_pow_div {N : ℕ} [NeZero N] {ζ : Kˣ} (hζ : IsPrimitiveRoot (ζ : K) N)
    {p : ℕ} (hpN : p ∣ N) : IsPrimitiveRoot ((ζ ^ (N / p) : Kˣ) : K) p := by
  have hN : N ≠ 0 := NeZero.ne N
  have hd0 : N / p ≠ 0 := by
    intro h0
    have hc := Nat.div_mul_cancel hpN
    rw [h0, zero_mul] at hc
    exact hN hc.symm
  have h := hζ.pow_of_dvd hd0 (Nat.div_dvd_of_dvd hpN)
  rw [Nat.div_div_self hpN hN] at h
  rwa [← Units.val_pow_eq_pow_val] at h

end ModularCurve.W1
p2m_reactivate "P2MW.S_ModularCurve_finrank_adjoin_jqN_eq_dedekindPsi.ModularCurve P2MW.S_ModularCurve_finrank_adjoin_jqN_eq_dedekindPsi.ModularCurve.W1"
p2m_reactivate "P2MW.S_ModularCurve_finrank_adjoin_jqN_eq_dedekindPsi.ModularCurve P2MW.S_ModularCurve_finrank_adjoin_jqN_eq_dedekindPsi.ModularCurve.W1"

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_qExpand jq coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi dedekindPsi_one evalAtJ_X ModularPolynomialData FunctionFieldGeneration modularFunctionField jq_mem jGen modularFunctionFieldFull jqd_mem_full modularFunctionField_le_full full_degeneracy_le coeffEmb coeffEmb_coeff qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand PhiIrreducible coeffMap_qExpand PhiGen.splits_prime_at_slot minpoly_jqN_map_eq_prod_slots jqN_prime_not_mem_full jqN_pow_not_mem_adjoin_full full_eq_adjoin_full_div_prime relfinrank_full_eq_mul jqN_div_mem_modularFunctionField modularFunctionField_eq_full_of relfinrank_modularFunctionField dedekindPsi_mul_of_coprime dedekindPsi_prime_pow exists_phiIrreducible_of_finrank_eq functionFieldGeneration_iff_full_eq"
namespace W1
p2m_open "ModularCurve~coeffEmb_qExpand"

variable {K : Type*} [Field K] [Algebra ℚ K]

private theorem prod_form_ne_zero (N : ℕ) (ζ : Kˣ) (p : ℕ) [NeZero p] (e : ℕ) [NeZero e]
    (u : Kˣ) :
    (Polynomial.X - Polynomial.C (qExpand K (p * (p * e)) (qTwist (u ^ (p * p)) (coeffEmb K jq)))) *
        ∏ b ∈ Finset.range p,
          (Polynomial.X - Polynomial.C (qExpand K e (qTwist (u * ζ ^ (b * (N / p))) (coeffEmb K jq)))) ≠ 0 :=
  mul_ne_zero (Polynomial.X_sub_C_ne_zero _)
    (Polynomial.monic_prod_of_monic _ _ fun _ _ => Polynomial.monic_X_sub_C _).ne_zero

end ModularCurve.W1
p2m_reactivate "P2MW.S_ModularCurve_finrank_adjoin_jqN_eq_dedekindPsi.ModularCurve P2MW.S_ModularCurve_finrank_adjoin_jqN_eq_dedekindPsi.ModularCurve.W1"
p2m_reactivate "P2MW.S_ModularCurve_finrank_adjoin_jqN_eq_dedekindPsi.ModularCurve P2MW.S_ModularCurve_finrank_adjoin_jqN_eq_dedekindPsi.ModularCurve.W1"

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_qExpand jq coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi dedekindPsi_one evalAtJ_X ModularPolynomialData FunctionFieldGeneration modularFunctionField jq_mem jGen modularFunctionFieldFull jqd_mem_full modularFunctionField_le_full full_degeneracy_le coeffEmb coeffEmb_coeff qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand PhiIrreducible coeffMap_qExpand PhiGen.splits_prime_at_slot minpoly_jqN_map_eq_prod_slots jqN_prime_not_mem_full jqN_pow_not_mem_adjoin_full full_eq_adjoin_full_div_prime relfinrank_full_eq_mul jqN_div_mem_modularFunctionField modularFunctionField_eq_full_of relfinrank_modularFunctionField dedekindPsi_mul_of_coprime dedekindPsi_prime_pow exists_phiIrreducible_of_finrank_eq functionFieldGeneration_iff_full_eq"
namespace W1
p2m_open "ModularCurve~coeffEmb_qExpand"

end ModularCurve.W1
p2m_reactivate "P2MW.S_ModularCurve_finrank_adjoin_jqN_eq_dedekindPsi.ModularCurve P2MW.S_ModularCurve_finrank_adjoin_jqN_eq_dedekindPsi.ModularCurve.W1"
p2m_reactivate "P2MW.S_ModularCurve_finrank_adjoin_jqN_eq_dedekindPsi.ModularCurve P2MW.S_ModularCurve_finrank_adjoin_jqN_eq_dedekindPsi.ModularCurve.W1"

open scoped IntermediateField

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_qExpand jq coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi dedekindPsi_one evalAtJ_X ModularPolynomialData FunctionFieldGeneration modularFunctionField jq_mem jGen modularFunctionFieldFull jqd_mem_full modularFunctionField_le_full full_degeneracy_le coeffEmb coeffEmb_coeff qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand PhiIrreducible coeffMap_qExpand PhiGen.splits_prime_at_slot minpoly_jqN_map_eq_prod_slots jqN_prime_not_mem_full jqN_pow_not_mem_adjoin_full full_eq_adjoin_full_div_prime relfinrank_full_eq_mul jqN_div_mem_modularFunctionField modularFunctionField_eq_full_of relfinrank_modularFunctionField dedekindPsi_mul_of_coprime dedekindPsi_prime_pow exists_phiIrreducible_of_finrank_eq functionFieldGeneration_iff_full_eq"
namespace W1
p2m_open "ModularCurve~coeffEmb_qExpand"

section Final

private abbrev Tight (d : ℕ) [NeZero d] : Prop :=
  Module.finrank ℚ⟮jq⟯ (IntermediateField.adjoin ℚ⟮jq⟯ ({jqN d} : Set (LaurentSeries ℚ))) = dedekindPsi d

private abbrev Gen (d : ℕ) [NeZero d] : Prop := modularFunctionField d = modularFunctionFieldFull d

private abbrev Hall (N : ℕ) : Prop := ∀ d : ℕ, d ∣ N → ∀ [NeZero d], Tight d ∧ Gen d

private theorem jqN_congr {n m : ℕ} [NeZero n] [NeZero m] (h : n = m) : jqN n = jqN m := by
  subst h; rfl

private theorem full_congr {n m : ℕ} [NeZero n] [NeZero m] (h : n = m) :
    modularFunctionFieldFull n = modularFunctionFieldFull m := by
  subst h; rfl

private theorem mff_congr {n m : ℕ} [NeZero n] [NeZero m] (h : n = m) :
    modularFunctionField n = modularFunctionField m := by
  subst h; rfl

private theorem qExpand_congr' {R : Type*} [CommRing R] {n m : ℕ} [NeZero n] [NeZero m]
    (h : n = m) (x : LaurentSeries R) : qExpand R n x = qExpand R m x := by
  subst h
  rfl

private theorem dedekindPsi_prime' (p : ℕ) (hp : p.Prime) : dedekindPsi p = p + 1 := by
  have h := ModularCurve.dedekindPsi_prime_pow p 1 hp one_ne_zero
  rwa [pow_one, Nat.sub_self, pow_zero] at h

private theorem dedekindPsi_mul_prime_not_dvd {m p : ℕ} (hp : p.Prime) (hpm : ¬ p ∣ m) :
    dedekindPsi (m * p) = dedekindPsi m * (p + 1) := by
  have hco : Nat.Coprime m p := ((Nat.Prime.coprime_iff_not_dvd hp).mpr hpm).symm
  rw [ModularCurve.dedekindPsi_mul_of_coprime m p hco, dedekindPsi_prime' p hp]

private theorem dedekindPsi_mul_prime_dvd {m p : ℕ} (hm : m ≠ 0) (hp : p.Prime)
    (hpm : p ∣ m) : dedekindPsi (m * p) = dedekindPsi m * p := by
  obtain ⟨k, u, hpu, hmu⟩ := Nat.exists_eq_pow_mul_and_not_dvd hm p hp.ne_one
  obtain ⟨k', rfl⟩ : ∃ k', k = k' + 1 := by
    rcases k with - | k'
    · exfalso
      rw [hmu, pow_zero, one_mul] at hpm
      exact hpu hpm
    · exact ⟨k', rfl⟩
  subst hmu
  have hcou : ∀ j : ℕ, j ≠ 0 → Nat.Coprime (p ^ j) u :=
    fun j _ => Nat.Coprime.pow_left j ((Nat.Prime.coprime_iff_not_dvd hp).mpr hpu)
  have h1 : p ^ (k' + 1) * u * p = p ^ (k' + 2) * u := by ring
  rw [h1, ModularCurve.dedekindPsi_mul_of_coprime _ u (hcou _ (Nat.succ_ne_zero _)),
    ModularCurve.dedekindPsi_mul_of_coprime _ u (hcou _ (Nat.succ_ne_zero _)),
    ModularCurve.dedekindPsi_prime_pow p (k' + 2) hp (Nat.succ_ne_zero _),
    ModularCurve.dedekindPsi_prime_pow p (k' + 1) hp (Nat.succ_ne_zero _)]
  have h2 : k' + 2 - 1 = k' + 1 := rfl
  have h3 : k' + 1 - 1 = k' := rfl
  rw [h2, h3]
  ring

private theorem tight_one : Tight 1 := by
  unfold Tight
  have h1 : jqN 1 = jq := by rw [jqN, qExpand_one_apply]
  rw [h1, ModularCurve.dedekindPsi_one]
  have h2 : IntermediateField.adjoin ℚ⟮jq⟯ ({jq} : Set (LaurentSeries ℚ))
      = (⊥ : IntermediateField ℚ⟮jq⟯ (LaurentSeries ℚ)) := by
    rw [IntermediateField.adjoin_simple_eq_bot_iff, IntermediateField.mem_bot]
    exact ⟨jGen, rfl⟩
  rw [h2]
  exact IntermediateField.finrank_bot

private theorem gen_one : Gen 1 := by
  unfold Gen
  refine le_antisymm (modularFunctionField_le_full 1) ?_
  rw [modularFunctionFieldFull, IntermediateField.adjoin_le_iff]
  rintro x ⟨d, hne, hdvd, rfl⟩
  haveI := hne
  have hd1 : d = 1 := Nat.dvd_one.mp hdvd
  subst hd1
  rw [qExpand_one_apply]
  exact jq_mem 1

private theorem relfinrank_full_of (N : ℕ) [NeZero N] (ht : Tight N) (hg : Gen N) :
    IntermediateField.relfinrank ℚ⟮jq⟯ (modularFunctionFieldFull N) = dedekindPsi N := by
  unfold Gen at hg
  unfold Tight at ht
  rw [← hg, ModularCurve.relfinrank_modularFunctionField N, ht]

private theorem F0_le_full (N : ℕ) [NeZero N] : ℚ⟮jq⟯ ≤ modularFunctionFieldFull N := by
  rw [IntermediateField.adjoin_le_iff, Set.singleton_subset_iff]
  have h := jqd_mem_full N (one_dvd N)
  rw [qExpand_one_apply] at h
  exact h

private theorem full_le_adjoin_chain (M : ℕ) [NeZero M] (p : ℕ) [hp : Fact (Nat.Prime p)]
    (hpM : ¬ p ∣ M) : ∀ a : ℕ,
    modularFunctionFieldFull (M * p ^ a) ≤ IntermediateField.adjoin ℚ
      ((modularFunctionFieldFull M : Set (LaurentSeries ℚ))
        ∪ {x : LaurentSeries ℚ | ∃ i : ℕ, i ≤ a ∧ x = jqN (p ^ i)}) := by
  intro a
  induction a with
  | zero =>
      rw [full_congr (show M * p ^ 0 = M by rw [pow_zero, mul_one])]
      exact fun x hx => IntermediateField.subset_adjoin ℚ _ (Set.mem_union_left _ hx)
  | succ k ih =>
      rw [ModularCurve.full_eq_adjoin_full_div_prime M p k hpM, IntermediateField.adjoin_le_iff,
        Set.insert_subset_iff]
      refine ⟨IntermediateField.subset_adjoin ℚ _ (Set.mem_union_right _
        (show jqN (p ^ (k + 1)) ∈ {x : LaurentSeries ℚ | ∃ i : ℕ, i ≤ k + 1 ∧ x = jqN (p ^ i)} from
          ⟨k + 1, le_rfl, rfl⟩)), ?_⟩
      intro x hx
      have hx' := ih hx
      refine IntermediateField.adjoin.mono ℚ _ _ (Set.union_subset_union le_rfl ?_) hx'
      intro y hy
      obtain ⟨i, hi, hy⟩ := hy
      exact ⟨i, Nat.le_succ_of_le hi, hy⟩

private theorem jqN_pow_not_mem_full (M : ℕ) [NeZero M] (p : ℕ) [hp : Fact (Nat.Prime p)]
    (hpM : ¬ p ∣ M) (hallM : Hall M) (a : ℕ) :
    jqN (p ^ (a + 1)) ∉ modularFunctionFieldFull (M * p ^ a) := by
  have h0 : jqN p ∉ modularFunctionFieldFull M :=
    ModularCurve.jqN_prime_not_mem_full M p hpM (fun d hd _ => hallM d hd)
  rcases a with - | k
  · rw [jqN_congr (show p ^ (0 + 1) = p by rw [zero_add, pow_one]),
      full_congr (show M * p ^ 0 = M by rw [pow_zero, mul_one])]
    exact h0
  · intro hmem
    have h1 := ModularCurve.jqN_pow_not_mem_adjoin_full M p k h0
    exact h1 (full_le_adjoin_chain M p hpM (k + 1) hmem)

section Shapes

variable {K : Type*} [Field K] [Algebra ℚ K]

private theorem root_shape (M : ℕ) [NeZero M] (p : ℕ) [hp : Fact (Nat.Prime p)] (ζ : Kˣ)
    (hζ : IsPrimitiveRoot (ζ : K) M) (hallM : Hall M) (y : LaurentSeries K)
    (hy : Polynomial.eval y ((minpoly ℚ⟮jq⟯ (jqN M)).map (((coeffEmb K).comp (qExpand ℚ (M * p))).comp
      (algebraMap ℚ⟮jq⟯ (LaurentSeries ℚ)))) = 0) :
    ∃ a : ℕ, ∃ _ : NeZero a, a ∣ M ∧ ∃ b : ℕ, b < M / a ∧ y = TS K (p * (a * a)) (ζ ^ (b * a)) := by
  have hid := ModularCurve.minpoly_jqN_map_eq_prod_slots (K := K) M ζ hζ (fun d hd _ => hallM d hd)

  have hcomp : (qExpand K p).comp (((coeffEmb K).comp (qExpand ℚ M)).comp
      (algebraMap ℚ⟮jq⟯ (LaurentSeries ℚ)))
      = ((coeffEmb K).comp (qExpand ℚ (M * p))).comp (algebraMap ℚ⟮jq⟯ (LaurentSeries ℚ)) := by
    refine RingHom.ext fun z => ?_
    simp only [RingHom.comp_apply]
    rw [coeffEmb_qExpand, coeffEmb_qExpand, qExpand_qExpand]
    exact qExpand_congr' (mul_comm p M) _
  rw [← hcomp, ← Polynomial.map_map, hid, Polynomial.eval_map, Polynomial.eval₂_finsetProd] at hy
  obtain ⟨a, ha, hy⟩ := Finset.prod_eq_zero_iff.mp hy
  rw [Polynomial.eval₂_finsetProd] at hy
  obtain ⟨b, hb, hy⟩ := Finset.prod_eq_zero_iff.mp hy
  rw [Polynomial.eval₂_sub, Polynomial.eval₂_X, Polynomial.eval₂_C, sub_eq_zero] at hy
  have ha0 : a ≠ 0 := Nat.ne_of_gt (Nat.pos_of_mem_divisors ha)
  rw [dif_neg ha0] at hy
  haveI : NeZero a := ⟨ha0⟩
  refine ⟨a, ⟨ha0⟩, Nat.dvd_of_mem_divisors ha, b, (Finset.mem_range.mp (Finset.mem_filter.mp hb).1), ?_⟩
  rw [hy]
  change qExpand K p (TS K (a * a) (ζ ^ (b * a))) = _
  rw [qExpand_TS]

private theorem htw_of (M : ℕ) [NeZero M] (p : ℕ) [hp : Fact (Nat.Prime p)] (ζ : Kˣ)
    (hζ : IsPrimitiveRoot (ζ : K) M) (hallM : Hall M) (y : LaurentSeries K)
    (hy : Polynomial.eval y ((minpoly ℚ⟮jq⟯ (jqN M)).map (((coeffEmb K).comp (qExpand ℚ (M * p))).comp
      (algebraMap ℚ⟮jq⟯ (LaurentSeries ℚ)))) = 0)
    (w : Kˣ) (hw : y = qExpand K (M * p * M) (qTwist w (coeffEmb K jq))) : w = 1 := by
  obtain ⟨a, _, haM, b, hb, rfl⟩ := root_shape M p ζ hζ hallM y hy
  change TS K (p * (a * a)) (ζ ^ (b * a)) = TS K (M * p * M) w at hw
  obtain ⟨he, hu⟩ := TS_injective hw
  have haM' : a = M := by
    have h2 : a * a = M * M := by
      have hp0 : 0 < p := hp.out.pos
      have : p * (a * a) = p * (M * M) := by rw [he]; ring
      exact Nat.eq_of_mul_eq_mul_left hp0 this
    exact Nat.mul_self_inj.mp h2
  subst haM'
  have hb0 : b = 0 := by
    rw [Nat.div_self (Nat.pos_of_ne_zero (NeZero.ne a))] at hb
    omega
  subst hb0
  rw [zero_mul, pow_zero] at hu
  exact hu.symm

private theorem hsp_of (M : ℕ) [NeZero M] (p : ℕ) [hp : Fact (Nat.Prime p)] (ζ : Kˣ)
    (hζ : IsPrimitiveRoot (ζ : K) M) (hallM : Hall M) (y : LaurentSeries K)
    (hy : Polynomial.eval y ((minpoly ℚ⟮jq⟯ (jqN M)).map (((coeffEmb K).comp (qExpand ℚ (M * p))).comp
      (algebraMap ℚ⟮jq⟯ (LaurentSeries ℚ)))) = 0) :
    y ≠ coeffEmb K (qExpand ℚ (M * p) (jqN (M * p * p))) := by
  obtain ⟨a, _, haM, b, _, rfl⟩ := root_shape M p ζ hζ hallM y hy
  rw [iota_jqN]
  intro h
  obtain ⟨he, _⟩ := TS_injective h

  have hp2 : 2 ≤ p := hp.out.two_le
  have hM : 0 < M := Nat.pos_of_ne_zero (NeZero.ne M)
  have ha : a ≤ M := Nat.le_of_dvd hM haM
  have h1 : a * a = (M * p) * (M * p) := by
    have : p * (a * a) = p * ((M * p) * (M * p)) := by rw [he]; ring
    exact Nat.eq_of_mul_eq_mul_left hp.out.pos this
  have h2 : a = M * p := Nat.mul_self_inj.mp h1
  have : M * p ≤ M := h2 ▸ ha
  have : M * 2 ≤ M * p := Nat.mul_le_mul_left M hp2
  omega

end Shapes
p2m_reactivate "P2MW.S_ModularCurve_finrank_adjoin_jqN_eq_dedekindPsi.ModularCurve P2MW.S_ModularCurve_finrank_adjoin_jqN_eq_dedekindPsi.ModularCurve.W1"

private theorem hall_all : ∀ N : ℕ, N ≠ 0 → Hall N := by
  intro N
  induction N using Nat.strong_induction_on with
  | _ N ih =>
  intro hN d hdN hd

  by_cases hdlt : d < N
  · exact ih d hdlt (NeZero.ne d) d dvd_rfl
  have hdN' : d = N := le_antisymm (Nat.le_of_dvd (Nat.pos_of_ne_zero hN) hdN) (not_lt.mp hdlt)
  subst hdN'

  have hprop : ∀ m : ℕ, m ∣ d → m < d → Hall m := fun m _ hlt => ih m hlt (by
    rintro rfl; exact absurd hlt (by have := Nat.pos_of_ne_zero hN; omega))
  by_cases h1 : d = 1
  · subst h1; exact ⟨tight_one, gen_one⟩

  have hgen : Gen d := by
    unfold Gen
    refine ModularCurve.modularFunctionField_eq_full_of d ?_ ?_
    · intro M _ p hp hMp
      haveI : Fact (Nat.Prime p) := ⟨hp⟩
      have hMlt : M < d := by
        rw [← hMp]; exact lt_mul_of_one_lt_right (Nat.pos_of_ne_zero (NeZero.ne M)) hp.one_lt
      have hallM : Hall M := hprop M ⟨p, hMp.symm⟩ hMlt

      have hmem := ModularCurve.jqN_div_mem_modularFunctionField M p (K := CyclotomicField (M * p) ℚ)
        (cycUnit (M * p)) (cycUnit_spec (M * p))
        (fun y hy w hw => htw_of M p (cycUnit (M * p) ^ (M * p / M))
          (isPrimitiveRoot_pow_div (cycUnit_spec (M * p)) ⟨p, rfl⟩) hallM y hy w hw)
        (fun y hy => hsp_of M p (cycUnit (M * p) ^ (M * p / M))
          (isPrimitiveRoot_pow_div (cycUnit_spec (M * p)) ⟨p, rfl⟩) hallM y hy)
      rw [mff_congr hMp] at hmem
      exact hmem
    · intro M _ p hp hMp
      have hMlt : M < d := by
        rw [← hMp]; exact lt_mul_of_one_lt_right (Nat.pos_of_ne_zero (NeZero.ne M)) hp.one_lt
      exact (hprop M ⟨p, hMp.symm⟩ hMlt M dvd_rfl).2
  refine ⟨?_, hgen⟩

  unfold Tight
  set p := d.minFac with hpdef
  have hp : p.Prime := Nat.minFac_prime h1
  haveI : Fact (Nat.Prime p) := ⟨hp⟩
  obtain ⟨k, M, hpM, hdM⟩ := Nat.exists_eq_pow_mul_and_not_dvd hN p hp.ne_one
  have hM0 : M ≠ 0 := by rintro rfl; rw [mul_zero] at hdM; exact hN hdM
  haveI : NeZero M := ⟨hM0⟩
  obtain ⟨a, rfl⟩ : ∃ a, k = a + 1 := by
    rcases k with - | a
    · exfalso
      have : p ∣ d := Nat.minFac_dvd d
      rw [hdM, pow_zero, one_mul] at this
      exact hpM this
    · exact ⟨a, rfl⟩
  have hdM' : d = M * p ^ (a + 1) := by rw [hdM, mul_comm]

  have hlow_dvd : M * p ^ a ∣ d := ⟨p, by rw [hdM', pow_succ, mul_assoc]⟩
  have hlow_lt : M * p ^ a < d := by
    rw [hdM', pow_succ, ← mul_assoc]
    exact lt_mul_of_one_lt_right (Nat.pos_of_ne_zero (mul_ne_zero hM0 (pow_ne_zero _ hp.ne_zero))) hp.one_lt
  have hall_low : Hall (M * p ^ a) := hprop _ hlow_dvd hlow_lt
  have hallM : Hall M := fun e he _ => hall_low e (he.trans ⟨p ^ a, rfl⟩)

  have hlowdeg : IntermediateField.relfinrank ℚ⟮jq⟯ (modularFunctionFieldFull (M * p ^ a))
      = dedekindPsi (M * p ^ a) := by
    have h := hall_low (M * p ^ a) dvd_rfl
    exact relfinrank_full_of _ h.1 h.2
  have hstep := ModularCurve.relfinrank_full_eq_mul M p a
    (ModularCurve.full_eq_adjoin_full_div_prime M p a hpM) (jqN_pow_not_mem_full M p hpM hallM a)
  have htower := IntermediateField.relfinrank_mul_relfinrank (F0_le_full (M * p ^ a))
    (full_degeneracy_le (N := M * p ^ a) (M := M * p ^ (a + 1)) ⟨p, by rw [pow_succ, mul_assoc]⟩)

  rw [← ModularCurve.relfinrank_modularFunctionField d]
  unfold Gen at hgen
  rw [hgen, full_congr hdM', ← htower, hlowdeg, hstep]

  have hpsi : dedekindPsi d = dedekindPsi (M * p ^ a) * (if a = 0 then p + 1 else p) := by
    rw [hdM']
    split_ifs with ha
    · subst ha
      rw [pow_zero, mul_one, zero_add, pow_one]
      exact dedekindPsi_mul_prime_not_dvd hp hpM
    · have h2 : M * p ^ (a + 1) = M * p ^ a * p := by rw [pow_succ, mul_assoc]
      rw [h2]
      refine dedekindPsi_mul_prime_dvd (mul_ne_zero hM0 (pow_ne_zero _ hp.ne_zero)) hp ⟨M * p ^ (a - 1), ?_⟩
      obtain ⟨a', rfl⟩ := Nat.exists_eq_succ_of_ne_zero ha
      rw [Nat.succ_sub_one, pow_succ]; ring
  rw [hpsi]

end Final
p2m_reactivate "P2MW.S_ModularCurve_finrank_adjoin_jqN_eq_dedekindPsi.ModularCurve P2MW.S_ModularCurve_finrank_adjoin_jqN_eq_dedekindPsi.ModularCurve.W1"

end ModularCurve.W1
p2m_reactivate "P2MW.S_ModularCurve_finrank_adjoin_jqN_eq_dedekindPsi.ModularCurve P2MW.S_ModularCurve_finrank_adjoin_jqN_eq_dedekindPsi.ModularCurve.W1"
p2m_reactivate "P2MW.S_ModularCurve_finrank_adjoin_jqN_eq_dedekindPsi.ModularCurve P2MW.S_ModularCurve_finrank_adjoin_jqN_eq_dedekindPsi.ModularCurve.W1"

namespace ModularCurve p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_qExpand jq coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi dedekindPsi_one evalAtJ_X ModularPolynomialData FunctionFieldGeneration modularFunctionField jq_mem jGen modularFunctionFieldFull jqd_mem_full modularFunctionField_le_full full_degeneracy_le coeffEmb coeffEmb_coeff qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand PhiIrreducible coeffMap_qExpand PhiGen.splits_prime_at_slot minpoly_jqN_map_eq_prod_slots jqN_prime_not_mem_full jqN_pow_not_mem_adjoin_full full_eq_adjoin_full_div_prime relfinrank_full_eq_mul jqN_div_mem_modularFunctionField modularFunctionField_eq_full_of relfinrank_modularFunctionField dedekindPsi_mul_of_coprime dedekindPsi_prime_pow exists_phiIrreducible_of_finrank_eq functionFieldGeneration_iff_full_eq" end ModularCurve
p2m_open_scoped "ModularCurve" in
open ModularCurve.W1 in

private theorem ModularCurve.finrank_adjoin_jqN_eq_dedekindPsi (N : ℕ) [NeZero N] :
    Module.finrank (IntermediateField.adjoin ℚ ({jq} : Set (LaurentSeries ℚ)))
      (IntermediateField.adjoin (IntermediateField.adjoin ℚ ({jq} : Set (LaurentSeries ℚ)))
        ({jqN N} : Set (LaurentSeries ℚ))) = dedekindPsi N :=
  (ModularCurve.W1.hall_all N (NeZero.ne N) N dvd_rfl).1

p2m_open_scoped "ModularCurve" in
open ModularCurve.W1 in

private theorem ModularCurve.modularFunctionField_eq_full (N : ℕ) [NeZero N] :
    modularFunctionField N = modularFunctionFieldFull N :=
  (ModularCurve.W1.hall_all N (NeZero.ne N) N dvd_rfl).2

p2m_open_scoped "ModularCurve" in

private theorem ModularCurve.functionFieldGeneration (N : ℕ) [NeZero N] : FunctionFieldGeneration N :=
  (ModularCurve.functionFieldGeneration_iff_full_eq N).mpr (ModularCurve.modularFunctionField_eq_full N).symm

p2m_open_scoped "ModularCurve" in

private theorem ModularCurve.exists_phiIrreducible (N : ℕ) [NeZero N] :
    ∃ data : ModularPolynomialData N, PhiIrreducible data :=
  ModularCurve.exists_phiIrreducible_of_finrank_eq N (ModularCurve.finrank_adjoin_jqN_eq_dedekindPsi N)

p2m_open_scoped "ModularCurve" in

private theorem ModularCurve.relfinrank_full_eq_dedekindPsi (N : ℕ) [NeZero N] :
    IntermediateField.relfinrank (IntermediateField.adjoin ℚ ({jq} : Set (LaurentSeries ℚ)))
      (modularFunctionFieldFull N) = dedekindPsi N := by
  rw [← ModularCurve.modularFunctionField_eq_full N, ModularCurve.relfinrank_modularFunctionField N]
  exact ModularCurve.finrank_adjoin_jqN_eq_dedekindPsi N

end
p2m_reactivate "P2MW.S_ModularCurve_finrank_adjoin_jqN_eq_dedekindPsi.ModularCurve P2MW.S_ModularCurve_finrank_adjoin_jqN_eq_dedekindPsi.ModularCurve.W1"

p2m_open "ModularCurve~coeffEmb_qExpand" in open _root_.P2MW.S_ModularCurve_finrank_adjoin_jqN_eq_dedekindPsi.ModularCurve in

theorem solution (N : ℕ) [NeZero N] : Module.finrank (IntermediateField.adjoin ℚ ({jq} : Set (LaurentSeries ℚ))) (IntermediateField.adjoin (IntermediateField.adjoin ℚ ({jq} : Set (LaurentSeries ℚ))) ({jqN N} : Set (LaurentSeries ℚ))) = dedekindPsi N :=
  ModularCurve.finrank_adjoin_jqN_eq_dedekindPsi N

