module
public import Definitions.Def_ModularCurve_X0
public import Definitions.Def_ModularCurve_LaurentCoeff
public import Definitions.Def_ModularCurve_PhiGen
public import Theorems.Thm_ModularCurve_coeffMap_qExpand
public import Theorems.Thm_ModularCurve_PhiGen_splits_prime_at_slot
public import Theorems.Thm_ModularCurve_full_eq_adjoin_primes
public import Theorems.Thm_ModularCurve_finrank_adjoin_jqN_prime_of_not_mem
public import Theorems.Thm_ModularCurve_jqN_prime_not_mem_adjoin
public import Theorems.Thm_ModularCurve_dedekindPsi_of_squarefree
public import Mathlib.FieldTheory.Relrank
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_relfinrank_full_of_squarefree
attribute [-simp] ModularForm.val_heckeDiagMatrix ModularForm.heckeU_zero ModularForm.heckeU_zero_left ModularForm.heckeT_zero ModularForm.val_heckeMatrix ModularForm.heckeMatrix_zero ModularForm.heckeT_zero_left ModularForm.heckeDiagMatrix_zero ModularForm.val_upperTriangularGL

set_option autoImplicit false

noncomputable section

p2m_open "ModularCurve~coeffEmb_qExpand P2MW.S_ModularCurve_relfinrank_full_of_squarefree.ModularCurve ModularCurve.PhiGen"

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_qExpand jq coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ_X ModularPolynomialData modularFunctionFieldFull coeffEmb coeffEmb_coeff qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand coeffMap_qExpand PhiGen.splits_prime_at_slot full_eq_adjoin_primes finrank_adjoin_jqN_prime_of_not_mem jqN_prime_not_mem_adjoin dedekindPsi_of_squarefree"
namespace W1
p2m_open "ModularCurve~coeffEmb_qExpand"

variable {K : Type*} [Field K] [Algebra ℚ K]

end ModularCurve.W1

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_qExpand jq coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ_X ModularPolynomialData modularFunctionFieldFull coeffEmb coeffEmb_coeff qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand coeffMap_qExpand PhiGen.splits_prime_at_slot full_eq_adjoin_primes finrank_adjoin_jqN_prime_of_not_mem jqN_prime_not_mem_adjoin dedekindPsi_of_squarefree"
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
p2m_reactivate "P2MW.S_ModularCurve_relfinrank_full_of_squarefree.ModularCurve P2MW.S_ModularCurve_relfinrank_full_of_squarefree.ModularCurve.W1"
p2m_reactivate "P2MW.S_ModularCurve_relfinrank_full_of_squarefree.ModularCurve"

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_qExpand jq coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ_X ModularPolynomialData modularFunctionFieldFull coeffEmb coeffEmb_coeff qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand coeffMap_qExpand PhiGen.splits_prime_at_slot full_eq_adjoin_primes finrank_adjoin_jqN_prime_of_not_mem jqN_prime_not_mem_adjoin dedekindPsi_of_squarefree"
namespace W1
p2m_open "ModularCurve~coeffEmb_qExpand"

variable {K : Type*} [Field K] [Algebra ℚ K]

end ModularCurve.W1
p2m_reactivate "P2MW.S_ModularCurve_relfinrank_full_of_squarefree.ModularCurve P2MW.S_ModularCurve_relfinrank_full_of_squarefree.ModularCurve.W1"
p2m_reactivate "P2MW.S_ModularCurve_relfinrank_full_of_squarefree.ModularCurve P2MW.S_ModularCurve_relfinrank_full_of_squarefree.ModularCurve.W1"

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_qExpand jq coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ_X ModularPolynomialData modularFunctionFieldFull coeffEmb coeffEmb_coeff qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand coeffMap_qExpand PhiGen.splits_prime_at_slot full_eq_adjoin_primes finrank_adjoin_jqN_prime_of_not_mem jqN_prime_not_mem_adjoin dedekindPsi_of_squarefree"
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
p2m_reactivate "P2MW.S_ModularCurve_relfinrank_full_of_squarefree.ModularCurve P2MW.S_ModularCurve_relfinrank_full_of_squarefree.ModularCurve.W1"
p2m_reactivate "P2MW.S_ModularCurve_relfinrank_full_of_squarefree.ModularCurve P2MW.S_ModularCurve_relfinrank_full_of_squarefree.ModularCurve.W1"

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_qExpand jq coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ_X ModularPolynomialData modularFunctionFieldFull coeffEmb coeffEmb_coeff qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand coeffMap_qExpand PhiGen.splits_prime_at_slot full_eq_adjoin_primes finrank_adjoin_jqN_prime_of_not_mem jqN_prime_not_mem_adjoin dedekindPsi_of_squarefree"
namespace W1
p2m_open "ModularCurve~coeffEmb_qExpand"

