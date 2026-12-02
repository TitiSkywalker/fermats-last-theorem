import Definitions.Def_ModularCurve_X0
import Definitions.Def_ModularCurve_LaurentCoeff
import Definitions.Def_ModularCurve_PhiGen
import Theorems.Thm_ModularCurve_coeffMap_qExpand
import Theorems.Thm_ModularCurve_PhiGen_splits_prime_at_slot
import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
import Mathlib.NumberTheory.Cyclotomic.Basic
import Theorems.Thm_ModularCurve_full_sq_eq_adjoin
import Theorems.Thm_ModularCurve_full_sq_mul_prime_eq_adjoin
import Theorems.Thm_ModularCurve_relfinrank_adjoin_primes
import Theorems.Thm_ModularCurve_jqN_sq_not_mem_adjoin
import Theorems.Thm_ModularCurve_finrank_adjoin_jqN_sq_of_not_mem
import Theorems.Thm_ModularCurve_dedekindPsi_prime_pow
import Theorems.Thm_ModularCurve_dedekindPsi_mul_of_coprime
import Theorems.Thm_ModularCurve_dedekindPsi_prime
import Mathlib.FieldTheory.Relrank
import P2M.Util
namespace P2MW.S_ModularCurve_relfinrank_full_sq
attribute [-simp] ModularForm.val_heckeDiagMatrix ModularForm.heckeU_zero ModularForm.heckeU_zero_left ModularForm.heckeT_zero ModularForm.val_heckeMatrix ModularForm.heckeMatrix_zero ModularForm.heckeT_zero_left ModularForm.heckeDiagMatrix_zero ModularForm.val_upperTriangularGL

set_option autoImplicit false

noncomputable section

p2m_open "ModularCurve~coeffEmb_qExpand P2MW.S_ModularCurve_relfinrank_full_sq.ModularCurve ModularCurve.PhiGen"

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_qExpand jq coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ_X ModularPolynomialData modularFunctionFieldFull coeffEmb coeffEmb_coeff qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand coeffMap_qExpand PhiGen.splits_prime_at_slot full_sq_eq_adjoin full_sq_mul_prime_eq_adjoin relfinrank_adjoin_primes jqN_sq_not_mem_adjoin finrank_adjoin_jqN_sq_of_not_mem dedekindPsi_prime_pow dedekindPsi_mul_of_coprime dedekindPsi_prime"
namespace W1
p2m_open "ModularCurve~coeffEmb_qExpand"

variable {K : Type*} [Field K] [Algebra ℚ K]

end ModularCurve.W1

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_qExpand jq coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ_X ModularPolynomialData modularFunctionFieldFull coeffEmb coeffEmb_coeff qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand coeffMap_qExpand PhiGen.splits_prime_at_slot full_sq_eq_adjoin full_sq_mul_prime_eq_adjoin relfinrank_adjoin_primes jqN_sq_not_mem_adjoin finrank_adjoin_jqN_sq_of_not_mem dedekindPsi_prime_pow dedekindPsi_mul_of_coprime dedekindPsi_prime"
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

end ModularCurve.W1
p2m_reactivate "P2MW.S_ModularCurve_relfinrank_full_sq.ModularCurve P2MW.S_ModularCurve_relfinrank_full_sq.ModularCurve.W1"
p2m_reactivate "P2MW.S_ModularCurve_relfinrank_full_sq.ModularCurve"

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_qExpand jq coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ_X ModularPolynomialData modularFunctionFieldFull coeffEmb coeffEmb_coeff qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand coeffMap_qExpand PhiGen.splits_prime_at_slot full_sq_eq_adjoin full_sq_mul_prime_eq_adjoin relfinrank_adjoin_primes jqN_sq_not_mem_adjoin finrank_adjoin_jqN_sq_of_not_mem dedekindPsi_prime_pow dedekindPsi_mul_of_coprime dedekindPsi_prime"
namespace W1
p2m_open "ModularCurve~coeffEmb_qExpand"

variable {K : Type*} [Field K] [Algebra ℚ K]

