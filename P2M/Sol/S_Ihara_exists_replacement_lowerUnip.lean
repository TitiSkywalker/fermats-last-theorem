module
public import Definitions.Def_IharaMennickeCarrier
public import Mathlib.GroupTheory.Archimedean
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Ihara_exists_replacement_lowerUnip

set_option Elab.async false
set_option Elab.async true
set_option autoImplicit false

set_option autoImplicit false

namespace Ihara
p2m_export "Ihara" "mennickeA mennickeA_coe mennickeA_pow_coe slAwayReduction principalCongruenceAway mem_principalCongruenceAway_iff qInv natCast_q_mul_qInv qInv_mul_natCast_q mennickeU mennickeU_coe ZAway q_mul_invSelf invSelf_mul_q slToAway coe_slToAway zAwayToZMod zAwayToZMod_algebraMap"
p2m_open "Ihara"

open Subgroup Matrix
open scoped MatrixGroups

noncomputable section

variable (q : ℕ)

def lowerUnip (x : ZAway q) : SL(2, ZAway q) :=
  ⟨!![1, 0; x, 1], by rw [Matrix.det_fin_two_of]; ring⟩

@[scoped simp]
theorem lowerUnip_coe (x : ZAway q) :
    ((lowerUnip q x : SL(2, ZAway q)) : Matrix (Fin 2) (Fin 2) (ZAway q)) =
      !![1, 0; x, 1] := rfl

def upperUnip (y : ZAway q) : SL(2, ZAway q) :=
  ⟨!![1, y; 0, 1], by rw [Matrix.det_fin_two_of]; ring⟩

@[scoped simp]
theorem upperUnip_coe (y : ZAway q) :
    ((upperUnip q y : SL(2, ZAway q)) : Matrix (Fin 2) (Fin 2) (ZAway q)) =
      !![1, y; 0, 1] := rfl

theorem lowerUnip_zero : lowerUnip q 0 = 1 := by
  apply Subtype.ext
  rw [lowerUnip_coe, Matrix.SpecialLinearGroup.coe_one, Matrix.one_fin_two]

theorem lowerUnip_mul (x y : ZAway q) :
    lowerUnip q x * lowerUnip q y = lowerUnip q (x + y) := by
  apply Subtype.ext
  rw [Matrix.SpecialLinearGroup.coe_mul, lowerUnip_coe, lowerUnip_coe, lowerUnip_coe,
    Matrix.mul_fin_two]
  ext i j; fin_cases i <;> fin_cases j <;> simp

theorem lowerUnip_inv (x : ZAway q) : (lowerUnip q x)⁻¹ = lowerUnip q (-x) := by
  apply inv_eq_of_mul_eq_one_right
  rw [lowerUnip_mul, add_neg_cancel, lowerUnip_zero]

def mennickeB : SL(2, ℤ) :=
  ⟨!![0, 1; -1, 0], by norm_num [Matrix.det_fin_two_of]⟩