end ModularCurve.W1
p2m_reactivate "P2MW.S_ModularCurve_relfinrank_full_of_squarefree.ModularCurve P2MW.S_ModularCurve_relfinrank_full_of_squarefree.ModularCurve.W1"
p2m_reactivate "P2MW.S_ModularCurve_relfinrank_full_of_squarefree.ModularCurve P2MW.S_ModularCurve_relfinrank_full_of_squarefree.ModularCurve.W1"

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_qExpand jq coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ_X ModularPolynomialData modularFunctionFieldFull coeffEmb coeffEmb_coeff qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand coeffMap_qExpand PhiGen.splits_prime_at_slot full_eq_adjoin_primes finrank_adjoin_jqN_prime_of_not_mem jqN_prime_not_mem_adjoin dedekindPsi_of_squarefree"
namespace W1
p2m_open "ModularCurve~coeffEmb_qExpand"

private theorem w1_mem_adjoin_of_mem {E : IntermediateField ℚ (LaurentSeries ℚ)}
    {x : LaurentSeries ℚ} (hx : x ∈ E) (T : Set (LaurentSeries ℚ)) :
    x ∈ IntermediateField.adjoin E T :=
  (IntermediateField.adjoin E T).algebraMap_mem ⟨x, hx⟩

private theorem w1_jq_mem (S : Finset ℕ) :
    jq ∈ IntermediateField.adjoin ℚ
      (insert jq {x : LaurentSeries ℚ | ∃ p ∈ S, ∃ _ : NeZero p, x = jqN p}) :=
  IntermediateField.subset_adjoin ℚ _ (Set.mem_insert _ _)

private theorem w1_jqN_mem (S : Finset ℕ) {r : ℕ} [NeZero r] (hr : r ∈ S) :
    jqN r ∈ IntermediateField.adjoin ℚ
      (insert jq {x : LaurentSeries ℚ | ∃ p ∈ S, ∃ _ : NeZero p, x = jqN p}) :=
  IntermediateField.subset_adjoin ℚ _ (Set.mem_insert_of_mem _ ⟨r, hr, inferInstance, rfl⟩)

private theorem w1_adjoin_mono {S T : Finset ℕ} (hST : S ⊆ T) :
    IntermediateField.adjoin ℚ
        (insert jq {x : LaurentSeries ℚ | ∃ p ∈ S, ∃ _ : NeZero p, x = jqN p}) ≤
      IntermediateField.adjoin ℚ
        (insert jq {x : LaurentSeries ℚ | ∃ p ∈ T, ∃ _ : NeZero p, x = jqN p}) := by
  apply IntermediateField.adjoin.mono
  apply Set.insert_subset_insert
  rintro x ⟨r, hr, hne, rfl⟩
  exact ⟨r, hST hr, hne, rfl⟩

