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
public import Theorems.Thm_ModularCurve_PhiGen_splits_prime_at_slot_of_isPrimitiveRoot
public import Theorems.Thm_Polynomial_mem_range_of_unique_common_root
public import Theorems.Thm_ModularCurve_dedekindPsi_prime_pow
public import Theorems.Thm_ModularCurve_dedekindPsi_mul_of_coprime
public import Theorems.Thm_ModularCurve_relfinrank_fullC_mul_prime_pow
public import Theorems.Thm_ModularCurve_jqNModC_prime_not_mem_fullC
public import Theorems.Thm_ModularCurve_jqNModC_mem_modularFunctionFieldC_mul_prime
public import Mathlib.Data.Nat.Factorization.Basic
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_package_of_socket
attribute [-simp] ModularForm.val_heckeDiagMatrix ModularForm.heckeU_zero ModularForm.heckeU_zero_left ModularForm.heckeT_zero ModularForm.val_heckeMatrix ModularForm.heckeMatrix_zero ModularForm.heckeT_zero_left ModularForm.heckeDiagMatrix_zero ModularForm.val_upperTriangularGL

set_option autoImplicit false

noncomputable section

p2m_open "ModularCurve P2MW.S_ModularCurve_package_of_socket.ModularCurve ModularCurve.PhiGen"

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_injective qExpand_one_apply qExpand_qExpand dedekindPsi dedekindPsi_one ModularPolynomialData coeffMap coeffMap_coeff qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand EvalSymm jqModC jqNModC jqNModC_one map_jqModC modularFunctionFieldC jqModC_mem jqNModC_mem coeffMap_qExpand coeff_jqModC_neg_one order_jqModC PhiGen.splits_prime_at_slot_of_isPrimitiveRoot exists_phiIrreducible_evalSymm dedekindPsi_prime_pow dedekindPsi_mul_of_coprime relfinrank_fullC_mul_prime_pow jqNModC_prime_not_mem_fullC jqNModC_mem_modularFunctionFieldC_mul_prime"
namespace W1
p2m_open "ModularCurve"

variable {K : Type*} [Field K]

end ModularCurve.W1

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_injective qExpand_one_apply qExpand_qExpand dedekindPsi dedekindPsi_one ModularPolynomialData coeffMap coeffMap_coeff qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand EvalSymm jqModC jqNModC jqNModC_one map_jqModC modularFunctionFieldC jqModC_mem jqNModC_mem coeffMap_qExpand coeff_jqModC_neg_one order_jqModC PhiGen.splits_prime_at_slot_of_isPrimitiveRoot exists_phiIrreducible_evalSymm dedekindPsi_prime_pow dedekindPsi_mul_of_coprime relfinrank_fullC_mul_prime_pow jqNModC_prime_not_mem_fullC jqNModC_mem_modularFunctionFieldC_mul_prime"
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
p2m_reactivate "P2MW.S_ModularCurve_package_of_socket.ModularCurve P2MW.S_ModularCurve_package_of_socket.ModularCurve.W1"
p2m_reactivate "P2MW.S_ModularCurve_package_of_socket.ModularCurve"

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_injective qExpand_one_apply qExpand_qExpand dedekindPsi dedekindPsi_one ModularPolynomialData coeffMap coeffMap_coeff qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand EvalSymm jqModC jqNModC jqNModC_one map_jqModC modularFunctionFieldC jqModC_mem jqNModC_mem coeffMap_qExpand coeff_jqModC_neg_one order_jqModC PhiGen.splits_prime_at_slot_of_isPrimitiveRoot exists_phiIrreducible_evalSymm dedekindPsi_prime_pow dedekindPsi_mul_of_coprime relfinrank_fullC_mul_prime_pow jqNModC_prime_not_mem_fullC jqNModC_mem_modularFunctionFieldC_mul_prime"
namespace W1
p2m_open "ModularCurve"