end ModularCurve.W1
p2m_reactivate "P2MW.S_ModularCurve_relfinrank_full_sq.ModularCurve P2MW.S_ModularCurve_relfinrank_full_sq.ModularCurve.W1"
p2m_reactivate "P2MW.S_ModularCurve_relfinrank_full_sq.ModularCurve P2MW.S_ModularCurve_relfinrank_full_sq.ModularCurve.W1"

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_qExpand jq coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ_X ModularPolynomialData modularFunctionFieldFull coeffEmb coeffEmb_coeff qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand coeffMap_qExpand PhiGen.splits_prime_at_slot full_sq_eq_adjoin full_sq_mul_prime_eq_adjoin relfinrank_adjoin_primes jqN_sq_not_mem_adjoin finrank_adjoin_jqN_sq_of_not_mem dedekindPsi_prime_pow dedekindPsi_mul_of_coprime dedekindPsi_prime"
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
p2m_reactivate "P2MW.S_ModularCurve_relfinrank_full_sq.ModularCurve P2MW.S_ModularCurve_relfinrank_full_sq.ModularCurve.W1"
p2m_reactivate "P2MW.S_ModularCurve_relfinrank_full_sq.ModularCurve P2MW.S_ModularCurve_relfinrank_full_sq.ModularCurve.W1"

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_qExpand jq coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ_X ModularPolynomialData modularFunctionFieldFull coeffEmb coeffEmb_coeff qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand coeffMap_qExpand PhiGen.splits_prime_at_slot full_sq_eq_adjoin full_sq_mul_prime_eq_adjoin relfinrank_adjoin_primes jqN_sq_not_mem_adjoin finrank_adjoin_jqN_sq_of_not_mem dedekindPsi_prime_pow dedekindPsi_mul_of_coprime dedekindPsi_prime"
namespace W1
p2m_open "ModularCurve~coeffEmb_qExpand"

end ModularCurve.W1
p2m_reactivate "P2MW.S_ModularCurve_relfinrank_full_sq.ModularCurve P2MW.S_ModularCurve_relfinrank_full_sq.ModularCurve.W1"
p2m_reactivate "P2MW.S_ModularCurve_relfinrank_full_sq.ModularCurve P2MW.S_ModularCurve_relfinrank_full_sq.ModularCurve.W1"

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_qExpand jq coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ_X ModularPolynomialData modularFunctionFieldFull coeffEmb coeffEmb_coeff qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand coeffMap_qExpand PhiGen.splits_prime_at_slot full_sq_eq_adjoin full_sq_mul_prime_eq_adjoin relfinrank_adjoin_primes jqN_sq_not_mem_adjoin finrank_adjoin_jqN_sq_of_not_mem dedekindPsi_prime_pow dedekindPsi_mul_of_coprime dedekindPsi_prime"
namespace W1
p2m_open "ModularCurve~coeffEmb_qExpand"

private theorem w1_mem_adjoin_of_mem {E : IntermediateField ℚ (LaurentSeries ℚ)}
    {x : LaurentSeries ℚ} (hx : x ∈ E) (T : Set (LaurentSeries ℚ)) :
    x ∈ IntermediateField.adjoin E T :=
  (IntermediateField.adjoin E T).algebraMap_mem ⟨x, hx⟩

private theorem w1_relfinrank_insert_left (T : Set (LaurentSeries ℚ)) (α : LaurentSeries ℚ) :
    IntermediateField.relfinrank (IntermediateField.adjoin ℚ T)
      (IntermediateField.adjoin ℚ (insert α T))
      = Module.finrank (IntermediateField.adjoin ℚ T)
          (IntermediateField.adjoin (IntermediateField.adjoin ℚ T)
            ({α} : Set (LaurentSeries ℚ))) := by
  have h : IntermediateField.adjoin ℚ T ≤ IntermediateField.adjoin ℚ (insert α T) :=
    IntermediateField.adjoin.mono _ _ _ (Set.subset_insert α T)
  have hEq : IntermediateField.adjoin (IntermediateField.adjoin ℚ T) (insert α T)
      = IntermediateField.adjoin (IntermediateField.adjoin ℚ T)
          ({α} : Set (LaurentSeries ℚ)) := by
    refine le_antisymm ?_ ?_
    · rw [IntermediateField.adjoin_le_iff]
      rintro x (rfl | hxT)
      · exact IntermediateField.subset_adjoin _ _ rfl
      · exact w1_mem_adjoin_of_mem (IntermediateField.subset_adjoin ℚ T hxT) _
    · exact IntermediateField.adjoin.mono _ _ _
        (Set.singleton_subset_iff.mpr (Set.mem_insert α T))
  rw [IntermediateField.relfinrank_eq_finrank_of_le h, IntermediateField.extendScalars_adjoin h,
    hEq]

