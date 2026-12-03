import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.GroupTheory.SpecificGroups.ZGroup
import Mathlib.Order.Category.Semilat
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Finiteness.ModuleFinitePresentation
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.TotallySplit
import Mathlib.Topology.Algebra.Ring.Compact
import Std.Sat.CNF.Basic
import Definitions.Def_ModularCurve_FinitePlaceLift
import Definitions.Def_AlgebraicCurve_RatFuncPlaces
import Definitions.Def_AlgebraicCurve_SemistableCharts

namespace AlgebraicCurve.GaussReduction

open Polynomial

variable {K : Type*} [Field K] (A : ValuationSubring K)

noncomputable def gaussVal (P : K[X]) : A.ValueGroup :=
  P.support.sup fun i => A.valuation (P.coeff i)

theorem gaussVal_zero : gaussVal A (0 : K[X]) = 0 := by
  simp only [gaussVal, Polynomial.support_zero, Finset.sup_empty]
  exact bot_eq_zero

theorem valuation_coeff_le_gaussVal (P : K[X]) (i : ℕ) :
    A.valuation (P.coeff i) ≤ gaussVal A P := by
  by_cases hi : i ∈ P.support
  · exact Finset.le_sup (f := fun i => A.valuation (P.coeff i)) hi
  · rw [Polynomial.notMem_support_iff.mp hi, map_zero]
    exact zero_le'

theorem exists_gaussVal_eq (P : K[X]) (hP : P ≠ 0) :
    ∃ i ∈ P.support, A.valuation (P.coeff i) = gaussVal A P := by
  obtain ⟨i, hi, hv⟩ := Finset.exists_mem_eq_sup P.support
    (Polynomial.support_nonempty.mpr hP) fun i => A.valuation (P.coeff i)
  exact ⟨i, hi, hv.symm⟩

theorem gaussVal_ne_zero (P : K[X]) (hP : P ≠ 0) : gaussVal A P ≠ 0 := by
  obtain ⟨i, hi, hv⟩ := exists_gaussVal_eq A P hP
  rw [← hv]
  simpa using Polynomial.mem_support_iff.mp hi

theorem gaussVal_C (c : K) : gaussVal A (C c : K[X]) = A.valuation c := by
  by_cases hc : c = 0
  · simp [hc, gaussVal_zero]
  · rw [gaussVal]
    rw [Polynomial.support_C hc]
    simp

theorem gaussVal_one : gaussVal A (1 : K[X]) = 1 := by
  rw [show (1 : K[X]) = C 1 from (map_one C).symm, gaussVal_C, map_one]

theorem gaussVal_add_le (P Q : K[X]) :
    gaussVal A (P + Q) ≤ max (gaussVal A P) (gaussVal A Q) := by
  rw [gaussVal]
  refine Finset.sup_le fun i _ => ?_
  rw [Polynomial.coeff_add]
  exact le_trans (Valuation.map_add _ _ _)
    (max_le_max (valuation_coeff_le_gaussVal A P i) (valuation_coeff_le_gaussVal A Q i))

