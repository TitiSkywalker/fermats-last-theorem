module
public import Definitions.Def_ModularCurve_X0
public import Definitions.Def_ModularCurve_LaurentCoeff
public import Definitions.Def_ModularCurve_PhiGen
public import Definitions.Def_ModularCurve_JqCoeff
public import Theorems.Thm_ModularCurve_coeffMap_qExpand
public import Theorems.Thm_ModularCurve_coeff_jqModC_neg_one
public import Theorems.Thm_ModularCurve_order_jqModC
public import Theorems.Thm_ModularCurve_ModularPolynomialData_eval_jqNModC_mul_eq_zero
public import Theorems.Thm_ModularCurve_ModularPolynomialData_eval_jqNModC_of_mul_eq_zero
public import Theorems.Thm_ModularCurve_coeff_jqModC_pow_of_lt
public import Theorems.Thm_ModularCurve_coeff_jqModC_pow_self
public import Theorems.Thm_ModularCurve_qExpand_jqModC_eq_pow_unconditional
public import Theorems.Thm_ModularCurve_exists_phiIrreducible
public import Theorems.Thm_ModularCurve_isIntegral_jqNModC_of_modularPolynomialData
public import Theorems.Thm_ModularCurve_jqNModC_prime_not_mem_adjoin_of_forall_aeval_ne
public import Theorems.Thm_ModularCurve_jqNModC_prime_not_mem_adjoin_of_charZero
public import Theorems.Thm_ModularCurve_package_of_socket
public import Mathlib.Algebra.Polynomial.Eval.Irreducible
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_finrank_adjoin_jqNModC_eq_dedekindPsi_of_socket
attribute [-simp] ModularForm.val_heckeDiagMatrix ModularForm.heckeU_zero ModularForm.heckeU_zero_left ModularForm.heckeT_zero ModularForm.val_heckeMatrix ModularForm.heckeMatrix_zero ModularForm.heckeT_zero_left ModularForm.heckeDiagMatrix_zero ModularForm.val_upperTriangularGL

set_option autoImplicit false

noncomputable section

p2m_open "ModularCurve P2MW.S_ModularCurve_finrank_adjoin_jqNModC_eq_dedekindPsi_of_socket.ModularCurve ModularCurve.PhiGen"

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_qExpand dedekindPsi ModularPolynomialData coeffMap coeffMap_coeff coeffMap_single algebraMap_laurentSeries_eq_single qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand EvalSymm jqModC jqNModC jqNModC_one map_jqModC coeffMap_qExpand coeff_jqModC_neg_one order_jqModC coeff_jqModC_pow_of_lt coeff_jqModC_pow_self coeffMap_injective qExpand_jqModC_eq_pow_unconditional exists_phiIrreducible isIntegral_jqNModC_of_modularPolynomialData jqNModC_prime_not_mem_adjoin_of_forall_aeval_ne jqNModC_prime_not_mem_adjoin_of_charZero package_of_socket"
namespace W1
p2m_open "ModularCurve"

variable {K : Type*} [Field K]

end ModularCurve.W1

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_qExpand dedekindPsi ModularPolynomialData coeffMap coeffMap_coeff coeffMap_single algebraMap_laurentSeries_eq_single qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand EvalSymm jqModC jqNModC jqNModC_one map_jqModC coeffMap_qExpand coeff_jqModC_neg_one order_jqModC coeff_jqModC_pow_of_lt coeff_jqModC_pow_self coeffMap_injective qExpand_jqModC_eq_pow_unconditional exists_phiIrreducible isIntegral_jqNModC_of_modularPolynomialData jqNModC_prime_not_mem_adjoin_of_forall_aeval_ne jqNModC_prime_not_mem_adjoin_of_charZero package_of_socket"
namespace W1
p2m_open "ModularCurve"

section transport

variable {R S : Type*} [CommRing R] [CommRing S]

end transport

variable {K : Type*} [Field K]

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