end ModularCurve.W1
p2m_reactivate "P2MW.S_ModularCurve_relfinrank_full_sq.ModularCurve P2MW.S_ModularCurve_relfinrank_full_sq.ModularCurve.W1"
p2m_reactivate "P2MW.S_ModularCurve_relfinrank_full_sq.ModularCurve P2MW.S_ModularCurve_relfinrank_full_sq.ModularCurve.W1"

namespace ModularCurve p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_qExpand jq coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ_X ModularPolynomialData modularFunctionFieldFull coeffEmb coeffEmb_coeff qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand coeffMap_qExpand PhiGen.splits_prime_at_slot full_sq_eq_adjoin full_sq_mul_prime_eq_adjoin relfinrank_adjoin_primes jqN_sq_not_mem_adjoin finrank_adjoin_jqN_sq_of_not_mem dedekindPsi_prime_pow dedekindPsi_mul_of_coprime dedekindPsi_prime" end ModularCurve
p2m_open_scoped "ModularCurve" in
open ModularCurve.W1 in
private theorem ModularCurve.relfinrank_full_sq (p : ℕ) [hp : Fact (Nat.Prime p)] : IntermediateField.relfinrank (IntermediateField.adjoin ℚ ({jq} : Set (LaurentSeries ℚ))) (modularFunctionFieldFull (p * p)) = dedekindPsi (p * p) := by
  haveI : NeZero p := ⟨hp.out.ne_zero⟩
  rw [ModularCurve.full_sq_eq_adjoin p]
  have hreass : ({jq, jqN p, jqN (p * p)} : Set (LaurentSeries ℚ))
      = insert (jqN (p * p)) ({jq, jqN p} : Set (LaurentSeries ℚ)) := by
    ext x
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff]
    tauto
  rw [hreass]
  have h1 : IntermediateField.adjoin ℚ ({jq} : Set (LaurentSeries ℚ))
      ≤ IntermediateField.adjoin ℚ ({jq, jqN p} : Set (LaurentSeries ℚ)) :=
    IntermediateField.adjoin.mono _ _ _ (Set.singleton_subset_iff.mpr (Set.mem_insert _ _))
  have h2 : IntermediateField.adjoin ℚ ({jq, jqN p} : Set (LaurentSeries ℚ))
      ≤ IntermediateField.adjoin ℚ (insert (jqN (p * p)) ({jq, jqN p} : Set (LaurentSeries ℚ))) :=
    IntermediateField.adjoin.mono _ _ _ (Set.subset_insert _ _)
  rw [← IntermediateField.relfinrank_mul_relfinrank h1 h2]

  have hset1 : (insert jq
      {x : LaurentSeries ℚ | ∃ q ∈ ({p} : Finset ℕ), ∃ _ : NeZero q, x = jqN q})
      = ({jq, jqN p} : Set (LaurentSeries ℚ)) := by
    ext x
    simp only [Set.mem_insert_iff, Set.mem_setOf_eq, Finset.mem_singleton, Set.mem_singleton_iff]
    constructor
    · rintro (rfl | ⟨q, rfl, hne, rfl⟩)
      · exact Or.inl rfl
      · exact Or.inr rfl
    · rintro (rfl | rfl)
      · exact Or.inl rfl
      · exact Or.inr ⟨p, rfl, inferInstance, rfl⟩
  have hf1 : IntermediateField.relfinrank
      (IntermediateField.adjoin ℚ ({jq} : Set (LaurentSeries ℚ)))
      (IntermediateField.adjoin ℚ ({jq, jqN p} : Set (LaurentSeries ℚ))) = p + 1 := by
    have h := ModularCurve.relfinrank_adjoin_primes ({p} : Finset ℕ)
      (fun q hq => by rw [Finset.mem_singleton] at hq; subst hq; exact hp.out)
    rw [hset1, Finset.prod_singleton] at h
    exact h

  have hjmem : jq ∈ IntermediateField.adjoin ℚ ({jq, jqN p} : Set (LaurentSeries ℚ)) :=
    IntermediateField.subset_adjoin _ _ (Set.mem_insert _ _)
  have hjpmem : jqN p ∈ IntermediateField.adjoin ℚ ({jq, jqN p} : Set (LaurentSeries ℚ)) :=
    IntermediateField.subset_adjoin _ _ (Set.mem_insert_of_mem _ rfl)
  have hnotmem : jqN (p * p) ∉ IntermediateField.adjoin ℚ ({jq, jqN p} : Set (LaurentSeries ℚ)) := by
    have hset0 : (insert jq (insert (jqN p)
        {x : LaurentSeries ℚ | ∃ q ∈ (∅ : Finset ℕ), ∃ _ : NeZero q, x = jqN q}))
        = ({jq, jqN p} : Set (LaurentSeries ℚ)) := by
      ext x
      simp
    have h := ModularCurve.jqN_sq_not_mem_adjoin ∅
      (fun q hq => absurd hq (Finset.notMem_empty q)) p (Finset.notMem_empty p)
    rwa [hset0] at h
  have hf2 : IntermediateField.relfinrank
      (IntermediateField.adjoin ℚ ({jq, jqN p} : Set (LaurentSeries ℚ)))
      (IntermediateField.adjoin ℚ
        (insert (jqN (p * p)) ({jq, jqN p} : Set (LaurentSeries ℚ)))) = p := by
    rw [w1_relfinrank_insert_left]
    exact ModularCurve.finrank_adjoin_jqN_sq_of_not_mem _ hjmem p hjpmem hnotmem
  rw [hf1, hf2]
  have hψ := ModularCurve.dedekindPsi_prime_pow p 2 hp.out (by norm_num)
  rw [pow_two, show (2 : ℕ) - 1 = 1 from rfl, pow_one] at hψ
  rw [hψ]
  ring