@[scoped simp]
theorem mennickeB_coe :
    ((mennickeB : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ) = !![0, 1; -1, 0] := rfl

theorem mennickeU_inv_coe :
    (((mennickeU q)⁻¹ : SL(2, ZAway q)) : Matrix (Fin 2) (Fin 2) (ZAway q)) =
      !![qInv q, 0; 0, ((q : ℕ) : ZAway q)] := by
  rw [Matrix.SpecialLinearGroup.SL2_inv_expl (mennickeU q)]
  ext i j; fin_cases i <;> fin_cases j <;> simp

theorem natCast_q_pow_mul_qInv_pow (k : ℕ) :
    ((q : ℕ) : ZAway q) ^ k * qInv q ^ k = 1 := by
  rw [← mul_pow, natCast_q_mul_qInv, one_pow]

theorem qInv_pow_mul_natCast_q_pow (k : ℕ) :
    qInv q ^ k * ((q : ℕ) : ZAway q) ^ k = 1 := by
  rw [← mul_pow, qInv_mul_natCast_q, one_pow]

theorem qInv_pow_mul_mul_qInv_pow (k : ℕ) (x : ZAway q) :
    qInv q ^ k * x * qInv q ^ k = x * qInv q ^ (2 * k) := by
  rw [two_mul, pow_add]; ring

theorem mennickeU_pow_coe (k : ℕ) :
    ((mennickeU q ^ k : SL(2, ZAway q)) : Matrix (Fin 2) (Fin 2) (ZAway q)) =
      !![((q : ℕ) : ZAway q) ^ k, 0; 0, qInv q ^ k] := by
  induction k with
  | zero =>
    simp only [pow_zero, Matrix.SpecialLinearGroup.coe_one, Matrix.one_fin_two]
  | succ k ih =>
    rw [pow_succ, Matrix.SpecialLinearGroup.coe_mul, ih, mennickeU_coe,
      Matrix.mul_fin_two]
    ext i j; fin_cases i <;> fin_cases j <;> simp [pow_succ]

theorem mennickeU_pow_inv_coe (k : ℕ) :
    (((mennickeU q ^ k)⁻¹ : SL(2, ZAway q)) : Matrix (Fin 2) (Fin 2) (ZAway q)) =
      !![qInv q ^ k, 0; 0, ((q : ℕ) : ZAway q) ^ k] := by
  rw [← inv_pow]
  induction k with
  | zero =>
    simp only [pow_zero, Matrix.SpecialLinearGroup.coe_one, Matrix.one_fin_two]
  | succ k ih =>
    rw [pow_succ, Matrix.SpecialLinearGroup.coe_mul, ih, mennickeU_inv_coe,
      Matrix.mul_fin_two]
    ext i j; fin_cases i <;> fin_cases j <;> simp [pow_succ]

theorem mennickeU_pow_conj_lowerUnip (k : ℕ) (x : ZAway q) :
    mennickeU q ^ k * lowerUnip q x * (mennickeU q ^ k)⁻¹ =
      lowerUnip q (x * qInv q ^ (2 * k)) := by
  apply Subtype.ext
  simp only [Matrix.SpecialLinearGroup.coe_mul, mennickeU_pow_coe, mennickeU_pow_inv_coe,
    lowerUnip_coe, Matrix.mul_fin_two]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [natCast_q_pow_mul_qInv_pow q, qInv_pow_mul_natCast_q_pow q,
      qInv_pow_mul_mul_qInv_pow q]

theorem algebraMap_natCast_q_mul_qInv :
    algebraMap ℤ (ZAway q) ((q : ℕ) : ℤ) * qInv q = 1 := by
  have h : algebraMap ℤ (ZAway q) ((q : ℕ) : ℤ) = ((q : ℕ) : ZAway q) := by
    push_cast; ring
  rw [h, natCast_q_mul_qInv]

theorem exists_eq_algebraMap_mul_invSelf_pow_even (x : ZAway q) :
    ∃ (a : ℤ) (k : ℕ), x = algebraMap ℤ (ZAway q) a * qInv q ^ (2 * k) := by
  obtain ⟨n, a, ha⟩ := IsLocalization.Away.surj (S := ZAway q) ((q : ℕ) : ℤ) x
  replace ha : x * algebraMap ℤ (ZAway q) ((q : ℕ) : ℤ) ^ n = algebraMap ℤ (ZAway q) a :=
    ha
  have hx : x = algebraMap ℤ (ZAway q) a * qInv q ^ n := by
    have h1 : x * (algebraMap ℤ (ZAway q) ((q : ℕ) : ℤ) ^ n * qInv q ^ n) =
        algebraMap ℤ (ZAway q) a * qInv q ^ n := by rw [← mul_assoc, ha]
    rwa [← mul_pow, algebraMap_natCast_q_mul_qInv, one_pow, mul_one] at h1
  obtain ⟨k, hk | hk⟩ := Nat.even_or_odd' n
  · exact ⟨a, k, by rw [hx, hk]⟩
  · refine ⟨a * ((q : ℕ) : ℤ), k + 1, ?_⟩
    rw [hx, hk, map_mul, show 2 * (k + 1) = (2 * k + 1) + 1 by ring, pow_succ]
    calc algebraMap ℤ (ZAway q) a * qInv q ^ (2 * k + 1)
        = algebraMap ℤ (ZAway q) a * (algebraMap ℤ (ZAway q) ((q : ℕ) : ℤ) * qInv q) *
            qInv q ^ (2 * k + 1) := by rw [algebraMap_natCast_q_mul_qInv, mul_one]
      _ = algebraMap ℤ (ZAway q) a * algebraMap ℤ (ZAway q) ((q : ℕ) : ℤ) *
            (qInv q ^ (2 * k + 1) * qInv q) := by ring

theorem slToAway_mennickeA_pow_eq_lowerUnip (k : ℕ) :
    (slToAway q mennickeA) ^ k = lowerUnip q ((k : ℕ) : ZAway q) := by
  apply Subtype.ext
  rw [← map_pow, coe_slToAway, mennickeA_pow_coe, lowerUnip_coe]
  ext i j; fin_cases i <;> fin_cases j <;> simp

theorem slToAway_mennickeA_zpow_eq_lowerUnip (a : ℤ) :
    (slToAway q mennickeA) ^ a = lowerUnip q (algebraMap ℤ (ZAway q) a) := by
  obtain ⟨n, rfl | rfl⟩ := Int.eq_nat_or_neg a
  · rw [zpow_natCast, slToAway_mennickeA_pow_eq_lowerUnip]
    congr 1; push_cast; ring
  · rw [zpow_neg, zpow_natCast, slToAway_mennickeA_pow_eq_lowerUnip, lowerUnip_inv]
    congr 1; push_cast; ring

end

end Ihara
p2m_reactivate "P2MW.S_Ihara_exists_replacement_lowerUnip.Ihara"

namespace Ihara
p2m_export "Ihara" "mennickeA mennickeA_coe mennickeA_pow_coe slAwayReduction principalCongruenceAway mem_principalCongruenceAway_iff qInv natCast_q_mul_qInv qInv_mul_natCast_q mennickeU mennickeU_coe ZAway q_mul_invSelf invSelf_mul_q slToAway coe_slToAway zAwayToZMod zAwayToZMod_algebraMap"
p2m_open "Ihara"

open scoped MatrixGroups

section ScalarHelpers

variable (q : ℕ)

end ScalarHelpers
p2m_reactivate "P2MW.S_Ihara_exists_replacement_lowerUnip.Ihara"

section ArithHelpers

end ArithHelpers
p2m_reactivate "P2MW.S_Ihara_exists_replacement_lowerUnip.Ihara"

end Ihara
p2m_reactivate "P2MW.S_Ihara_exists_replacement_lowerUnip.Ihara"

namespace Ihara
p2m_export "Ihara" "mennickeA mennickeA_coe mennickeA_pow_coe slAwayReduction principalCongruenceAway mem_principalCongruenceAway_iff qInv natCast_q_mul_qInv qInv_mul_natCast_q mennickeU mennickeU_coe ZAway q_mul_invSelf invSelf_mul_q slToAway coe_slToAway zAwayToZMod zAwayToZMod_algebraMap"
p2m_open "Ihara"

open Subgroup Matrix

open scoped MatrixGroups

open scoped commutatorElement

noncomputable section

section QInvConj

variable (q : ℕ)

end QInvConj
p2m_reactivate "P2MW.S_Ihara_exists_replacement_lowerUnip.Ihara"

section KernelCharacterization

variable (q m : ℕ)

theorem mem_principalCongruenceAway_iff_entries (hmq : Nat.Coprime m q)
    (X : SL(2, ZAway q)) :
    X ∈ principalCongruenceAway m q hmq ↔
      (zAwayToZMod m q hmq ((X : Matrix (Fin 2) (Fin 2) (ZAway q)) 0 0) = 1 ∧
       zAwayToZMod m q hmq ((X : Matrix (Fin 2) (Fin 2) (ZAway q)) 0 1) = 0 ∧
       zAwayToZMod m q hmq ((X : Matrix (Fin 2) (Fin 2) (ZAway q)) 1 0) = 0 ∧
       zAwayToZMod m q hmq ((X : Matrix (Fin 2) (Fin 2) (ZAway q)) 1 1) = 1) := by
  have hcoe : ((slAwayReduction m q hmq X : SL(2, ZMod m)) :
      Matrix (Fin 2) (Fin 2) (ZMod m)) =
      ((X : Matrix (Fin 2) (Fin 2) (ZAway q))).map (zAwayToZMod m q hmq) := rfl
  rw [mem_principalCongruenceAway_iff]
  constructor
  · intro h
    have h' : ((X : Matrix (Fin 2) (Fin 2) (ZAway q))).map (zAwayToZMod m q hmq) =
        (1 : Matrix (Fin 2) (Fin 2) (ZMod m)) := by
      rw [← hcoe, h, Matrix.SpecialLinearGroup.coe_one]
    refine ⟨?_, ?_, ?_, ?_⟩
    · have h00 := congrFun (congrFun h' 0) 0
      simpa [Matrix.map_apply] using h00
    · have h01 := congrFun (congrFun h' 0) 1
      simpa [Matrix.map_apply] using h01
    · have h10 := congrFun (congrFun h' 1) 0
      simpa [Matrix.map_apply] using h10
    · have h11 := congrFun (congrFun h' 1) 1
      simpa [Matrix.map_apply] using h11
  · rintro ⟨h00, h01, h10, h11⟩
    apply Subtype.ext
    show ((X : Matrix (Fin 2) (Fin 2) (ZAway q))).map (zAwayToZMod m q hmq) =
      ((1 : SL(2, ZMod m)) : Matrix (Fin 2) (Fin 2) (ZMod m))
    rw [Matrix.SpecialLinearGroup.coe_one]
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [h00, h01, h10, h11]

end KernelCharacterization
p2m_reactivate "P2MW.S_Ihara_exists_replacement_lowerUnip.Ihara"

section RelativeUnipotents

variable (q m : ℕ)

theorem lowerUnip_natCast_mul_mem_normalClosure (w : ZAway q) :
    lowerUnip q ((m : ZAway q) * w) ∈
      Subgroup.normalClosure ({(slToAway q mennickeA) ^ m} : Set SL(2, ZAway q)) := by
  obtain ⟨j, k, hjk⟩ := exists_eq_algebraMap_mul_invSelf_pow_even q w
  have hmw : (m : ZAway q) * w = algebraMap ℤ (ZAway q) ((m : ℤ) * j) * qInv q ^ (2 * k) := by
    rw [hjk, map_mul, map_natCast]
    ring
  have hkey : lowerUnip q ((m : ZAway q) * w) =
      mennickeU q ^ k * (slToAway q mennickeA) ^ ((m : ℤ) * j) *
        (mennickeU q ^ k)⁻¹ := by
    rw [slToAway_mennickeA_zpow_eq_lowerUnip q ((m : ℤ) * j),
      mennickeU_pow_conj_lowerUnip q k, hmw]
  rw [hkey]
  refine Subgroup.normalClosure_normal.conj_mem _ ?_ (mennickeU q ^ k)
  rw [zpow_mul, zpow_natCast]
  exact zpow_mem (Subgroup.subset_normalClosure (Set.mem_singleton _)) j

theorem lowerUnip_natCast_mul_mem_principalCongruenceAway (hmq : Nat.Coprime m q)
    (w : ZAway q) :
    lowerUnip q ((m : ZAway q) * w) ∈ principalCongruenceAway m q hmq := by
  rw [mem_principalCongruenceAway_iff_entries q m hmq]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> rw [lowerUnip_coe] <;> simp

end RelativeUnipotents
p2m_reactivate "P2MW.S_Ihara_exists_replacement_lowerUnip.Ihara"

section EntryLemmas

variable (q : ℕ)

theorem mul_lowerUnip_coe (X : SL(2, ZAway q)) (w : ZAway q) :
    ((X * lowerUnip q w : SL(2, ZAway q)) : Matrix (Fin 2) (Fin 2) (ZAway q)) =
      !![(X : Matrix (Fin 2) (Fin 2) (ZAway q)) 0 0 +
           (X : Matrix (Fin 2) (Fin 2) (ZAway q)) 0 1 * w,
         (X : Matrix (Fin 2) (Fin 2) (ZAway q)) 0 1;
         (X : Matrix (Fin 2) (Fin 2) (ZAway q)) 1 0 +
           (X : Matrix (Fin 2) (Fin 2) (ZAway q)) 1 1 * w,
         (X : Matrix (Fin 2) (Fin 2) (ZAway q)) 1 1] := by
  obtain ⟨a, b, c, d, habcd⟩ : ∃ a b c d,
      (X : Matrix (Fin 2) (Fin 2) (ZAway q)) = !![a, b; c, d] :=
    ⟨_, _, _, _, Matrix.eta_fin_two _⟩
  rw [Matrix.SpecialLinearGroup.coe_mul, lowerUnip_coe, habcd, Matrix.mul_fin_two]
  ext i j
  fin_cases i <;> fin_cases j <;> simp

end EntryLemmas
p2m_reactivate "P2MW.S_Ihara_exists_replacement_lowerUnip.Ihara"

section FirstRowLemma

variable (q m : ℕ)

end FirstRowLemma
p2m_reactivate "P2MW.S_Ihara_exists_replacement_lowerUnip.Ihara"

section CommutingExponents

variable (q m : ℕ)

theorem exists_replacement_lowerUnip_impl [NeZero q] (hmq : Nat.Coprime m q) (X : SL(2, ZAway q))
    (hX : X ∈ principalCongruenceAway m q hmq)
    (A B : ℤ) (u u' v' : ZAway q) (hu'v' : u' * v' = 1)
    (hα : (X : Matrix (Fin 2) (Fin 2) (ZAway q)) 0 0 = algebraMap ℤ (ZAway q) A * u)
    (hβ : (X : Matrix (Fin 2) (Fin 2) (ZAway q)) 0 1 = algebraMap ℤ (ZAway q) B * u') (k : ℤ) :
    ∃ X' : SL(2, ZAway q), X' ∈ principalCongruenceAway m q hmq ∧
      QuotientGroup.mk' (Subgroup.normalClosure
        ({(slToAway q mennickeA) ^ m} : Set SL(2, ZAway q))) X' =
        QuotientGroup.mk' (Subgroup.normalClosure
          ({(slToAway q mennickeA) ^ m} : Set SL(2, ZAway q))) X ∧
      (X' : Matrix (Fin 2) (Fin 2) (ZAway q)) 0 0 =
        algebraMap ℤ (ZAway q) (A + B * (m : ℤ) * k) * u ∧
      (X' : Matrix (Fin 2) (Fin 2) (ZAway q)) 0 1 =
        (X : Matrix (Fin 2) (Fin 2) (ZAway q)) 0 1 := by
  refine ⟨X * lowerUnip q ((m : ZAway q) * (algebraMap ℤ (ZAway q) k * u * v')), ?_, ?_, ?_, ?_⟩
  · exact mul_mem hX (lowerUnip_natCast_mul_mem_principalCongruenceAway q m hmq _)
  · rw [map_mul]
    have h1 : QuotientGroup.mk' (Subgroup.normalClosure
        ({(slToAway q mennickeA) ^ m} : Set SL(2, ZAway q)))
        (lowerUnip q ((m : ZAway q) * (algebraMap ℤ (ZAway q) k * u * v'))) = 1 := by
      rw [← MonoidHom.mem_ker, QuotientGroup.ker_mk']
      exact lowerUnip_natCast_mul_mem_normalClosure q m _
    rw [h1, mul_one]
  · rw [mul_lowerUnip_coe]
    simp only [Matrix.cons_val_zero,
      Matrix.empty_val', Matrix.cons_val_fin_one, Matrix.of_apply]
    rw [hα, hβ, map_add, map_mul, map_mul, map_natCast]
    linear_combination (algebraMap ℤ (ZAway q) B * (m : ZAway q) * algebraMap ℤ (ZAway q) k * u) * hu'v'
  · rw [mul_lowerUnip_coe]
    simp

end CommutingExponents
p2m_reactivate "P2MW.S_Ihara_exists_replacement_lowerUnip.Ihara"

end
p2m_reactivate "P2MW.S_Ihara_exists_replacement_lowerUnip.Ihara"

end Ihara
p2m_reactivate "P2MW.S_Ihara_exists_replacement_lowerUnip.Ihara"

open scoped MatrixGroups commutatorElement in
open _root_.Ihara _root_.P2MW.S_Ihara_exists_replacement_lowerUnip.Ihara in
theorem solution (q m : ℕ) [NeZero q] (hmq : Nat.Coprime m q) (X : SL(2, ZAway q))
    (hX : X ∈ principalCongruenceAway m q hmq)
    (A B : ℤ) (u u' v' : ZAway q) (hu'v' : u' * v' = 1)
    (hα : (X : Matrix (Fin 2) (Fin 2) (ZAway q)) 0 0 = algebraMap ℤ (ZAway q) A * u)
    (hβ : (X : Matrix (Fin 2) (Fin 2) (ZAway q)) 0 1 = algebraMap ℤ (ZAway q) B * u') (k : ℤ) :
    ∃ X' : SL(2, ZAway q), X' ∈ principalCongruenceAway m q hmq ∧
      QuotientGroup.mk' (Subgroup.normalClosure
        ({(slToAway q mennickeA) ^ m} : Set SL(2, ZAway q))) X' =
        QuotientGroup.mk' (Subgroup.normalClosure
          ({(slToAway q mennickeA) ^ m} : Set SL(2, ZAway q))) X ∧
      (X' : Matrix (Fin 2) (Fin 2) (ZAway q)) 0 0 =
        algebraMap ℤ (ZAway q) (A + B * (m : ℤ) * k) * u ∧
      (X' : Matrix (Fin 2) (Fin 2) (ZAway q)) 0 1 =
        (X : Matrix (Fin 2) (Fin 2) (ZAway q)) 0 1 :=
  Ihara.exists_replacement_lowerUnip_impl q m hmq X hX A B u u' v' hu'v' hα hβ k

