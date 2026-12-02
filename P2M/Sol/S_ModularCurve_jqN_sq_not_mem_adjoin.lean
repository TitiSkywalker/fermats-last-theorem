import Definitions.Def_ModularCurve_X0
import Definitions.Def_ModularCurve_LaurentCoeff
import Definitions.Def_ModularCurve_PhiGen
import Theorems.Thm_ModularCurve_coeffMap_qExpand
import Theorems.Thm_ModularCurve_PhiGen_splits_prime_at_slot
import Theorems.Thm_ModularCurve_finrank_adjoin_jqN_prime_of_not_mem
import Theorems.Thm_ModularCurve_dedekindPsi_prime
import Theorems.Thm_ModularCurve_exists_phiIrreducible_evalSymm
import Theorems.Thm_ModularCurve_jqN_prime_not_mem_adjoin
import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
import Mathlib.NumberTheory.Cyclotomic.Basic
import Mathlib.FieldTheory.Minpoly.Field
import Mathlib.FieldTheory.IntermediateField.Adjoin.Basic
import Mathlib.RingTheory.PowerBasis
import P2M.Util
namespace P2MW.S_ModularCurve_jqN_sq_not_mem_adjoin
attribute [-simp] ModularForm.val_heckeDiagMatrix ModularForm.heckeU_zero ModularForm.heckeU_zero_left ModularForm.heckeT_zero ModularForm.val_heckeMatrix ModularForm.heckeMatrix_zero ModularForm.heckeT_zero_left ModularForm.heckeDiagMatrix_zero ModularForm.val_upperTriangularGL

set_option autoImplicit false

noncomputable section

p2m_open "ModularCurve~coeffEmb_qExpand P2MW.S_ModularCurve_jqN_sq_not_mem_adjoin.ModularCurve ModularCurve.PhiGen"

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_congr qExpand_qExpand jq coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ_X ModularPolynomialData coeffEmb coeffEmb_coeff qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand coeffMap_qExpand PhiGen.splits_prime_at_slot finrank_adjoin_jqN_prime_of_not_mem dedekindPsi_prime exists_phiIrreducible_evalSymm jqN_prime_not_mem_adjoin"
namespace W1
p2m_open "ModularCurve~coeffEmb_qExpand"

variable {K : Type*} [Field K] [Algebra ℚ K]

def TS (K : Type*) [Field K] [Algebra ℚ K] (e : ℕ) [NeZero e] (u : Kˣ) : LaurentSeries K :=
  qExpand K e (qTwist u (coeffEmb K jq))

theorem TS_coeff_mul (e : ℕ) [NeZero e] (u : Kˣ) (n : ℤ) :
    (TS K e u).coeff ((e : ℤ) * n) = ((u ^ n : Kˣ) : K) * algebraMap ℚ K (jq.coeff n) := by
  rw [TS, qExpand_coeff_mul, qTwist_coeff, coeffEmb_coeff]

theorem TS_coeff_neg (e : ℕ) [NeZero e] (u : Kˣ) : (TS K e u).coeff (-(e : ℤ)) = ((u⁻¹ : Kˣ) : K) := by
  have h := TS_coeff_mul (K := K) e u (-1)
  rw [mul_neg_one] at h
  rw [h, coeff_jq_neg_one, map_one, mul_one, zpow_neg_one]