end ModularCurve.W1
p2m_reactivate "P2MW.S_ModularCurve_package_of_socket.ModularCurve P2MW.S_ModularCurve_package_of_socket.ModularCurve.W1"
p2m_reactivate "P2MW.S_ModularCurve_package_of_socket.ModularCurve P2MW.S_ModularCurve_package_of_socket.ModularCurve.W1"

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_injective qExpand_one_apply qExpand_qExpand dedekindPsi dedekindPsi_one ModularPolynomialData coeffMap coeffMap_coeff qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand EvalSymm jqModC jqNModC jqNModC_one map_jqModC modularFunctionFieldC jqModC_mem jqNModC_mem coeffMap_qExpand coeff_jqModC_neg_one order_jqModC PhiGen.splits_prime_at_slot_of_isPrimitiveRoot exists_phiIrreducible_evalSymm dedekindPsi_prime_pow dedekindPsi_mul_of_coprime relfinrank_fullC_mul_prime_pow jqNModC_prime_not_mem_fullC jqNModC_mem_modularFunctionFieldC_mul_prime"
namespace W1
p2m_open "ModularCurve"

variable {K : Type*} [Field K]

private theorem prod_form_ne_zero (ζ : Kˣ) (p : ℕ) [NeZero p] (e : ℕ) [NeZero e] (u : Kˣ) :
    (Polynomial.X - Polynomial.C (qExpand K (p * (p * e)) (qTwist (u ^ (p * p)) (jqModC K)))) *
        ∏ b ∈ Finset.range p,
          (Polynomial.X - Polynomial.C (qExpand K e (qTwist (u * ζ ^ b) (jqModC K)))) ≠ 0 :=
  mul_ne_zero (Polynomial.X_sub_C_ne_zero _)
    (Polynomial.monic_prod_of_monic _ _ fun _ _ => Polynomial.monic_X_sub_C _).ne_zero

end ModularCurve.W1
p2m_reactivate "P2MW.S_ModularCurve_package_of_socket.ModularCurve P2MW.S_ModularCurve_package_of_socket.ModularCurve.W1"
p2m_reactivate "P2MW.S_ModularCurve_package_of_socket.ModularCurve P2MW.S_ModularCurve_package_of_socket.ModularCurve.W1"

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_injective qExpand_one_apply qExpand_qExpand dedekindPsi dedekindPsi_one ModularPolynomialData coeffMap coeffMap_coeff qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand EvalSymm jqModC jqNModC jqNModC_one map_jqModC modularFunctionFieldC jqModC_mem jqNModC_mem coeffMap_qExpand coeff_jqModC_neg_one order_jqModC PhiGen.splits_prime_at_slot_of_isPrimitiveRoot exists_phiIrreducible_evalSymm dedekindPsi_prime_pow dedekindPsi_mul_of_coprime relfinrank_fullC_mul_prime_pow jqNModC_prime_not_mem_fullC jqNModC_mem_modularFunctionFieldC_mul_prime"
namespace W1
p2m_open "ModularCurve"

variable {K : Type*} [Field K]

def divSet (K : Type*) [Field K] (L : ℕ) : Set (LaurentSeries K) :=
  {x : LaurentSeries K | ∃ (d' : ℕ) (_ : NeZero d'), d' ∣ L ∧ x = jqNModC K d'}

def fullC (K : Type*) [Field K] (L : ℕ) : IntermediateField K (LaurentSeries K) :=
  IntermediateField.adjoin K (divSet K L)

theorem jqNModC_mem_divSet {d L : ℕ} [NeZero d] (hd : d ∣ L) : jqNModC K d ∈ divSet K L :=
  ⟨d, inferInstance, hd, rfl⟩

theorem divSet_mono {L L' : ℕ} (h : L ∣ L') : divSet K L ⊆ divSet K L' := by
  rintro x ⟨d, hd0, hdL, rfl⟩
  exact ⟨d, hd0, hdL.trans h, rfl⟩