p2m_open_scoped "ModularCurve" in
open ModularCurve.W1 in
private theorem ModularCurve.relfinrank_full_sq_mul_prime (p ℓ : ℕ) [hp : Fact (Nat.Prime p)] [hl : Fact (Nat.Prime ℓ)] (hpl : p ≠ ℓ) : IntermediateField.relfinrank (IntermediateField.adjoin ℚ ({jq} : Set (LaurentSeries ℚ))) (modularFunctionFieldFull (p * p * ℓ)) = dedekindPsi (p * p * ℓ) := by
  haveI : NeZero p := ⟨hp.out.ne_zero⟩
  haveI : NeZero ℓ := ⟨hl.out.ne_zero⟩
  rw [ModularCurve.full_sq_mul_prime_eq_adjoin p ℓ hpl]
  have hreass : ({jq, jqN ℓ, jqN p, jqN (p * p)} : Set (LaurentSeries ℚ))
      = insert (jqN (p * p)) ({jq, jqN ℓ, jqN p} : Set (LaurentSeries ℚ)) := by
    ext x
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff]
    tauto
  rw [hreass]
  have h1 : IntermediateField.adjoin ℚ ({jq} : Set (LaurentSeries ℚ))
      ≤ IntermediateField.adjoin ℚ ({jq, jqN ℓ, jqN p} : Set (LaurentSeries ℚ)) :=
    IntermediateField.adjoin.mono _ _ _ (Set.singleton_subset_iff.mpr (Set.mem_insert _ _))
  have h2 : IntermediateField.adjoin ℚ ({jq, jqN ℓ, jqN p} : Set (LaurentSeries ℚ))
      ≤ IntermediateField.adjoin ℚ
          (insert (jqN (p * p)) ({jq, jqN ℓ, jqN p} : Set (LaurentSeries ℚ))) :=
    IntermediateField.adjoin.mono _ _ _ (Set.subset_insert _ _)
  rw [← IntermediateField.relfinrank_mul_relfinrank h1 h2]

  have hlp : ℓ ∉ ({p} : Finset ℕ) := by
    rw [Finset.mem_singleton]
    exact fun h => hpl h.symm
  have hset2 : (insert jq
      {x : LaurentSeries ℚ | ∃ q ∈ ({ℓ, p} : Finset ℕ), ∃ _ : NeZero q, x = jqN q})
      = ({jq, jqN ℓ, jqN p} : Set (LaurentSeries ℚ)) := by
    ext x
    simp only [Set.mem_insert_iff, Set.mem_setOf_eq, Finset.mem_insert, Finset.mem_singleton,
      Set.mem_singleton_iff]
    constructor
    · rintro (rfl | ⟨q, rfl | rfl, hne, rfl⟩)
      · exact Or.inl rfl
      · exact Or.inr (Or.inl rfl)
      · exact Or.inr (Or.inr rfl)
    · rintro (rfl | rfl | rfl)
      · exact Or.inl rfl
      · exact Or.inr ⟨ℓ, Or.inl rfl, inferInstance, rfl⟩
      · exact Or.inr ⟨p, Or.inr rfl, inferInstance, rfl⟩
  have hf1 : IntermediateField.relfinrank
      (IntermediateField.adjoin ℚ ({jq} : Set (LaurentSeries ℚ)))
      (IntermediateField.adjoin ℚ ({jq, jqN ℓ, jqN p} : Set (LaurentSeries ℚ)))
      = (ℓ + 1) * (p + 1) := by
    have h := ModularCurve.relfinrank_adjoin_primes ({ℓ, p} : Finset ℕ)
      (fun q hq => by
        rcases Finset.mem_insert.mp hq with rfl | hq'
        · exact hl.out
        · rw [Finset.mem_singleton] at hq'
          subst hq'
          exact hp.out)
    rw [hset2, Finset.prod_insert hlp, Finset.prod_singleton] at h
    exact h

  have hjmem : jq ∈ IntermediateField.adjoin ℚ ({jq, jqN ℓ, jqN p} : Set (LaurentSeries ℚ)) :=
    IntermediateField.subset_adjoin _ _ (Set.mem_insert _ _)
  have hjpmem : jqN p ∈ IntermediateField.adjoin ℚ ({jq, jqN ℓ, jqN p} : Set (LaurentSeries ℚ)) :=
    IntermediateField.subset_adjoin _ _
      (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ rfl))
  have hnotmem : jqN (p * p)
      ∉ IntermediateField.adjoin ℚ ({jq, jqN ℓ, jqN p} : Set (LaurentSeries ℚ)) := by
    have hset3 : (insert jq (insert (jqN p)
        {x : LaurentSeries ℚ | ∃ q ∈ ({ℓ} : Finset ℕ), ∃ _ : NeZero q, x = jqN q}))
        = ({jq, jqN ℓ, jqN p} : Set (LaurentSeries ℚ)) := by
      ext x
      simp only [Set.mem_insert_iff, Set.mem_setOf_eq, Finset.mem_singleton,
        Set.mem_singleton_iff]
      constructor
      · rintro (rfl | rfl | ⟨q, rfl, hne, rfl⟩)
        · exact Or.inl rfl
        · exact Or.inr (Or.inr rfl)
        · exact Or.inr (Or.inl rfl)
      · rintro (rfl | rfl | rfl)
        · exact Or.inl rfl
        · exact Or.inr (Or.inr ⟨ℓ, rfl, inferInstance, rfl⟩)
        · exact Or.inr (Or.inl rfl)
    have hpS : p ∉ ({ℓ} : Finset ℕ) := by
      rw [Finset.mem_singleton]
      exact hpl
    have h := ModularCurve.jqN_sq_not_mem_adjoin ({ℓ} : Finset ℕ)
      (fun q hq => by rw [Finset.mem_singleton] at hq; subst hq; exact hl.out) p hpS
    rwa [hset3] at h
  have hf2 : IntermediateField.relfinrank
      (IntermediateField.adjoin ℚ ({jq, jqN ℓ, jqN p} : Set (LaurentSeries ℚ)))
      (IntermediateField.adjoin ℚ
        (insert (jqN (p * p)) ({jq, jqN ℓ, jqN p} : Set (LaurentSeries ℚ)))) = p := by
    rw [w1_relfinrank_insert_left]
    exact ModularCurve.finrank_adjoin_jqN_sq_of_not_mem _ hjmem p hjpmem hnotmem
  rw [hf1, hf2]
  have hcopPL : Nat.Coprime p ℓ := (Nat.coprime_primes hp.out hl.out).mpr hpl
  have hψ := ModularCurve.dedekindPsi_mul_of_coprime (p * p) ℓ (hcopPL.mul_left hcopPL)
  have hψp := ModularCurve.dedekindPsi_prime_pow p 2 hp.out (by norm_num)
  rw [pow_two, show (2 : ℕ) - 1 = 1 from rfl, pow_one] at hψp
  rw [hψ, hψp, ModularCurve.dedekindPsi_prime hl.out]
  ring

end
p2m_reactivate "P2MW.S_ModularCurve_relfinrank_full_sq.ModularCurve P2MW.S_ModularCurve_relfinrank_full_sq.ModularCurve.W1"

p2m_open "ModularCurve~coeffEmb_qExpand" in open _root_.P2MW.S_ModularCurve_relfinrank_full_sq.ModularCurve in

theorem solution (p : ℕ) [hp : Fact (Nat.Prime p)] : IntermediateField.relfinrank (IntermediateField.adjoin ℚ ({jq} : Set (LaurentSeries ℚ))) (modularFunctionFieldFull (p * p)) = dedekindPsi (p * p) :=
  ModularCurve.relfinrank_full_sq p