theorem TS_congr {e e' : ℕ} [NeZero e] [NeZero e'] (h : e = e') (u : Kˣ) : TS K e u = TS K e' u := by
  subst h; rfl

theorem coeffEmb_qExpand (n : ℕ) [NeZero n] (x : LaurentSeries ℚ) :
    coeffEmb K (qExpand ℚ n x) = qExpand K n (coeffEmb K x) :=
  coeffMap_qExpand (algebraMap ℚ K) n x

theorem iota_jq (N : ℕ) [NeZero N] : coeffEmb K (qExpand ℚ N jq) = TS K N 1 := by
  rw [coeffEmb_qExpand, TS, qTwist_one_apply]

end ModularCurve.W1

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_congr qExpand_qExpand jq coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ_X ModularPolynomialData coeffEmb coeffEmb_coeff qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand coeffMap_qExpand PhiGen.splits_prime_at_slot finrank_adjoin_jqN_prime_of_not_mem dedekindPsi_prime exists_phiIrreducible_evalSymm jqN_prime_not_mem_adjoin"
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
p2m_reactivate "P2MW.S_ModularCurve_jqN_sq_not_mem_adjoin.ModularCurve P2MW.S_ModularCurve_jqN_sq_not_mem_adjoin.ModularCurve.W1"
p2m_reactivate "P2MW.S_ModularCurve_jqN_sq_not_mem_adjoin.ModularCurve"

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_congr qExpand_qExpand jq coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ_X ModularPolynomialData coeffEmb coeffEmb_coeff qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand coeffMap_qExpand PhiGen.splits_prime_at_slot finrank_adjoin_jqN_prime_of_not_mem dedekindPsi_prime exists_phiIrreducible_evalSymm jqN_prime_not_mem_adjoin"
namespace W1
p2m_open "ModularCurve~coeffEmb_qExpand"

variable {K : Type*} [Field K] [Algebra ℚ K]

end ModularCurve.W1
p2m_reactivate "P2MW.S_ModularCurve_jqN_sq_not_mem_adjoin.ModularCurve P2MW.S_ModularCurve_jqN_sq_not_mem_adjoin.ModularCurve.W1"
p2m_reactivate "P2MW.S_ModularCurve_jqN_sq_not_mem_adjoin.ModularCurve P2MW.S_ModularCurve_jqN_sq_not_mem_adjoin.ModularCurve.W1"

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_congr qExpand_qExpand jq coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ_X ModularPolynomialData coeffEmb coeffEmb_coeff qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand coeffMap_qExpand PhiGen.splits_prime_at_slot finrank_adjoin_jqN_prime_of_not_mem dedekindPsi_prime exists_phiIrreducible_evalSymm jqN_prime_not_mem_adjoin"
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

theorem roots_prime_at_slot (N : ℕ) [NeZero N] (ζ : Kˣ) (hζ : IsPrimitiveRoot (ζ : K) N)
    (p : ℕ) [hp : Fact (Nat.Prime p)] (hpN : p ∣ N) (data : ModularPolynomialData p)
    (e : ℕ) [NeZero e] (u : Kˣ) :
    (data.Φ.map (Polynomial.eval₂RingHom (Int.castRingHom (LaurentSeries K))
        (qExpand K (p * e) (qTwist (u ^ p) (coeffEmb K jq))))).roots
      = (qExpand K (p * (p * e)) (qTwist (u ^ (p * p)) (coeffEmb K jq))) ::ₘ
          (Multiset.range p).map
            (fun b => qExpand K e (qTwist (u * ζ ^ (b * (N / p))) (coeffEmb K jq))) := by
  rw [ModularCurve.PhiGen.splits_prime_at_slot N ζ hζ p hpN data e u,
    Polynomial.roots_mul (prod_form_ne_zero N ζ p e u), Polynomial.roots_X_sub_C,
    Finset.prod_eq_multiset_prod, Finset.range_val,
    show (Multiset.range p).map
          (fun b => Polynomial.X - Polynomial.C (qExpand K e (qTwist (u * ζ ^ (b * (N / p))) (coeffEmb K jq))))
        = ((Multiset.range p).map
            (fun b => qExpand K e (qTwist (u * ζ ^ (b * (N / p))) (coeffEmb K jq)))).map
            (fun a => Polynomial.X - Polynomial.C a) from
      (Multiset.map_map (fun a => Polynomial.X - Polynomial.C a)
        (fun b => qExpand K e (qTwist (u * ζ ^ (b * (N / p))) (coeffEmb K jq)))
        (Multiset.range p)).symm,
    Polynomial.roots_multiset_prod_X_sub_C, Multiset.singleton_add]

theorem isRoot_prime_at_slot_iff (N : ℕ) [NeZero N] (ζ : Kˣ) (hζ : IsPrimitiveRoot (ζ : K) N)
    (p : ℕ) [hp : Fact (Nat.Prime p)] (hpN : p ∣ N) (data : ModularPolynomialData p)
    (e : ℕ) [NeZero e] (u : Kˣ) (y : LaurentSeries K) :
    (data.Φ.map (Polynomial.eval₂RingHom (Int.castRingHom (LaurentSeries K))
        (qExpand K (p * e) (qTwist (u ^ p) (coeffEmb K jq))))).IsRoot y ↔
      y = qExpand K (p * (p * e)) (qTwist (u ^ (p * p)) (coeffEmb K jq)) ∨
        ∃ b < p, y = qExpand K e (qTwist (u * ζ ^ (b * (N / p))) (coeffEmb K jq)) := by
  have hne : data.Φ.map (Polynomial.eval₂RingHom (Int.castRingHom (LaurentSeries K))
      (qExpand K (p * e) (qTwist (u ^ p) (coeffEmb K jq)))) ≠ 0 := by
    rw [ModularCurve.PhiGen.splits_prime_at_slot N ζ hζ p hpN data e u]
    exact prod_form_ne_zero N ζ p e u
  rw [← Polynomial.mem_roots hne, roots_prime_at_slot N ζ hζ p hpN data e u,
    Multiset.mem_cons, Multiset.mem_map]
  constructor
  · rintro (h | ⟨b, hb, rfl⟩)
    · exact Or.inl h
    · exact Or.inr ⟨b, Multiset.mem_range.mp hb, rfl⟩
  · rintro (h | ⟨b, hb, rfl⟩)
    · exact Or.inl h
    · exact Or.inr ⟨b, Multiset.mem_range.mpr hb, rfl⟩

end ModularCurve.W1
p2m_reactivate "P2MW.S_ModularCurve_jqN_sq_not_mem_adjoin.ModularCurve P2MW.S_ModularCurve_jqN_sq_not_mem_adjoin.ModularCurve.W1"
p2m_reactivate "P2MW.S_ModularCurve_jqN_sq_not_mem_adjoin.ModularCurve P2MW.S_ModularCurve_jqN_sq_not_mem_adjoin.ModularCurve.W1"

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_congr qExpand_qExpand jq coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ_X ModularPolynomialData coeffEmb coeffEmb_coeff qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand coeffMap_qExpand PhiGen.splits_prime_at_slot finrank_adjoin_jqN_prime_of_not_mem dedekindPsi_prime exists_phiIrreducible_evalSymm jqN_prime_not_mem_adjoin"
namespace W1
p2m_open "ModularCurve~coeffEmb_qExpand"

def phiAtSeed {R : Type*} [CommRing R] {n : ℕ} [NeZero n] (data : ModularPolynomialData n) (x : R) :
    Polynomial R :=
  data.Φ.map (Polynomial.eval₂RingHom (Int.castRingHom R) x)

theorem phiAtSeed_map {R S : Type*} [CommRing R] [CommRing S] {n : ℕ} [NeZero n]
    (data : ModularPolynomialData n) (x : R) (f : R →+* S) :
    (phiAtSeed data x).map f = phiAtSeed data (f x) := by
  rw [phiAtSeed, phiAtSeed, Polynomial.map_map]
  congr 1
  refine Polynomial.ringHom_ext' ?_ ?_
  · exact RingHom.ext_int _ _
  · simp

theorem phiAtSeed_monic {R : Type*} [CommRing R] [Nontrivial R] {n : ℕ} [NeZero n]
    (data : ModularPolynomialData n) (x : R) : (phiAtSeed data x).Monic :=
  data.monic.map _

theorem phiAtSeed_natDegree {R : Type*} [CommRing R] [Nontrivial R] {n : ℕ} [NeZero n]
    (data : ModularPolynomialData n) (x : R) : (phiAtSeed data x).natDegree = dedekindPsi n := by
  rw [phiAtSeed, data.monic.natDegree_map, data.natDegree_eq]

theorem phiAtSeed_jq_eval (n : ℕ) [NeZero n] (data : ModularPolynomialData n) :
    (phiAtSeed data jq).eval (jqN n) = 0 := by
  have h := data.eval_eq_zero
  rw [phiAtSeed, Polynomial.eval_map]
  convert h using 2 <;> try rfl
  refine Polynomial.ringHom_ext' (RingHom.ext_int _ _) ?_
  simp [evalAtJ_X]

theorem phiAtSeed_eval_map {R S : Type*} [CommRing R] [CommRing S] {n : ℕ} [NeZero n]
    (data : ModularPolynomialData n) (x y : R) (f : R →+* S) (h : (phiAtSeed data x).eval y = 0) :
    (phiAtSeed data (f x)).eval (f y) = 0 := by
  rw [← phiAtSeed_map, Polynomial.eval_map, Polynomial.eval₂_hom, h, map_zero]

theorem phiAtSeed_jqN_eval (n : ℕ) [NeZero n] (data : ModularPolynomialData n) (M : ℕ) [NeZero M] :
    (phiAtSeed data (jqN M)).eval (jqN (M * n)) = 0 := by
  have h := phiAtSeed_eval_map data jq (jqN n) (qExpand ℚ M) (phiAtSeed_jq_eval n data)
  rwa [jqN, qExpand_qExpand] at h

end ModularCurve.W1
p2m_reactivate "P2MW.S_ModularCurve_jqN_sq_not_mem_adjoin.ModularCurve P2MW.S_ModularCurve_jqN_sq_not_mem_adjoin.ModularCurve.W1"
p2m_reactivate "P2MW.S_ModularCurve_jqN_sq_not_mem_adjoin.ModularCurve P2MW.S_ModularCurve_jqN_sq_not_mem_adjoin.ModularCurve.W1"

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_congr qExpand_qExpand jq coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ_X ModularPolynomialData coeffEmb coeffEmb_coeff qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand coeffMap_qExpand PhiGen.splits_prime_at_slot finrank_adjoin_jqN_prime_of_not_mem dedekindPsi_prime exists_phiIrreducible_evalSymm jqN_prime_not_mem_adjoin"
namespace W1
p2m_open "ModularCurve~coeffEmb_qExpand"

variable {K : Type*} [Field K] [Algebra ℚ K]

theorem qExpand_qTwist_notMem_range_qExpand {r e : ℕ} [NeZero r] [NeZero e]
    (hre : ¬ ((r : ℤ) ∣ (e : ℤ))) (w : Kˣ) :
    qExpand K e (qTwist w (coeffEmb K jq)) ∉ (qExpand K r).range := by
  intro hmem
  obtain ⟨z, hz⟩ := RingHom.mem_range.mp hmem
  have h1 : (qExpand K e (qTwist w (coeffEmb K jq))).coeff (-(e : ℤ)) = ((w⁻¹ : Kˣ) : K) :=
    TS_coeff_neg e w
  have h2 : (qExpand K r z).coeff (-(e : ℤ)) = 0 :=
    qExpand_coeff_of_not_dvd r z (by rwa [dvd_neg])
  rw [hz, h1] at h2
  exact (w⁻¹ : Kˣ).ne_zero h2

theorem phiAtSeed_eval_of_injective {R S : Type*} [CommRing R] [CommRing S] {n : ℕ} [NeZero n]
    (data : ModularPolynomialData n) (x y : R) (f : R →+* S) (hf : Function.Injective f)
    (h : (phiAtSeed data (f x)).eval (f y) = 0) : (phiAtSeed data x).eval y = 0 := by
  rw [← phiAtSeed_map, Polynomial.eval_map, Polynomial.eval₂_hom] at h
  exact (injective_iff_map_eq_zero f).mp hf _ h

theorem sq_step_contradiction (p : ℕ) [hpp : Fact (Nat.Prime p)]
    (ζ : Kˣ) (hζ : IsPrimitiveRoot (ζ : K) (p * p))
    (data_p : ModularPolynomialData p)
    (F : IntermediateField ℚ (LaurentSeries ℚ)) (hj : jq ∈ F) (hpF : jqN p ∉ F)
    (hmem : jqN (p * p) ∈ IntermediateField.adjoin F ({jqN p} : Set (LaurentSeries ℚ))) :
    False := by
  haveI : NeZero (p * p) := ⟨Nat.mul_ne_zero hpp.out.ne_zero hpp.out.ne_zero⟩
  classical

  have hdeg := ModularCurve.finrank_adjoin_jqN_prime_of_not_mem F hj p hpF
  have hjq_coe : algebraMap F (LaurentSeries ℚ) ⟨jq, hj⟩ = jq := rfl
  have haeval_p : Polynomial.aeval (jqN p) (phiAtSeed data_p (⟨jq, hj⟩ : F)) = 0 := by
    rw [Polynomial.aeval_def, ← Polynomial.eval_map, phiAtSeed_map, hjq_coe]
    exact phiAtSeed_jq_eval p data_p
  have hα : IsIntegral F (jqN p) :=
    ⟨phiAtSeed data_p (⟨jq, hj⟩ : F), phiAtSeed_monic data_p _, by
      rw [← Polynomial.aeval_def]; exact haeval_p⟩
  have hmin_natdeg : (minpoly F (jqN p)).natDegree = p + 1 := by
    rw [← IntermediateField.adjoin.finrank hα]
    exact hdeg
  have hPdeg : (phiAtSeed data_p (⟨jq, hj⟩ : F)).natDegree = p + 1 := by
    rw [phiAtSeed_natDegree, ModularCurve.dedekindPsi_prime hpp.out]
  have hmin_eq : phiAtSeed data_p (⟨jq, hj⟩ : F) = minpoly F (jqN p) := by
    apply minpoly.unique_of_degree_le_degree_minpoly _ _ (phiAtSeed_monic data_p _) haeval_p
    rw [Polynomial.degree_eq_natDegree (phiAtSeed_monic data_p (⟨jq, hj⟩ : F)).ne_zero,
      Polynomial.degree_eq_natDegree (minpoly.ne_zero hα), hPdeg, hmin_natdeg]

  letI : Algebra F (LaurentSeries K) :=
    (((coeffEmb K).comp (qExpand ℚ (p * p))).comp (algebraMap F (LaurentSeries ℚ))).toAlgebra
  have halg : algebraMap F (LaurentSeries K)
      = ((coeffEmb K).comp (qExpand ℚ (p * p))).comp (algebraMap F (LaurentSeries ℚ)) :=
    RingHom.algebraMap_toAlgebra _
  have hmap_min : (minpoly F (jqN p)).map (algebraMap F (LaurentSeries K))
      = data_p.Φ.map (Polynomial.eval₂RingHom (Int.castRingHom (LaurentSeries K))
          (qExpand K (p * p) (qTwist ((1 : Kˣ) ^ p) (coeffEmb K jq)))) := by
    rw [← hmin_eq, halg, ← Polynomial.map_map, phiAtSeed_map, hjq_coe, phiAtSeed_map,
      RingHom.comp_apply, iota_jq, one_pow, phiAtSeed, TS]
  have hpdvd : p ∣ p * p := dvd_mul_right p p
  have hroots : (minpoly F (jqN p)).aroots (LaurentSeries K)
      = qExpand K (p * (p * p)) (qTwist ((1 : Kˣ) ^ (p * p)) (coeffEmb K jq)) ::ₘ
        (Multiset.range p).map
          (fun b => qExpand K p (qTwist ((1 : Kˣ) * ζ ^ (b * (p * p / p))) (coeffEmb K jq))) := by
    rw [Polynomial.aroots_def, hmap_min, roots_prime_at_slot (p * p) ζ hζ p hpdvd data_p p 1]

  have hgen_root : qExpand K p (qTwist (1 : Kˣ) (coeffEmb K jq))
      ∈ (minpoly F (jqN p)).aroots (LaurentSeries K) := by
    rw [hroots]
    refine Multiset.mem_cons_of_mem
      (Multiset.mem_map.mpr ⟨0, Multiset.mem_range.mpr hpp.out.pos, ?_⟩)
    simp

  obtain ⟨σ, hσ_gen⟩ :
      ∃ σ : (IntermediateField.adjoin F ({jqN p} : Set (LaurentSeries ℚ))) →ₐ[F] LaurentSeries K,
        σ (IntermediateField.AdjoinSimple.gen F (jqN p))
          = qExpand K p (qTwist (1 : Kˣ) (coeffEmb K jq)) :=
    ⟨(IntermediateField.algHomAdjoinIntegralEquiv F hα).symm ⟨_, hgen_root⟩,
      IntermediateField.algHomAdjoinIntegralEquiv_symm_apply_gen F hα ⟨_, hgen_root⟩⟩

  obtain ⟨g, hg⟩ := (IntermediateField.adjoin.powerBasis hα).exists_eq_aeval'
    (⟨jqN (p * p), hmem⟩ : IntermediateField.adjoin F ({jqN p} : Set (LaurentSeries ℚ)))
  rw [IntermediateField.adjoin.powerBasis_gen] at hg

  have hconst_range : ∀ cf : F, algebraMap F (LaurentSeries K) cf ∈ (qExpand K p).range := by
    intro cf
    rw [halg, RingHom.comp_apply, RingHom.comp_apply]
    refine RingHom.mem_range.mpr ⟨qExpand K p (coeffEmb K (algebraMap F (LaurentSeries ℚ) cf)), ?_⟩
    rw [qExpand_qExpand, ← coeffEmb_qExpand]
  have hσx_range : σ ⟨jqN (p * p), hmem⟩ ∈ (qExpand K p).range := by
    rw [hg, ← Polynomial.aeval_algHom_apply, hσ_gen, Polynomial.aeval_def,
      Polynomial.eval₂_eq_sum_range]
    exact sum_mem fun i _ => mul_mem (hconst_range _)
      (pow_mem (RingHom.mem_range.mpr ⟨qTwist (1 : Kˣ) (coeffEmb K jq), rfl⟩) i)

  have hrelE : (phiAtSeed data_p (IntermediateField.AdjoinSimple.gen F (jqN p))).eval
      (⟨jqN (p * p), hmem⟩ : IntermediateField.adjoin F ({jqN p} : Set (LaurentSeries ℚ))) = 0 :=
    phiAtSeed_eval_of_injective data_p _ _
      (algebraMap (IntermediateField.adjoin F ({jqN p} : Set (LaurentSeries ℚ))) (LaurentSeries ℚ))
      Subtype.val_injective (phiAtSeed_jqN_eval p data_p p)
  have hrel𝕃 : (phiAtSeed data_p (σ (IntermediateField.AdjoinSimple.gen F (jqN p)))).eval
      (σ ⟨jqN (p * p), hmem⟩) = 0 :=
    phiAtSeed_eval_map data_p _ _ (σ : _ →+* LaurentSeries K) hrelE
  rw [hσ_gen] at hrel𝕃

  have hone_ne : ¬ ((p : ℤ) ∣ ((1 : ℕ) : ℤ)) := by
    rw [Int.natCast_dvd_natCast, Nat.dvd_one]
    exact hpp.out.ne_one
  have hkill : ∀ y : LaurentSeries K,
      (phiAtSeed data_p (qExpand K p (qTwist (1 : Kˣ) (coeffEmb K jq)))).eval y = 0 →
      y ∈ (qExpand K p).range → y = coeffEmb K (qExpand ℚ (p * p) jq) := by
    intro y hy hyr
    have hseed : qExpand K p (qTwist (1 : Kˣ) (coeffEmb K jq))
        = qExpand K (p * 1) (qTwist ((1 : Kˣ) ^ p) (coeffEmb K jq)) := by
      rw [one_pow]
      exact qExpand_congr (Nat.mul_one p).symm _
    rw [phiAtSeed, hseed] at hy
    rcases (isRoot_prime_at_slot_iff (p * p) ζ hζ p hpdvd data_p 1 1 y).mp hy with h | ⟨c, hc, h⟩
    · rw [h, one_pow, iota_jq]
      show TS K (p * (p * 1)) 1 = TS K (p * p) 1
      exact TS_congr (by ring) 1
    · exfalso
      rw [h] at hyr
      exact qExpand_qTwist_notMem_range_qExpand hone_ne _ hyr
  have hy_eq : σ ⟨jqN (p * p), hmem⟩ = coeffEmb K (qExpand ℚ (p * p) jq) :=
    hkill _ hrel𝕃 hσx_range

  have hcommutes : σ (algebraMap F
        (IntermediateField.adjoin F ({jqN p} : Set (LaurentSeries ℚ))) ⟨jq, hj⟩)
      = coeffEmb K (qExpand ℚ (p * p) jq) := by
    rw [AlgHom.commutes, halg, RingHom.comp_apply, RingHom.comp_apply, hjq_coe]
  have hxeq : (⟨jqN (p * p), hmem⟩ : IntermediateField.adjoin F ({jqN p} : Set (LaurentSeries ℚ)))
      = algebraMap F (IntermediateField.adjoin F ({jqN p} : Set (LaurentSeries ℚ))) ⟨jq, hj⟩ := by
    have hinj : Function.Injective
        (σ : (IntermediateField.adjoin F ({jqN p} : Set (LaurentSeries ℚ))) →+* LaurentSeries K) :=
      RingHom.injective _
    apply hinj
    show σ _ = σ _
    rw [hy_eq, hcommutes]

  have hcontra : jqN (p * p) = jq := Subtype.ext_iff.mp hxeq
  have hnd : ¬ (((p * p : ℕ) : ℤ) ∣ (-1 : ℤ)) := by
    intro h1
    have h2 : ((p * p : ℕ) : ℤ) ∣ (1 : ℤ) := dvd_neg.mp h1
    have h3 : p * p ∣ 1 := by exact_mod_cast h2
    rw [Nat.dvd_one] at h3
    have h4 := hpp.out.two_le
    have h5 : 2 * 2 ≤ p * p := Nat.mul_le_mul h4 h4
    omega
  have h0 : (jqN (p * p)).coeff (-1 : ℤ) = 0 := by
    rw [jqN]
    exact qExpand_coeff_of_not_dvd (p * p) jq hnd
  rw [hcontra, coeff_jq_neg_one] at h0
  exact one_ne_zero h0

end ModularCurve.W1
p2m_reactivate "P2MW.S_ModularCurve_jqN_sq_not_mem_adjoin.ModularCurve P2MW.S_ModularCurve_jqN_sq_not_mem_adjoin.ModularCurve.W1"
p2m_reactivate "P2MW.S_ModularCurve_jqN_sq_not_mem_adjoin.ModularCurve P2MW.S_ModularCurve_jqN_sq_not_mem_adjoin.ModularCurve.W1"

namespace ModularCurve p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_congr qExpand_qExpand jq coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ_X ModularPolynomialData coeffEmb coeffEmb_coeff qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand coeffMap_qExpand PhiGen.splits_prime_at_slot finrank_adjoin_jqN_prime_of_not_mem dedekindPsi_prime exists_phiIrreducible_evalSymm jqN_prime_not_mem_adjoin" end ModularCurve
p2m_open_scoped "ModularCurve" in
private theorem ModularCurve.jqN_sq_not_mem_adjoin (S : Finset ℕ) (hS : ∀ q ∈ S, q.Prime) (p : ℕ) [hp : Fact (Nat.Prime p)] (hpS : p ∉ S) : jqN (p * p) ∉ IntermediateField.adjoin ℚ (insert jq (insert (jqN p) {x : LaurentSeries ℚ | ∃ q ∈ S, ∃ _ : NeZero q, x = jqN q})) := by
  intro hmem
  have hpF : jqN p ∉ IntermediateField.adjoin ℚ
      (insert jq {x : LaurentSeries ℚ | ∃ q ∈ S, ∃ _ : NeZero q, x = jqN q}) :=
    ModularCurve.jqN_prime_not_mem_adjoin S hS p hpS
  have hj : jq ∈ IntermediateField.adjoin ℚ
      (insert jq {x : LaurentSeries ℚ | ∃ q ∈ S, ∃ _ : NeZero q, x = jqN q}) :=
    IntermediateField.subset_adjoin ℚ _ (Set.mem_insert _ _)
  have hsets : (insert jq (insert (jqN p) {x : LaurentSeries ℚ | ∃ q ∈ S, ∃ _ : NeZero q, x = jqN q}))
      = (insert jq {x : LaurentSeries ℚ | ∃ q ∈ S, ∃ _ : NeZero q, x = jqN q}) ∪ {jqN p} := by
    rw [Set.insert_comm, ← Set.union_singleton]
  rw [hsets, ← IntermediateField.adjoin_adjoin_left,
    IntermediateField.mem_restrictScalars] at hmem
  obtain ⟨data_p, -, -⟩ := ModularCurve.exists_phiIrreducible_evalSymm p
  exact ModularCurve.W1.sq_step_contradiction p (ModularCurve.W1.cycUnit (p * p))
    (ModularCurve.W1.cycUnit_spec (p * p)) data_p _ hj hpF hmem

end
p2m_reactivate "P2MW.S_ModularCurve_jqN_sq_not_mem_adjoin.ModularCurve P2MW.S_ModularCurve_jqN_sq_not_mem_adjoin.ModularCurve.W1"

p2m_open "ModularCurve~coeffEmb_qExpand" in open _root_.P2MW.S_ModularCurve_jqN_sq_not_mem_adjoin.ModularCurve in

theorem solution (S : Finset ℕ) (hS : ∀ q ∈ S, q.Prime) (p : ℕ) [hp : Fact (Nat.Prime p)] (hpS : p ∉ S) : jqN (p * p) ∉ IntermediateField.adjoin ℚ (insert jq (insert (jqN p) {x : LaurentSeries ℚ | ∃ q ∈ S, ∃ _ : NeZero q, x = jqN q})) :=
  ModularCurve.jqN_sq_not_mem_adjoin S hS p hpS