theorem gaussVal_mul (P Q : K[X]) :
    gaussVal A (P * Q) = gaussVal A P * gaussVal A Q := by
  by_cases hP : P = 0
  · simp [hP, gaussVal_zero]
  by_cases hQ : Q = 0
  · simp [hQ, gaussVal_zero]
  have hgP := gaussVal_ne_zero A P hP
  have hgQ := gaussVal_ne_zero A Q hQ

  have hSP : (P.support.filter fun i => A.valuation (P.coeff i) = gaussVal A P).Nonempty := by
    obtain ⟨i, hi, hv⟩ := exists_gaussVal_eq A P hP
    exact ⟨i, Finset.mem_filter.mpr ⟨hi, hv⟩⟩
  have hSQ : (Q.support.filter fun i => A.valuation (Q.coeff i) = gaussVal A Q).Nonempty := by
    obtain ⟨j, hj, hv⟩ := exists_gaussVal_eq A Q hQ
    exact ⟨j, Finset.mem_filter.mpr ⟨hj, hv⟩⟩
  set i₀ := (P.support.filter fun i => A.valuation (P.coeff i) = gaussVal A P).max' hSP with hi₀def
  set j₀ := (Q.support.filter fun j => A.valuation (Q.coeff j) = gaussVal A Q).max' hSQ with hj₀def
  have hi₀ : A.valuation (P.coeff i₀) = gaussVal A P :=
    (Finset.mem_filter.mp ((P.support.filter _).max'_mem hSP)).2
  have hj₀ : A.valuation (Q.coeff j₀) = gaussVal A Q :=
    (Finset.mem_filter.mp ((Q.support.filter _).max'_mem hSQ)).2
  have hPlt : ∀ i, i₀ < i → A.valuation (P.coeff i) < gaussVal A P := by
    intro i hi
    rcases lt_or_eq_of_le (valuation_coeff_le_gaussVal A P i) with h | h
    · exact h
    · exfalso
      have hmem : i ∈ P.support := by
        rw [Polynomial.mem_support_iff]
        intro h0
        rw [h0, map_zero] at h
        exact hgP h.symm
      have : i ≤ i₀ := Finset.le_max' _ i (Finset.mem_filter.mpr ⟨hmem, h⟩)
      omega
  have hQlt : ∀ j, j₀ < j → A.valuation (Q.coeff j) < gaussVal A Q := by
    intro j hj
    rcases lt_or_eq_of_le (valuation_coeff_le_gaussVal A Q j) with h | h
    · exact h
    · exfalso
      have hmem : j ∈ Q.support := by
        rw [Polynomial.mem_support_iff]
        intro h0
        rw [h0, map_zero] at h
        exact hgQ h.symm
      have : j ≤ j₀ := Finset.le_max' _ j (Finset.mem_filter.mpr ⟨hmem, h⟩)
      omega

  refine le_antisymm ?_ ?_
  · refine Finset.sup_le fun n _ => ?_
    rw [Polynomial.coeff_mul]
    refine Valuation.map_sum_le _ fun x _ => ?_
    rw [map_mul]
    exact mul_le_mul' (valuation_coeff_le_gaussVal A P x.1)
      (valuation_coeff_le_gaussVal A Q x.2)
  ·
    have hmain : A.valuation (P.coeff i₀ * Q.coeff j₀) = gaussVal A P * gaussVal A Q := by
      rw [map_mul, hi₀, hj₀]
    have hmainne : gaussVal A P * gaussVal A Q ≠ 0 := mul_ne_zero hgP hgQ
    have hrest : A.valuation
        (∑ x ∈ (Finset.HasAntidiagonal.antidiagonal (i₀ + j₀)).erase (i₀, j₀), P.coeff x.1 * Q.coeff x.2)
        < gaussVal A P * gaussVal A Q := by
      refine Valuation.map_sum_lt _ hmainne fun x hx => ?_
      obtain ⟨hxne, hxmem⟩ := Finset.mem_erase.mp hx
      have hxsum : x.1 + x.2 = i₀ + j₀ := Finset.HasAntidiagonal.mem_antidiagonal.mp hxmem
      rw [map_mul]
      rcases Nat.lt_or_ge i₀ x.1 with hgt | hle
      · calc A.valuation (P.coeff x.1) * A.valuation (Q.coeff x.2)
            ≤ A.valuation (P.coeff x.1) * gaussVal A Q :=
              mul_le_mul_right (valuation_coeff_le_gaussVal A Q x.2) _
          _ < gaussVal A P * gaussVal A Q :=
              mul_lt_mul_of_pos_right (hPlt x.1 hgt) (zero_lt_iff.mpr hgQ)
      · have hx1 : x.1 < i₀ ∨ x.1 = i₀ := lt_or_eq_of_le hle
        rcases hx1 with hlt | heq
        · have hx2 : j₀ < x.2 := by omega
          calc A.valuation (P.coeff x.1) * A.valuation (Q.coeff x.2)
              ≤ gaussVal A P * A.valuation (Q.coeff x.2) :=
                mul_le_mul_left (valuation_coeff_le_gaussVal A P x.1) _
            _ < gaussVal A P * gaussVal A Q :=
                mul_lt_mul_of_pos_left (hQlt x.2 hx2) (zero_lt_iff.mpr hgP)
        · exfalso
          have : x.2 = j₀ := by omega
          exact hxne (Prod.ext heq this)
    have hcoeff : A.valuation ((P * Q).coeff (i₀ + j₀))
        = gaussVal A P * gaussVal A Q := by
      rw [Polynomial.coeff_mul]
      rw [← Finset.sum_erase_add _ _
        (show ((i₀, j₀) : ℕ × ℕ) ∈ Finset.HasAntidiagonal.antidiagonal (i₀ + j₀) from
          Finset.HasAntidiagonal.mem_antidiagonal.mpr rfl)]
      rw [Valuation.map_add_eq_of_lt_right _ (by rw [hmain]; exact hrest)]
      exact hmain
    rw [← hcoeff]
    exact valuation_coeff_le_gaussVal A (P * Q) (i₀ + j₀)

noncomputable def gaussValuationPoly : Valuation K[X] A.ValueGroup where
  toFun := gaussVal A
  map_zero' := gaussVal_zero A
  map_one' := gaussVal_one A
  map_mul' := gaussVal_mul A
  map_add_le_max' := gaussVal_add_le A

theorem nonZeroDivisors_le_primeCompl :
    nonZeroDivisors K[X] ≤ (gaussValuationPoly A).supp.primeCompl := by
  intro P hP
  have hP0 : P ≠ 0 := mem_nonZeroDivisors_iff_ne_zero.mp hP
  show P ∉ (gaussValuationPoly A).supp
  rw [Valuation.mem_supp_iff]
  exact gaussVal_ne_zero A P hP0

noncomputable def gaussValuation : Valuation (RatFunc K) A.ValueGroup :=
  (gaussValuationPoly A).extendToLocalization (nonZeroDivisors_le_primeCompl A) (RatFunc K)

theorem gaussValuation_algebraMap_poly (P : K[X]) :
    gaussValuation A (algebraMap K[X] (RatFunc K) P) = gaussVal A P :=
  Valuation.extendToLocalization_apply_map_apply _ _ _ _

noncomputable def gaussIntegers : ValuationSubring (RatFunc K) :=
  (gaussValuation A).valuationSubring

theorem mem_gaussIntegers_iff (f : RatFunc K) :
    f ∈ gaussIntegers A ↔ gaussValuation A f ≤ 1 := Iff.rfl

theorem gaussValuation_algebraMap_const (c : K) :
    gaussValuation A (algebraMap K (RatFunc K) c) = A.valuation c := by
  rw [IsScalarTower.algebraMap_apply K K[X] (RatFunc K) c, Polynomial.algebraMap_eq,
    gaussValuation_algebraMap_poly, gaussVal_C]

theorem isUnit_gauss_iff (x : ↥(gaussIntegers A)) :
    IsUnit x ↔ gaussValuation A (x : RatFunc K) = 1 := by
  constructor
  · intro hu
    obtain ⟨y, hy1, _⟩ := isUnit_iff_exists.mp hu
    have hv : gaussValuation A (x : RatFunc K) * gaussValuation A (y : RatFunc K) = 1 := by
      rw [← map_mul, ← Subring.coe_mul, hy1, OneMemClass.coe_one, map_one]
    have hle : gaussValuation A (x : RatFunc K) ≤ 1 := x.2
    have hle' : gaussValuation A (y : RatFunc K) ≤ 1 := y.2
    by_contra hne
    have hlt : gaussValuation A (x : RatFunc K) < 1 := lt_of_le_of_ne hle hne
    have hprod : gaussValuation A (x : RatFunc K) * gaussValuation A (y : RatFunc K) < 1 := by
      calc gaussValuation A (x : RatFunc K) * gaussValuation A (y : RatFunc K)
          ≤ gaussValuation A (x : RatFunc K) * 1 := mul_le_mul_right hle' _
        _ < 1 := by rwa [mul_one]
    rw [hv] at hprod
    exact lt_irrefl _ hprod
  · intro hv
    have hx0 : (x : RatFunc K) ≠ 0 := by
      intro h0
      rw [h0, map_zero] at hv
      exact zero_ne_one hv
    have hinv : (x : RatFunc K)⁻¹ ∈ gaussIntegers A := by
      rw [mem_gaussIntegers_iff, map_inv₀, hv, inv_one]
    refine ⟨⟨x, ⟨(x : RatFunc K)⁻¹, hinv⟩, ?_, ?_⟩, rfl⟩
    · exact Subtype.ext (by simp [mul_inv_cancel₀ hx0])
    · exact Subtype.ext (by simp [inv_mul_cancel₀ hx0])

theorem not_isUnit_gauss_iff (x : ↥(gaussIntegers A)) :
    ¬IsUnit x ↔ gaussValuation A (x : RatFunc K) < 1 := by
  rw [isUnit_gauss_iff]
  exact ⟨fun h => lt_of_le_of_ne x.2 h, fun h => ne_of_lt h⟩

noncomputable def constToGauss : ↥A →+* ↥(gaussIntegers A) where
  toFun c := ⟨algebraMap K (RatFunc K) (c : K), by
    rw [mem_gaussIntegers_iff, gaussValuation_algebraMap_const]
    exact A.valuation_le_one c⟩
  map_one' := Subtype.ext (by simp)
  map_mul' a b := Subtype.ext (by simp)
  map_zero' := Subtype.ext (by simp)
  map_add' a b := Subtype.ext (by simp)

@[simp] theorem constToGauss_coe (c : ↥A) :
    ((constToGauss A c : ↥(gaussIntegers A)) : RatFunc K) = algebraMap K (RatFunc K) (c : K) :=
  rfl

instance isLocalHom_constToGauss : IsLocalHom (constToGauss A) := by
  constructor
  intro a ha
  by_contra hnu
  have hlt : A.valuation (a : K) < 1 := by
    rcases lt_or_eq_of_le (A.valuation_le_one a) with h | h
    · exact h
    · exact absurd ((A.valuation_eq_one_iff a).mpr h) hnu
  have : gaussValuation A ((constToGauss A a : ↥(gaussIntegers A)) : RatFunc K) < 1 := by
    rw [constToGauss_coe, gaussValuation_algebraMap_const]
    exact hlt
  exact (not_isUnit_gauss_iff A _).mpr this ha

section PlaceMap

open RationalFunctionField
open scoped Classical

variable [IsAlgClosed K]

end PlaceMap

section PlaceHelpers

variable {K' F' : Type*} [Field K'] [Field F'] [Algebra K' F']

theorem ord_nonneg_of_mem_gen (v : Place K' F') {f : F'}
    (hf : f ∈ v.toValuationSubring) (hf0 : f ≠ 0) : 0 ≤ v.ord f := by
  have h1 : v.adicValuation f ≤ 1 := by
    have h := v.adicValuation_coe ⟨f, hf⟩
    rw [show ((⟨f, hf⟩ : v.toValuationSubring) : F') = f from rfl] at h
    rw [h]
    exact IsDedekindDomain.HeightOneSpectrum.intValuation_le_one _ _
  rcases v.adicValuation_le_one_iff.mp h1 with h | h
  · exact absurd h hf0
  · exact h

theorem ord_pos_of_residue_eq_zero (v : Place K' F') {f : F'}
    (hf : f ∈ v.toValuationSubring) (hf0 : f ≠ 0)
    (h : IsLocalRing.residue v.toValuationSubring ⟨f, hf⟩ = 0) : 0 < v.ord f := by
  have hm : (⟨f, hf⟩ : v.toValuationSubring) ∈ IsLocalRing.maximalIdeal _ :=
    (IsLocalRing.residue_eq_zero_iff _).mp h
  have hlt' : v.adicValuation f < 1 := (v.mem_maximalIdeal_iff_adicValuation_lt_one _).mp hm
  have hge := ord_nonneg_of_mem_gen v hf hf0
  rcases lt_or_eq_of_le hge with h' | h'
  · exact h'
  · exact absurd ((v.ord_eq_zero_iff_adicValuation_eq_one hf0).mp h'.symm) (ne_of_lt hlt')

theorem mem_of_ord_nonneg_gen (v : Place K' F') {f : F'} (hf0 : f ≠ 0)
    (h : 0 ≤ v.ord f) : f ∈ v.toValuationSubring := by
  rw [v.mem_iff_adicValuation_le_one]
  by_contra hgt
  rw [not_le] at hgt
  have hinv : f⁻¹ ∈ v.toValuationSubring := by
    rw [v.mem_iff_adicValuation_le_one, map_inv₀]
    exact le_of_lt
      ((inv_lt_one₀ (zero_lt_iff.mpr (v.adicValuation_ne_zero hf0))).mpr hgt)
  have h2 := ord_nonneg_of_mem_gen v hinv (inv_ne_zero hf0)
  rw [v.ord_inv] at h2
  have h3 : v.ord f = 0 := by omega
  exact absurd ((v.ord_eq_zero_iff_adicValuation_eq_one hf0).mp h3) (ne_of_gt hgt)

theorem isRational_of_deg_eq_one_gen [IsAlgClosed K'] (v : Place K' F')
    (h : v.deg = 1) : v.IsRational := by
  haveI : Module.Finite K' v.ResidueField :=
    Module.finite_of_finrank_eq_succ (n := 0) (h : Module.finrank K' v.ResidueField = 1)
  exact (IsAlgClosed.algebraMap_bijective_of_isIntegral (k := K')).2

theorem evalAt_mul_of_mem (v : Place K' F') (hv : v.IsRational) {f g : F'}
    (hf : f ∈ v.toValuationSubring) (hg : g ∈ v.toValuationSubring) :
    v.evalAt (f * g) = v.evalAt f * v.evalAt g := by
  apply v.algebraMap_residueField_injective
  rw [map_mul, v.algebraMap_evalAt hv (mul_mem hf hg), v.algebraMap_evalAt hv hf,
    v.algebraMap_evalAt hv hg, ← map_mul]
  rfl

theorem evalAt_sub_of_mem (v : Place K' F') (hv : v.IsRational) {f g : F'}
    (hf : f ∈ v.toValuationSubring) (hg : g ∈ v.toValuationSubring) :
    v.evalAt (f - g) = v.evalAt f - v.evalAt g := by
  apply v.algebraMap_residueField_injective
  rw [map_sub, v.algebraMap_evalAt hv (sub_mem hf hg), v.algebraMap_evalAt hv hf,
    v.algebraMap_evalAt hv hg, ← map_sub]
  rfl

theorem evalAt_algebraMap_const (v : Place K' F') (hv : v.IsRational) (c : K') :
    v.evalAt (algebraMap K' F' c) = c := by
  apply v.algebraMap_residueField_injective
  rw [v.algebraMap_evalAt hv (v.algebraMap_mem' c)]
  rfl

end PlaceHelpers

section PointwiseGauss

open RationalFunctionField
open scoped Classical

variable [IsAlgClosed K]

end PointwiseGauss

end AlgebraicCurve.GaussReduction

namespace AlgebraicCurve.RationalFunctionField

open Polynomial

variable {K : Type*} [Field K]

private theorem ord_placeOfPoint_algebraMap_eq_mul (a : K) {q : K[X]} (hq : q ≠ 0) :
    (placeOfPoint K a).ord (algebraMap K[X] (RatFunc K) q)
      = (rootMultiplicity a q : ℤ)
          * (placeOfPoint K a).ord (algebraMap K[X] (RatFunc K) (X - C a)) := by

  obtain ⟨r, hr⟩ := pow_rootMultiplicity_dvd q a
  set m : ℕ := rootMultiplicity a q with hm
  have hXa : (X : K[X]) - C a ≠ 0 := X_sub_C_ne_zero a
  have hr0 : r ≠ 0 := by
    rintro rfl
    exact hq (by simpa using hr)

  have hndvd : ¬((X : K[X]) - C a) ∣ r := by
    intro ⟨s, hs⟩
    have : (X - C a) ^ (m + 1) ∣ q := ⟨s, by rw [hr, hs]; ring⟩
    have := (le_rootMultiplicity_iff hq).mpr this
    omega

  have hinj := IsFractionRing.injective K[X] (RatFunc K)
  have hr0' : algebraMap K[X] (RatFunc K) r ≠ 0 := (map_ne_zero_iff _ hinj).mpr hr0
  have hpow' : algebraMap K[X] (RatFunc K) ((X - C a) ^ m) ≠ 0 :=
    (map_ne_zero_iff _ hinj).mpr (pow_ne_zero m hXa)

  have hordr : (placeOfPoint K a).ord (algebraMap K[X] (RatFunc K) r) = 0 := by
    by_contra hcon
    apply hndvd
    have hmem := (Place.ord_ofHeightOneSpectrum_ne_zero_iff (K := K) (F := RatFunc K)
      (heightOneSpectrumOfIrreducible K (irreducible_X_sub_C a)) hr0).mp hcon
    rw [heightOneSpectrumOfIrreducible_asIdeal, Ideal.mem_span_singleton] at hmem
    exact hmem

  calc (placeOfPoint K a).ord (algebraMap K[X] (RatFunc K) q)
      = (placeOfPoint K a).ord (algebraMap K[X] (RatFunc K) ((X - C a) ^ m)
          * algebraMap K[X] (RatFunc K) r) := by rw [← map_mul, ← hr]
    _ = (placeOfPoint K a).ord (algebraMap K[X] (RatFunc K) ((X - C a) ^ m))
          + (placeOfPoint K a).ord (algebraMap K[X] (RatFunc K) r) :=
        (placeOfPoint K a).ord_mul hpow' hr0'
    _ = (placeOfPoint K a).ord ((algebraMap K[X] (RatFunc K) (X - C a)) ^ (m : ℤ)) := by
        rw [hordr, add_zero, map_pow, ← zpow_natCast]
    _ = (m : ℤ) * (placeOfPoint K a).ord (algebraMap K[X] (RatFunc K) (X - C a)) :=
        (placeOfPoint K a).ord_zpow _ _

private theorem dvd_ord_placeOfPoint (a : K) {f : RatFunc K} (hf : f ≠ 0) :
    (placeOfPoint K a).ord (algebraMap K[X] (RatFunc K) (X - C a)) ∣ (placeOfPoint K a).ord f := by
  have hinj := IsFractionRing.injective K[X] (RatFunc K)
  have hnum : f.num ≠ 0 := RatFunc.num_ne_zero hf
  have hden : f.denom ≠ 0 := f.denom_ne_zero
  have hnum' : algebraMap K[X] (RatFunc K) f.num ≠ 0 := (map_ne_zero_iff _ hinj).mpr hnum
  have hden' : algebraMap K[X] (RatFunc K) f.denom ≠ 0 := (map_ne_zero_iff _ hinj).mpr hden
  have hsplit : f = algebraMap K[X] (RatFunc K) f.num
      * (algebraMap K[X] (RatFunc K) f.denom)⁻¹ := by
    rw [← div_eq_mul_inv, f.num_div_denom]
  rw [hsplit, (placeOfPoint K a).ord_mul hnum' (inv_ne_zero hden'), Place.ord_inv,
    ord_placeOfPoint_algebraMap_eq_mul a hnum, ord_placeOfPoint_algebraMap_eq_mul a hden]
  exact dvd_add (Dvd.intro_left _ rfl) ((Dvd.intro_left _ rfl).neg_right)

private theorem ord_placeOfPoint_X_sub_C (a : K) :
    (placeOfPoint K a).ord (algebraMap K[X] (RatFunc K) (X - C a)) = 1 := by
  set v := placeOfPoint K a with hv
  set n : ℤ := v.ord (algebraMap K[X] (RatFunc K) (X - C a)) with hn

  obtain ⟨π, hπ⟩ := IsDiscreteValuationRing.exists_irreducible v.toValuationSubring
  have hπ0 : (π : RatFunc K) ≠ 0 := by
    simpa using hπ.ne_zero
  have h1 : v.ord (π : RatFunc K) = 1 := v.ord_coe_irreducible hπ

  have hdvd : n ∣ 1 := h1 ▸ dvd_ord_placeOfPoint a hπ0

  have hXa : algebraMap K[X] (RatFunc K) (X - C a) ≠ 0 :=
    (map_ne_zero_iff _ (IsFractionRing.injective K[X] (RatFunc K))).mpr (X_sub_C_ne_zero a)
  have hmem : algebraMap K[X] (RatFunc K) (X - C a) ∈ v.toValuationSubring := by
    rw [hv, placeOfPoint_eq_ofHeightOneSpectrum]
    exact algebraMap_mem_ofHeightOneSpectrum K _ _
  have hnonneg : 0 ≤ n := GaussReduction.ord_nonneg_of_mem_gen v hmem hXa

  rcases Int.isUnit_iff.mp (isUnit_of_dvd_one hdvd) with h | h
  · exact h
  · omega

private theorem ord_placeOfPoint_algebraMap (a : K) {q : K[X]} (hq : q ≠ 0) :
    (placeOfPoint K a).ord (algebraMap K[X] (RatFunc K) q) = rootMultiplicity a q := by
  rw [ord_placeOfPoint_algebraMap_eq_mul a hq, ord_placeOfPoint_X_sub_C a, mul_one]

end AlgebraicCurve.RationalFunctionField

namespace AlgebraicCurve

open IsLocalRing

namespace ComponentChart

variable {L : Type*} [Field L] {A : ValuationSubring L}
variable {F : Type*} [Field F] [Algebra L F]
variable {Fbar : Type*} [Field Fbar] [Algebra (ResidueField A) Fbar]

noncomputable def ofConstantReductionNodes (R : ConstantReduction A F Fbar) (hR : R.IsPointwise)
    (nodes : Finset (Place (ResidueField A) Fbar))
    (hdiv : ∀ f : R.integers, R.residue f ≠ 0 → ∃ D : Divisor L F, ∀ P, D P = P.ord (f : F)) :
    ComponentChart A F Fbar where
  integers := R.integers
  residue := R.residue
  dom := {P | R.placeMap P ∉ nodes}
  nodes := nodes
  placeMap := R.placeMap
  algebraMap_mem_iff := R.algebraMap_mem_iff
  residue_surjective := R.residue_surjective
  ker_residue := R.ker_residue
  residue_algebraMap := R.residue_algebraMap
  exists_smul_mem := R.exists_smul_mem
  placeMap_not_mem_nodes := fun _ h => h
  pointwise := fun P hPdom hP f hf hfib =>
    hR P hP f hf (fun w hw => hfib w (show R.placeMap w ∉ nodes by rw [hw]; exact hPdom) hw)
  mapDomain_placeMap := fun f hf D hDdom hDoff Q hQ => by
    classical
    obtain ⟨Dfull, hDfull⟩ := hdiv f hf
    have hD : D = Dfull.filter (fun P => R.placeMap P ∉ nodes) := by
      ext P
      rw [Finsupp.filter_apply]
      by_cases h : R.placeMap P ∈ nodes
      · rw [if_neg (fun hn => hn h)]
        exact hDoff P (fun hn => hn h)
      · rw [if_pos h]
        exact (hDdom P h).trans (hDfull P).symm
    have hsplit : Dfull = D + Dfull.filter (fun P => ¬ (R.placeMap P ∉ nodes)) := by
      rw [hD]
      exact (Finsupp.filter_add_filter_not Dfull (fun P => R.placeMap P ∉ nodes)).symm
    have hfull := R.mapDomain_placeMap f hf Dfull hDfull Q
    rw [hsplit, Finsupp.mapDomain_add, Finsupp.add_apply] at hfull
    have hzero : Finsupp.mapDomain R.placeMap
        (Dfull.filter (fun P => ¬ (R.placeMap P ∉ nodes))) Q = 0 := by
      rw [← Finsupp.notMem_support_iff]
      intro hmem
      have himg := Finsupp.mapDomain_support hmem
      rw [Finset.mem_image] at himg
      obtain ⟨P, hP, hPQ⟩ := himg
      have hP' := Finsupp.mem_support_iff.mp hP
      rw [Finsupp.filter_apply] at hP'
      by_cases h : R.placeMap P ∈ nodes
      · rw [hPQ] at h
        exact hQ h
      · rw [if_neg (fun hc => hc h)] at hP'
        exact hP' rfl
    rw [hzero, add_zero] at hfull
    exact hfull

@[simp] theorem ofConstantReductionNodes_integers (R : ConstantReduction A F Fbar) (hR : R.IsPointwise)
    (nodes : Finset (Place (ResidueField A) Fbar))
    (hdiv : ∀ f : R.integers, R.residue f ≠ 0 → ∃ D : Divisor L F, ∀ P, D P = P.ord (f : F)) :
    (ofConstantReductionNodes R hR nodes hdiv).integers = R.integers := rfl

@[simp] theorem ofConstantReductionNodes_dom (R : ConstantReduction A F Fbar) (hR : R.IsPointwise)
    (nodes : Finset (Place (ResidueField A) Fbar))
    (hdiv : ∀ f : R.integers, R.residue f ≠ 0 → ∃ D : Divisor L F, ∀ P, D P = P.ord (f : F)) :
    (ofConstantReductionNodes R hR nodes hdiv).dom = {P | R.placeMap P ∉ nodes} := rfl

@[simp] theorem ofConstantReductionNodes_nodes (R : ConstantReduction A F Fbar) (hR : R.IsPointwise)
    (nodes : Finset (Place (ResidueField A) Fbar))
    (hdiv : ∀ f : R.integers, R.residue f ≠ 0 → ∃ D : Divisor L F, ∀ P, D P = P.ord (f : F)) :
    (ofConstantReductionNodes R hR nodes hdiv).nodes = nodes := rfl

@[simp] theorem ofConstantReductionNodes_placeMap (R : ConstantReduction A F Fbar) (hR : R.IsPointwise)
    (nodes : Finset (Place (ResidueField A) Fbar))
    (hdiv : ∀ f : R.integers, R.residue f ≠ 0 → ∃ D : Divisor L F, ∀ P, D P = P.ord (f : F)) :
    (ofConstantReductionNodes R hR nodes hdiv).placeMap = R.placeMap := rfl

@[simp] theorem ofConstantReductionNodes_residue (R : ConstantReduction A F Fbar) (hR : R.IsPointwise)
    (nodes : Finset (Place (ResidueField A) Fbar))
    (hdiv : ∀ f : R.integers, R.residue f ≠ 0 → ∃ D : Divisor L F, ∀ P, D P = P.ord (f : F)) :
    (ofConstantReductionNodes R hR nodes hdiv).residue = R.residue := rfl

end ComponentChart

namespace StandardAnnulus

open Polynomial RationalFunctionField GaussReduction

section PointPlaces

variable {K : Type*} [Field K]

theorem ord_placeOfPoint_X_sub_C (a b : K) [DecidableEq K] :
    (placeOfPoint K a).ord (algebraMap K[X] (RatFunc K) (X - C b)) = if a = b then 1 else 0 := by
  rw [ord_placeOfPoint_algebraMap a (X_sub_C_ne_zero b), rootMultiplicity_X_sub_C]
  split_ifs <;> rfl

theorem ord_placeOfPoint_X_sub_C_self (a : K) :
    (placeOfPoint K a).ord (algebraMap K[X] (RatFunc K) (X - C a)) = 1 := by
  classical
  rw [ord_placeOfPoint_X_sub_C, if_pos rfl]

theorem algebraMap_mem_placeOfPoint (a : K) (p : K[X]) :
    algebraMap K[X] (RatFunc K) p ∈ (placeOfPoint K a).toValuationSubring := by
  by_cases hp : p = 0
  · rw [hp, map_zero]
    exact zero_mem _
  · apply mem_of_ord_nonneg_gen _ (fun h => hp ((map_eq_zero_iff _
      (IsFractionRing.injective K[X] (RatFunc K))).mp h))
    rw [ord_placeOfPoint_algebraMap a hp]
    exact Int.natCast_nonneg _

theorem X_mem_placeOfPoint (a : K) : (RatFunc.X : RatFunc K) ∈ (placeOfPoint K a).toValuationSubring := by
  rw [← RatFunc.algebraMap_X]
  exact algebraMap_mem_placeOfPoint a X

section EvalHelpers

variable {K' F' : Type*} [Field K'] [Field F'] [Algebra K' F']

theorem evalAt_eq_zero_of_ord_pos (v : Place K' F') {f : F'} (hf0 : f ≠ 0) (h : 0 < v.ord f) :
    v.evalAt f = 0 := by
  have hmem : f ∈ v.toValuationSubring := mem_of_ord_nonneg_gen v hf0 h.le
  rw [v.evalAt_of_mem hmem]
  have hne : v.adicValuation f ≠ 1 := fun h1 =>
    absurd ((v.ord_eq_zero_iff_adicValuation_eq_one hf0).mpr h1) (ne_of_gt h)
  have hlt : v.adicValuation f < 1 := lt_of_le_of_ne (v.mem_iff_adicValuation_le_one.mp hmem) hne
  have hmax : (⟨f, hmem⟩ : v.toValuationSubring) ∈ IsLocalRing.maximalIdeal _ :=
    (v.mem_maximalIdeal_iff_adicValuation_lt_one _).mpr hlt
  have hres : IsLocalRing.residue v.toValuationSubring ⟨f, hmem⟩ = 0 :=
    (IsLocalRing.residue_eq_zero_iff _).mpr hmax
  rw [hres, ← map_zero (algebraMap K' v.ResidueField), v.residueInv_algebraMap]

theorem evalAt_ne_zero_of_ord_eq_zero (v : Place K' F') (hv : v.IsRational) {f : F'} (hf0 : f ≠ 0)
    (h : v.ord f = 0) : v.evalAt f ≠ 0 := by
  have hmem : f ∈ v.toValuationSubring := mem_of_ord_nonneg_gen v hf0 h.ge
  intro h0
  have hres : IsLocalRing.residue v.toValuationSubring ⟨f, hmem⟩ = 0 := by
    have h1 := v.algebraMap_evalAt hv hmem
    rw [h0, map_zero] at h1
    exact h1.symm
  have hpos := ord_pos_of_residue_eq_zero v hmem hf0 hres
  omega

theorem evalAt_inv_of_ord_eq_zero (v : Place K' F') (hv : v.IsRational) {f : F'} (hf0 : f ≠ 0)
    (h : v.ord f = 0) : v.evalAt f⁻¹ = (v.evalAt f)⁻¹ := by
  have hmem : f ∈ v.toValuationSubring := mem_of_ord_nonneg_gen v hf0 h.ge
  have hmem' : f⁻¹ ∈ v.toValuationSubring :=
    mem_of_ord_nonneg_gen v (inv_ne_zero hf0) (by rw [v.ord_inv]; omega)
  have hne := evalAt_ne_zero_of_ord_eq_zero v hv hf0 h
  have hmul : v.evalAt f⁻¹ * v.evalAt f = 1 := by
    rw [← evalAt_mul_of_mem v hv hmem' hmem, inv_mul_cancel₀ hf0, v.evalAt_one]
  exact eq_inv_of_mul_eq_one_left hmul

end EvalHelpers

variable [IsAlgClosed K]

end PointPlaces

section Admissible

variable {K : Type*} [Field K] (A : ValuationSubring K)

variable {A}

end Admissible

section Poly

variable {K : Type*} [Field K] (A : ValuationSubring K)

variable {A}

end Poly

section Core

variable {K : Type*} [Field K] [IsAlgClosed K] (A : ValuationSubring K)

theorem ord_algebraMap_eq_zero {K' F' : Type*} [Field K'] [Field F'] [Algebra K' F'] (v : Place K' F')
    {c : K'} (hc : c ≠ 0) : v.ord (algebraMap K' F' c) = 0 := by
  have h0 : algebraMap K' F' c ≠ 0 := (_root_.map_ne_zero _).mpr hc
  have h1 := ord_nonneg_of_mem_gen v (v.algebraMap_mem' c) h0
  have h2 := ord_nonneg_of_mem_gen v (v.algebraMap_mem' c⁻¹) ((_root_.map_ne_zero _).mpr (inv_ne_zero hc))
  rw [map_inv₀, v.ord_inv] at h2
  omega

omit [IsAlgClosed K] in

theorem exists_isUnit_of_valuation_eq_one {x : K} (hx : A.valuation x = 1) :
    ∃ h : x ∈ A, IsUnit (⟨x, h⟩ : A) :=
  ⟨(A.valuation_le_one_iff x).mp hx.le, (A.valuation_eq_one_iff _).mpr hx⟩

end Core

section TheAnnulus

variable {K : Type*} [Field K] [IsAlgClosed K] (A : ValuationSubring K)

end TheAnnulus

section Degenerate

variable {K : Type*} [Field K]

end Degenerate

end StandardAnnulus

end AlgebraicCurve