@[scoped simp] theorem qTwistEquiv_apply (u : Kˣ) (f : LaurentSeries K) : qTwistEquiv u f = qTwist u f := rfl

end ModularCurve.W1
p2m_reactivate "P2MW.S_ModularCurve_finrank_adjoin_jqNModC_eq_dedekindPsi_of_socket.ModularCurve P2MW.S_ModularCurve_finrank_adjoin_jqNModC_eq_dedekindPsi_of_socket.ModularCurve.W1"
p2m_reactivate "P2MW.S_ModularCurve_finrank_adjoin_jqNModC_eq_dedekindPsi_of_socket.ModularCurve"

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_qExpand dedekindPsi ModularPolynomialData coeffMap coeffMap_coeff coeffMap_single algebraMap_laurentSeries_eq_single qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand EvalSymm jqModC jqNModC jqNModC_one map_jqModC coeffMap_qExpand coeff_jqModC_neg_one order_jqModC coeff_jqModC_pow_of_lt coeff_jqModC_pow_self coeffMap_injective qExpand_jqModC_eq_pow_unconditional exists_phiIrreducible isIntegral_jqNModC_of_modularPolynomialData jqNModC_prime_not_mem_adjoin_of_forall_aeval_ne jqNModC_prime_not_mem_adjoin_of_charZero package_of_socket"
namespace W1
p2m_open "ModularCurve"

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

theorem phiAtSeed_jqNModC_eval {R : Type*} [CommRing R] (n : ℕ) [NeZero n] (data : ModularPolynomialData n)
    (d : ℕ) [NeZero d] : (phiAtSeed data (jqNModC R d)).eval (jqNModC R (d * n)) = 0 := by
  have h := data.eval_jqNModC_mul_eq_zero R d
  rw [phiAtSeed, Polynomial.eval_map]
  convert h using 2 <;> try rfl
  exact Polynomial.ringHom_ext' (RingHom.ext_int _ _) (by first | rfl | simp)

end ModularCurve.W1
p2m_reactivate "P2MW.S_ModularCurve_finrank_adjoin_jqNModC_eq_dedekindPsi_of_socket.ModularCurve P2MW.S_ModularCurve_finrank_adjoin_jqNModC_eq_dedekindPsi_of_socket.ModularCurve.W1"
p2m_reactivate "P2MW.S_ModularCurve_finrank_adjoin_jqNModC_eq_dedekindPsi_of_socket.ModularCurve P2MW.S_ModularCurve_finrank_adjoin_jqNModC_eq_dedekindPsi_of_socket.ModularCurve.W1"

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_qExpand dedekindPsi ModularPolynomialData coeffMap coeffMap_coeff coeffMap_single algebraMap_laurentSeries_eq_single qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand EvalSymm jqModC jqNModC jqNModC_one map_jqModC coeffMap_qExpand coeff_jqModC_neg_one order_jqModC coeff_jqModC_pow_of_lt coeff_jqModC_pow_self coeffMap_injective qExpand_jqModC_eq_pow_unconditional exists_phiIrreducible isIntegral_jqNModC_of_modularPolynomialData jqNModC_prime_not_mem_adjoin_of_forall_aeval_ne jqNModC_prime_not_mem_adjoin_of_charZero package_of_socket"
namespace W1
p2m_open "ModularCurve"

variable {K : Type*} [Field K]

private theorem jqNModC_congr {n m : ℕ} [NeZero n] [NeZero m] (h : n = m) : jqNModC K n = jqNModC K m := by
  subst h; rfl

def jA (F : Type*) [Field F] : IntermediateField.adjoin F ({jqModC F} : Set (LaurentSeries F)) :=
  ⟨jqModC F, IntermediateField.subset_adjoin F _ rfl⟩