theorem jqNModC_mem_fullC {d L : ℕ} [NeZero d] (hd : d ∣ L) : jqNModC K d ∈ fullC K L :=
  IntermediateField.subset_adjoin K _ (jqNModC_mem_divSet hd)

theorem jqModC_mem_fullC (L : ℕ) : jqModC K ∈ fullC K L := by
  have h := jqNModC_mem_fullC (K := K) (d := 1) (one_dvd L)
  rwa [jqNModC_one] at h

theorem fullC_mono {L L' : ℕ} (h : L ∣ L') : fullC K L ≤ fullC K L' :=
  IntermediateField.adjoin.mono K _ _ (divSet_mono h)

theorem fullC_le_iff {L : ℕ} {F : IntermediateField K (LaurentSeries K)} :
    fullC K L ≤ F ↔ ∀ (d : ℕ) [NeZero d], d ∣ L → jqNModC K d ∈ F := by
  rw [fullC, IntermediateField.adjoin_le_iff]
  constructor
  · intro h d _ hd
    exact h (jqNModC_mem_divSet hd)
  · rintro h x ⟨d, hd0, hdL, rfl⟩
    exact h d hdL

def qExpandₐK (K : Type*) [Field K] (n : ℕ) [NeZero n] : LaurentSeries K →ₐ[K] LaurentSeries K where
  __ := qExpand K n
  commutes' c := by
    show qExpand K n (algebraMap K (LaurentSeries K) c) = algebraMap K (LaurentSeries K) c
    rw [HahnSeries.algebraMap_apply']
    simp

@[scoped simp] theorem qExpandₐK_apply (n : ℕ) [NeZero n] (f : LaurentSeries K) : qExpandₐK K n f = qExpand K n f := rfl

theorem mem_adjoin_of_mem {E : IntermediateField K (LaurentSeries K)} {x : LaurentSeries K} (hx : x ∈ E)
    (T : Set (LaurentSeries K)) : x ∈ IntermediateField.adjoin E T :=
  (IntermediateField.adjoin E T).algebraMap_mem ⟨x, hx⟩

theorem relfinrank_adjoin_insert (T : Set (LaurentSeries K)) (α : LaurentSeries K) :
    IntermediateField.relfinrank (IntermediateField.adjoin K T) (IntermediateField.adjoin K (insert α T))
      = Module.finrank (IntermediateField.adjoin K T)
          (IntermediateField.adjoin (IntermediateField.adjoin K T) ({α} : Set (LaurentSeries K))) := by
  have h : IntermediateField.adjoin K T ≤ IntermediateField.adjoin K (insert α T) :=
    IntermediateField.adjoin.mono _ _ _ (Set.subset_insert α T)
  have hEq : IntermediateField.adjoin (IntermediateField.adjoin K T) (insert α T)
      = IntermediateField.adjoin (IntermediateField.adjoin K T) ({α} : Set (LaurentSeries K)) := by
    refine le_antisymm ?_ ?_
    · rw [IntermediateField.adjoin_le_iff]
      rintro x (rfl | hxT)
      · exact IntermediateField.subset_adjoin _ _ rfl
      · exact mem_adjoin_of_mem (IntermediateField.subset_adjoin K T hxT) _
    · exact IntermediateField.adjoin.mono _ _ _ (Set.singleton_subset_iff.mpr (Set.mem_insert α T))
  rw [IntermediateField.relfinrank_eq_finrank_of_le h, IntermediateField.extendScalars_adjoin h, hEq]

section packetBounds

variable {F : IntermediateField K (LaurentSeries K)} {p : ℕ} [NeZero p]

end packetBounds
p2m_reactivate "P2MW.S_ModularCurve_package_of_socket.ModularCurve P2MW.S_ModularCurve_package_of_socket.ModularCurve.W1"

end ModularCurve.W1
p2m_reactivate "P2MW.S_ModularCurve_package_of_socket.ModularCurve P2MW.S_ModularCurve_package_of_socket.ModularCurve.W1"
p2m_reactivate "P2MW.S_ModularCurve_package_of_socket.ModularCurve P2MW.S_ModularCurve_package_of_socket.ModularCurve.W1"

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_injective qExpand_one_apply qExpand_qExpand dedekindPsi dedekindPsi_one ModularPolynomialData coeffMap coeffMap_coeff qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand EvalSymm jqModC jqNModC jqNModC_one map_jqModC modularFunctionFieldC jqModC_mem jqNModC_mem coeffMap_qExpand coeff_jqModC_neg_one order_jqModC PhiGen.splits_prime_at_slot_of_isPrimitiveRoot exists_phiIrreducible_evalSymm dedekindPsi_prime_pow dedekindPsi_mul_of_coprime relfinrank_fullC_mul_prime_pow jqNModC_prime_not_mem_fullC jqNModC_mem_modularFunctionFieldC_mul_prime"
namespace W1
p2m_open "ModularCurve"

variable {K : Type*} [Field K]

abbrev Pkg (K : Type*) [Field K] (M : ℕ) : Prop :=
  ∀ d : ℕ, d ∣ M → ∀ [NeZero d],
    Module.finrank (IntermediateField.adjoin K ({jqModC K} : Set (LaurentSeries K)))
        (IntermediateField.adjoin (IntermediateField.adjoin K ({jqModC K} : Set (LaurentSeries K)))
          ({jqNModC K d} : Set (LaurentSeries K))) = dedekindPsi d
      ∧ modularFunctionFieldC K d = IntermediateField.adjoin K
          {x : LaurentSeries K | ∃ (d' : ℕ) (_ : NeZero d'), d' ∣ d ∧ x = jqNModC K d'}

private theorem mffC_congr {n m : ℕ} [NeZero n] [NeZero m] (h : n = m) :
    modularFunctionFieldC K n = modularFunctionFieldC K m := by
  subst h; rfl

private theorem fullC_congr' {n m : ℕ} (h : n = m) : fullC K n = fullC K m := by
  subst h; rfl

private theorem adjoin_jqModC_le_fullC (M : ℕ) :
    IntermediateField.adjoin K ({jqModC K} : Set (LaurentSeries K)) ≤ fullC K M :=
  IntermediateField.adjoin_le_iff.mpr (Set.singleton_subset_iff.mpr (jqModC_mem_fullC M))

private theorem fullC_one : fullC K 1 = IntermediateField.adjoin K ({jqModC K} : Set (LaurentSeries K)) := by
  refine le_antisymm ?_ (adjoin_jqModC_le_fullC 1)
  rw [fullC_le_iff]
  intro e _ he
  rw [Nat.dvd_one] at he
  subst he
  rw [jqNModC_one]
  exact IntermediateField.subset_adjoin K _ rfl

theorem tight_iff_relfinrank_fullC (m : ℕ) [NeZero m] (hgen : modularFunctionFieldC K m = fullC K m) :
    (Module.finrank (IntermediateField.adjoin K ({jqModC K} : Set (LaurentSeries K)))
        (IntermediateField.adjoin (IntermediateField.adjoin K ({jqModC K} : Set (LaurentSeries K)))
          ({jqNModC K m} : Set (LaurentSeries K))) = dedekindPsi m)
      ↔ IntermediateField.relfinrank (IntermediateField.adjoin K ({jqModC K} : Set (LaurentSeries K))) (fullC K m)
          = dedekindPsi m := by
  rw [← hgen, modularFunctionFieldC, Set.pair_comm, relfinrank_adjoin_insert]

theorem mffC_eq_fullC_of_steps (d : ℕ) [NeZero d]
    (hstep : ∀ (M : ℕ) [NeZero M] (q : ℕ), q.Prime → M * q = d → jqNModC K M ∈ modularFunctionFieldC K d)
    (hgen' : ∀ (M : ℕ) [NeZero M] (q : ℕ), q.Prime → M * q = d → modularFunctionFieldC K M = fullC K M) :
    modularFunctionFieldC K d = fullC K d := by
  refine le_antisymm ?_ ?_
  · rw [modularFunctionFieldC, IntermediateField.adjoin_le_iff]
    rintro _ (rfl | rfl)
    · exact jqModC_mem_fullC d
    · exact jqNModC_mem_fullC dvd_rfl
  · rw [fullC_le_iff]
    intro e _ heD
    rcases eq_or_ne e d with rfl | hne
    · exact jqNModC_mem K _
    · obtain ⟨m, hm⟩ := heD
      have hm1 : m ≠ 1 := fun h1 => hne (by rw [hm, h1, Nat.mul_one])
      have hm0 : m ≠ 0 := fun h0 => NeZero.ne d (by rw [hm, h0, Nat.mul_zero])
      have hq : m.minFac.Prime := Nat.minFac_prime hm1
      obtain ⟨m', hm'⟩ := (Nat.minFac_dvd m : m.minFac ∣ m)
      have hm'0 : m' ≠ 0 := fun h0 => hm0 (by rw [hm', h0, Nat.mul_zero])
      haveI : NeZero (e * m') := ⟨Nat.mul_ne_zero (NeZero.ne e) hm'0⟩
      have hprod : e * m' * m.minFac = d := by
        rw [Nat.mul_assoc, Nat.mul_comm m' m.minFac, ← hm', ← hm]
      have hmemM : jqNModC K (e * m') ∈ modularFunctionFieldC K d := hstep (e * m') m.minFac hq hprod
      have hfull : modularFunctionFieldC K (e * m') = fullC K (e * m') := hgen' (e * m') m.minFac hq hprod
      have hle : modularFunctionFieldC K (e * m') ≤ modularFunctionFieldC K d := by
        rw [modularFunctionFieldC, IntermediateField.adjoin_le_iff]
        rintro _ (rfl | rfl)
        · exact jqModC_mem K d
        · exact hmemM
      refine hle ?_
      rw [hfull]
      exact jqNModC_mem_fullC (dvd_mul_right e m')

theorem relfinrank_fullC_prime_pow_tower (M : ℕ) [NeZero M] (p : ℕ) [hp : Fact (Nat.Prime p)] (a : ℕ) (hpM : ¬ p ∣ M)
    (ξ : Kˣ) (hξ : IsPrimitiveRoot (ξ : K) (M * p ^ (a + 1))) (hnm : jqNModC K p ∉ fullC K M) :
    IntermediateField.relfinrank (fullC K M) (fullC K (M * p ^ (a + 1))) = (p + 1) * p ^ a := by
  have hstep : ∀ i, i ≤ a →
      IntermediateField.relfinrank (fullC K (M * p ^ i)) (fullC K (M * p ^ (i + 1))) = if i = 0 then p + 1 else p := by
    intro i
    induction i with
    | zero =>
      intro _
      have hξ0 : IsPrimitiveRoot ((ξ ^ (M * p ^ (a + 1) / (M * p ^ (0 + 1))) : Kˣ) : K) (M * p ^ (0 + 1)) :=
        isPrimitiveRoot_pow_div hξ (mul_dvd_mul_left M (pow_dvd_pow p (by omega)))
      have h := ModularCurve.relfinrank_fullC_mul_prime_pow M p 0 hpM _ hξ0
        (fun b hb => absurd hb (Nat.succ_ne_zero b).symm) (fun _ => hnm)
      exact h
    | succ i ihi =>
      intro hi
      have hξi : IsPrimitiveRoot ((ξ ^ (M * p ^ (a + 1) / (M * p ^ (i + 1 + 1))) : Kˣ) : K) (M * p ^ (i + 1 + 1)) :=
        isPrimitiveRoot_pow_div hξ (mul_dvd_mul_left M (pow_dvd_pow p (by omega)))
      have h := ModularCurve.relfinrank_fullC_mul_prime_pow M p (i + 1) hpM _ hξi
        (fun b hb => by
          obtain rfl : b = i := by omega
          exact ihi (by omega))
        (fun h0 => absurd h0 (Nat.succ_ne_zero i))
      exact h
  have hprod : ∀ i, i ≤ a →
      IntermediateField.relfinrank (fullC K M) (fullC K (M * p ^ (i + 1))) = (p + 1) * p ^ i := by
    intro i
    induction i with
    | zero =>
      intro _
      have h0 := hstep 0 (Nat.zero_le a)
      rw [if_pos rfl, fullC_congr' (show M * p ^ 0 = M by rw [pow_zero, Nat.mul_one])] at h0
      rw [h0, pow_zero, Nat.mul_one]
    | succ i ihi =>
      intro hi
      have h1 := hstep (i + 1) hi
      rw [if_neg (Nat.succ_ne_zero i)] at h1
      have hle1 : fullC K M ≤ fullC K (M * p ^ (i + 1)) := fullC_mono (Dvd.intro _ rfl)
      have hle2 : fullC K (M * p ^ (i + 1)) ≤ fullC K (M * p ^ (i + 1 + 1)) :=
        fullC_mono (mul_dvd_mul_left M (pow_dvd_pow p (Nat.le_succ _)))
      rw [← IntermediateField.relfinrank_mul_relfinrank hle1 hle2, ihi (Nat.le_of_succ_le hi), h1, pow_succ,
        Nat.mul_assoc]
  exact hprod a le_rfl

theorem pkg_of_socket (L : ℕ) [NeZero L] (ζ : Kˣ) (hζ : IsPrimitiveRoot (ζ : K) L)
    (hbase : ∀ (p : ℕ) [Fact (Nat.Prime p)], p ∣ L →
      jqNModC K p ∉ IntermediateField.adjoin K ({jqModC K} : Set (LaurentSeries K)))
    (hKG1 : ∀ (M : ℕ) [NeZero M] (q : ℕ) [Fact (Nat.Prime q)] (ξ : Kˣ), IsPrimitiveRoot (ξ : K) (M * q) → Pkg K M →
      jqNModC K M ∈ modularFunctionFieldC K (M * q)) :
    Pkg K L := by
  intro d
  induction d using Nat.strong_induction_on with
  | _ d ih =>
    intro hdL hd0
    have hLpos : 0 < L := Nat.pos_of_ne_zero (NeZero.ne L)

    have pkg_lt : ∀ m : ℕ, m < d → m ∣ L → Pkg K m := fun m hm hmL e he _ =>
      ih e (lt_of_le_of_lt (Nat.le_of_dvd (Nat.pos_of_dvd_of_pos hmL hLpos) he) hm) (he.trans hmL)
    have hζd : IsPrimitiveRoot ((ζ ^ (L / d) : Kˣ) : K) d := isPrimitiveRoot_pow_div hζ hdL

    have hgen : modularFunctionFieldC K d = fullC K d := by
      refine mffC_eq_fullC_of_steps d ?_ ?_
      · intro M _ q hq hMq
        haveI : Fact (Nat.Prime q) := ⟨hq⟩
        have hMd : M < d := by
          rw [← hMq]
          exact lt_mul_of_one_lt_right (Nat.pos_of_ne_zero (NeZero.ne M)) hq.one_lt
        have hML : M ∣ L := (Dvd.intro q hMq).trans hdL
        have hξ : IsPrimitiveRoot ((ζ ^ (L / d) : Kˣ) : K) (M * q) := by
          rw [hMq]
          exact hζd
        have h := hKG1 M q _ hξ (pkg_lt M hMd hML)
        rwa [mffC_congr hMq] at h
      · intro M _ q hq hMq
        have hMd : M < d := by
          rw [← hMq]
          exact lt_mul_of_one_lt_right (Nat.pos_of_ne_zero (NeZero.ne M)) hq.one_lt
        have hML : M ∣ L := (Dvd.intro q hMq).trans hdL
        exact (pkg_lt M hMd hML M dvd_rfl).2

    refine ⟨?_, hgen⟩
    rw [tight_iff_relfinrank_fullC d hgen]
    rcases eq_or_ne d 1 with rfl | hd1
    · rw [fullC_one, IntermediateField.relfinrank_self, dedekindPsi_one]
    · obtain ⟨p, hp, hpd⟩ : ∃ p : ℕ, p.Prime ∧ p ∣ d := ⟨d.minFac, Nat.minFac_prime hd1, Nat.minFac_dvd d⟩
      haveI : Fact (Nat.Prime p) := ⟨hp⟩
      obtain ⟨e, M, hpM, hdeM⟩ := Nat.exists_eq_pow_mul_and_not_dvd (NeZero.ne d) p hp.ne_one
      have hM0 : M ≠ 0 := fun h0 => NeZero.ne d (by rw [hdeM, h0, Nat.mul_zero])
      haveI : NeZero M := ⟨hM0⟩
      obtain ⟨a, rfl⟩ : ∃ a, e = a + 1 := by
        rcases e with _ | a
        · exfalso
          rw [pow_zero, one_mul] at hdeM
          exact hpM (hdeM ▸ hpd)
        · exact ⟨a, rfl⟩
      have hd' : d = M * p ^ (a + 1) := by rw [hdeM, Nat.mul_comm]
      subst hd'
      have hMd : M < M * p ^ (a + 1) :=
        lt_mul_of_one_lt_right (Nat.pos_of_ne_zero hM0) (Nat.one_lt_pow (Nat.succ_ne_zero a) hp.one_lt)
      have hML : M ∣ L := (Dvd.intro (p ^ (a + 1)) rfl).trans hdL
      have pkgM : Pkg K M := pkg_lt M hMd hML
      obtain ⟨htM, hgM⟩ := pkgM M dvd_rfl
      have hpL : p ∣ L := hpd.trans hdL
      have hξp : IsPrimitiveRoot (((ζ ^ (L / (M * p ^ (a + 1)))) ^ (M * p ^ (a + 1) / (M * p)) : Kˣ) : K) (M * p) :=
        isPrimitiveRoot_pow_div hζd (mul_dvd_mul_left M (dvd_pow_self p (Nat.succ_ne_zero a)))
      have hnm : jqNModC K p ∉ fullC K M :=
        ModularCurve.jqNModC_prime_not_mem_fullC M p hpM _ hξp pkgM (hbase p hpL)
      have htower := relfinrank_fullC_prime_pow_tower M p a hpM _ hζd hnm
      have hM : IntermediateField.relfinrank (IntermediateField.adjoin K ({jqModC K} : Set (LaurentSeries K))) (fullC K M)
          = dedekindPsi M :=
        (tight_iff_relfinrank_fullC M hgM).mp htM
      have hcop : Nat.Coprime M (p ^ (a + 1)) :=
        Nat.Coprime.pow_right _ ((Nat.Prime.coprime_iff_not_dvd hp).mpr hpM).symm
      rw [← IntermediateField.relfinrank_mul_relfinrank (adjoin_jqModC_le_fullC M) (fullC_mono (Dvd.intro (p ^ (a + 1)) rfl)), htower,
        hM, ModularCurve.dedekindPsi_mul_of_coprime M (p ^ (a + 1)) hcop,
        ModularCurve.dedekindPsi_prime_pow p (a + 1) hp (Nat.succ_ne_zero a), Nat.add_sub_cancel]
      ring

end ModularCurve.W1
p2m_reactivate "P2MW.S_ModularCurve_package_of_socket.ModularCurve P2MW.S_ModularCurve_package_of_socket.ModularCurve.W1"
p2m_reactivate "P2MW.S_ModularCurve_package_of_socket.ModularCurve P2MW.S_ModularCurve_package_of_socket.ModularCurve.W1"

namespace ModularCurve p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_injective qExpand_one_apply qExpand_qExpand dedekindPsi dedekindPsi_one ModularPolynomialData coeffMap coeffMap_coeff qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand EvalSymm jqModC jqNModC jqNModC_one map_jqModC modularFunctionFieldC jqModC_mem jqNModC_mem coeffMap_qExpand coeff_jqModC_neg_one order_jqModC PhiGen.splits_prime_at_slot_of_isPrimitiveRoot exists_phiIrreducible_evalSymm dedekindPsi_prime_pow dedekindPsi_mul_of_coprime relfinrank_fullC_mul_prime_pow jqNModC_prime_not_mem_fullC jqNModC_mem_modularFunctionFieldC_mul_prime" end ModularCurve
p2m_open_scoped "ModularCurve" in
open ModularCurve.W1 in
private theorem ModularCurve.package_of_socket {K : Type*} [Field K] (M : ℕ) [NeZero M] (ζ : Kˣ) (hζ : IsPrimitiveRoot (ζ : K) M)
    (hbase : ∀ (p : ℕ) [Fact (Nat.Prime p)], p ∣ M →
      jqNModC K p ∉ IntermediateField.adjoin K ({jqModC K} : Set (LaurentSeries K))) :
    ∀ d : ℕ, d ∣ M → ∀ [NeZero d],
      Module.finrank (IntermediateField.adjoin K ({jqModC K} : Set (LaurentSeries K)))
          (IntermediateField.adjoin (IntermediateField.adjoin K ({jqModC K} : Set (LaurentSeries K)))
            ({jqNModC K d} : Set (LaurentSeries K))) = dedekindPsi d
        ∧ modularFunctionFieldC K d = IntermediateField.adjoin K
            {x : LaurentSeries K | ∃ (d' : ℕ) (_ : NeZero d'), d' ∣ d ∧ x = jqNModC K d'} :=
  pkg_of_socket M ζ hζ hbase fun (M' : ℕ) [NeZero M'] (q : ℕ) [Fact (Nat.Prime q)] (ξ : Kˣ) hξ hall =>
    ModularCurve.jqNModC_mem_modularFunctionFieldC_mul_prime M' q ξ hξ hall

end
p2m_reactivate "P2MW.S_ModularCurve_package_of_socket.ModularCurve P2MW.S_ModularCurve_package_of_socket.ModularCurve.W1"

open _root_.ModularCurve _root_.P2MW.S_ModularCurve_package_of_socket.ModularCurve ModularCurve.PhiGen in

theorem solution {K : Type*} [Field K] (M : ℕ) [NeZero M] (ζ : Kˣ) (hζ : IsPrimitiveRoot (ζ : K) M)
    (hbase : ∀ (p : ℕ) [Fact (Nat.Prime p)], p ∣ M →
      jqNModC K p ∉ IntermediateField.adjoin K ({jqModC K} : Set (LaurentSeries K))) :
    ∀ d : ℕ, d ∣ M → ∀ [NeZero d],
      Module.finrank (IntermediateField.adjoin K ({jqModC K} : Set (LaurentSeries K)))
          (IntermediateField.adjoin (IntermediateField.adjoin K ({jqModC K} : Set (LaurentSeries K)))
            ({jqNModC K d} : Set (LaurentSeries K))) = dedekindPsi d
        ∧ modularFunctionFieldC K d = IntermediateField.adjoin K
            {x : LaurentSeries K | ∃ (d' : ℕ) (_ : NeZero d'), d' ∣ d ∧ x = jqNModC K d'} :=
  ModularCurve.package_of_socket M ζ hζ hbase