private theorem w1_relfinrank_insert (S : Finset ℕ) (hS : ∀ q ∈ S, Nat.Prime q)
    (p : ℕ) (pp : Nat.Prime p) (hpS : p ∉ S) :
    IntermediateField.relfinrank
      (IntermediateField.adjoin ℚ
        (insert jq {x : LaurentSeries ℚ | ∃ q ∈ S, ∃ _ : NeZero q, x = jqN q}))
      (IntermediateField.adjoin ℚ
        (insert jq {x : LaurentSeries ℚ | ∃ q ∈ insert p S, ∃ _ : NeZero q, x = jqN q}))
      = p + 1 := by
  haveI : Fact (Nat.Prime p) := ⟨pp⟩
  haveI : NeZero p := ⟨pp.ne_zero⟩
  have h : IntermediateField.adjoin ℚ
        (insert jq {x : LaurentSeries ℚ | ∃ q ∈ S, ∃ _ : NeZero q, x = jqN q}) ≤
      IntermediateField.adjoin ℚ
        (insert jq {x : LaurentSeries ℚ | ∃ q ∈ insert p S, ∃ _ : NeZero q, x = jqN q}) :=
    w1_adjoin_mono (Finset.subset_insert p S)
  rw [IntermediateField.relfinrank_eq_finrank_of_le h, IntermediateField.extendScalars_adjoin h]
  have hEq : IntermediateField.adjoin
        (IntermediateField.adjoin ℚ
          (insert jq {x : LaurentSeries ℚ | ∃ q ∈ S, ∃ _ : NeZero q, x = jqN q}))
        (insert jq {x : LaurentSeries ℚ | ∃ q ∈ insert p S, ∃ _ : NeZero q, x = jqN q}) =
      IntermediateField.adjoin
        (IntermediateField.adjoin ℚ
          (insert jq {x : LaurentSeries ℚ | ∃ q ∈ S, ∃ _ : NeZero q, x = jqN q}))
        ({jqN p} : Set (LaurentSeries ℚ)) := by
    refine le_antisymm ?_ ?_
    · rw [IntermediateField.adjoin_le_iff]
      rintro x (rfl | ⟨r, hr, hne, rfl⟩)
      · exact w1_mem_adjoin_of_mem (w1_jq_mem S) _
      · rcases Finset.mem_insert.mp hr with rfl | hrS
        · exact IntermediateField.subset_adjoin _ _ rfl
        · exact w1_mem_adjoin_of_mem (w1_jqN_mem S hrS) _
    · rw [IntermediateField.adjoin_le_iff]
      rintro x rfl
      exact IntermediateField.subset_adjoin _ _
        (Set.mem_insert_of_mem _ ⟨p, Finset.mem_insert_self p S, inferInstance, rfl⟩)
  rw [hEq]
  exact ModularCurve.finrank_adjoin_jqN_prime_of_not_mem _ (w1_jq_mem S) p
    (ModularCurve.jqN_prime_not_mem_adjoin S hS p hpS)

end ModularCurve.W1
p2m_reactivate "P2MW.S_ModularCurve_relfinrank_full_of_squarefree.ModularCurve P2MW.S_ModularCurve_relfinrank_full_of_squarefree.ModularCurve.W1"
p2m_reactivate "P2MW.S_ModularCurve_relfinrank_full_of_squarefree.ModularCurve P2MW.S_ModularCurve_relfinrank_full_of_squarefree.ModularCurve.W1"

namespace ModularCurve p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_qExpand jq coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ_X ModularPolynomialData modularFunctionFieldFull coeffEmb coeffEmb_coeff qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand coeffMap_qExpand PhiGen.splits_prime_at_slot full_eq_adjoin_primes finrank_adjoin_jqN_prime_of_not_mem jqN_prime_not_mem_adjoin dedekindPsi_of_squarefree" end ModularCurve
p2m_open_scoped "ModularCurve" in
private theorem ModularCurve.relfinrank_adjoin_primes (S : Finset ℕ) (hS : ∀ p ∈ S, p.Prime) : IntermediateField.relfinrank (IntermediateField.adjoin ℚ ({jq} : Set (LaurentSeries ℚ))) (IntermediateField.adjoin ℚ (insert jq {x : LaurentSeries ℚ | ∃ p ∈ S, ∃ _ : NeZero p, x = jqN p})) = ∏ p ∈ S, (p + 1) := by
  revert hS
  induction S using Finset.induction_on with
  | empty =>
    intro _
    have hins : insert jq {x : LaurentSeries ℚ | ∃ p ∈ (∅ : Finset ℕ), ∃ _ : NeZero p, x = jqN p}
        = ({jq} : Set (LaurentSeries ℚ)) := by
      ext x
      simp
    rw [hins, IntermediateField.relfinrank_self, Finset.prod_empty]
  | insert p S hpS ih =>
    intro hS'
    have hpp : Nat.Prime p := hS' p (Finset.mem_insert_self p S)
    have hSp : ∀ q ∈ S, Nat.Prime q := fun q hq => hS' q (Finset.mem_insert_of_mem hq)
    have h1 : IntermediateField.adjoin ℚ ({jq} : Set (LaurentSeries ℚ)) ≤
        IntermediateField.adjoin ℚ
          (insert jq {x : LaurentSeries ℚ | ∃ q ∈ S, ∃ _ : NeZero q, x = jqN q}) := by
      apply IntermediateField.adjoin.mono
      exact Set.singleton_subset_iff.mpr (Set.mem_insert _ _)
    have h2 : IntermediateField.adjoin ℚ
          (insert jq {x : LaurentSeries ℚ | ∃ q ∈ S, ∃ _ : NeZero q, x = jqN q}) ≤
        IntermediateField.adjoin ℚ
          (insert jq {x : LaurentSeries ℚ | ∃ q ∈ insert p S, ∃ _ : NeZero q, x = jqN q}) :=
      ModularCurve.W1.w1_adjoin_mono (Finset.subset_insert p S)
    rw [← IntermediateField.relfinrank_mul_relfinrank h1 h2, ih hSp,
      ModularCurve.W1.w1_relfinrank_insert S hSp p hpp hpS, Finset.prod_insert hpS]
    exact mul_comm _ _