theorem aeval_jqNModC_phiAtSeed_jA (F : Type*) [Field F] (d : ℕ) [NeZero d] (data : ModularPolynomialData d) :
    Polynomial.aeval (jqNModC F d) (phiAtSeed data (jA F)) = 0 := by
  rw [← Polynomial.eval_map_algebraMap, phiAtSeed_map]
  have h := phiAtSeed_jqNModC_eval (R := F) d data 1
  rw [jqNModC_one, jqNModC_congr (Nat.one_mul d)] at h
  exact h

section PoleOrder

private theorem coeff_algebraMap_mul (c : K) (x : LaurentSeries K) (k : ℤ) :
    (algebraMap K (LaurentSeries K) c * x).coeff k = c * x.coeff k := by
  rw [algebraMap_laurentSeries_eq_single, HahnSeries.coeff_single_zero_mul]

theorem coeff_aeval_jqModC_neg_natDegree (P : Polynomial K) :
    (Polynomial.aeval (jqModC K) P).coeff (-(P.natDegree : ℤ)) = P.coeff P.natDegree := by
  rw [Polynomial.aeval_def, Polynomial.eval₂_eq_sum_range, HahnSeries.coeff_sum, Finset.sum_eq_single P.natDegree]
  · rw [coeff_algebraMap_mul, ModularCurve.coeff_jqModC_pow_self K P.natDegree, mul_one]
  · intro i hi hin
    have hilt : i < P.natDegree := lt_of_le_of_ne (Nat.lt_succ_iff.mp (Finset.mem_range.mp hi)) hin
    rw [coeff_algebraMap_mul, ModularCurve.coeff_jqModC_pow_of_lt K (b := i) (m := -(P.natDegree : ℤ)) (by omega),
      mul_zero]
  · intro hn
    exact absurd (Finset.self_mem_range_succ P.natDegree) hn

end PoleOrder
p2m_reactivate "P2MW.S_ModularCurve_finrank_adjoin_jqNModC_eq_dedekindPsi_of_socket.ModularCurve P2MW.S_ModularCurve_finrank_adjoin_jqNModC_eq_dedekindPsi_of_socket.ModularCurve.W1"

section Transport

variable {K' : Type*} [Field K'] (σ : K →+* K')

theorem coeffMap_algebraMap_eq (c : K) :
    coeffMap σ (algebraMap K (LaurentSeries K) c) = algebraMap K' (LaurentSeries K') (σ c) := by
  rw [algebraMap_laurentSeries_eq_single, algebraMap_laurentSeries_eq_single, coeffMap_single]

theorem coeffMap_jqModC_eq : coeffMap σ (jqModC K) = jqModC K' := map_jqModC σ

theorem coeffMap_jqNModC_eq (n : ℕ) [NeZero n] : coeffMap σ (jqNModC K n) = jqNModC K' n := by
  rw [jqNModC, jqNModC, ModularCurve.coeffMap_qExpand, coeffMap_jqModC_eq]

theorem coeffMap_aeval_jqModC_eq (P : Polynomial K) :
    coeffMap σ (Polynomial.aeval (jqModC K) P) = Polynomial.aeval (jqModC K') (P.map σ) := by
  rw [Polynomial.aeval_def, Polynomial.aeval_def, Polynomial.hom_eval₂, Polynomial.eval₂_map]
  have hcomp : (coeffMap σ).comp (algebraMap K (LaurentSeries K)) = (algebraMap K' (LaurentSeries K')).comp σ :=
    RingHom.ext fun c => coeffMap_algebraMap_eq σ c
  rw [hcomp, coeffMap_jqModC_eq]

theorem exists_map_eq_of_aeval_eq_coeffMap (P : Polynomial K')
    (hP : ∃ y : LaurentSeries K, coeffMap σ y = Polynomial.aeval (jqModC K') P) : ∃ Q : Polynomial K, Q.map σ = P := by
  generalize hn : P.natDegree = n
  induction n using Nat.strong_induction_on generalizing P with
  | _ n ih =>
    obtain ⟨y, hy⟩ := hP
    have hlead : P.leadingCoeff = σ (y.coeff (-(P.natDegree : ℤ))) := by
      have h1 := coeff_aeval_jqModC_neg_natDegree (K := K') P
      rw [← hy, coeffMap_coeff] at h1
      exact h1.symm
    have hP' : ∃ y' : LaurentSeries K, coeffMap σ y' = Polynomial.aeval (jqModC K') P.eraseLead := by
      refine ⟨y - algebraMap K (LaurentSeries K) (y.coeff (-(P.natDegree : ℤ))) * jqModC K ^ P.natDegree, ?_⟩
      have h2 := congrArg (Polynomial.aeval (jqModC K')) (Polynomial.eraseLead_add_C_mul_X_pow P)
      rw [map_add, map_mul, Polynomial.aeval_C, map_pow, Polynomial.aeval_X] at h2
      rw [map_sub, map_mul, map_pow, coeffMap_algebraMap_eq, coeffMap_jqModC_eq, hy, ← hlead, ← h2,
        add_sub_cancel_right]
    have hQ' : ∃ Q' : Polynomial K, Q'.map σ = P.eraseLead := by
      rcases Polynomial.eraseLead_natDegree_lt_or_eraseLead_eq_zero P with hlt | h0
      · exact ih _ (hn ▸ hlt) P.eraseLead hP' rfl
      · exact ⟨0, by rw [Polynomial.map_zero, h0]⟩
    obtain ⟨Q', hQ'⟩ := hQ'
    refine ⟨Q' + Polynomial.C (y.coeff (-(P.natDegree : ℤ))) * Polynomial.X ^ P.natDegree, ?_⟩
    rw [Polynomial.map_add, Polynomial.map_mul, Polynomial.map_C, Polynomial.map_pow, Polynomial.map_X, hQ', ← hlead,
      Polynomial.eraseLead_add_C_mul_X_pow]

include σ in

theorem jqNModC_not_mem_adjoin_of_not_mem_adjoin (p : ℕ) [hp : Fact (Nat.Prime p)]
    (h : jqNModC K p ∉ IntermediateField.adjoin K ({jqModC K} : Set (LaurentSeries K))) :
    jqNModC K' p ∉ IntermediateField.adjoin K' ({jqModC K'} : Set (LaurentSeries K')) := by
  intro hmem
  have hpoly : ∃ P : Polynomial K', Polynomial.aeval (jqModC K') P = jqNModC K' p := by
    by_contra hcon
    exact ModularCurve.jqNModC_prime_not_mem_adjoin_of_forall_aeval_ne p (fun P hP => hcon ⟨P, hP⟩) hmem
  obtain ⟨P, hP⟩ := hpoly
  obtain ⟨Q, hQ⟩ := exists_map_eq_of_aeval_eq_coeffMap σ P ⟨jqNModC K p, by rw [coeffMap_jqNModC_eq, hP]⟩
  apply h
  have hinj : Function.Injective (coeffMap σ) := ModularCurve.coeffMap_injective σ.injective
  have hval : Polynomial.aeval (jqModC K) Q = jqNModC K p := by
    apply hinj
    rw [coeffMap_aeval_jqModC_eq, hQ, hP, coeffMap_jqNModC_eq]
  have h3 : Polynomial.aeval (jqModC K) Q
      = algebraMap (IntermediateField.adjoin K ({jqModC K} : Set (LaurentSeries K))) (LaurentSeries K)
          (Polynomial.aeval (jA K) Q) :=
    Polynomial.aeval_algebraMap_apply (LaurentSeries K) (jA K) Q
  rw [← hval, h3]
  exact (Polynomial.aeval (jA K) Q).2

theorem coeffMap_mem_adjoin {x : LaurentSeries K}
    (hx : x ∈ IntermediateField.adjoin K ({jqModC K} : Set (LaurentSeries K))) :
    coeffMap σ x ∈ IntermediateField.adjoin K' ({jqModC K'} : Set (LaurentSeries K')) := by
  let E : IntermediateField K (LaurentSeries K) :=
    { (IntermediateField.adjoin K' ({jqModC K'} : Set (LaurentSeries K'))).toSubfield.comap (coeffMap σ) with
      algebraMap_mem' := fun c => by
        show coeffMap σ (algebraMap K (LaurentSeries K) c)
          ∈ IntermediateField.adjoin K' ({jqModC K'} : Set (LaurentSeries K'))
        rw [coeffMap_algebraMap_eq]
        exact (IntermediateField.adjoin K' _).algebraMap_mem (σ c) }
  have hle : IntermediateField.adjoin K ({jqModC K} : Set (LaurentSeries K)) ≤ E := by
    rw [IntermediateField.adjoin_le_iff]
    rintro _ rfl
    show coeffMap σ (jqModC K) ∈ IntermediateField.adjoin K' ({jqModC K'} : Set (LaurentSeries K'))
    rw [coeffMap_jqModC_eq]
    exact IntermediateField.subset_adjoin K' _ rfl
  exact hle hx

def tauAdjoin : (IntermediateField.adjoin K ({jqModC K} : Set (LaurentSeries K)))
    →+* (IntermediateField.adjoin K' ({jqModC K'} : Set (LaurentSeries K'))) where
  toFun x := ⟨coeffMap σ (x : LaurentSeries K), coeffMap_mem_adjoin σ x.2⟩
  map_one' := Subtype.ext (by simp)
  map_mul' _ _ := Subtype.ext (by simp)
  map_zero' := Subtype.ext (by simp)
  map_add' _ _ := Subtype.ext (by simp)

theorem tauAdjoin_jA : tauAdjoin σ (jA K) = jA K' :=
  Subtype.ext (coeffMap_jqModC_eq σ)

include σ in

theorem finrank_adjoin_jqNModC_eq_of_map (d : ℕ) [NeZero d] (data : ModularPolynomialData d)
    (htight : Module.finrank (IntermediateField.adjoin K' ({jqModC K'} : Set (LaurentSeries K')))
        (IntermediateField.adjoin (IntermediateField.adjoin K' ({jqModC K'} : Set (LaurentSeries K')))
          ({jqNModC K' d} : Set (LaurentSeries K'))) = dedekindPsi d) :
    Module.finrank (IntermediateField.adjoin K ({jqModC K} : Set (LaurentSeries K)))
        (IntermediateField.adjoin (IntermediateField.adjoin K ({jqModC K} : Set (LaurentSeries K)))
          ({jqNModC K d} : Set (LaurentSeries K))) = dedekindPsi d := by
  have hint' : IsIntegral (IntermediateField.adjoin K' ({jqModC K'} : Set (LaurentSeries K'))) (jqNModC K' d) :=
    ModularCurve.isIntegral_jqNModC_of_modularPolynomialData K' data
  have hmin' : (minpoly (IntermediateField.adjoin K' ({jqModC K'} : Set (LaurentSeries K'))) (jqNModC K' d)).natDegree
      = dedekindPsi d := by
    rw [← IntermediateField.adjoin.finrank hint']
    exact htight
  have hΦ' : phiAtSeed data (jA K')
      = minpoly (IntermediateField.adjoin K' ({jqModC K'} : Set (LaurentSeries K'))) (jqNModC K' d) :=
    Polynomial.eq_of_monic_of_dvd_of_natDegree_le (minpoly.monic hint') (phiAtSeed_monic data _)
      (minpoly.dvd _ _ (aeval_jqNModC_phiAtSeed_jA K' d data))
      (le_of_eq ((phiAtSeed_natDegree data _).trans hmin'.symm))
  have hirr' : Irreducible (phiAtSeed data (jA K')) := by
    rw [hΦ']
    exact minpoly.irreducible hint'
  have hmapΦ : (phiAtSeed data (jA K)).map (tauAdjoin σ) = phiAtSeed data (jA K') := by
    rw [phiAtSeed_map, tauAdjoin_jA]
  have hirr : Irreducible (phiAtSeed data (jA K)) := by
    refine Polynomial.Monic.irreducible_of_irreducible_map (tauAdjoin σ) _ (phiAtSeed_monic data _) ?_
    rw [hmapΦ]
    exact hirr'
  have hint : IsIntegral (IntermediateField.adjoin K ({jqModC K} : Set (LaurentSeries K))) (jqNModC K d) :=
    ModularCurve.isIntegral_jqNModC_of_modularPolynomialData K data
  have hmin : phiAtSeed data (jA K)
      = minpoly (IntermediateField.adjoin K ({jqModC K} : Set (LaurentSeries K))) (jqNModC K d) :=
    minpoly.eq_of_irreducible_of_monic hirr (aeval_jqNModC_phiAtSeed_jA K d data) (phiAtSeed_monic data _)
  rw [IntermediateField.adjoin.finrank hint, ← hmin, phiAtSeed_natDegree]

end Transport
p2m_reactivate "P2MW.S_ModularCurve_finrank_adjoin_jqNModC_eq_dedekindPsi_of_socket.ModularCurve P2MW.S_ModularCurve_finrank_adjoin_jqNModC_eq_dedekindPsi_of_socket.ModularCurve.W1"

theorem natCast_ne_zero_of_socket (d : ℕ) [NeZero d]
    (hbase : ∀ (p : ℕ) [Fact (Nat.Prime p)], p ∣ d →
      jqNModC K p ∉ IntermediateField.adjoin K ({jqModC K} : Set (LaurentSeries K))) :
    (d : K) ≠ 0 := by
  intro hd
  have hdvd : ringChar K ∣ d := ringChar.dvd hd
  have h0 : ringChar K ≠ 0 := fun h => NeZero.ne d (Nat.eq_zero_of_zero_dvd (h ▸ hdvd))
  haveI : Fact (Nat.Prime (ringChar K)) := ⟨CharP.char_prime_of_ne_zero K h0⟩
  have hfrob : jqNModC K (ringChar K) = jqModC K ^ ringChar K :=
    ModularCurve.qExpand_jqModC_eq_pow_unconditional K

  have hmem : jqModC K ^ ringChar K ∈ IntermediateField.adjoin K ({jqModC K} : Set (LaurentSeries K)) :=
    (IntermediateField.adjoin K ({jqModC K} : Set (LaurentSeries K))).pow_mem (IntermediateField.subset_adjoin K _ rfl)
      (ringChar K)
  rw [← hfrob] at hmem
  exact hbase (ringChar K) hdvd hmem

end ModularCurve.W1
p2m_reactivate "P2MW.S_ModularCurve_finrank_adjoin_jqNModC_eq_dedekindPsi_of_socket.ModularCurve P2MW.S_ModularCurve_finrank_adjoin_jqNModC_eq_dedekindPsi_of_socket.ModularCurve.W1"
p2m_reactivate "P2MW.S_ModularCurve_finrank_adjoin_jqNModC_eq_dedekindPsi_of_socket.ModularCurve P2MW.S_ModularCurve_finrank_adjoin_jqNModC_eq_dedekindPsi_of_socket.ModularCurve.W1"

namespace ModularCurve p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_qExpand dedekindPsi ModularPolynomialData coeffMap coeffMap_coeff coeffMap_single algebraMap_laurentSeries_eq_single qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand EvalSymm jqModC jqNModC jqNModC_one map_jqModC coeffMap_qExpand coeff_jqModC_neg_one order_jqModC coeff_jqModC_pow_of_lt coeff_jqModC_pow_self coeffMap_injective qExpand_jqModC_eq_pow_unconditional exists_phiIrreducible isIntegral_jqNModC_of_modularPolynomialData jqNModC_prime_not_mem_adjoin_of_forall_aeval_ne jqNModC_prime_not_mem_adjoin_of_charZero package_of_socket" end ModularCurve
p2m_open_scoped "ModularCurve" in
open ModularCurve.W1 in
private theorem ModularCurve.jqNModC_prime_not_mem_adjoin_of_ringHom {K K' : Type*} [Field K] [Field K'] (σ : K →+* K') (p : ℕ) [hp : Fact (Nat.Prime p)] (h : jqNModC K p ∉ IntermediateField.adjoin K ({jqModC K} : Set (LaurentSeries K))) : jqNModC K' p ∉ IntermediateField.adjoin K' ({jqModC K'} : Set (LaurentSeries K')) :=
  jqNModC_not_mem_adjoin_of_not_mem_adjoin σ p h

p2m_open_scoped "ModularCurve" in
open ModularCurve.W1 in
private theorem ModularCurve.finrank_adjoin_jqNModC_eq_dedekindPsi_of_socket {K : Type*} [Field K] (d : ℕ) [NeZero d] (hbase : ∀ (p : ℕ) [Fact (Nat.Prime p)], p ∣ d → jqNModC K p ∉ IntermediateField.adjoin K ({jqModC K} : Set (LaurentSeries K))) : Module.finrank (IntermediateField.adjoin K ({jqModC K} : Set (LaurentSeries K))) (IntermediateField.adjoin (IntermediateField.adjoin K ({jqModC K} : Set (LaurentSeries K))) ({jqNModC K d} : Set (LaurentSeries K))) = dedekindPsi d := by
  have hd : (d : K) ≠ 0 := natCast_ne_zero_of_socket d hbase
  haveI : NeZero ((d : ℕ) : K) := ⟨hd⟩
  obtain ⟨z, hz⟩ := HasEnoughRootsOfUnity.exists_primitiveRoot (AlgebraicClosure K) d
  have hzu : IsUnit z := hz.isUnit (NeZero.ne d)
  have hζ : IsPrimitiveRoot ((hzu.unit : (AlgebraicClosure K)ˣ) : AlgebraicClosure K) d := by
    rw [IsUnit.unit_spec]
    exact hz
  have hbase' : ∀ (p : ℕ) [Fact (Nat.Prime p)], p ∣ d → jqNModC (AlgebraicClosure K) p ∉
      IntermediateField.adjoin (AlgebraicClosure K) ({jqModC (AlgebraicClosure K)} : Set (LaurentSeries (AlgebraicClosure K))) :=
    fun (p : ℕ) [Fact (Nat.Prime p)] hp =>
      jqNModC_not_mem_adjoin_of_not_mem_adjoin (algebraMap K (AlgebraicClosure K)) p (hbase p hp)
  have htight' := (ModularCurve.package_of_socket d _ hζ hbase' d dvd_rfl).1
  obtain ⟨data, -⟩ := ModularCurve.exists_phiIrreducible d
  exact finrank_adjoin_jqNModC_eq_of_map (algebraMap K (AlgebraicClosure K)) d data htight'

p2m_open_scoped "ModularCurve" in
private theorem ModularCurve.finrank_adjoin_jqNModC_eq_dedekindPsi_of_charZero {K : Type*} [Field K] [CharZero K] (d : ℕ) [NeZero d] : Module.finrank (IntermediateField.adjoin K ({jqModC K} : Set (LaurentSeries K))) (IntermediateField.adjoin (IntermediateField.adjoin K ({jqModC K} : Set (LaurentSeries K))) ({jqNModC K d} : Set (LaurentSeries K))) = dedekindPsi d :=
  ModularCurve.finrank_adjoin_jqNModC_eq_dedekindPsi_of_socket d
    fun (p : ℕ) [Fact (Nat.Prime p)] _ => ModularCurve.jqNModC_prime_not_mem_adjoin_of_charZero p

p2m_open_scoped "ModularCurve" in
private theorem ModularCurve.finrank_adjoin_jqNModC_sq_eq_of_socket {K : Type*} [Field K] (p : ℕ) [hp : Fact (Nat.Prime p)] (hbase : jqNModC K p ∉ IntermediateField.adjoin K ({jqModC K} : Set (LaurentSeries K))) : Module.finrank (IntermediateField.adjoin K ({jqModC K} : Set (LaurentSeries K))) (IntermediateField.adjoin (IntermediateField.adjoin K ({jqModC K} : Set (LaurentSeries K))) ({jqNModC K (p * p)} : Set (LaurentSeries K))) = dedekindPsi (p * p) :=
  ModularCurve.finrank_adjoin_jqNModC_eq_dedekindPsi_of_socket (p * p) fun (q : ℕ) [hq : Fact (Nat.Prime q)] hqd => by
    have hqp : q = p :=
      (Nat.prime_dvd_prime_iff_eq hq.out hp.out).mp (((Nat.Prime.dvd_mul hq.out).mp hqd).elim id id)
    subst hqp
    exact hbase

p2m_open_scoped "ModularCurve" in
private theorem ModularCurve.finrank_adjoin_jqNModC_sq_mul_prime_eq_of_socket {K : Type*} [Field K] (p ℓ : ℕ) [hp : Fact (Nat.Prime p)] [hl : Fact (Nat.Prime ℓ)] (hbase : jqNModC K p ∉ IntermediateField.adjoin K ({jqModC K} : Set (LaurentSeries K))) (hbaseℓ : jqNModC K ℓ ∉ IntermediateField.adjoin K ({jqModC K} : Set (LaurentSeries K))) : Module.finrank (IntermediateField.adjoin K ({jqModC K} : Set (LaurentSeries K))) (IntermediateField.adjoin (IntermediateField.adjoin K ({jqModC K} : Set (LaurentSeries K))) ({jqNModC K (p * p * ℓ)} : Set (LaurentSeries K))) = dedekindPsi (p * p * ℓ) :=
  ModularCurve.finrank_adjoin_jqNModC_eq_dedekindPsi_of_socket (p * p * ℓ) fun (q : ℕ) [hq : Fact (Nat.Prime q)] hqd => by
    rcases (Nat.Prime.dvd_mul hq.out).mp hqd with hqpp | hql
    · have hqp : q = p :=
        (Nat.prime_dvd_prime_iff_eq hq.out hp.out).mp (((Nat.Prime.dvd_mul hq.out).mp hqpp).elim id id)
      subst hqp
      exact hbase
    · have hql' : q = ℓ := (Nat.prime_dvd_prime_iff_eq hq.out hl.out).mp hql
      subst hql'
      exact hbaseℓ

end
p2m_reactivate "P2MW.S_ModularCurve_finrank_adjoin_jqNModC_eq_dedekindPsi_of_socket.ModularCurve P2MW.S_ModularCurve_finrank_adjoin_jqNModC_eq_dedekindPsi_of_socket.ModularCurve.W1"

open _root_.ModularCurve _root_.P2MW.S_ModularCurve_finrank_adjoin_jqNModC_eq_dedekindPsi_of_socket.ModularCurve ModularCurve.PhiGen in

theorem solution {K : Type*} [Field K] (d : ℕ) [NeZero d] (hbase : ∀ (p : ℕ) [Fact (Nat.Prime p)], p ∣ d → jqNModC K p ∉ IntermediateField.adjoin K ({jqModC K} : Set (LaurentSeries K))) : Module.finrank (IntermediateField.adjoin K ({jqModC K} : Set (LaurentSeries K))) (IntermediateField.adjoin (IntermediateField.adjoin K ({jqModC K} : Set (LaurentSeries K))) ({jqNModC K d} : Set (LaurentSeries K))) = dedekindPsi d :=
  ModularCurve.finrank_adjoin_jqNModC_eq_dedekindPsi_of_socket d hbase