p2m_open_scoped "ModularCurve" in
private theorem ModularCurve.relfinrank_full_of_squarefree (N : ℕ) [NeZero N] (hN : Squarefree N) : IntermediateField.relfinrank (IntermediateField.adjoin ℚ ({jq} : Set (LaurentSeries ℚ))) (modularFunctionFieldFull N) = dedekindPsi N := by
  rw [ModularCurve.full_eq_adjoin_primes N hN,
    ModularCurve.relfinrank_adjoin_primes N.primeFactors
      (fun p hp => Nat.prime_of_mem_primeFactors hp),
    ModularCurve.dedekindPsi_of_squarefree hN]

p2m_open_scoped "ModularCurve" in
private theorem ModularCurve.relfinrank_full_mul_prime (N : ℕ) [NeZero N] (hN : Squarefree N) {ℓ : ℕ} (hℓ : ℓ.Prime) (hℓN : ¬ ℓ ∣ N) : IntermediateField.relfinrank (modularFunctionFieldFull N) (modularFunctionFieldFull (N * ℓ)) = ℓ + 1 := by
  haveI : NeZero (N * ℓ) := ⟨mul_ne_zero (NeZero.ne N) hℓ.ne_zero⟩
  have hcop : N.Coprime ℓ := Nat.coprime_comm.mp (hℓ.coprime_iff_not_dvd.mpr hℓN)
  have hNℓ : Squarefree (N * ℓ) := Nat.squarefree_mul_iff.mpr ⟨hcop, hN, hℓ.prime.squarefree⟩
  have hfac : (N * ℓ).primeFactors = insert ℓ N.primeFactors := by
    rw [Nat.primeFactors_mul (NeZero.ne N) hℓ.ne_zero, hℓ.primeFactors, Finset.union_comm,
      ← Finset.insert_eq]
  rw [ModularCurve.full_eq_adjoin_primes N hN, ModularCurve.full_eq_adjoin_primes (N * ℓ) hNℓ,
    hfac]
  exact ModularCurve.W1.w1_relfinrank_insert N.primeFactors
    (fun q hq => Nat.prime_of_mem_primeFactors hq) ℓ hℓ
    (fun hmem => hℓN (Nat.dvd_of_mem_primeFactors hmem))

end
p2m_reactivate "P2MW.S_ModularCurve_relfinrank_full_of_squarefree.ModularCurve P2MW.S_ModularCurve_relfinrank_full_of_squarefree.ModularCurve.W1"

p2m_open "ModularCurve~coeffEmb_qExpand" in open _root_.P2MW.S_ModularCurve_relfinrank_full_of_squarefree.ModularCurve in

theorem solution (N : ℕ) [NeZero N] (hN : Squarefree N) : IntermediateField.relfinrank (IntermediateField.adjoin ℚ ({jq} : Set (LaurentSeries ℚ))) (modularFunctionFieldFull N) = dedekindPsi N :=
  ModularCurve.relfinrank_full_of_squarefree N hN

