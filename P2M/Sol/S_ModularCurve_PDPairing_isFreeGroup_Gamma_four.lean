module

public import Definitions.Def_ModularCurve_PDPairing
public import Mathlib.GroupTheory.Schreier
public import Mathlib.Tactic.FieldSimp
public import Mathlib.LinearAlgebra.Matrix.FixedDetMatrices
public import Mathlib.Tactic.Abel
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.Algebra.Ring.Int.Parity
public import Mathlib.Data.ZMod.QuotientGroup
public import Mathlib.Dynamics.PeriodicPts.Lemmas
public import Mathlib.RingTheory.Coprime.Lemmas
public import Mathlib.GroupTheory.CoprodI
public import Mathlib.GroupTheory.FreeGroup.IsFreeGroup
public import Mathlib.Data.ZMod.Basic
public import Mathlib.GroupTheory.Coset.Basic
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.Algebra.Group.Action.End
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.Algebra.Group.TypeTags.Hom
public import Mathlib.Tactic.Group
public import Mathlib.Data.Nat.Find
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import P2M.Util
public import Mathlib.NumberTheory.ModularForms.CongruenceSubgroups

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four

set_option autoImplicit false

open scoped MatrixGroups

section InlinedSAN123

set_option autoImplicit false

open Matrix Matrix.SpecialLinearGroup CongruenceSubgroup
open scoped MatrixGroups

noncomputable section

namespace ModularCurve
p2m_export "ModularCurve" "PDPairing.coresAdd PDPairing.conjUpperMat PDPairing.conjUpperMat_apply_10 PDPairing.conjLowerMat PDPairing.conjLowerMat_conjUpperMat PDPairing.dvd_entry0 PDPairing.iotaDeg0 PDPairing.iDeg0 PDPairing.Gamma_subgroupOf_le_range_iotaDeg0 PDPairing.iotaDeg0_injective PDPairing.pushChar0 PDPairing.jDeg0 PDPairing.Gamma0Upper PDPairing.mem_Gamma0Upper PDPairing.Gamma0HUpper PDPairing.dvd_of_mem_Gamma0HUpper PDPairing.conjL0 PDPairing.heckeT0 PDPairing.heckeT0_apply PDPairing.pairF PDPairing.pairD PDPairing.pairZFun PDPairing.pairZFun_swap PDPairing.pairZ PDPairing.pairZ_apply"
namespace Sanov
p2m_open "ModularCurve"

def sanovA : SL(2, ℤ) := ModularGroup.T ^ 2

def sanovB : SL(2, ℤ) := ⟨!![1, 0; 2, 1], by simp [Matrix.det_fin_two_of]⟩

@[scoped simp] theorem coe_sanovA : (↑sanovA : Matrix (Fin 2) (Fin 2) ℤ) = !![1, 2; 0, 1] := by
  have h := ModularGroup.coe_T_zpow (2 : ℤ)
  rw [zpow_two] at h
  simpa [sanovA, sq] using h

@[scoped simp] theorem coe_sanovB : (↑sanovB : Matrix (Fin 2) (Fin 2) ℤ) = !![1, 0; 2, 1] := rfl

def sanovSubgroup : Subgroup SL(2, ℤ) := Subgroup.closure {sanovA, sanovB}

open scoped Pointwise

theorem smul_apply_0 (m : SL(2, ℤ)) (v : Fin 2 → ℤ) :
    (m • v) 0 = (m : Matrix (Fin 2) (Fin 2) ℤ) 0 0 * v 0 + (m : Matrix (Fin 2) (Fin 2) ℤ) 0 1 * v 1 := by
  show ((m : Matrix (Fin 2) (Fin 2) ℤ) *ᵥ v) 0 = _
  simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two]

theorem smul_apply_1 (m : SL(2, ℤ)) (v : Fin 2 → ℤ) :
    (m • v) 1 = (m : Matrix (Fin 2) (Fin 2) ℤ) 1 0 * v 0 + (m : Matrix (Fin 2) (Fin 2) ℤ) 1 1 * v 1 := by
  show ((m : Matrix (Fin 2) (Fin 2) ℤ) *ᵥ v) 1 = _
  simp [Matrix.mulVec, dotProduct]

theorem coe_sanovA_zpow (n : ℤ) :
    (↑(sanovA ^ n) : Matrix (Fin 2) (Fin 2) ℤ) = !![1, 2 * n; 0, 1] := by
  induction n using Int.induction_on with
  | zero => simp [Matrix.one_fin_two]
  | succ k ih =>
    rw [zpow_add_one, SpecialLinearGroup.coe_mul, ih, coe_sanovA]
    simp only [Matrix.mul_fin_two]; ring_nf
  | pred k ih =>
    rw [zpow_sub_one, SpecialLinearGroup.coe_mul, ih]
    have hAinv : (↑(sanovA⁻¹) : Matrix (Fin 2) (Fin 2) ℤ) = !![1, -2; 0, 1] := by
      rw [SpecialLinearGroup.coe_inv, coe_sanovA, Matrix.adjugate_fin_two]; simp
    rw [hAinv]
    simp only [Matrix.mul_fin_two]; ring_nf

theorem coe_sanovB_zpow (n : ℤ) :
    (↑(sanovB ^ n) : Matrix (Fin 2) (Fin 2) ℤ) = !![1, 0; 2 * n, 1] := by
  induction n using Int.induction_on with
  | zero => simp [Matrix.one_fin_two]
  | succ k ih =>
    rw [zpow_add_one, SpecialLinearGroup.coe_mul, ih, coe_sanovB]
    simp only [Matrix.mul_fin_two]; ring_nf
  | pred k ih =>
    rw [zpow_sub_one, SpecialLinearGroup.coe_mul, ih]
    have hBinv : (↑(sanovB⁻¹) : Matrix (Fin 2) (Fin 2) ℤ) = !![1, 0; -2, 1] := by
      rw [SpecialLinearGroup.coe_inv, coe_sanovB, Matrix.adjugate_fin_two]; simp
    rw [hBinv]
    simp only [Matrix.mul_fin_two]; ring_nf

theorem sanovA_zpow_smul (n : ℤ) (v : Fin 2 → ℤ) :
    (sanovA ^ n • v) 0 = v 0 + 2 * n * v 1 ∧ (sanovA ^ n • v) 1 = v 1 := by
  refine ⟨?_, ?_⟩
  · rw [smul_apply_0, coe_sanovA_zpow]; simp
  · rw [smul_apply_1, coe_sanovA_zpow]; simp

theorem sanovB_zpow_smul (n : ℤ) (v : Fin 2 → ℤ) :
    (sanovB ^ n • v) 0 = v 0 ∧ (sanovB ^ n • v) 1 = 2 * n * v 0 + v 1 := by
  refine ⟨?_, ?_⟩
  · rw [smul_apply_0, coe_sanovB_zpow]; simp
  · rw [smul_apply_1, coe_sanovB_zpow]; simp

def sanovP : Set (Fin 2 → ℤ) := {v | |v 1| < |v 0|}

def sanovQ : Set (Fin 2 → ℤ) := {v | |v 0| < |v 1|}

theorem sanovP_nonempty : sanovP.Nonempty := ⟨![1, 0], by simp [sanovP]⟩
theorem sanovQ_nonempty : sanovQ.Nonempty := ⟨![0, 1], by simp [sanovQ]⟩

theorem disjoint_sanovP_sanovQ : Disjoint sanovP sanovQ := by
  rw [Set.disjoint_left]
  intro v hP hQ
  simp only [sanovP, Set.mem_setOf_eq] at hP hQ
  exact absurd (lt_trans hQ hP) (lt_irrefl _)

theorem sanovA_zpow_smul_sanovQ_subset (n : ℤ) (hn : n ≠ 0) :
    sanovA ^ n • sanovQ ⊆ sanovP := by
  rintro _ ⟨v, hv, rfl⟩
  simp only [sanovQ, Set.mem_setOf_eq] at hv
  simp only [sanovP, Set.mem_setOf_eq, (sanovA_zpow_smul n v).1, (sanovA_zpow_smul n v).2]
  have h1n : (1 : ℤ) ≤ |n| := Int.one_le_abs (by omega)
  have habs : |2 * n * v 1| = 2 * |n| * |v 1| := by
    rw [abs_mul, abs_mul]; norm_num
  have key : |2 * n * v 1| ≤ |v 0 + 2 * n * v 1| + |v 0| := by
    have h := abs_add_le (v 0 + 2 * n * v 1) (-(v 0))
    rw [show v 0 + 2 * n * v 1 + -v 0 = 2 * n * v 1 by ring, abs_neg] at h
    exact h
  calc |v 1| < 2 * |v 1| - |v 0| := by linarith
    _ ≤ 2 * |n| * |v 1| - |v 0| := by nlinarith [abs_nonneg (v 1)]
    _ = |2 * n * v 1| - |v 0| := by rw [habs]
    _ ≤ |v 0 + 2 * n * v 1| := by linarith

theorem sanovB_zpow_smul_sanovP_subset (n : ℤ) (hn : n ≠ 0) :
    sanovB ^ n • sanovP ⊆ sanovQ := by
  rintro _ ⟨v, hv, rfl⟩
  simp only [sanovP, Set.mem_setOf_eq] at hv
  simp only [sanovQ, Set.mem_setOf_eq, (sanovB_zpow_smul n v).1, (sanovB_zpow_smul n v).2]
  have h1n : (1 : ℤ) ≤ |n| := Int.one_le_abs (by omega)
  have habs : |2 * n * v 0| = 2 * |n| * |v 0| := by
    rw [abs_mul, abs_mul]; norm_num
  have key : |2 * n * v 0| ≤ |2 * n * v 0 + v 1| + |v 1| := by
    have h := abs_add_le (2 * n * v 0 + v 1) (-(v 1))
    rw [show 2 * n * v 0 + v 1 + -v 1 = 2 * n * v 0 by ring, abs_neg] at h
    exact h
  calc |v 0| < 2 * |v 0| - |v 1| := by linarith
    _ ≤ 2 * |n| * |v 0| - |v 1| := by nlinarith [abs_nonneg (v 0)]
    _ = |2 * n * v 0| - |v 1| := by rw [habs]
    _ ≤ |2 * n * v 0 + v 1| := by linarith

def sanovFactor (i : Fin 2) : FreeGroup Unit →* SL(2, ℤ) :=
  FreeGroup.lift fun _ => ![sanovA, sanovB] i

def sanovLift : Monoid.CoprodI (fun _ : Fin 2 => FreeGroup Unit) →* SL(2, ℤ) :=
  Monoid.CoprodI.lift sanovFactor

open Monoid in

theorem sanovLift_injective : Function.Injective sanovLift := by
  apply CoprodI.lift_injective_of_ping_pong sanovFactor ?_
    (![sanovP, sanovQ]) ?_ ?_ ?_
  ·
    right
    haveI : Infinite (FreeGroup Unit) :=
      FreeGroup.freeGroupUnitEquivInt.infinite_iff.mpr inferInstance
    refine ⟨0, le_trans ?_ (Cardinal.aleph0_le_mk _)⟩
    exact_mod_cast (Cardinal.natCast_lt_aleph0 (n := 3)).le
  ·
    intro i; fin_cases i
    · exact sanovP_nonempty
    · exact sanovQ_nonempty
  ·
    intro i j hij; fin_cases i <;> fin_cases j
    · exact absurd rfl hij
    · exact disjoint_sanovP_sanovQ
    · exact disjoint_sanovP_sanovQ.symm
    · exact absurd rfl hij
  ·
    intro i j hij h hh
    set n := FreeGroup.freeGroupUnitEquivInt h with hndef
    have hheq : h = FreeGroup.of () ^ n := by
      have := FreeGroup.freeGroupUnitEquivInt.symm_apply_apply h
      rw [← hndef] at this
      exact this.symm
    have hn : n ≠ 0 := fun h0 => hh (by rw [hheq, h0, zpow_zero])
    rw [hheq]
    have hfi : sanovFactor i (FreeGroup.of () ^ n) = (![sanovA, sanovB] i) ^ n := by
      simp [sanovFactor]
    rw [hfi]
    fin_cases i <;> fin_cases j <;> first | (exact absurd rfl hij) | skip
    · exact sanovA_zpow_smul_sanovQ_subset n hn
    · exact sanovB_zpow_smul_sanovP_subset n hn

theorem sanovSubgroup_eq_range : sanovSubgroup = sanovLift.range := by
  apply le_antisymm
  · exact Subgroup.closure_le _ |>.mpr (by
      rintro _ (rfl | rfl)
      · exact ⟨Monoid.CoprodI.of (FreeGroup.of () : FreeGroup Unit) (i := 0), by
          simp [sanovLift, sanovFactor]⟩
      · exact ⟨Monoid.CoprodI.of (FreeGroup.of () : FreeGroup Unit) (i := 1), by
          simp [sanovLift, sanovFactor]⟩)
  · rintro _ ⟨w, rfl⟩
    induction w using Monoid.CoprodI.induction_on with
    | one => simp
    | of i m =>
      rw [sanovLift, Monoid.CoprodI.lift_of]
      set n := FreeGroup.freeGroupUnitEquivInt m with hndef
      have hm : m = FreeGroup.of () ^ n := by
        rw [hndef]; exact (FreeGroup.freeGroupUnitEquivInt.symm_apply_apply m).symm
      have : sanovFactor i m = (![sanovA, sanovB] i) ^ n := by
        rw [hm]; simp [sanovFactor]
      rw [this]
      refine Subgroup.zpow_mem _ ?_ _
      fin_cases i
      · exact Subgroup.subset_closure (Or.inl rfl)
      · exact Subgroup.subset_closure (Or.inr rfl)
    | mul x y hx hy => simpa using sanovSubgroup.mul_mem hx hy

scoped instance sanov_isFreeGroup : IsFreeGroup ↥sanovSubgroup := by
  rw [sanovSubgroup_eq_range]
  exact IsFreeGroup.ofMulEquiv
    ((freeGroupEquivCoprodI (ι := Fin 2)).trans
      (MonoidHom.ofInjective sanovLift_injective))

theorem sanovA_mem_Gamma_two : sanovA ∈ Gamma 2 := by
  rw [Gamma_mem]; simp only [coe_sanovA]
  decide

theorem sanovB_mem_Gamma_two : sanovB ∈ Gamma 2 := by
  rw [Gamma_mem]; simp only [coe_sanovB]
  decide

theorem sanovSubgroup_le_Gamma_two : sanovSubgroup ≤ Gamma 2 :=
  Subgroup.closure_le _ |>.mpr (by
    rintro _ (rfl | rfl)
    · exact sanovA_mem_Gamma_two
    · exact sanovB_mem_Gamma_two)

theorem mem_sanov_of_coe_10_eq_zero {g : SL(2, ℤ)} (hg2 : g ∈ Gamma 2)
    (hg4 : ((g : Matrix (Fin 2) (Fin 2) ℤ) 0 0 : ZMod 4) = 1)
    (hc : (g : Matrix (Fin 2) (Fin 2) ℤ) 1 0 = 0) : g ∈ sanovSubgroup := by
  set a := (g : Matrix (Fin 2) (Fin 2) ℤ) 0 0 with ha
  set b := (g : Matrix (Fin 2) (Fin 2) ℤ) 0 1 with hb
  set d := (g : Matrix (Fin 2) (Fin 2) ℤ) 1 1 with hd

  have hdet : a * d = 1 := by
    have := g.det_coe
    rw [Matrix.det_fin_two, ← ha, ← hb, hc, ← hd] at this
    linarith
  have hau : a = 1 ∨ a = -1 := by
    rcases Int.isUnit_iff.mp ⟨⟨a, d, hdet, by linarith [hdet]⟩, rfl⟩ with h | h
    · left; exact h
    · right; exact h
  have ha1 : a = 1 := by
    rcases hau with h | h
    · exact h
    · exfalso; rw [h] at hg4; exact absurd hg4 (by decide)
  have hd1 : d = 1 := by rw [ha1, one_mul] at hdet; exact hdet
  have hb2 : (2 : ℤ) ∣ b := by
    have := (Gamma_mem.mp hg2).2.1
    rwa [← hb, ZMod.intCast_zmod_eq_zero_iff_dvd] at this
  obtain ⟨k, hk⟩ := hb2
  have hg_eq : g = sanovA ^ k := by
    apply Matrix.SpecialLinearGroup.ext
    intro i j
    rw [coe_sanovA_zpow]
    fin_cases i <;> fin_cases j <;> simp only [Matrix.cons_val',
      Matrix.cons_val_fin_one, Matrix.empty_val']
    · exact ha1
    · rw [show (2 * k : ℤ) = b from hk.symm]; rfl
    · exact hc
    · exact hd1
  rw [hg_eq]
  exact sanovSubgroup.zpow_mem (Subgroup.subset_closure (Or.inl rfl)) k

theorem sanovA_zpow_mul_entries (ε : ℤ) (g : SL(2, ℤ)) :
    ((sanovA ^ ε * g : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ) 0 0
      = (g : Matrix (Fin 2) (Fin 2) ℤ) 0 0 + 2 * ε * (g : Matrix (Fin 2) (Fin 2) ℤ) 1 0 ∧
    ((sanovA ^ ε * g : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ) 1 0
      = (g : Matrix (Fin 2) (Fin 2) ℤ) 1 0 := by
  refine ⟨?_, ?_⟩ <;>
  · simp only [SpecialLinearGroup.coe_mul, coe_sanovA_zpow, Matrix.mul_apply, Fin.sum_univ_two]
    simp

theorem sanovB_zpow_mul_entries (ε : ℤ) (g : SL(2, ℤ)) :
    ((sanovB ^ ε * g : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ) 0 0
      = (g : Matrix (Fin 2) (Fin 2) ℤ) 0 0 ∧
    ((sanovB ^ ε * g : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ) 1 0
      = 2 * ε * (g : Matrix (Fin 2) (Fin 2) ℤ) 0 0 + (g : Matrix (Fin 2) (Fin 2) ℤ) 1 0 := by
  refine ⟨?_, ?_⟩ <;>
  · simp only [SpecialLinearGroup.coe_mul, coe_sanovB_zpow, Matrix.mul_apply]
    simp

theorem exists_eps_abs_sub_lt {a c : ℤ} (hca : |c| < |a|) (hc : c ≠ 0) :
    ∃ ε : ℤ, (ε = 1 ∨ ε = -1) ∧ |a - 2 * ε * c| < |a| := by
  have ha : a ≠ 0 := by
    intro h; rw [h, abs_zero] at hca; exact absurd hca (not_lt_of_ge (abs_nonneg c))

  rcases lt_or_gt_of_ne ha with ha' | ha' <;> rcases lt_or_gt_of_ne hc with hc' | hc'
  · exact ⟨1, Or.inl rfl, by
      rw [abs_lt]; simp only [abs_of_neg ha', abs_of_neg hc'] at hca ⊢; omega⟩
  · exact ⟨-1, Or.inr rfl, by
      rw [abs_lt]; simp only [abs_of_neg ha', abs_of_pos hc'] at hca ⊢; omega⟩
  · exact ⟨-1, Or.inr rfl, by
      rw [abs_lt]; simp only [abs_of_pos ha', abs_of_neg hc'] at hca ⊢; omega⟩
  · exact ⟨1, Or.inl rfl, by
      rw [abs_lt]; simp only [abs_of_pos ha', abs_of_pos hc'] at hca ⊢; omega⟩

def sanovMeasure (g : SL(2, ℤ)) : ℕ :=
  (|(g : Matrix (Fin 2) (Fin 2) ℤ) 0 0| + |(g : Matrix (Fin 2) (Fin 2) ℤ) 1 0|).natAbs

theorem mem_sanov_of_coe_00_mod_four {g : SL(2, ℤ)} (hg2 : g ∈ Gamma 2)
    (hg4 : ((g : Matrix (Fin 2) (Fin 2) ℤ) 0 0 : ZMod 4) = 1) : g ∈ sanovSubgroup := by
  induction hN : sanovMeasure g using Nat.strong_induction_on generalizing g with
  | _ N IH =>
  subst hN
  set a := (g : Matrix (Fin 2) (Fin 2) ℤ) 0 0
  set c := (g : Matrix (Fin 2) (Fin 2) ℤ) 1 0
  by_cases hc0 : c = 0
  · exact mem_sanov_of_coe_10_eq_zero hg2 hg4 hc0
  have haodd : ¬ (2 : ℤ) ∣ a := by
    intro ⟨k, hk⟩
    have h1 : (a : ZMod 2) = 1 := (Gamma_mem.mp hg2).1
    rw [hk, Int.cast_mul] at h1
    have : ((2 : ℤ) : ZMod 2) = 0 := by decide
    rw [this, zero_mul] at h1; exact absurd h1 (by decide)
  have hcev : (2 : ℤ) ∣ c := by
    have := (Gamma_mem.mp hg2).2.2.1
    rwa [ZMod.intCast_zmod_eq_zero_iff_dvd] at this
  have hacne : |a| ≠ |c| := by
    intro heq
    rcases abs_eq_abs.mp heq with h | h
    · exact haodd (h ▸ hcev)
    · exact haodd (h ▸ (Dvd.dvd.neg_right hcev))
  have hAmem : sanovA ∈ sanovSubgroup := Subgroup.subset_closure (Or.inl rfl)
  have hBmem : sanovB ∈ sanovSubgroup := Subgroup.subset_closure (Or.inr rfl)
  rcases lt_or_gt_of_ne hacne.symm with hca | hca
  ·
    obtain ⟨ε, _, hlt⟩ := exists_eps_abs_sub_lt hca hc0
    set g' := sanovA ^ (-ε) * g with hg'
    have hg'2 : g' ∈ Gamma 2 := (Gamma 2).mul_mem ((Gamma 2).zpow_mem sanovA_mem_Gamma_two _) hg2
    have ⟨h00, h10⟩ := sanovA_zpow_mul_entries (-ε) g
    have hg'4 : ((g' : Matrix (Fin 2) (Fin 2) ℤ) 0 0 : ZMod 4) = 1 := by
      rw [hg', h00]; push_cast
      obtain ⟨k, hk⟩ := hcev
      have h4 : (4 : ZMod 4) = 0 := by decide
      have hc4 : (c : ZMod 4) = 2 * (k : ZMod 4) := by rw [hk]; push_cast; ring
      calc ((a : ZMod 4) + 2 * (-ε) * c) = (a : ZMod 4) + (-ε * k) * 4 := by
            rw [hc4]; ring
        _ = (a : ZMod 4) := by rw [h4]; ring
        _ = 1 := hg4
    have hmeasure : sanovMeasure g' < sanovMeasure g := by
      unfold sanovMeasure; rw [hg', h00, h10]
      have heq : |a + 2 * -ε * c| = |a - 2 * ε * c| := by ring_nf
      rw [heq]
      refine Int.natAbs_lt_natAbs_of_nonneg_of_lt (by positivity) ?_
      linarith [abs_nonneg c]
    have hg'mem : g' ∈ sanovSubgroup := IH _ hmeasure hg'2 hg'4 rfl
    have heq : g = sanovA ^ ε * g' := by
      rw [hg', ← mul_assoc, ← zpow_add, add_neg_cancel, zpow_zero, one_mul]
    rw [heq]; exact sanovSubgroup.mul_mem (sanovSubgroup.zpow_mem hAmem ε) hg'mem
  ·
    have ha0 : a ≠ 0 := fun h => haodd (h ▸ dvd_zero 2)
    obtain ⟨ε, _, hlt⟩ := exists_eps_abs_sub_lt hca ha0
    set g' := sanovB ^ (-ε) * g with hg'
    have hg'2 : g' ∈ Gamma 2 := (Gamma 2).mul_mem ((Gamma 2).zpow_mem sanovB_mem_Gamma_two _) hg2
    have ⟨h00, h10⟩ := sanovB_zpow_mul_entries (-ε) g
    have hg'4 : ((g' : Matrix (Fin 2) (Fin 2) ℤ) 0 0 : ZMod 4) = 1 := by
      rw [hg', h00]; exact hg4
    have hmeasure : sanovMeasure g' < sanovMeasure g := by
      unfold sanovMeasure; rw [hg', h00, h10]
      have heq : |2 * -ε * a + c| = |c - 2 * ε * a| := by
        rw [show 2 * -ε * a + c = c - 2 * ε * a by ring]
      rw [heq]
      refine Int.natAbs_lt_natAbs_of_nonneg_of_lt (by positivity) ?_
      linarith [abs_nonneg a]
    have hg'mem : g' ∈ sanovSubgroup := IH _ hmeasure hg'2 hg'4 rfl
    have heq : g = sanovB ^ ε * g' := by
      rw [hg', ← mul_assoc, ← zpow_add, add_neg_cancel, zpow_zero, one_mul]
    rw [heq]; exact sanovSubgroup.mul_mem (sanovSubgroup.zpow_mem hBmem ε) hg'mem

theorem gamma_four_le_gamma_two : Gamma 4 ≤ Gamma 2 := by
  intro g hg
  rw [Gamma_mem] at hg ⊢
  obtain ⟨h1, h2, h3, h4⟩ := hg

  refine ⟨?_, ?_, ?_, ?_⟩ <;>
  · first
    | (rw [← map_intCast (ZMod.castHom (by norm_num : (2:ℕ) ∣ 4) (ZMod 2))];
       simp only [h1, h2, h3, h4, map_one, map_zero])

theorem gamma_four_le_sanov : Gamma 4 ≤ sanovSubgroup := by
  intro g hg
  refine mem_sanov_of_coe_00_mod_four (gamma_four_le_gamma_two hg) ?_
  exact (Gamma_mem.mp hg).1

scoped instance sanov_finiteIndex : sanovSubgroup.FiniteIndex :=
  Subgroup.finiteIndex_of_le gamma_four_le_sanov

end ModularCurve.Sanov
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov"
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve"

namespace ModularCurve
p2m_export "ModularCurve" "PDPairing.coresAdd PDPairing.conjUpperMat PDPairing.conjUpperMat_apply_10 PDPairing.conjLowerMat PDPairing.conjLowerMat_conjUpperMat PDPairing.dvd_entry0 PDPairing.iotaDeg0 PDPairing.iDeg0 PDPairing.Gamma_subgroupOf_le_range_iotaDeg0 PDPairing.iotaDeg0_injective PDPairing.pushChar0 PDPairing.jDeg0 PDPairing.Gamma0Upper PDPairing.mem_Gamma0Upper PDPairing.Gamma0HUpper PDPairing.dvd_of_mem_Gamma0HUpper PDPairing.conjL0 PDPairing.heckeT0 PDPairing.heckeT0_apply PDPairing.pairF PDPairing.pairD PDPairing.pairZFun PDPairing.pairZFun_swap PDPairing.pairZ PDPairing.pairZ_apply"
namespace PDPairing
p2m_export "ModularCurve.PDPairing" "transfer_mul toMultiplicativeRight_add toAdditiveLeft_mul coresAdd conjUpperMat conjUpperMat_apply_10 conjLowerMat conjLowerMat_conjUpperMat dvd_entry0 iotaDeg0 iDeg0 Gamma_subgroupOf_le_range_iotaDeg0 iotaDeg0_injective pushChar0 jDeg0 Gamma0Upper mem_Gamma0Upper Gamma0HUpper dvd_of_mem_Gamma0HUpper conjL0 heckeT0 heckeT0_apply omega omega_one_left omega_self_inv omega_swap sect hPrim hPrim_mul hPrim_one hPrim_unique hPrim_of omega_add_left omega_smul_left Cusp cuspGen cuspSum cuspSum_add cuspSum_smul pairF resInf pairD pairZFun pairZFun_swap pairZ pairZ_apply"
namespace SanPM
p2m_open "ModularCurve.PDPairing ModularCurve"

open CongruenceSubgroup Matrix.SpecialLinearGroup ModularCurve.Sanov
open scoped MatrixGroups

def pm (Φ : Subgroup SL(2, ℤ)) : Subgroup SL(2, ℤ) where
  carrier := {g | g ∈ Φ ∨ -g ∈ Φ}
  one_mem' := Or.inl Φ.one_mem
  mul_mem' := by
    rintro a b (ha | ha) (hb | hb)
    · exact Or.inl (Φ.mul_mem ha hb)
    · right
      have h := Φ.mul_mem ha hb
      rwa [mul_neg] at h
    · right
      have h := Φ.mul_mem ha hb
      rwa [neg_mul] at h
    · left
      have h := Φ.mul_mem ha hb
      rwa [neg_mul, mul_neg, neg_neg] at h
  inv_mem' := by
    rintro a (ha | ha)
    · exact Or.inl (Φ.inv_mem ha)
    · right
      have h := Φ.inv_mem ha
      have hinv : (-a)⁻¹ = -a⁻¹ := by
        refine inv_eq_of_mul_eq_one_right ?_
        rw [neg_mul, mul_neg, neg_neg, mul_inv_cancel]
      rwa [hinv] at h

theorem le_pm (Φ : Subgroup SL(2, ℤ)) : Φ ≤ pm Φ := fun _ hg => Or.inl hg

section SanTwo
variable (Φ : Subgroup SL(2, ℤ))

def sanToG2 :
    ↥sanovSubgroup ⧸ Φ.subgroupOf sanovSubgroup → ↥(Gamma 2) ⧸ (pm Φ).subgroupOf (Gamma 2) :=
  Quotient.map' (Subgroup.inclusion sanovSubgroup_le_Gamma_two) fun a b => by
    simp only [QuotientGroup.leftRel_apply, Subgroup.mem_subgroupOf]
    intro h
    simpa using le_pm Φ h

@[scoped simp] theorem sanToG2_mk (g : ↥sanovSubgroup) :
    sanToG2 Φ (QuotientGroup.mk g)
      = QuotientGroup.mk (Subgroup.inclusion sanovSubgroup_le_Gamma_two g) := rfl

end SanTwo
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov"

end ModularCurve.PDPairing.SanPM
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM"
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing"
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov"

namespace ModularCurve
p2m_export "ModularCurve" "PDPairing.coresAdd PDPairing.conjUpperMat PDPairing.conjUpperMat_apply_10 PDPairing.conjLowerMat PDPairing.conjLowerMat_conjUpperMat PDPairing.dvd_entry0 PDPairing.iotaDeg0 PDPairing.iDeg0 PDPairing.Gamma_subgroupOf_le_range_iotaDeg0 PDPairing.iotaDeg0_injective PDPairing.pushChar0 PDPairing.jDeg0 PDPairing.Gamma0Upper PDPairing.mem_Gamma0Upper PDPairing.Gamma0HUpper PDPairing.dvd_of_mem_Gamma0HUpper PDPairing.conjL0 PDPairing.heckeT0 PDPairing.heckeT0_apply PDPairing.pairF PDPairing.pairD PDPairing.pairZFun PDPairing.pairZFun_swap PDPairing.pairZ PDPairing.pairZ_apply"
namespace PDPairing
p2m_export "ModularCurve.PDPairing" "transfer_mul toMultiplicativeRight_add toAdditiveLeft_mul coresAdd conjUpperMat conjUpperMat_apply_10 conjLowerMat conjLowerMat_conjUpperMat dvd_entry0 iotaDeg0 iDeg0 Gamma_subgroupOf_le_range_iotaDeg0 iotaDeg0_injective pushChar0 jDeg0 Gamma0Upper mem_Gamma0Upper Gamma0HUpper dvd_of_mem_Gamma0HUpper conjL0 heckeT0 heckeT0_apply omega omega_one_left omega_self_inv omega_swap sect hPrim hPrim_mul hPrim_one hPrim_unique hPrim_of omega_add_left omega_smul_left Cusp cuspGen cuspSum cuspSum_add cuspSum_smul pairF resInf pairD pairZFun pairZFun_swap pairZ pairZ_apply"
namespace SanThree
p2m_open "ModularCurve.PDPairing ModularCurve"

open CongruenceSubgroup Matrix.SpecialLinearGroup ModularCurve.Sanov
open scoped MatrixGroups

private theorem sanovA_mem : sanovA ∈ sanovSubgroup := Subgroup.subset_closure (Or.inl rfl)
private theorem sanovB_mem : sanovB ∈ sanovSubgroup := Subgroup.subset_closure (Or.inr rfl)

noncomputable def sanovEquiv : FreeGroup (Fin 2) ≃* ↥sanovSubgroup :=
  (freeGroupEquivCoprodI (ι := Fin 2)).trans
    ((MonoidHom.ofInjective sanovLift_injective).trans
      (MulEquiv.subgroupCongr sanovSubgroup_eq_range.symm))

private theorem coe_sanovEquiv_of (i : Fin 2) :
    ((sanovEquiv (FreeGroup.of i) : ↥sanovSubgroup) : SL(2, ℤ)) = ![sanovA, sanovB] i := by
  have h1 : (freeGroupEquivCoprodI (ι := Fin 2)) (FreeGroup.of i)
      = Monoid.CoprodI.of (i := i) (FreeGroup.of ()) := by
    simp
  show (sanovLift ((freeGroupEquivCoprodI (ι := Fin 2)) (FreeGroup.of i))) = ![sanovA, sanovB] i
  rw [h1]
  simp [sanovLift, sanovFactor]

noncomputable def sanovBasis : FreeGroupBasis (Fin 2) ↥sanovSubgroup :=
  FreeGroupBasis.ofRepr sanovEquiv.symm

@[scoped simp] theorem sanovBasis_apply (i : Fin 2) :
    sanovBasis i = sanovEquiv (FreeGroup.of i) := by
  show sanovEquiv.symm.symm (FreeGroup.of i) = _
  rw [MulEquiv.symm_symm]

private theorem coe_sanovBasis (i : Fin 2) :
    ((sanovBasis i : ↥sanovSubgroup) : SL(2, ℤ)) = ![sanovA, sanovB] i := by
  rw [sanovBasis_apply, coe_sanovEquiv_of]

private theorem sanovBasis_zero : sanovBasis 0 = ⟨sanovA, sanovA_mem⟩ :=
  Subtype.ext (by rw [coe_sanovBasis]; rfl)

private theorem sanovBasis_one : sanovBasis 1 = ⟨sanovB, sanovB_mem⟩ :=
  Subtype.ext (by rw [coe_sanovBasis]; rfl)

private theorem closure_sanov_generators_eq_top :
    Subgroup.closure ({⟨sanovA, sanovA_mem⟩, ⟨sanovB, sanovB_mem⟩} : Set ↥sanovSubgroup) = ⊤ := by
  have h := Subgroup.closure_closure_coe_preimage (G := SL(2, ℤ)) (k := {sanovA, sanovB})
  have hset : ({⟨sanovA, sanovA_mem⟩, ⟨sanovB, sanovB_mem⟩} : Set ↥sanovSubgroup) =
      Subtype.val ⁻¹' {sanovA, sanovB} := by
    ext x
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff, Set.mem_preimage]
    constructor
    · rintro (rfl | rfl)
      · exact Or.inl rfl
      · exact Or.inr rfl
    · rintro (h | h)
      · exact Or.inl (Subtype.ext h)
      · exact Or.inr (Subtype.ext h)
  rw [hset]; exact h

end ModularCurve.PDPairing.SanThree
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree"
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM"
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM"

namespace ModularCurve
p2m_export "ModularCurve" "PDPairing.coresAdd PDPairing.conjUpperMat PDPairing.conjUpperMat_apply_10 PDPairing.conjLowerMat PDPairing.conjLowerMat_conjUpperMat PDPairing.dvd_entry0 PDPairing.iotaDeg0 PDPairing.iDeg0 PDPairing.Gamma_subgroupOf_le_range_iotaDeg0 PDPairing.iotaDeg0_injective PDPairing.pushChar0 PDPairing.jDeg0 PDPairing.Gamma0Upper PDPairing.mem_Gamma0Upper PDPairing.Gamma0HUpper PDPairing.dvd_of_mem_Gamma0HUpper PDPairing.conjL0 PDPairing.heckeT0 PDPairing.heckeT0_apply PDPairing.pairF PDPairing.pairD PDPairing.pairZFun PDPairing.pairZFun_swap PDPairing.pairZ PDPairing.pairZ_apply"
namespace PDPairing
p2m_export "ModularCurve.PDPairing" "transfer_mul toMultiplicativeRight_add toAdditiveLeft_mul coresAdd conjUpperMat conjUpperMat_apply_10 conjLowerMat conjLowerMat_conjUpperMat dvd_entry0 iotaDeg0 iDeg0 Gamma_subgroupOf_le_range_iotaDeg0 iotaDeg0_injective pushChar0 jDeg0 Gamma0Upper mem_Gamma0Upper Gamma0HUpper dvd_of_mem_Gamma0HUpper conjL0 heckeT0 heckeT0_apply omega omega_one_left omega_self_inv omega_swap sect hPrim hPrim_mul hPrim_one hPrim_unique hPrim_of omega_add_left omega_smul_left Cusp cuspGen cuspSum cuspSum_add cuspSum_smul pairF resInf pairD pairZFun pairZFun_swap pairZ pairZ_apply"
namespace SanIDX
p2m_open "ModularCurve.PDPairing ModularCurve"

open CongruenceSubgroup Matrix.SpecialLinearGroup Matrix ModularCurve.Sanov ModularCurve.PDPairing.SanPM
open scoped MatrixGroups ModularGroup

section IndexGammaTwo

local notation "SLMOD(" N ")" =>
  @Matrix.SpecialLinearGroup.map (Fin 2) _ _ _ _ _ _ (Int.castRingHom (ZMod N))

end IndexGammaTwo
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree"

end ModularCurve.PDPairing.SanIDX
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree"
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree"
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree"

end
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree"

end InlinedSAN123
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree"

section InlinedSchreier

namespace ModularCurve
p2m_export "ModularCurve" "PDPairing.coresAdd PDPairing.conjUpperMat PDPairing.conjUpperMat_apply_10 PDPairing.conjLowerMat PDPairing.conjLowerMat_conjUpperMat PDPairing.dvd_entry0 PDPairing.iotaDeg0 PDPairing.iDeg0 PDPairing.Gamma_subgroupOf_le_range_iotaDeg0 PDPairing.iotaDeg0_injective PDPairing.pushChar0 PDPairing.jDeg0 PDPairing.Gamma0Upper PDPairing.mem_Gamma0Upper PDPairing.Gamma0HUpper PDPairing.dvd_of_mem_Gamma0HUpper PDPairing.conjL0 PDPairing.heckeT0 PDPairing.heckeT0_apply PDPairing.pairF PDPairing.pairD PDPairing.pairZFun PDPairing.pairZFun_swap PDPairing.pairZ PDPairing.pairZ_apply"
namespace PDPairing
p2m_export "ModularCurve.PDPairing" "transfer_mul toMultiplicativeRight_add toAdditiveLeft_mul coresAdd conjUpperMat conjUpperMat_apply_10 conjLowerMat conjLowerMat_conjUpperMat dvd_entry0 iotaDeg0 iDeg0 Gamma_subgroupOf_le_range_iotaDeg0 iotaDeg0_injective pushChar0 jDeg0 Gamma0Upper mem_Gamma0Upper Gamma0HUpper dvd_of_mem_Gamma0HUpper conjL0 heckeT0 heckeT0_apply omega omega_one_left omega_self_inv omega_swap sect hPrim hPrim_mul hPrim_one hPrim_unique hPrim_of omega_add_left omega_smul_left Cusp cuspGen cuspSum cuspSum_add cuspSum_smul pairF resInf pairD pairZFun pairZFun_swap pairZ pairZ_apply"
namespace Schreier
p2m_open "ModularCurve.PDPairing ModularCurve"

variable {G : Type*} [Group G] {V : Type*} [MulAction G V] {ι : Type*}

structure TreeTransversal (a : ι → G) (v₀ : V) where
  t : V → G
  t_smul : ∀ v, t v • v₀ = v
  t_root : t v₀ = 1
  tree : V → ι → Bool
  tree_schreier : ∀ v i, tree v i = true → t (a i • v) = a i * t v
  depth : V → ℕ
  parent : ∀ v, v ≠ v₀ → ∃ u i, depth u < depth v ∧
    ((tree u i = true ∧ a i • u = v) ∨ (tree v i = true ∧ a i • v = u))

namespace TreeTransversal

variable {a : ι → G} {v₀ : V} (T : TreeTransversal a v₀)

theorem t_mem_iff (g : G) (v : V) : (T.t (g • v))⁻¹ * g * T.t v ∈ MulAction.stabilizer G v₀ := by
  rw [MulAction.mem_stabilizer_iff, mul_smul, mul_smul, T.t_smul, inv_smul_eq_iff, T.t_smul]

def x (v : V) (i : ι) : MulAction.stabilizer G v₀ := ⟨(T.t (a i • v))⁻¹ * a i * T.t v, T.t_mem_iff (a i) v⟩

@[scoped simp] theorem coe_x (v : V) (i : ι) : (T.x v i : G) = (T.t (a i • v))⁻¹ * a i * T.t v := rfl

section Character

variable {R : Type*} [AddCommGroup R]

abbrev Coef (V R : Type*) [AddCommGroup R] : Type _ := V → Multiplicative R

variable (b : FreeGroupBasis ι G) (T : TreeTransversal (fun i => b i) v₀) (c : V → ι → R)

def letterCoef (i : ι) : Coef V R := fun w => Multiplicative.ofAdd (c ((b i)⁻¹ • w) i)

noncomputable def liftSD : G →* Coef V R ⋊[mulAutArrow] G :=
  b.lift (fun i => ⟨letterCoef b c i, b i⟩)

noncomputable def F (g : G) : Coef V R := (liftSD b c g).left

end Character
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree"

end TreeTransversal
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal"

section BFS

variable (a : ι → G) (v₀ : V)

def act (p : ι × Bool) : G := if p.2 then a p.1 else (a p.1)⁻¹

def wprod (l : List (ι × Bool)) : G := (l.map (act a)).prod

theorem wprod_cons (p : ι × Bool) (l : List (ι × Bool)) : wprod a (p :: l) = act a p * wprod a l := by
  simp [wprod]

def ReachN (n : ℕ) (v : V) : Prop := ∃ l : List (ι × Bool), l.length = n ∧ wprod a l • v₀ = v

theorem reachN_zero_iff (v : V) : ReachN a v₀ 0 v ↔ v = v₀ := by
  constructor
  · rintro ⟨l, hl, hv⟩
    rw [List.length_eq_zero_iff] at hl
    subst hl
    simpa [wprod] using hv.symm
  · rintro rfl
    exact ⟨[], rfl, by simp [wprod]⟩

theorem reach_all (hG : Subgroup.closure (Set.range a) = ⊤) (htrans : ∀ v : V, ∃ g : G, g • v₀ = v) (v : V) :
    ∃ n, ReachN a v₀ n v := by

  have key : ∀ g : G, ∀ w : V, (∃ n, ReachN a v₀ n w) ↔ (∃ n, ReachN a v₀ n (g • w)) := by
    intro g
    have hg : g ∈ Subgroup.closure (Set.range a) := by rw [hG]; exact Subgroup.mem_top g
    induction hg using Subgroup.closure_induction with
    | mem y hy =>
      obtain ⟨i, rfl⟩ := hy
      intro w
      constructor
      · rintro ⟨n, l, hl, hw⟩
        exact ⟨n + 1, (i, true) :: l, by simp [hl], by rw [wprod_cons, mul_smul, hw]; rfl⟩
      · rintro ⟨n, l, hl, hw⟩
        refine ⟨n + 1, (i, false) :: l, by simp [hl], ?_⟩
        rw [wprod_cons, mul_smul, hw]
        show (a i)⁻¹ • a i • w = w
        rw [inv_smul_smul]
    | one => intro w; rw [one_smul]
    | mul y z _ _ ihy ihz => intro w; rw [mul_smul, ihz w, ihy (z • w)]
    | inv y _ ihy => intro w; rw [ihy (y⁻¹ • w), smul_inv_smul]
  obtain ⟨g, hg⟩ := htrans v
  rw [← hg, ← key g v₀]
  exact ⟨0, (reachN_zero_iff a v₀ v₀).mpr rfl⟩

variable (hG : Subgroup.closure (Set.range a) = ⊤) (htrans : ∀ v : V, ∃ g : G, g • v₀ = v)

open Classical in

private noncomputable def _root_.ModularCurve.PDPairing.Schreier.depth (v : V) : ℕ := Nat.find (reach_all a v₀ hG htrans v)

p2m_export "ModularCurve.PDPairing.Schreier" "depth"
theorem depth_spec (v : V) : ReachN a v₀ (depth a v₀ hG htrans v) v := by
  classical exact Nat.find_spec (reach_all a v₀ hG htrans v)

theorem depth_le {v : V} {n : ℕ} (h : ReachN a v₀ n v) : depth a v₀ hG htrans v ≤ n := by
  classical exact Nat.find_min' _ h

theorem exists_parentStep (v : V) (hv : v ≠ v₀) :
    ∃ q : V × ι × Bool, depth a v₀ hG htrans q.1 < depth a v₀ hG htrans v ∧ act a (q.2.1, q.2.2) • q.1 = v := by
  obtain ⟨l, hl, hlv⟩ := depth_spec a v₀ hG htrans v
  match l, hl, hlv with
  | [], hl, hlv =>
    exfalso
    apply hv
    simpa [wprod] using hlv.symm
  | p :: l', hl, hlv =>
    refine ⟨(wprod a l' • v₀, p.1, p.2), ?_, ?_⟩
    · have hle : depth a v₀ hG htrans (wprod a l' • v₀) ≤ l'.length := depth_le a v₀ hG htrans ⟨l', rfl, rfl⟩
      have : l'.length < depth a v₀ hG htrans v := by rw [← hl]; simp
      exact lt_of_le_of_lt hle this
    · rw [← hlv, wprod_cons, mul_smul]

noncomputable def parentStep (v : V) (hv : v ≠ v₀) :
    {q : V × ι × Bool // depth a v₀ hG htrans q.1 < depth a v₀ hG htrans v ∧ act a (q.2.1, q.2.2) • q.1 = v} :=
  Classical.indefiniteDescription _ (exists_parentStep a v₀ hG htrans v hv)

open Classical in

noncomputable def tBFS (v : V) : G :=
  if hv : v = v₀ then 1
  else
    act a ((parentStep a v₀ hG htrans v hv).1.2.1, (parentStep a v₀ hG htrans v hv).1.2.2) *
      tBFS (parentStep a v₀ hG htrans v hv).1.1
termination_by depth a v₀ hG htrans v
decreasing_by exact (parentStep a v₀ hG htrans v hv).2.1

private theorem tBFS_root : tBFS a v₀ hG htrans v₀ = 1 := by
  rw [tBFS, dif_pos rfl]

private theorem tBFS_of_ne (v : V) (hv : v ≠ v₀) :
    tBFS a v₀ hG htrans v = act a ((parentStep a v₀ hG htrans v hv).1.2.1, (parentStep a v₀ hG htrans v hv).1.2.2) *
      tBFS a v₀ hG htrans (parentStep a v₀ hG htrans v hv).1.1 := by
  rw [tBFS, dif_neg hv]

private theorem tBFS_smul (v : V) : tBFS a v₀ hG htrans v • v₀ = v := by
  induction hn : depth a v₀ hG htrans v using Nat.strong_induction_on generalizing v with
  | _ n ih =>
    by_cases hv : v = v₀
    · subst hv; rw [tBFS_root, one_smul]
    · rw [tBFS_of_ne a v₀ hG htrans v hv, mul_smul,
        ih _ (hn ▸ (parentStep a v₀ hG htrans v hv).2.1) _ rfl]
      exact (parentStep a v₀ hG htrans v hv).2.2

open Classical in

private noncomputable def treeBFS (v' : V) (i' : ι) : Bool :=
  decide (∃ (v : V) (hv : v ≠ v₀),
    ((parentStep a v₀ hG htrans v hv).1.2.2 = true ∧ (parentStep a v₀ hG htrans v hv).1.1 = v' ∧
        (parentStep a v₀ hG htrans v hv).1.2.1 = i') ∨
    ((parentStep a v₀ hG htrans v hv).1.2.2 = false ∧ v = v' ∧ (parentStep a v₀ hG htrans v hv).1.2.1 = i'))

private theorem treeBFS_iff (v' : V) (i' : ι) : treeBFS a v₀ hG htrans v' i' = true ↔ ∃ (v : V) (hv : v ≠ v₀),
    ((parentStep a v₀ hG htrans v hv).1.2.2 = true ∧ (parentStep a v₀ hG htrans v hv).1.1 = v' ∧
        (parentStep a v₀ hG htrans v hv).1.2.1 = i') ∨
    ((parentStep a v₀ hG htrans v hv).1.2.2 = false ∧ v = v' ∧ (parentStep a v₀ hG htrans v hv).1.2.1 = i') := by
  classical
  unfold treeBFS
  rw [decide_eq_true_iff]

private theorem child_eqs (v : V) (hv : v ≠ v₀) :
    ((parentStep a v₀ hG htrans v hv).1.2.2 = true →
        tBFS a v₀ hG htrans v =
            a (parentStep a v₀ hG htrans v hv).1.2.1 * tBFS a v₀ hG htrans (parentStep a v₀ hG htrans v hv).1.1 ∧
          a (parentStep a v₀ hG htrans v hv).1.2.1 • (parentStep a v₀ hG htrans v hv).1.1 = v) ∧
    ((parentStep a v₀ hG htrans v hv).1.2.2 = false →
        tBFS a v₀ hG htrans v =
            (a (parentStep a v₀ hG htrans v hv).1.2.1)⁻¹ * tBFS a v₀ hG htrans (parentStep a v₀ hG htrans v hv).1.1 ∧
          a (parentStep a v₀ hG htrans v hv).1.2.1 • v = (parentStep a v₀ hG htrans v hv).1.1) := by
  have ht := tBFS_of_ne a v₀ hG htrans v hv
  have hact := (parentStep a v₀ hG htrans v hv).2.2
  simp only [act] at ht hact
  constructor
  · intro hd
    rw [if_pos hd] at ht hact
    exact ⟨ht, hact⟩
  · intro hd
    have hd' : ¬ ((parentStep a v₀ hG htrans v hv).1.2.2 = true) := by rw [hd]; exact Bool.false_ne_true
    rw [if_neg hd'] at ht hact
    exact ⟨ht, (inv_smul_eq_iff.mp hact).symm⟩

private theorem treeBFS_schreier (v' : V) (i' : ι) (h : treeBFS a v₀ hG htrans v' i' = true) :
    tBFS a v₀ hG htrans (a i' • v') = a i' * tBFS a v₀ hG htrans v' := by
  rw [treeBFS_iff] at h
  obtain ⟨v, hv, hcase⟩ := h
  have hce := child_eqs a v₀ hG htrans v hv
  rcases hcase with ⟨hd, hu, hi⟩ | ⟨hd, hvv, hi⟩
  · obtain ⟨ht, hact⟩ := hce.1 hd
    rw [hu, hi] at ht hact
    rw [hact, ht]
  · obtain ⟨ht, hact⟩ := hce.2 hd
    rw [hi] at ht hact
    subst hvv
    rw [hact, ht, mul_inv_cancel_left]

private noncomputable def bfsTransversal : TreeTransversal a v₀ where
  t := tBFS a v₀ hG htrans
  t_smul := tBFS_smul a v₀ hG htrans
  t_root := tBFS_root a v₀ hG htrans
  tree := treeBFS a v₀ hG htrans
  tree_schreier := treeBFS_schreier a v₀ hG htrans
  depth := depth a v₀ hG htrans
  parent v hv := by
    refine ⟨(parentStep a v₀ hG htrans v hv).1.1, (parentStep a v₀ hG htrans v hv).1.2.1,
      (parentStep a v₀ hG htrans v hv).2.1, ?_⟩
    have hce := child_eqs a v₀ hG htrans v hv
    cases hd : (parentStep a v₀ hG htrans v hv).1.2.2
    · right
      refine ⟨(treeBFS_iff a v₀ hG htrans _ _).mpr ⟨v, hv, Or.inr ⟨hd, rfl, rfl⟩⟩, (hce.2 hd).2⟩
    · left
      refine ⟨(treeBFS_iff a v₀ hG htrans _ _).mpr ⟨v, hv, Or.inl ⟨hd, rfl, rfl⟩⟩, (hce.1 hd).2⟩

end BFS
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal"

namespace TreeTransversal

variable {a : ι → G} {v₀ : V} (T : TreeTransversal a v₀)

end TreeTransversal
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal"

end ModularCurve.PDPairing.Schreier
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier"
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal"
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal"

end InlinedSchreier
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier"

section Aux2CuspTower

set_option autoImplicit false

open MulAction Function

noncomputable section

namespace ModularCurve
p2m_export "ModularCurve" "PDPairing.coresAdd PDPairing.conjUpperMat PDPairing.conjUpperMat_apply_10 PDPairing.conjLowerMat PDPairing.conjLowerMat_conjUpperMat PDPairing.dvd_entry0 PDPairing.iotaDeg0 PDPairing.iDeg0 PDPairing.Gamma_subgroupOf_le_range_iotaDeg0 PDPairing.iotaDeg0_injective PDPairing.pushChar0 PDPairing.jDeg0 PDPairing.Gamma0Upper PDPairing.mem_Gamma0Upper PDPairing.Gamma0HUpper PDPairing.dvd_of_mem_Gamma0HUpper PDPairing.conjL0 PDPairing.heckeT0 PDPairing.heckeT0_apply PDPairing.pairF PDPairing.pairD PDPairing.pairZFun PDPairing.pairZFun_swap PDPairing.pairZ PDPairing.pairZ_apply"
namespace PDPairing
p2m_export "ModularCurve.PDPairing" "transfer_mul toMultiplicativeRight_add toAdditiveLeft_mul coresAdd conjUpperMat conjUpperMat_apply_10 conjLowerMat conjLowerMat_conjUpperMat dvd_entry0 iotaDeg0 iDeg0 Gamma_subgroupOf_le_range_iotaDeg0 iotaDeg0_injective pushChar0 jDeg0 Gamma0Upper mem_Gamma0Upper Gamma0HUpper dvd_of_mem_Gamma0HUpper conjL0 heckeT0 heckeT0_apply omega omega_one_left omega_self_inv omega_swap sect hPrim hPrim_mul hPrim_one hPrim_unique hPrim_of omega_add_left omega_smul_left Cusp cuspGen cuspSum cuspSum_add cuspSum_smul pairF resInf pairD pairZFun pairZFun_swap pairZ pairZ_apply"
namespace CuspTower
p2m_open "ModularCurve.PDPairing ModularCurve"

variable {G : Type*} [Group G] (g : G) (K' K : Subgroup G)

abbrev ACusp : Type _ := Quotient (orbitRel (Subgroup.zpowers g) (G ⧸ K))

def acuspGen (q : ACusp g K) : K :=
  ⟨q.out.out⁻¹ * g ^ minimalPeriod (g • ·) q.out * q.out.out,
    QuotientGroup.out_conj_pow_minimalPeriod_mem K g q.out⟩

abbrev InnerOrbit (_hle : K' ≤ K) (q : ACusp g K) : Type _ :=
  Quotient (orbitRel (Subgroup.zpowers (acuspGen g K q)) (K ⧸ K'.subgroupOf K))

variable {K' K}

def towerLift (hle : K' ≤ K) (q : ACusp g K) (o : InnerOrbit g K' K hle q) : G :=
  (q.out.out : G) * ((o.out.out : K) : G)

def towerFn (hle : K' ≤ K) (p : Σ q : ACusp g K, InnerOrbit g K' K hle q) : ACusp g K' :=
  Quotient.mk _ (QuotientGroup.mk (s := K') (towerLift g hle p.1 p.2))

section Helpers

variable (hle : K' ≤ K) [K'.FiniteIndex] [K.FiniteIndex]
variable (q : ACusp g K) (o : InnerOrbit g K' K hle q)

local notation "m" => minimalPeriod (g • ·) q.out
local notation "p₀" => towerLift g hle q o

omit [K'.FiniteIndex] [K.FiniteIndex] in

theorem zpow_smul_towerLift_eq_iff (n : ℤ) :
    g ^ n • QuotientGroup.mk (s := K') p₀ = QuotientGroup.mk (s := K') p₀ ↔
      p₀⁻¹ * g ^ n * p₀ ∈ K' := by
  rw [show g ^ n • QuotientGroup.mk (s := K') p₀ = QuotientGroup.mk (s := K') (g ^ n * p₀) from rfl,
    eq_comm, QuotientGroup.eq]
  constructor
  · intro h; have := h; rwa [show p₀⁻¹ * (g ^ n * p₀) = p₀⁻¹ * g ^ n * p₀ by group] at this
  · intro h; rwa [show p₀⁻¹ * g ^ n * p₀ = p₀⁻¹ * (g ^ n * p₀) by group] at h

omit [K'.FiniteIndex] [K.FiniteIndex] in

theorem towerLift_conj_zpow (n : ℤ) :
    p₀⁻¹ * g ^ n * p₀ =
      ((o.out.out : K) : G)⁻¹ * (q.out.out⁻¹ * g ^ n * q.out.out) * ((o.out.out : K) : G) := by
  unfold towerLift; group

omit [K.FiniteIndex] in

theorem conj_pow_mem_K_iff (n : ℕ) :
    q.out.out⁻¹ * g ^ n * q.out.out ∈ K ↔ m ∣ n := by
  rw [mul_assoc, ← QuotientGroup.eq, QuotientGroup.out_eq', ← smul_eq_mul,
    MulAction.Quotient.mk_smul_out, eq_comm, pow_smul_eq_iff_minimalPeriod_dvd]

omit [K.FiniteIndex] in

theorem conj_pow_eq_acuspGen_pow (j : ℕ) :
    q.out.out⁻¹ * g ^ (m * j) * q.out.out = ((acuspGen g K q : K) : G) ^ j := by
  rw [pow_mul]
  induction j with
  | zero => simp
  | succ k ih =>
    rw [pow_succ, pow_succ, ← ih]
    simp only [acuspGen]; group

omit [K'.FiniteIndex] [K.FiniteIndex] in

theorem acuspGen_pow_smul_eq_iff (j : ℕ) :
    (acuspGen g K q) ^ j • o.out = o.out ↔
      ((o.out.out : K) : G)⁻¹ * ((acuspGen g K q : K) : G) ^ j * ((o.out.out : K) : G) ∈ K' := by
  have h : (o.out.out : K)⁻¹ * (acuspGen g K q) ^ j * o.out.out ∈ K'.subgroupOf K ↔
      (acuspGen g K q) ^ j • o.out = o.out := by
    rw [mul_assoc, ← QuotientGroup.eq, QuotientGroup.out_eq', ← smul_eq_mul,
      MulAction.Quotient.mk_smul_out, eq_comm]
  rw [← h, Subgroup.mem_subgroupOf]
  simp only [Subgroup.coe_mul, Subgroup.coe_pow, InvMemClass.coe_inv]

omit [K'.FiniteIndex] [K.FiniteIndex] in

theorem pow_smul_towerLift_eq_iff (n : ℕ) :
    g ^ n • QuotientGroup.mk (s := K') p₀ = QuotientGroup.mk (s := K') p₀ ↔
      ∃ j, n = m * j ∧ (acuspGen g K q) ^ j • o.out = o.out := by
  rw [show (g : G) ^ n = g ^ (n : ℤ) from (zpow_natCast g n).symm,
    zpow_smul_towerLift_eq_iff, towerLift_conj_zpow, zpow_natCast]
  constructor
  · intro h
    have hK : q.out.out⁻¹ * g ^ n * q.out.out ∈ K := by
      have hK' : ((o.out.out : K) : G)⁻¹ * (q.out.out⁻¹ * g ^ n * q.out.out) *
          ((o.out.out : K) : G) ∈ K := hle h
      have := K.mul_mem (K.mul_mem (o.out.out : K).2 hK') (K.inv_mem (o.out.out : K).2)
      simpa [mul_assoc] using this
    obtain ⟨j, hj⟩ := (conj_pow_mem_K_iff g q n).mp hK
    refine ⟨j, hj, ?_⟩
    rw [acuspGen_pow_smul_eq_iff, ← conj_pow_eq_acuspGen_pow g q j, ← hj]
    exact h
  · rintro ⟨j, hj, hfix⟩
    subst hj
    rw [conj_pow_eq_acuspGen_pow g q j]
    exact (acuspGen_pow_smul_eq_iff g hle q o j).mp hfix

omit [K.FiniteIndex] in

theorem conj_zpow_mem_K_iff (n : ℤ) :
    q.out.out⁻¹ * g ^ n * q.out.out ∈ K ↔ (m : ℤ) ∣ n := by
  rw [mul_assoc, ← QuotientGroup.eq, QuotientGroup.out_eq', ← smul_eq_mul,
    MulAction.Quotient.mk_smul_out, eq_comm, zpow_smul_eq_iff_minimalPeriod_dvd]

omit [K.FiniteIndex] in

theorem conj_zpow_eq_acuspGen_zpow (j : ℤ) :
    q.out.out⁻¹ * g ^ ((m : ℤ) * j) * q.out.out = ((acuspGen g K q : K) : G) ^ j := by
  have h1 : ((acuspGen g K q : K) : G) = q.out.out⁻¹ * g ^ (m : ℤ) * q.out.out := by
    simp [acuspGen]
  rw [h1, zpow_mul]
  induction j using Int.induction_on with
  | zero => simp
  | succ k ih => rw [zpow_add_one, zpow_add_one, ← ih]; group
  | pred k ih => rw [zpow_sub_one, zpow_sub_one, ← ih]; group

omit [K'.FiniteIndex] [K.FiniteIndex] in

theorem minimalPeriod_zpow_smul (n : ℤ) (x : G ⧸ K') :
    minimalPeriod (g • ·) (g ^ n • x) = minimalPeriod (g • ·) x := by
  have hcomm : ∀ (a : ℕ), g ^ a • g ^ n • x = g ^ n • g ^ a • x := fun a => by
    rw [← mul_smul, ← mul_smul, ← zpow_natCast g a, ← zpow_add, ← zpow_add, add_comm]
  apply Nat.dvd_antisymm <;> rw [← pow_smul_eq_iff_minimalPeriod_dvd]
  · rw [hcomm, (pow_smul_eq_iff_minimalPeriod_dvd).mpr dvd_rfl]
  · have h := (pow_smul_eq_iff_minimalPeriod_dvd (a := g)
      (b := g ^ n • x) (n := minimalPeriod (g • ·) (g ^ n • x))).mpr dvd_rfl
    rw [hcomm] at h
    exact smul_left_cancel _ h

omit [K'.FiniteIndex] [K.FiniteIndex] in

theorem zpow_smul_mk_eq_mk_iff (n : ℤ) (a b : G) :
    g ^ n • QuotientGroup.mk (s := K') a = QuotientGroup.mk (s := K') b ↔
      b⁻¹ * g ^ n * a ∈ K' := by
  rw [show g ^ n • QuotientGroup.mk (s := K') a = QuotientGroup.mk (s := K') (g ^ n * a) from rfl,
    eq_comm, QuotientGroup.eq, mul_assoc]

end Helpers
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier"

theorem towerFn_surjective (hle : K' ≤ K) [K'.FiniteIndex] [K.FiniteIndex] :
    Function.Surjective (towerFn g hle) := by
  intro q'
  set x := q'.out.out with hx

  set q : ACusp g K := Quotient.mk _ (QuotientGroup.mk (s := K) x) with hq

  have hqout : (Quotient.mk _ q.out : ACusp g K) = Quotient.mk _ (QuotientGroup.mk (s := K) x) := by
    rw [Quotient.out_eq]
  rw [Quotient.eq, orbitRel_apply, mem_orbit_iff] at hqout
  obtain ⟨h, hh⟩ := hqout
  obtain ⟨n, hng⟩ := Subgroup.mem_zpowers_iff.mp h.2
  have hn' : g ^ n • QuotientGroup.mk (s := K) x = q.out := hng ▸ hh
  clear hng hh h
  have hκmem : q.out.out⁻¹ * g ^ n * x ∈ K :=
    (zpow_smul_mk_eq_mk_iff (K' := K) g n x q.out.out).mp (by rw [hn', QuotientGroup.out_eq'])

  set κ : K := ⟨q.out.out⁻¹ * g ^ n * x, hκmem⟩ with hκ
  set o : InnerOrbit g K' K hle q :=
    Quotient.mk _ (QuotientGroup.mk (s := K'.subgroupOf K) κ) with ho
  refine ⟨⟨q, o⟩, ?_⟩

  have hoout : (Quotient.mk _ o.out : InnerOrbit g K' K hle q)
      = Quotient.mk _ (QuotientGroup.mk (s := K'.subgroupOf K) κ) := by
    rw [Quotient.out_eq]
  rw [Quotient.eq, orbitRel_apply, mem_orbit_iff] at hoout
  obtain ⟨h, hh⟩ := hoout
  obtain ⟨j, hng⟩ := Subgroup.mem_zpowers_iff.mp h.2
  have hj' : (acuspGen g K q) ^ j • QuotientGroup.mk (s := K'.subgroupOf K) κ = o.out := hng ▸ hh
  clear hng hh h
  have hk'mem : (o.out.out : K)⁻¹ * (acuspGen g K q) ^ j * κ ∈ K'.subgroupOf K := by
    rw [mul_assoc, ← QuotientGroup.eq, QuotientGroup.out_eq']
    exact hj'.symm

  show Quotient.mk _ (QuotientGroup.mk (s := K') (towerLift g hle q o)) = q'
  rw [← Quotient.out_eq q', Quotient.eq, orbitRel_apply, mem_orbit_iff]
  set mj := (minimalPeriod (g • ·) q.out : ℤ) * j with hmj
  refine ⟨⟨g ^ (mj + n), mj + n, rfl⟩, ?_⟩
  show g ^ (mj + n) • q'.out = QuotientGroup.mk (s := K') (towerLift g hle q o)
  rw [← QuotientGroup.out_eq' q'.out, ← hx, zpow_smul_mk_eq_mk_iff]

  have hkey : q.out.out⁻¹ * g ^ (mj + n) * x
      = ((acuspGen g K q : K) : G) ^ j * (κ : G) := by
    rw [hκ, hmj, ← conj_zpow_eq_acuspGen_zpow g q j]; push_cast; group
  have heq : (towerLift g hle q o)⁻¹ * g ^ (mj + n) * x
      = ((o.out.out : K) : G)⁻¹ * (((acuspGen g K q : K) : G) ^ j * (κ : G)) := by
    unfold towerLift; rw [← hkey]; group
  rw [heq]
  have := Subgroup.mem_subgroupOf.mp hk'mem
  simpa [mul_assoc] using this

theorem towerFn_injective (hle : K' ≤ K) [K'.FiniteIndex] [K.FiniteIndex] :
    Function.Injective (towerFn g hle) := by
  rintro ⟨q₁, o₁⟩ ⟨q₂, o₂⟩ heq
  rw [towerFn, towerFn, Quotient.eq, orbitRel_apply, mem_orbit_iff] at heq
  obtain ⟨h, hn⟩ := heq
  obtain ⟨n, hng⟩ := Subgroup.mem_zpowers_iff.mp h.2
  have hn' : g ^ n • QuotientGroup.mk (s := K') (towerLift g hle q₂ o₂)
      = QuotientGroup.mk (s := K') (towerLift g hle q₁ o₁) := hng ▸ hn
  clear hng hn h
  have hmemK' := (zpow_smul_mk_eq_mk_iff g n (towerLift g hle q₂ o₂) (towerLift g hle q₁ o₁)).mp hn'

  set α := q₁.out.out⁻¹ * g ^ n * q₂.out.out with hα
  have hmemK'2 : ((o₁.out.out : K) : G)⁻¹ * α * ((o₂.out.out : K) : G) ∈ K' := by
    have heq : (towerLift g hle q₁ o₁)⁻¹ * g ^ n * towerLift g hle q₂ o₂
        = ((o₁.out.out : K) : G)⁻¹ * α * ((o₂.out.out : K) : G) := by
      unfold towerLift; rw [hα]; group
    rwa [heq] at hmemK'
  clear hmemK'

  have hαK : α ∈ K := by
    have hmemK := hle hmemK'2
    have := K.mul_mem (K.mul_mem (o₁.out.out : K).2 hmemK) (K.inv_mem (o₂.out.out : K).2)
    simpa [mul_assoc] using this
  have hq1out : g ^ n • q₂.out = q₁.out := by
    rw [← QuotientGroup.out_eq' q₂.out, ← QuotientGroup.out_eq' q₁.out,
      zpow_smul_mk_eq_mk_iff (K' := K)]
    exact hαK
  have hqeq : q₁ = q₂ := by
    rw [← Quotient.out_eq q₁, ← Quotient.out_eq q₂, ← hq1out]
    exact Quotient.sound ⟨⟨g ^ n, n, rfl⟩, rfl⟩

  subst hqeq
  have hmj : (minimalPeriod (g • ·) q₁.out : ℤ) ∣ n := (conj_zpow_mem_K_iff g q₁ n).mp hαK
  obtain ⟨j, hj⟩ := hmj
  have hαeq : α = ((acuspGen g K q₁ : K) : G) ^ j := by
    rw [hα, hj, conj_zpow_eq_acuspGen_zpow]
  rw [hαeq] at hmemK'2

  have hoeq : (acuspGen g K q₁) ^ j • o₂.out = o₁.out := by
    rw [← QuotientGroup.out_eq' o₂.out, ← QuotientGroup.out_eq' o₁.out,
      show (acuspGen g K q₁) ^ j • QuotientGroup.mk (s := K'.subgroupOf K) o₂.out.out
        = QuotientGroup.mk (s := K'.subgroupOf K) ((acuspGen g K q₁) ^ j * o₂.out.out) from rfl,
      eq_comm, QuotientGroup.eq, Subgroup.mem_subgroupOf]
    simpa [mul_assoc] using hmemK'2
  congr 1
  rw [← Quotient.out_eq o₁, ← Quotient.out_eq o₂, ← hoeq]
  exact Quotient.sound ⟨⟨(acuspGen g K q₁) ^ j, j, rfl⟩, rfl⟩

def towerEquiv (hle : K' ≤ K) [K'.FiniteIndex] [K.FiniteIndex] :
    (Σ q : ACusp g K, InnerOrbit g K' K hle q) ≃ ACusp g K' :=
  Equiv.ofBijective (towerFn g hle) ⟨towerFn_injective g hle, towerFn_surjective g hle⟩

theorem minimalPeriod_towerLift (hle : K' ≤ K) [K'.FiniteIndex] [K.FiniteIndex]
    (q : ACusp g K) (o : InnerOrbit g K' K hle q) :
    minimalPeriod (g • ·) (QuotientGroup.mk (s := K') (towerLift g hle q o))
      = minimalPeriod (g • ·) q.out * minimalPeriod ((acuspGen g K q) • ·) o.out := by
  haveI : Finite (G ⧸ K') := K'.finite_quotient_of_finiteIndex
  haveI : Finite (G ⧸ K) := K.finite_quotient_of_finiteIndex
  haveI : Finite (K ⧸ K'.subgroupOf K) := (K'.subgroupOf K).finite_quotient_of_finiteIndex
  set m := minimalPeriod (g • ·) q.out with hm
  set k := minimalPeriod ((acuspGen g K q) • ·) o.out with hk
  apply Nat.dvd_antisymm
  ·
    rw [← pow_smul_eq_iff_minimalPeriod_dvd, pow_smul_towerLift_eq_iff]
    exact ⟨k, rfl, (pow_smul_eq_iff_minimalPeriod_dvd).mpr dvd_rfl⟩
  ·
    have hper : g ^ (minimalPeriod (g • ·) (QuotientGroup.mk (s := K') (towerLift g hle q o)))
        • QuotientGroup.mk (s := K') (towerLift g hle q o)
        = QuotientGroup.mk (s := K') (towerLift g hle q o) :=
      (pow_smul_eq_iff_minimalPeriod_dvd).mpr dvd_rfl
    obtain ⟨j, hj, hfix⟩ := (pow_smul_towerLift_eq_iff g hle q o _).mp hper
    obtain ⟨l, hl⟩ := (pow_smul_eq_iff_minimalPeriod_dvd).mp hfix
    exact ⟨l, by rw [hj, hl]; ring⟩

theorem acuspGen_towerEquiv_conj (hle : K' ≤ K) [K'.FiniteIndex] [K.FiniteIndex]
    (q : ACusp g K) (o : InnerOrbit g K' K hle q) :
    ∃ c' : K',
      ((acuspGen g K' (towerEquiv g hle ⟨q, o⟩) : K') : G) =
        (c' : G) *
          (((o.out.out : K) : G)⁻¹ *
            ((acuspGen g K q : K) : G) ^ minimalPeriod ((acuspGen g K q) • ·) o.out *
            ((o.out.out : K) : G)) *
          (c' : G)⁻¹ := by
  haveI : Finite (G ⧸ K') := K'.finite_quotient_of_finiteIndex
  set q' := towerEquiv g hle ⟨q, o⟩ with hq'
  set p₀ := towerLift g hle q o with hp₀

  have hq'mk : q' = Quotient.mk _ (QuotientGroup.mk (s := K') p₀) := by
    rw [hq', towerEquiv, Equiv.ofBijective_apply]; rfl
  have horb : (Quotient.mk _ q'.out : ACusp g K')
      = Quotient.mk _ (QuotientGroup.mk (s := K') p₀) := by
    rw [Quotient.out_eq]; exact hq'mk
  rw [Quotient.eq, orbitRel_apply, mem_orbit_iff] at horb
  obtain ⟨h, hn⟩ := horb
  obtain ⟨n, hng⟩ := Subgroup.mem_zpowers_iff.mp h.2
  have hn' : g ^ n • QuotientGroup.mk (s := K') p₀ = q'.out := hng ▸ hn
  clear hng hn h

  have hφ' : (g ^ n * p₀)⁻¹ * q'.out.out ∈ K' := by
    rw [← QuotientGroup.eq, QuotientGroup.out_eq', ← hn']; rfl
  set φ' : K' := ⟨(g ^ n * p₀)⁻¹ * q'.out.out, hφ'⟩ with hφ'def
  have hout : q'.out.out = g ^ n * p₀ * (φ' : G) := by
    rw [hφ'def]; simp [mul_assoc]
  refine ⟨⟨(φ' : G)⁻¹, K'.inv_mem φ'.2⟩, ?_⟩

  have hm' : minimalPeriod (g • ·) q'.out
      = minimalPeriod (g • ·) q.out * minimalPeriod ((acuspGen g K q) • ·) o.out := by
    rw [← hn', minimalPeriod_zpow_smul, minimalPeriod_towerLift]

  show q'.out.out⁻¹ * g ^ minimalPeriod (g • ·) q'.out * q'.out.out = _
  rw [hout, hm', ← conj_pow_eq_acuspGen_pow g q (minimalPeriod ((acuspGen g K q) • ·) o.out)]
  have hconj := towerLift_conj_zpow g hle q o
    ((minimalPeriod (g • ·) q.out * minimalPeriod ((acuspGen g K q) • ·) o.out : ℕ) : ℤ)
  rw [zpow_natCast] at hconj
  rw [← hp₀] at hconj
  rw [show ((o.out.out : K) : G)⁻¹ *
      (q.out.out⁻¹ * g ^ (minimalPeriod (g • ·) q.out * minimalPeriod ((acuspGen g K q) • ·) o.out)
        * q.out.out) * ((o.out.out : K) : G)
      = p₀⁻¹ * g ^ (minimalPeriod (g • ·) q.out * minimalPeriod ((acuspGen g K q) • ·) o.out) * p₀
    from hconj.symm]
  group

end ModularCurve.PDPairing.CuspTower
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier"
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier"
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier"

end
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier"

end Aux2CuspTower
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier"

section Aux4PDU

open Matrix CongruenceSubgroup Matrix.SpecialLinearGroup

open scoped MatrixGroups

namespace ModularCurve
p2m_export "ModularCurve" "PDPairing.coresAdd PDPairing.conjUpperMat PDPairing.conjUpperMat_apply_10 PDPairing.conjLowerMat PDPairing.conjLowerMat_conjUpperMat PDPairing.dvd_entry0 PDPairing.iotaDeg0 PDPairing.iDeg0 PDPairing.Gamma_subgroupOf_le_range_iotaDeg0 PDPairing.iotaDeg0_injective PDPairing.pushChar0 PDPairing.jDeg0 PDPairing.Gamma0Upper PDPairing.mem_Gamma0Upper PDPairing.Gamma0HUpper PDPairing.dvd_of_mem_Gamma0HUpper PDPairing.conjL0 PDPairing.heckeT0 PDPairing.heckeT0_apply PDPairing.pairF PDPairing.pairD PDPairing.pairZFun PDPairing.pairZFun_swap PDPairing.pairZ PDPairing.pairZ_apply"
namespace Period
p2m_export "ModularCurve.Period" "IsParabolicHom parabolicHoms mem_parabolicHoms_iff"
p2m_open "ModularCurve.Period ModularCurve"

variable {Γ : Subgroup SL(2, ℤ)}

end ModularCurve.Period
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier"
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier"

namespace ModularCurve
p2m_export "ModularCurve" "PDPairing.coresAdd PDPairing.conjUpperMat PDPairing.conjUpperMat_apply_10 PDPairing.conjLowerMat PDPairing.conjLowerMat_conjUpperMat PDPairing.dvd_entry0 PDPairing.iotaDeg0 PDPairing.iDeg0 PDPairing.Gamma_subgroupOf_le_range_iotaDeg0 PDPairing.iotaDeg0_injective PDPairing.pushChar0 PDPairing.jDeg0 PDPairing.Gamma0Upper PDPairing.mem_Gamma0Upper PDPairing.Gamma0HUpper PDPairing.dvd_of_mem_Gamma0HUpper PDPairing.conjL0 PDPairing.heckeT0 PDPairing.heckeT0_apply PDPairing.pairF PDPairing.pairD PDPairing.pairZFun PDPairing.pairZFun_swap PDPairing.pairZ PDPairing.pairZ_apply"
namespace PDPairing
p2m_export "ModularCurve.PDPairing" "transfer_mul toMultiplicativeRight_add toAdditiveLeft_mul coresAdd conjUpperMat conjUpperMat_apply_10 conjLowerMat conjLowerMat_conjUpperMat dvd_entry0 iotaDeg0 iDeg0 Gamma_subgroupOf_le_range_iotaDeg0 iotaDeg0_injective pushChar0 jDeg0 Gamma0Upper mem_Gamma0Upper Gamma0HUpper dvd_of_mem_Gamma0HUpper conjL0 heckeT0 heckeT0_apply omega omega_one_left omega_self_inv omega_swap sect hPrim hPrim_mul hPrim_one hPrim_unique hPrim_of omega_add_left omega_smul_left Cusp cuspGen cuspSum cuspSum_add cuspSum_smul pairF resInf pairD pairZFun pairZFun_swap pairZ pairZ_apply"
p2m_open "ModularCurve.PDPairing ModularCurve"

section Gamma0Hecke

variable (M : ℕ) (ℓ : ℕ) (A : Type*) [AddCommGroup A]

end Gamma0Hecke
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier"

section ParRestrict

p2m_open "ModularCurve.Period P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Period"

variable (R : Type*) [CommRing R] (M M' d : ℕ)

end ParRestrict
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier"

end ModularCurve.PDPairing
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier"
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier"

end Aux4PDU
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier"

section Aux2IDX

namespace ModularCurve
p2m_export "ModularCurve" "PDPairing.coresAdd PDPairing.conjUpperMat PDPairing.conjUpperMat_apply_10 PDPairing.conjLowerMat PDPairing.conjLowerMat_conjUpperMat PDPairing.dvd_entry0 PDPairing.iotaDeg0 PDPairing.iDeg0 PDPairing.Gamma_subgroupOf_le_range_iotaDeg0 PDPairing.iotaDeg0_injective PDPairing.pushChar0 PDPairing.jDeg0 PDPairing.Gamma0Upper PDPairing.mem_Gamma0Upper PDPairing.Gamma0HUpper PDPairing.dvd_of_mem_Gamma0HUpper PDPairing.conjL0 PDPairing.heckeT0 PDPairing.heckeT0_apply PDPairing.pairF PDPairing.pairD PDPairing.pairZFun PDPairing.pairZFun_swap PDPairing.pairZ PDPairing.pairZ_apply"
namespace PDPairing
p2m_export "ModularCurve.PDPairing" "transfer_mul toMultiplicativeRight_add toAdditiveLeft_mul coresAdd conjUpperMat conjUpperMat_apply_10 conjLowerMat conjLowerMat_conjUpperMat dvd_entry0 iotaDeg0 iDeg0 Gamma_subgroupOf_le_range_iotaDeg0 iotaDeg0_injective pushChar0 jDeg0 Gamma0Upper mem_Gamma0Upper Gamma0HUpper dvd_of_mem_Gamma0HUpper conjL0 heckeT0 heckeT0_apply omega omega_one_left omega_self_inv omega_swap sect hPrim hPrim_mul hPrim_one hPrim_unique hPrim_of omega_add_left omega_smul_left Cusp cuspGen cuspSum cuspSum_add cuspSum_smul pairF resInf pairD pairZFun pairZFun_swap pairZ pairZ_apply"
namespace IDX
p2m_open "ModularCurve.PDPairing ModularCurve"

open CongruenceSubgroup Matrix.SpecialLinearGroup Matrix

open scoped MatrixGroups ModularGroup

local notation "SLMOD(" N ")" =>
  @Matrix.SpecialLinearGroup.map (Fin 2) _ _ _ _ _ _ (Int.castRingHom (ZMod N))

theorem card_SL2_ZMod_four : Fintype.card (SpecialLinearGroup (Fin 2) (ZMod 4)) = 48 := by decide

theorem isUnit_col_of_det_aux :
    ∀ a b c d : ZMod 4, a * d - b * c = 1 → IsUnit a ∨ IsUnit c := by decide

theorem isUnit_col_of_det_one (g : SpecialLinearGroup (Fin 2) (ZMod 4)) :
    IsUnit ((g : Matrix (Fin 2) (Fin 2) (ZMod 4)) 0 0) ∨
      IsUnit ((g : Matrix (Fin 2) (Fin 2) (ZMod 4)) 1 0) := by
  have hdet := g.2; rw [Matrix.det_fin_two] at hdet
  exact isUnit_col_of_det_aux _ _ _ _ hdet

def U (r : ℤ) : SL(2, ℤ) := ⟨!![1, 0; r, 1], by simp [Matrix.det_fin_two]⟩

def E (s : ℤ) : SL(2, ℤ) := ⟨!![1, s; 0, 1], by simp [Matrix.det_fin_two]⟩

theorem map_U_val (x : ZMod 4) :
    ((SLMOD(4) (U (x.val : ℤ))) : Matrix (Fin 2) (Fin 2) (ZMod 4)) = !![1, 0; x, 1] := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [U, ZMod.natCast_val, ZMod.intCast_cast]

theorem map_E_val (x : ZMod 4) :
    ((SLMOD(4) (E (x.val : ℤ))) : Matrix (Fin 2) (Fin 2) (ZMod 4)) = !![1, x; 0, 1] := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [E, ZMod.natCast_val, ZMod.intCast_cast]

theorem map_neg_one :
    ((SLMOD(4) (-1 : SL(2, ℤ))) : Matrix (Fin 2) (Fin 2) (ZMod 4)) = !![-1, 0; 0, -1] := by
  ext i j; fin_cases i <;> fin_cases j <;> simp

def liftFn (a b c : ZMod 4) : SL(2, ℤ) :=
  U ((c * a).val : ℤ) * (if a = 1 then 1 else -1) * E ((a * b).val : ℤ)

theorem map_liftFn_aux : ∀ a b c d : ZMod 4, a * d - b * c = 1 → IsUnit a →
    ((SLMOD(4) (liftFn a b c)) : Matrix (Fin 2) (Fin 2) (ZMod 4)) = !![a, b; c, d] := by
  intro a b c d hdet hu
  have hmid : ((SLMOD(4) (if a = 1 then (1 : SL(2,ℤ)) else -1))
      : Matrix (Fin 2) (Fin 2) (ZMod 4)) = if a = 1 then !![1,0;0,1] else !![-1,0;0,-1] := by
    split_ifs with h
    · simp [Matrix.one_fin_two]
    · exact map_neg_one
  simp only [liftFn, map_mul, SpecialLinearGroup.coe_mul, map_U_val, map_E_val, hmid]
  split_ifs with h1 <;>
    · ext i j; fin_cases i <;> fin_cases j <;>
        · simp only [Matrix.mul_fin_two, Matrix.cons_val',
            Matrix.cons_val_fin_one, Matrix.empty_val']
          revert hdet hu h1; decide +revert

theorem mem_range_of_isUnit_00 (g : SpecialLinearGroup (Fin 2) (ZMod 4))
    (hu : IsUnit ((g : Matrix (Fin 2) (Fin 2) (ZMod 4)) 0 0)) :
    g ∈ (SLMOD(4)).range := by
  refine ⟨liftFn ((g : Matrix (Fin 2) (Fin 2) (ZMod 4)) 0 0)
    ((g : Matrix (Fin 2) (Fin 2) (ZMod 4)) 0 1)
    ((g : Matrix (Fin 2) (Fin 2) (ZMod 4)) 1 0), ?_⟩
  have hdet : (g : Matrix (Fin 2) (Fin 2) (ZMod 4)) 0 0
        * (g : Matrix (Fin 2) (Fin 2) (ZMod 4)) 1 1
      - (g : Matrix (Fin 2) (Fin 2) (ZMod 4)) 0 1
        * (g : Matrix (Fin 2) (Fin 2) (ZMod 4)) 1 0 = 1 := by
    have := g.2; rwa [Matrix.det_fin_two] at this
  apply Subtype.ext
  rw [map_liftFn_aux _ _ _ _ hdet hu]
  ext i j; fin_cases i <;> fin_cases j <;> simp

theorem SLMOD_four_surjective : Function.Surjective (SLMOD(4)) := by
  intro g
  rcases isUnit_col_of_det_one g with h0 | h1
  · exact (mem_range_of_isUnit_00 g h0)
  · have hSg : IsUnit (((SLMOD(4) ModularGroup.S * g : SpecialLinearGroup (Fin 2) (ZMod 4))
        : Matrix (Fin 2) (Fin 2) (ZMod 4)) 0 0) := by
      have : ((SLMOD(4) ModularGroup.S * g : SpecialLinearGroup (Fin 2) (ZMod 4))
          : Matrix (Fin 2) (Fin 2) (ZMod 4)) 0 0
          = - (g : Matrix (Fin 2) (Fin 2) (ZMod 4)) 1 0 := by
        simp only [SpecialLinearGroup.coe_mul, Matrix.mul_apply, Fin.sum_univ_two,
          MonoidHom.coe_mk, OneHom.coe_mk, ModularGroup.S]
        simp
      rw [this]; exact h1.neg
    obtain ⟨y, hy⟩ := mem_range_of_isUnit_00 _ hSg
    exact ⟨ModularGroup.S⁻¹ * y, by rw [map_mul, hy, map_inv, ← mul_assoc, inv_mul_cancel, one_mul]⟩

theorem index_Gamma_four : (Gamma 4).index = 48 := by
  have hcard : Nat.card (SpecialLinearGroup (Fin 2) (ZMod 4)) = 48 := by
    rw [Nat.card_eq_fintype_card]; exact card_SL2_ZMod_four
  rw [show Gamma 4 = (SLMOD(4)).ker from rfl, Subgroup.index_ker,
    (MonoidHom.range_eq_top).mpr SLMOD_four_surjective, ← hcard,
    Nat.card_congr (Subgroup.topEquiv).toEquiv]

end ModularCurve.PDPairing.IDX
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier"
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier"
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier"

end Aux2IDX
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier"

section Aux2T1NAT

section Aux1BaseTwo

namespace ModularCurve
p2m_export "ModularCurve" "PDPairing.coresAdd PDPairing.conjUpperMat PDPairing.conjUpperMat_apply_10 PDPairing.conjLowerMat PDPairing.conjLowerMat_conjUpperMat PDPairing.dvd_entry0 PDPairing.iotaDeg0 PDPairing.iDeg0 PDPairing.Gamma_subgroupOf_le_range_iotaDeg0 PDPairing.iotaDeg0_injective PDPairing.pushChar0 PDPairing.jDeg0 PDPairing.Gamma0Upper PDPairing.mem_Gamma0Upper PDPairing.Gamma0HUpper PDPairing.dvd_of_mem_Gamma0HUpper PDPairing.conjL0 PDPairing.heckeT0 PDPairing.heckeT0_apply PDPairing.pairF PDPairing.pairD PDPairing.pairZFun PDPairing.pairZFun_swap PDPairing.pairZ PDPairing.pairZ_apply"
namespace PDPairing
p2m_export "ModularCurve.PDPairing" "transfer_mul toMultiplicativeRight_add toAdditiveLeft_mul coresAdd conjUpperMat conjUpperMat_apply_10 conjLowerMat conjLowerMat_conjUpperMat dvd_entry0 iotaDeg0 iDeg0 Gamma_subgroupOf_le_range_iotaDeg0 iotaDeg0_injective pushChar0 jDeg0 Gamma0Upper mem_Gamma0Upper Gamma0HUpper dvd_of_mem_Gamma0HUpper conjL0 heckeT0 heckeT0_apply omega omega_one_left omega_self_inv omega_swap sect hPrim hPrim_mul hPrim_one hPrim_unique hPrim_of omega_add_left omega_smul_left Cusp cuspGen cuspSum cuspSum_add cuspSum_smul pairF resInf pairD pairZFun pairZFun_swap pairZ pairZ_apply"
namespace BaseTwo
p2m_open "ModularCurve.PDPairing ModularCurve"

open Matrix.SpecialLinearGroup ModularGroup CongruenceSubgroup MulAction
open scoped MatrixGroups

abbrev red2 : SL(2, ℤ) →* SL(2, ZMod 2) := Matrix.SpecialLinearGroup.map (Int.castRingHom (ZMod 2))

theorem mem_Gamma_two_iff (g : SL(2, ℤ)) : g ∈ Gamma 2 ↔ red2 g = 1 := Gamma_mem'

def g₁ : SL(2, ℤ) := ⟨!![1, 0; -1, 1], by norm_num [Matrix.det_fin_two_of]⟩

def rep : Fin 3 → SL(2, ℤ) := ![1, S, g₁]

def ustd (i : Fin 3) : SL(2, ℤ) := (rep i)⁻¹ * T ^ (2 : ℕ) * rep i

theorem red2_ustd (i : Fin 3) : red2 (ustd i) = 1 := by revert i; decide

section CuspDefs
variable (Φ : Subgroup SL(2, ℤ))

abbrev Cusp : Type := Quotient (orbitRel (Subgroup.zpowers ModularGroup.T) (SL(2, ℤ) ⧸ Φ))

noncomputable scoped instance [Φ.FiniteIndex] : Fintype (Cusp Φ) := Fintype.ofFinite _

end CuspDefs
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier"

end ModularCurve.PDPairing.BaseTwo
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.BaseTwo"
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier"
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier"

end Aux1BaseTwo
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.BaseTwo"

namespace ModularCurve
p2m_export "ModularCurve" "PDPairing.coresAdd PDPairing.conjUpperMat PDPairing.conjUpperMat_apply_10 PDPairing.conjLowerMat PDPairing.conjLowerMat_conjUpperMat PDPairing.dvd_entry0 PDPairing.iotaDeg0 PDPairing.iDeg0 PDPairing.Gamma_subgroupOf_le_range_iotaDeg0 PDPairing.iotaDeg0_injective PDPairing.pushChar0 PDPairing.jDeg0 PDPairing.Gamma0Upper PDPairing.mem_Gamma0Upper PDPairing.Gamma0HUpper PDPairing.dvd_of_mem_Gamma0HUpper PDPairing.conjL0 PDPairing.heckeT0 PDPairing.heckeT0_apply PDPairing.pairF PDPairing.pairD PDPairing.pairZFun PDPairing.pairZFun_swap PDPairing.pairZ PDPairing.pairZ_apply"
namespace PDPairing
p2m_export "ModularCurve.PDPairing" "transfer_mul toMultiplicativeRight_add toAdditiveLeft_mul coresAdd conjUpperMat conjUpperMat_apply_10 conjLowerMat conjLowerMat_conjUpperMat dvd_entry0 iotaDeg0 iDeg0 Gamma_subgroupOf_le_range_iotaDeg0 iotaDeg0_injective pushChar0 jDeg0 Gamma0Upper mem_Gamma0Upper Gamma0HUpper dvd_of_mem_Gamma0HUpper conjL0 heckeT0 heckeT0_apply omega omega_one_left omega_self_inv omega_swap sect hPrim hPrim_mul hPrim_one hPrim_unique hPrim_of omega_add_left omega_smul_left Cusp cuspGen cuspSum cuspSum_add cuspSum_smul pairF resInf pairD pairZFun pairZFun_swap pairZ pairZ_apply"
namespace T1
p2m_open "ModularCurve.PDPairing ModularCurve"

open Function MulAction Subgroup ModularCurve.PDPairing.CuspTower

variable {G : Type*} [Group G] {K' K : Subgroup G}

noncomputable scoped instance instFintypeACusp (g : G) (H : Subgroup G) [H.FiniteIndex] :
    Fintype (ACusp g H) := by
  haveI : Finite (G ⧸ H) := H.finite_quotient_of_finiteIndex
  exact Fintype.ofFinite _

variable {A : Type*} [CommGroup A]

theorem map_conj_eq (ϕ : K' →* A) (c v : K') : ϕ (c * v * c⁻¹) = ϕ v := by
  rw [map_mul, map_mul, map_inv, mul_comm (ϕ c), mul_assoc, mul_inv_cancel, mul_one]

noncomputable def innerSummand (g : G) (hle : K' ≤ K) (q : ACusp g K) (o : InnerOrbit g K' K hle q) :
    ↥K' :=
  Subgroup.subgroupOfEquivOfLe hle
    ⟨o.out.out⁻¹ * (acuspGen g K q) ^ minimalPeriod ((acuspGen g K q) • ·) o.out * o.out.out,
      QuotientGroup.out_conj_pow_minimalPeriod_mem (K'.subgroupOf K) (acuspGen g K q) o.out⟩

theorem innerSummand_coe (g : G) (hle : K' ≤ K) (q : ACusp g K) (o : InnerOrbit g K' K hle q) :
    ((innerSummand g hle q o : K') : G)
      = ((o.out.out : K) : G)⁻¹ * ((acuspGen g K q : K) : G) ^
          minimalPeriod ((acuspGen g K q) • ·) o.out * ((o.out.out : K) : G) := by
  simp [innerSummand]

theorem transfer_eq_prod_sigma (g : G) (hle : K' ≤ K) [K'.FiniteIndex] [K.FiniteIndex]
    (ϕ : K' →* A) :
    MonoidHom.transfer ϕ g = ∏ q : ACusp g K, ∏ o : InnerOrbit g K' K hle q,
      ϕ (innerSummand g hle q o) := by
  haveI : Finite (G ⧸ K) := K.finite_quotient_of_finiteIndex
  haveI : ∀ q : ACusp g K, Fintype (InnerOrbit g K' K hle q) := fun q => by
    haveI : Finite (K ⧸ K'.subgroupOf K) := (K'.subgroupOf K).finite_quotient_of_finiteIndex
    exact Fintype.ofFinite _
  rw [MonoidHom.transfer_eq_prod_quotient_orbitRel_zpowers_quot,
    ← Equiv.prod_comp (towerEquiv g hle)]
  rw [Fintype.prod_sigma]
  refine Finset.prod_congr (by congr 1) fun q _ => ?_
  refine Finset.prod_congr (by congr 1; exact Subsingleton.elim _ _) fun o _ => ?_
  obtain ⟨c', hc'⟩ := acuspGen_towerEquiv_conj g hle q o
  rw [← map_conj_eq ϕ c' (innerSummand g hle q o)]
  congr 1
  apply Subtype.ext
  simp only [Subgroup.coe_mul, innerSummand_coe]
  exact hc'

theorem prod_innerSummand_eq_transfer (g : G) (hle : K' ≤ K) [K'.FiniteIndex] [K.FiniteIndex]
    (ϕ : K' →* A) (q : ACusp g K) :
    haveI : Fintype (InnerOrbit g K' K hle q) := by
      haveI : Finite (K ⧸ K'.subgroupOf K) := (K'.subgroupOf K).finite_quotient_of_finiteIndex
      exact Fintype.ofFinite _
    ∏ o : InnerOrbit g K' K hle q, ϕ (innerSummand g hle q o)
      = MonoidHom.transfer
          (ϕ.comp (Subgroup.subgroupOfEquivOfLe hle).toMonoidHom)
          (acuspGen g K q) := by
  haveI : Finite (K ⧸ K'.subgroupOf K) := (K'.subgroupOf K).finite_quotient_of_finiteIndex
  haveI : Fintype (InnerOrbit g K' K hle q) := Fintype.ofFinite _
  rw [MonoidHom.transfer_eq_prod_quotient_orbitRel_zpowers_quot]
  refine Finset.prod_congr ?_ fun o _ => rfl
  congr 1
  exact Subsingleton.elim _ _

theorem transfer_transfer (g : G) (hle : K' ≤ K) [K'.FiniteIndex] [K.FiniteIndex]
    (ϕ : K' →* A) :
    MonoidHom.transfer
      (MonoidHom.transfer (ϕ.comp (Subgroup.subgroupOfEquivOfLe hle).toMonoidHom) : K →* A) g
    = MonoidHom.transfer ϕ g := by
  rw [MonoidHom.transfer_eq_prod_quotient_orbitRel_zpowers_quot
    (H := K) (ϕ := MonoidHom.transfer _) g,
    transfer_eq_prod_sigma g hle ϕ]
  refine Finset.prod_congr (by congr 1) fun q _ =>
    (prod_innerSummand_eq_transfer g hle ϕ q).symm

section NAT

variable {G₁ : Type*} [Group G₁] {G₂ : Type*} [Group G₂] (σ : G₁ ≃* G₂) (L : Subgroup G₂)

def quotCongr : G₁ ⧸ (L.comap σ.toMonoidHom) ≃ G₂ ⧸ L :=
  Quotient.congr σ.toEquiv fun a b => by
    rw [QuotientGroup.leftRel_apply, QuotientGroup.leftRel_apply, Subgroup.mem_comap,
      map_mul, map_inv]; rfl

@[scoped simp] theorem quotCongr_mk (a : G₁) :
    quotCongr σ L (QuotientGroup.mk a) = QuotientGroup.mk (σ a) := rfl

theorem quotCongr_smul (h : G₁) (x : G₁ ⧸ (L.comap σ.toMonoidHom)) :
    quotCongr σ L (h • x) = (σ h) • (quotCongr σ L x) := by
  refine x.induction_on fun a => ?_
  show QuotientGroup.mk (s := L) (σ (h * a)) = (σ h) • QuotientGroup.mk (s := L) (σ a)
  rw [map_mul]; rfl

theorem quotCongr_zpow_smul (h : G₁) (n : ℤ) (x : G₁ ⧸ (L.comap σ.toMonoidHom)) :
    quotCongr σ L (h ^ n • x) = (σ h) ^ n • (quotCongr σ L x) := by
  rw [quotCongr_smul, map_zpow]

theorem minimalPeriod_quotCongr (h : G₁) (x : G₁ ⧸ (L.comap σ.toMonoidHom)) :
    minimalPeriod ((σ h) • ·) (quotCongr σ L x) = minimalPeriod (h • ·) x := by
  have hiter : ∀ n : ℕ, (σ h) ^ n • (quotCongr σ L x) = quotCongr σ L (h ^ n • x) := fun n => by
    rw [← map_pow, ← quotCongr_smul]
  apply Nat.dvd_antisymm <;> rw [← pow_smul_eq_iff_minimalPeriod_dvd]
  · rw [hiter]; exact congrArg _ ((pow_smul_eq_iff_minimalPeriod_dvd).mpr dvd_rfl)
  · have h' := (pow_smul_eq_iff_minimalPeriod_dvd (a := σ h) (b := quotCongr σ L x)
      (n := minimalPeriod ((σ h) • ·) (quotCongr σ L x))).mpr dvd_rfl
    rw [hiter] at h'; exact (quotCongr σ L).injective h'

def acuspCongr (h : G₁) : ACusp h (L.comap σ.toMonoidHom) ≃ ACusp (σ h) L :=
  Quotient.congr (quotCongr σ L) fun a b => by
    rw [orbitRel_apply, orbitRel_apply, mem_orbit_iff, mem_orbit_iff]
    constructor
    · rintro ⟨hh, hn⟩
      obtain ⟨n, hng⟩ := Subgroup.mem_zpowers_iff.mp hh.2
      have hn' : h ^ n • b = a := hng ▸ hn
      exact ⟨⟨(σ h) ^ n, n, rfl⟩, by
        show (σ h) ^ n • (quotCongr σ L b) = quotCongr σ L a
        rw [← quotCongr_zpow_smul]; exact congrArg _ hn'⟩
    · rintro ⟨hh, hn⟩
      obtain ⟨n, hng⟩ := Subgroup.mem_zpowers_iff.mp hh.2
      have hn' : (σ h) ^ n • (quotCongr σ L b) = quotCongr σ L a := hng ▸ hn
      refine ⟨⟨h ^ n, n, rfl⟩, (quotCongr σ L).injective ?_⟩
      show quotCongr σ L (h ^ n • b) = quotCongr σ L a
      rw [quotCongr_zpow_smul]; exact hn'

theorem acuspGen_acuspCongr_conj [L.FiniteIndex]
    [(L.comap σ.toMonoidHom).FiniteIndex] (h : G₁) (q' : ACusp h (L.comap σ.toMonoidHom)) :
    ∃ l : L, ((acuspGen (σ h) L (acuspCongr σ L h q') : L) : G₂)
      = (l : G₂)
        * (σ.toMonoidHom.subgroupComap L (acuspGen h (L.comap σ.toMonoidHom) q') : G₂)
        * (l : G₂)⁻¹ := by
  haveI : Finite (G₂ ⧸ L) := L.finite_quotient_of_finiteIndex
  set q := acuspCongr σ L h q' with hq

  have hqc : quotCongr σ L q'.out = QuotientGroup.mk (s := L) (σ q'.out.out) := by
    conv_lhs => rw [← QuotientGroup.out_eq' q'.out]
    rfl
  have hqmk : q = Quotient.mk _ (quotCongr σ L q'.out) := by
    conv_lhs => rw [hq, ← Quotient.out_eq q', show acuspCongr σ L h ⟦q'.out⟧
      = ⟦quotCongr σ L q'.out⟧ from rfl]
  have horb : (Quotient.mk _ q.out : ACusp (σ h) L)
      = Quotient.mk _ (quotCongr σ L q'.out) := by rw [Quotient.out_eq]; exact hqmk
  rw [Quotient.eq, orbitRel_apply, mem_orbit_iff] at horb
  obtain ⟨hh, hn⟩ := horb
  obtain ⟨n, hng⟩ := Subgroup.mem_zpowers_iff.mp hh.2
  have hn' : (σ h) ^ n • (quotCongr σ L q'.out) = q.out := hng ▸ hn
  clear hng hn hh
  rw [hqc] at hn'

  have hl : q.out.out⁻¹ * ((σ h) ^ n * σ (q'.out.out)) ∈ L := by
    rw [← QuotientGroup.eq, QuotientGroup.out_eq']; exact hn'.symm
  refine ⟨⟨_, hl⟩, ?_⟩
  have hm' : minimalPeriod ((σ h) • ·) q.out = minimalPeriod (h • ·) q'.out := by
    rw [← hn']; conv_lhs => rw [← hqc]
    rw [← quotCongr_zpow_smul, minimalPeriod_quotCongr, minimalPeriod_zpow_smul]
  have hscoe : (σ.toMonoidHom.subgroupComap L (acuspGen h (L.comap σ.toMonoidHom) q') : G₂)
      = (σ (q'.out.out))⁻¹ * (σ h) ^ minimalPeriod (h • ·) q'.out * σ (q'.out.out) := by
    show σ _ = _; simp only [acuspGen, map_mul, map_inv, map_pow]
  show q.out.out⁻¹ * (σ h) ^ minimalPeriod ((σ h) • ·) q.out * q.out.out = _
  rw [hm', hscoe, Subgroup.coe_mk]

  group

scoped instance finiteIndex_comap_mulEquiv [hL : L.FiniteIndex] :
    (L.comap σ.toMonoidHom).FiniteIndex :=
  ⟨by rw [L.index_comap_of_surjective σ.surjective]; exact hL.1⟩

theorem transfer_congr [L.FiniteIndex] (χ : ↥L →* A) (h : G₁) :
    MonoidHom.transfer χ (σ h) = MonoidHom.transfer (χ.comp (σ.toMonoidHom.subgroupComap L)) h := by
  haveI : Finite (G₁ ⧸ L.comap σ.toMonoidHom) := (L.comap σ.toMonoidHom).finite_quotient_of_finiteIndex
  haveI : Fintype (ACusp h (L.comap σ.toMonoidHom)) := Fintype.ofFinite _
  rw [MonoidHom.transfer_eq_prod_quotient_orbitRel_zpowers_quot (ϕ := χ) (σ h),
    MonoidHom.transfer_eq_prod_quotient_orbitRel_zpowers_quot
      (ϕ := χ.comp (σ.toMonoidHom.subgroupComap L)) h,
    ← Equiv.prod_comp (acuspCongr σ L h)]
  refine Finset.prod_congr (by congr 1) fun q' _ => ?_
  obtain ⟨l, hlconj⟩ := acuspGen_acuspCongr_conj σ L h q'
  have heq : acuspGen (σ h) L (acuspCongr σ L h q')
      = l * (σ.toMonoidHom.subgroupComap L (acuspGen h (L.comap σ.toMonoidHom) q')) * l⁻¹ := by
    apply Subtype.ext; simp only [Subgroup.coe_mul, Subgroup.coe_inv, hlconj]
  show χ (acuspGen (σ h) L (acuspCongr σ L h q')) = _
  rw [heq, map_conj_eq χ l, MonoidHom.comp_apply]
  rfl

end NAT
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.BaseTwo"

section CoresCores

variable {G : Type*} [Group G] {K H G' : Subgroup G}
variable {R : Type*} [CommRing R]

noncomputable def cores {Φ' Φ : Subgroup G} (h : Φ' ≤ Φ) [Φ'.FiniteIndex]
    (x : Additive Φ' →+ R) : Additive Φ →+ R :=
  MonoidHom.toAdditiveLeft
    (MonoidHom.transfer (AddMonoidHom.toMultiplicativeRight
      (x.comp (MonoidHom.toAdditive (Subgroup.subgroupOfEquivOfLe h).toMonoidHom))))

scoped instance finiteIndex_comap_equiv (hHG : H ≤ G') (L : Subgroup ↥H) [hL : L.FiniteIndex] :
    (L.comap (Subgroup.subgroupOfEquivOfLe hHG).toMonoidHom).FiniteIndex :=
  ⟨by rw [L.index_comap_of_surjective (Subgroup.subgroupOfEquivOfLe hHG).surjective]; exact hL.1⟩

theorem transfer_congr_subgroupOf (hHG : H ≤ G') (L : Subgroup ↥H) [L.FiniteIndex]
    (χ : ↥L →* A) (h : ↥(H.subgroupOf G')) :
    MonoidHom.transfer χ ((Subgroup.subgroupOfEquivOfLe hHG) h)
      = MonoidHom.transfer
          (χ.comp ((Subgroup.subgroupOfEquivOfLe hHG).toMonoidHom.subgroupComap L)) h :=
  transfer_congr (Subgroup.subgroupOfEquivOfLe hHG) L χ h

theorem cores_cores (hKH : K ≤ H) (hHG : H ≤ G') [K.FiniteIndex] [H.FiniteIndex]
    (x : Additive K →+ R) :
    cores hHG (cores hKH x) = cores (hKH.trans hHG) x := by
  have hle : K.subgroupOf G' ≤ H.subgroupOf G' := Subgroup.subgroupOf_mono G' hKH
  have hchareq :
      (AddMonoidHom.toMultiplicativeRight
        ((cores hKH x).comp (MonoidHom.toAdditive (Subgroup.subgroupOfEquivOfLe hHG).toMonoidHom)))
      = MonoidHom.transfer
          ((AddMonoidHom.toMultiplicativeRight
              (x.comp (MonoidHom.toAdditive
                (Subgroup.subgroupOfEquivOfLe (hKH.trans hHG)).toMonoidHom))).comp
            (Subgroup.subgroupOfEquivOfLe hle).toMonoidHom) := by

    ext hh

    set χ := AddMonoidHom.toMultiplicativeRight
      (x.comp (MonoidHom.toAdditive (Subgroup.subgroupOfEquivOfLe hKH).toMonoidHom))
    show MonoidHom.transfer χ ((Subgroup.subgroupOfEquivOfLe hHG) hh) = _
    rw [transfer_congr_subgroupOf hHG (K.subgroupOf H) χ hh]

    congr 1
  have h := transfer_transfer (G := ↥G') (K' := K.subgroupOf G') (K := H.subgroupOf G')
    (A := Multiplicative R)
  show MonoidHom.toAdditiveLeft (MonoidHom.transfer
      (AddMonoidHom.toMultiplicativeRight
        ((cores hKH x).comp (MonoidHom.toAdditive (Subgroup.subgroupOfEquivOfLe hHG).toMonoidHom))))
    = MonoidHom.toAdditiveLeft (MonoidHom.transfer
        (AddMonoidHom.toMultiplicativeRight
          (x.comp (MonoidHom.toAdditive
            (Subgroup.subgroupOfEquivOfLe (hKH.trans hHG)).toMonoidHom))))
  rw [hchareq]
  exact congrArg _ (MonoidHom.ext fun g' => h g' hle _)

end CoresCores
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.BaseTwo"

end ModularCurve.PDPairing.T1
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.BaseTwo P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.T1"
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.BaseTwo"
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.BaseTwo"

end Aux2T1NAT
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.BaseTwo P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.T1"

namespace ModularCurve
p2m_export "ModularCurve" "PDPairing.coresAdd PDPairing.conjUpperMat PDPairing.conjUpperMat_apply_10 PDPairing.conjLowerMat PDPairing.conjLowerMat_conjUpperMat PDPairing.dvd_entry0 PDPairing.iotaDeg0 PDPairing.iDeg0 PDPairing.Gamma_subgroupOf_le_range_iotaDeg0 PDPairing.iotaDeg0_injective PDPairing.pushChar0 PDPairing.jDeg0 PDPairing.Gamma0Upper PDPairing.mem_Gamma0Upper PDPairing.Gamma0HUpper PDPairing.dvd_of_mem_Gamma0HUpper PDPairing.conjL0 PDPairing.heckeT0 PDPairing.heckeT0_apply PDPairing.pairF PDPairing.pairD PDPairing.pairZFun PDPairing.pairZFun_swap PDPairing.pairZ PDPairing.pairZ_apply"
namespace PDPairing
p2m_export "ModularCurve.PDPairing" "transfer_mul toMultiplicativeRight_add toAdditiveLeft_mul coresAdd conjUpperMat conjUpperMat_apply_10 conjLowerMat conjLowerMat_conjUpperMat dvd_entry0 iotaDeg0 iDeg0 Gamma_subgroupOf_le_range_iotaDeg0 iotaDeg0_injective pushChar0 jDeg0 Gamma0Upper mem_Gamma0Upper Gamma0HUpper dvd_of_mem_Gamma0HUpper conjL0 heckeT0 heckeT0_apply omega omega_one_left omega_self_inv omega_swap sect hPrim hPrim_mul hPrim_one hPrim_unique hPrim_of omega_add_left omega_smul_left Cusp cuspGen cuspSum cuspSum_add cuspSum_smul pairF resInf pairD pairZFun pairZFun_swap pairZ pairZ_apply"
namespace TD
p2m_open "ModularCurve.PDPairing ModularCurve"

section Prim

variable {Φ : Type*} [Group Φ] {R : Type*} [CommRing R]

variable [IsFreeGroup Φ]

end Prim
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.BaseTwo P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.T1"

section Orientation

end Orientation
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.BaseTwo P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.T1"

section CoresPrimitive

open MulAction

variable {G : Type*} [Group G] (K : Subgroup G) [Fintype (G ⧸ K)] {R : Type*} [CommRing R]
variable (sec : G ⧸ K → G) (hsec : ∀ q : G ⧸ K, (sec q : G ⧸ K) = q)

include hsec in
omit [Fintype (G ⧸ K)] in
theorem gamma_mem (q : G ⧸ K) (g : G) : (sec q)⁻¹ * g * sec (g⁻¹ • q) ∈ K := by
  have h : ((sec q : G) : G ⧸ K) = ((g * sec (g⁻¹ • q) : G) : G ⧸ K) := by
    rw [← smul_eq_mul, ← MulAction.Quotient.smul_coe, hsec, hsec, smul_inv_smul]
  rw [mul_assoc]
  exact QuotientGroup.eq.mp h

def gam (q : G ⧸ K) (g : G) : K := ⟨(sec q)⁻¹ * g * sec (g⁻¹ • q), gamma_mem K sec hsec q g⟩

omit [Fintype (G ⧸ K)] in
@[scoped simp] theorem coe_gam (q : G ⧸ K) (g : G) :
    ((gam K sec hsec q g : K) : G) = (sec q)⁻¹ * g * sec (g⁻¹ • q) := rfl

include hsec in
omit [Fintype (G ⧸ K)] in
theorem secChange_mem (sec' : G ⧸ K → G) (hsec' : ∀ q : G ⧸ K, (sec' q : G ⧸ K) = q) (q : G ⧸ K) :
    (sec q)⁻¹ * sec' q ∈ K := by
  have h : ((sec q : G) : G ⧸ K) = ((sec' q : G) : G ⧸ K) := by rw [hsec, hsec']
  exact QuotientGroup.eq.mp h

def kSec (sec' : G ⧸ K → G) (hsec' : ∀ q : G ⧸ K, (sec' q : G ⧸ K) = q) (q : G ⧸ K) : K :=
  ⟨(sec q)⁻¹ * sec' q, secChange_mem K sec hsec sec' hsec' q⟩

omit [Fintype (G ⧸ K)] in
@[scoped simp] theorem coe_kSec (sec' : G ⧸ K → G) (hsec' : ∀ q : G ⧸ K, (sec' q : G ⧸ K) = q) (q : G ⧸ K) :
    ((kSec K sec hsec sec' hsec' q : K) : G) = (sec q)⁻¹ * sec' q := rfl

end CoresPrimitive
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.BaseTwo P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.T1"

section Rows

open MulAction

def IsPar (Φ : Subgroup SL(2, ℤ)) {A : Type*} [AddCommGroup A] (φ : Additive Φ →+ A) : Prop :=
  ∀ γ : Φ, ((γ : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ).trace ^ 2 = 4 → φ (Additive.ofMul γ) = 0

variable {R : Type*} [CommRing R]

def parSub (Φ : Subgroup SL(2, ℤ)) (R : Type*) [CommRing R] : Submodule R (Additive Φ →+ R) where
  carrier := {φ | IsPar Φ φ}
  zero_mem' := fun _ _ => rfl
  add_mem' := by
    intro φ ψ hφ hψ γ hγ
    show φ (Additive.ofMul γ) + ψ (Additive.ofMul γ) = 0
    rw [hφ γ hγ, hψ γ hγ, add_zero]
  smul_mem' := by
    intro c φ hφ γ hγ
    show c • φ (Additive.ofMul γ) = 0
    rw [hφ γ hγ, smul_zero]

theorem monoidHom_SL2Z_eq_one [Invertible (6 : R)] (f : SL(2, ℤ) →* Multiplicative R) : f = 1 := by
  have hS4 : ModularGroup.S ^ 4 = (1 : SL(2, ℤ)) := by decide
  have hST6 : (ModularGroup.S * ModularGroup.T) ^ 6 = (1 : SL(2, ℤ)) := by decide
  have hinv6 : ⅟(6 : R) * 6 = 1 := invOf_mul_self _
  set a : R := Multiplicative.toAdd (f ModularGroup.S) with ha_def
  set b : R := Multiplicative.toAdd (f ModularGroup.T) with hb_def
  have h1 : (4 : R) * a = 0 := by
    have h := congrArg (fun x : SL(2, ℤ) => Multiplicative.toAdd (f x)) hS4
    simp only [toAdd_pow, map_one, toAdd_one] at h
    simpa [nsmul_eq_mul] using h
  have h2 : (6 : R) * a + 6 * b = 0 := by
    have h := congrArg (fun x : SL(2, ℤ) => Multiplicative.toAdd (f x)) hST6
    simp only [map_pow, map_mul, toAdd_pow, toAdd_mul, map_one, toAdd_one] at h
    simp only [nsmul_eq_mul, mul_add] at h
    linear_combination h
  have ha : a = 0 := by
    linear_combination (9 * ⅟(6 : R) ^ 2) * h1 + (-6 * ⅟(6 : R) * a - a) * hinv6
  have hb : b = 0 := by
    rw [ha, mul_zero, zero_add] at h2
    linear_combination ⅟(6 : R) * h2 + (-b) * hinv6
  have hfS : f ModularGroup.S = 1 := by
    rw [← ofAdd_toAdd (f ModularGroup.S), ← ha_def, ha, ofAdd_zero]
  have hfT : f ModularGroup.T = 1 := by
    rw [← ofAdd_toAdd (f ModularGroup.T), ← hb_def, hb, ofAdd_zero]
  refine MonoidHom.ext (fun g => ?_)
  have hg : g ∈ Subgroup.closure {ModularGroup.S, ModularGroup.T} := by
    rw [SpecialLinearGroup.SL2Z_generators]; trivial
  rw [MonoidHom.one_apply]
  induction hg using Subgroup.closure_induction with
  | mem x hx =>
    rcases hx with rfl | hx
    · exact hfS
    · rw [Set.mem_singleton_iff] at hx
      rw [hx]; exact hfT
  | one => exact map_one f
  | mul x y _ _ hx hy => rw [map_mul, hx, hy, mul_one]
  | inv x _ hx => rw [map_inv, hx, inv_one]

theorem cuspSum_character_eq_zero (Φ : Subgroup SL(2, ℤ)) [Φ.FiniteIndex] [Invertible (6 : R)]
    (χ : Additive Φ →+ R) : cuspSum Φ (fun g => χ (Additive.ofMul g)) = 0 := by
  classical
  have key := MonoidHom.transfer_eq_prod_quotient_orbitRel_zpowers_quot
    (AddMonoidHom.toMultiplicativeRight χ) ModularGroup.T
  have htriv : MonoidHom.transfer (AddMonoidHom.toMultiplicativeRight χ) =
      (1 : SL(2, ℤ) →* Multiplicative R) := monoidHom_SL2Z_eq_one _
  rw [htriv, MonoidHom.one_apply] at key
  have key2 := congrArg Multiplicative.toAdd key
  rw [toAdd_one, toAdd_prod] at key2
  rw [cuspSum]
  refine Eq.trans ?_ key2.symm
  refine Finset.sum_congr rfl (fun q _ => ?_)
  simp [cuspGen]

theorem cuspSum_eq_zero_of_map_mul (Φ : Subgroup SL(2, ℤ)) [Φ.FiniteIndex] [Invertible (6 : R)]
    (d : Φ → R) (hd : ∀ g g', d (g * g') = d g + d g') : cuspSum Φ d = 0 := by
  have hd1 : d 1 = 0 := by
    have h := hd 1 1
    rw [one_mul] at h
    linear_combination -h
  let χ : Additive Φ →+ R :=
    { toFun := fun x => d (Additive.toMul x)
      map_zero' := hd1
      map_add' := fun x y => hd (Additive.toMul x) (Additive.toMul y) }
  exact cuspSum_character_eq_zero Φ χ

theorem cuspSum_sub (Φ : Subgroup SL(2, ℤ)) [Φ.FiniteIndex] (f g : Φ → R) :
    cuspSum Φ (f - g) = cuspSum Φ f - cuspSum Φ g := by
  simp [cuspSum]

theorem cuspSum_primitive_congr (Φ : Subgroup SL(2, ℤ)) [Φ.FiniteIndex] [Invertible (6 : R)]
    (f f' : Φ → R) (c : Φ → Φ → R) (hf : ∀ g g', f (g * g') = f g + f g' - c g g')
    (hf' : ∀ g g', f' (g * g') = f' g + f' g' - c g g') : cuspSum Φ f = cuspSum Φ f' := by
  have h := cuspSum_eq_zero_of_map_mul Φ (f - f') (by
    intro g g'
    simp only [Pi.sub_apply, hf, hf']
    ring)
  rwa [cuspSum_sub, sub_eq_zero] at h

theorem pairF_add_left (Φ : Subgroup SL(2, ℤ)) [Φ.FiniteIndex] [IsFreeGroup Φ] [Invertible (2 : R)]
    [Invertible (6 : R)] (φ₁ φ₂ ψ : Additive Φ →+ R) :
    pairF Φ (φ₁ + φ₂) ψ = pairF Φ φ₁ ψ + pairF Φ φ₂ ψ := by
  have h := cuspSum_primitive_congr Φ (hPrim (φ₁ + φ₂) ψ) (hPrim φ₁ ψ + hPrim φ₂ ψ)
    (omega (φ₁ + φ₂) ψ) (hPrim_mul _ _) (by
      intro g g'
      simp only [Pi.add_apply, hPrim_mul, omega_add_left]
      ring)
  rw [pairF, pairF, pairF, h, cuspSum_add]
  ring

theorem pairF_smul_left (Φ : Subgroup SL(2, ℤ)) [Φ.FiniteIndex] [IsFreeGroup Φ] [Invertible (2 : R)]
    [Invertible (6 : R)] (r : R) (φ ψ : Additive Φ →+ R) :
    pairF Φ (r • φ) ψ = r * pairF Φ φ ψ := by
  have h := cuspSum_primitive_congr Φ (hPrim (r • φ) ψ) (r • hPrim φ ψ)
    (omega (r • φ) ψ) (hPrim_mul _ _) (by
      intro g g'
      simp only [Pi.smul_apply, hPrim_mul, omega_smul_left]
      ring)
  rw [pairF, pairF, h, cuspSum_smul]
  ring

theorem pairF_swap (Φ : Subgroup SL(2, ℤ)) [Φ.FiniteIndex] [IsFreeGroup Φ] [Invertible (2 : R)]
    [Invertible (6 : R)] (φ ψ : Additive Φ →+ R) : pairF Φ ψ φ = - pairF Φ φ ψ := by
  have h := cuspSum_primitive_congr Φ (hPrim ψ φ) (-hPrim φ ψ)
    (omega ψ φ) (hPrim_mul _ _) (by
      intro g g'
      simp only [Pi.neg_apply, hPrim_mul, omega_swap φ ψ]
      ring)
  have hneg : cuspSum Φ (-hPrim φ ψ) = - cuspSum Φ (hPrim φ ψ) := by
    simp [cuspSum, Finset.sum_neg_distrib]
  rw [pairF, pairF, h, hneg]
  ring

noncomputable def cores {Φ' Φ : Subgroup SL(2, ℤ)} (h : Φ' ≤ Φ) [Φ'.FiniteIndex]
    (x : Additive Φ' →+ R) : Additive Φ →+ R :=
  MonoidHom.toAdditiveLeft
    (MonoidHom.transfer (AddMonoidHom.toMultiplicativeRight
      (x.comp (MonoidHom.toAdditive (Subgroup.subgroupOfEquivOfLe h).toMonoidHom))))

def res {Φ' Φ : Subgroup SL(2, ℤ)} (h : Φ' ≤ Φ) (y : Additive Φ →+ R) : Additive Φ' →+ R :=
  y.comp (MonoidHom.toAdditive (Subgroup.inclusion h))

section PlusMinus
open Matrix Matrix.SpecialLinearGroup ModularGroup

private def _root_.ModularCurve.PDPairing.TD.pm (Φ : Subgroup SL(2, ℤ)) : Subgroup SL(2, ℤ) where
  carrier := {g | g ∈ Φ ∨ -g ∈ Φ}
  one_mem' := Or.inl Φ.one_mem
  mul_mem' := by
    rintro a b (ha | ha) (hb | hb)
    · exact Or.inl (Φ.mul_mem ha hb)
    · right
      have h := Φ.mul_mem ha hb
      rwa [mul_neg] at h
    · right
      have h := Φ.mul_mem ha hb
      rwa [neg_mul] at h
    · left
      have h := Φ.mul_mem ha hb
      rwa [neg_mul, mul_neg, neg_neg] at h
  inv_mem' := by
    rintro a (ha | ha)
    · exact Or.inl (Φ.inv_mem ha)
    · right
      have h := Φ.inv_mem ha
      have hinv : (-a)⁻¹ = -a⁻¹ := by
        refine inv_eq_of_mul_eq_one_right ?_
        rw [neg_mul, mul_neg, neg_neg, mul_inv_cancel]
      rwa [hinv] at h

p2m_export "ModularCurve.PDPairing.TD" "pm"
theorem le_pm (Φ : Subgroup SL(2, ℤ)) : Φ ≤ pm Φ := fun _ hg => Or.inl hg

scoped instance pm_finiteIndex (Φ : Subgroup SL(2, ℤ)) [Φ.FiniteIndex] : (pm Φ).FiniteIndex :=
  Subgroup.finiteIndex_of_le (le_pm Φ)

end PlusMinus
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.BaseTwo P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.T1"

end Rows
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.BaseTwo P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.T1"

section CDS3Group

open CongruenceSubgroup MulAction Function

variable {R : Type*} [CommRing R]

variable (Φ : Subgroup SL(2, ℤ)) [Φ.FiniteIndex]

variable {Φ}

variable (Φ)

theorem ustd_mem (i : Fin 3) : ModularCurve.PDPairing.BaseTwo.ustd i ∈ Gamma 2 :=
  (ModularCurve.PDPairing.BaseTwo.mem_Gamma_two_iff _).mpr (ModularCurve.PDPairing.BaseTwo.red2_ustd i)

def U (i : Fin 3) : ↥(Gamma 2) := ⟨ModularCurve.PDPairing.BaseTwo.ustd i, ustd_mem i⟩

end CDS3Group
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.BaseTwo P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.T1"

section CDS3ParFace

open CongruenceSubgroup MulAction Function ModularGroup

variable {R : Type*} [CommRing R]
variable (Φ : Subgroup SL(2, ℤ))

variable [Φ.FiniteIndex]

variable {Φ}

end CDS3ParFace
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.BaseTwo P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.T1"

end ModularCurve.PDPairing.TD
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.BaseTwo P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.T1 P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.TD"
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.BaseTwo P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.T1"
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.BaseTwo P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.T1"

namespace ModularCurve
p2m_export "ModularCurve" "PDPairing.coresAdd PDPairing.conjUpperMat PDPairing.conjUpperMat_apply_10 PDPairing.conjLowerMat PDPairing.conjLowerMat_conjUpperMat PDPairing.dvd_entry0 PDPairing.iotaDeg0 PDPairing.iDeg0 PDPairing.Gamma_subgroupOf_le_range_iotaDeg0 PDPairing.iotaDeg0_injective PDPairing.pushChar0 PDPairing.jDeg0 PDPairing.Gamma0Upper PDPairing.mem_Gamma0Upper PDPairing.Gamma0HUpper PDPairing.dvd_of_mem_Gamma0HUpper PDPairing.conjL0 PDPairing.heckeT0 PDPairing.heckeT0_apply PDPairing.pairF PDPairing.pairD PDPairing.pairZFun PDPairing.pairZFun_swap PDPairing.pairZ PDPairing.pairZ_apply"
namespace PDPairing
p2m_export "ModularCurve.PDPairing" "transfer_mul toMultiplicativeRight_add toAdditiveLeft_mul coresAdd conjUpperMat conjUpperMat_apply_10 conjLowerMat conjLowerMat_conjUpperMat dvd_entry0 iotaDeg0 iDeg0 Gamma_subgroupOf_le_range_iotaDeg0 iotaDeg0_injective pushChar0 jDeg0 Gamma0Upper mem_Gamma0Upper Gamma0HUpper dvd_of_mem_Gamma0HUpper conjL0 heckeT0 heckeT0_apply omega omega_one_left omega_self_inv omega_swap sect hPrim hPrim_mul hPrim_one hPrim_unique hPrim_of omega_add_left omega_smul_left Cusp cuspGen cuspSum cuspSum_add cuspSum_smul pairF resInf pairD pairZFun pairZFun_swap pairZ pairZ_apply"
namespace Schreier
p2m_open "ModularCurve.PDPairing ModularCurve"

variable {G : Type*} [Group G] {ι : Type*} (a : ι → G)

end ModularCurve.PDPairing.Schreier
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.BaseTwo P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.T1 P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.TD"
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.BaseTwo P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.T1 P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.TD"
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.BaseTwo P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.T1 P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.TD"

namespace ModularCurve
p2m_export "ModularCurve" "PDPairing.coresAdd PDPairing.conjUpperMat PDPairing.conjUpperMat_apply_10 PDPairing.conjLowerMat PDPairing.conjLowerMat_conjUpperMat PDPairing.dvd_entry0 PDPairing.iotaDeg0 PDPairing.iDeg0 PDPairing.Gamma_subgroupOf_le_range_iotaDeg0 PDPairing.iotaDeg0_injective PDPairing.pushChar0 PDPairing.jDeg0 PDPairing.Gamma0Upper PDPairing.mem_Gamma0Upper PDPairing.Gamma0HUpper PDPairing.dvd_of_mem_Gamma0HUpper PDPairing.conjL0 PDPairing.heckeT0 PDPairing.heckeT0_apply PDPairing.pairF PDPairing.pairD PDPairing.pairZFun PDPairing.pairZFun_swap PDPairing.pairZ PDPairing.pairZ_apply"
namespace PDPairing
p2m_export "ModularCurve.PDPairing" "transfer_mul toMultiplicativeRight_add toAdditiveLeft_mul coresAdd conjUpperMat conjUpperMat_apply_10 conjLowerMat conjLowerMat_conjUpperMat dvd_entry0 iotaDeg0 iDeg0 Gamma_subgroupOf_le_range_iotaDeg0 iotaDeg0_injective pushChar0 jDeg0 Gamma0Upper mem_Gamma0Upper Gamma0HUpper dvd_of_mem_Gamma0HUpper conjL0 heckeT0 heckeT0_apply omega omega_one_left omega_self_inv omega_swap sect hPrim hPrim_mul hPrim_one hPrim_unique hPrim_of omega_add_left omega_smul_left Cusp cuspGen cuspSum cuspSum_add cuspSum_smul pairF resInf pairD pairZFun pairZFun_swap pairZ pairZ_apply"
namespace TD
p2m_open "ModularCurve.PDPairing ModularCurve"

section GlueA

open CongruenceSubgroup MulAction Function ModularGroup ModularCurve.Sanov ModularCurve.PDPairing.SanPM ModularCurve.PDPairing.SanThree ModularCurve.PDPairing.Schreier

variable {R : Type*} [CommRing R]

variable (Φ : Subgroup SL(2, ℤ))

abbrev VΦ : Type := ↥sanovSubgroup ⧸ Φ.subgroupOf sanovSubgroup

noncomputable abbrev sanL : Fin 2 → ↥sanovSubgroup := fun i => sanovBasis i

private theorem range_sanL : Set.range sanL = {⟨sanovA, sanovA_mem⟩, ⟨sanovB, sanovB_mem⟩} := by
  ext x
  simp only [Set.mem_range, Set.mem_insert_iff]
  constructor
  · rintro ⟨i, rfl⟩
    fin_cases i
    · exact Or.inl sanovBasis_zero
    · exact Or.inr sanovBasis_one
  · rintro (rfl | rfl)
    · exact ⟨0, sanovBasis_zero⟩
    · exact ⟨1, sanovBasis_one⟩

private theorem closure_range_sanL : Subgroup.closure (Set.range sanL) = ⊤ := by
  rw [range_sanL]; exact closure_sanov_generators_eq_top

private def v0 : VΦ Φ := ((1 : ↥sanovSubgroup) : VΦ Φ)

private theorem sanov_transitive (v : VΦ Φ) : ∃ g : ↥sanovSubgroup, g • v0 Φ = v := by
  induction v using QuotientGroup.induction_on with
  | H g => exact ⟨g, by rw [v0, Quotient.smul_coe, smul_eq_mul, mul_one]⟩

private noncomputable def treeT : TreeTransversal sanL (v0 Φ) :=
  bfsTransversal sanL (v0 Φ) closure_range_sanL (sanov_transitive Φ)

private noncomputable def gOf : Fin 3 → ↥sanovSubgroup
  | 0 => 1
  | 1 => 1
  | 2 => sanovBasis 0

private noncomputable def pOf (i : Fin 3) (v : VΦ Φ) : ↥(Gamma 2) :=
  Subgroup.inclusion sanovSubgroup_le_Gamma_two (gOf i * (treeT Φ).t v)

variable [Φ.FiniteIndex]

end GlueA
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.BaseTwo P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.T1 P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.TD"

section GlueB

open CongruenceSubgroup MulAction Function ModularGroup ModularCurve.Sanov ModularCurve.PDPairing.SanPM ModularCurve.PDPairing.SanThree ModularCurve.PDPairing.Schreier

variable {R : Type*} [CommRing R]
variable (Φ : Subgroup SL(2, ℤ))

variable [Φ.FiniteIndex]

end GlueB
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.BaseTwo P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.T1 P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.TD"

section PairSumIndexed

variable {Γg : Type*} [Group Γg] {R : Type*} [CommRing R]

end PairSumIndexed
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.BaseTwo P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.T1 P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.TD"

section GlueC

open CongruenceSubgroup MulAction Function ModularGroup ModularCurve.Sanov ModularCurve.PDPairing.SanPM ModularCurve.PDPairing.SanThree ModularCurve.PDPairing.Schreier

variable {R : Type*} [CommRing R]
variable (Φ : Subgroup SL(2, ℤ)) [Φ.FiniteIndex]

end GlueC
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.BaseTwo P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.T1 P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.TD"

theorem pairD_swap (Λ Γ : Subgroup SL(2, ℤ)) [Λ.FiniteIndex] [IsFreeGroup Λ] [Γ.FiniteIndex] {R : Type*} [CommRing R]
    [Invertible (2 : R)] [Invertible (6 : R)] [Invertible (((Γ ⊓ Λ).relIndex Γ : ℕ) : R)]
    (φ ψ : Additive Γ →+ R) : pairD Λ Γ ψ φ = - pairD Λ Γ φ ψ := by
  unfold pairD
  rw [pairF_swap, mul_neg]

section Assembly

open CongruenceSubgroup

variable {R : Type*} [CommRing R]

private theorem _root_.ModularCurve.PDPairing.TD.cores_cores {K H G' : Subgroup SL(2, ℤ)} (hKH : K ≤ H) (hHG : H ≤ G') [K.FiniteIndex] [H.FiniteIndex]
    (x : Additive K →+ R) :
    cores hHG (cores hKH x) = cores (hKH.trans hHG) x :=
  ModularCurve.PDPairing.T1.cores_cores hKH hHG x

p2m_export "ModularCurve.PDPairing.TD" "cores_cores"
@[reducible]
noncomputable def invertibleOfDvd48 [Invertible (2 : R)] [Invertible (6 : R)] (n : ℕ) (hn : n ∣ 48) :
    Invertible (n : R) := by
  have hk : 48 = n * (48 / n) := (Nat.mul_div_cancel' hn).symm
  set k : ℕ := 48 / n
  have h2 : (2 : R) * ⅟2 = 1 := mul_invOf_self _
  have h6 : (6 : R) * ⅟6 = 1 := mul_invOf_self _
  have h48 : (48 : R) * (⅟(2 : R) ^ 3 * ⅟(6 : R)) = 1 := by
    linear_combination (6 * ⅟(6 : R) * (4 * ⅟(2 : R) ^ 2 + 2 * ⅟(2 : R) + 1)) * h2 + h6
  have hnk : (n : R) * k = 48 := by
    have h := congrArg (fun t : ℕ => (t : R)) hk
    simp only [Nat.cast_mul, Nat.cast_ofNat] at h
    exact h.symm
  have key : (n : R) * ((k : R) * (⅟(2 : R) ^ 3 * ⅟(6 : R))) = 1 := by rw [← mul_assoc, hnk, h48]
  exact ⟨(k : R) * (⅟(2 : R) ^ 3 * ⅟(6 : R)), by rw [mul_comm]; exact key, key⟩

theorem relIndex_inf_Gamma4_dvd (Γ' : Subgroup SL(2, ℤ)) :
    (Γ' ⊓ Gamma 4).relIndex Γ' ∣ (Gamma 4).index := by
  haveI := Gamma_normal 4
  rw [inf_comm, Subgroup.inf_relIndex_right]
  exact Subgroup.relIndex_dvd_index_of_normal _ _

private theorem _root_.ModularCurve.PDPairing.TD.index_Gamma_four : (Gamma 4).index = 48 := by
  exact ModularCurve.PDPairing.IDX.index_Gamma_four

p2m_export "ModularCurve.PDPairing.TD" "index_Gamma_four"
noncomputable scoped instance invertibleRelIndexInfGammaFour [Invertible (2 : R)] [Invertible (6 : R)]
    (Γ' : Subgroup SL(2, ℤ)) : Invertible (((Γ' ⊓ Gamma 4).relIndex Γ' : ℕ) : R) :=
  invertibleOfDvd48 _ (index_Gamma_four ▸ relIndex_inf_Gamma4_dvd Γ')

section Aux4Trace
open Matrix Matrix.SpecialLinearGroup

variable (R : Type*) [CommRing R] (M M' d : ℕ)

end Aux4Trace
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.BaseTwo P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.T1 P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.TD"

end Assembly
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.BaseTwo P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.T1 P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.TD"

section DescentPerfect

open CongruenceSubgroup

variable {R : Type*} [CommRing R]

end DescentPerfect
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.BaseTwo P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.T1 P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.TD"

section Inst

p2m_open "CongruenceSubgroup ModularCurve.Period P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Period"

variable {R : Type*} [CommRing R]

section InstPD3

variable (M M' d : ℕ) [NeZero M] [NeZero M'] [NeZero d] (hMM' : M ∣ M') (hdd : d ∣ M' / M)

def PhiDeg : Subgroup SL(2, ℤ) := ((ModularCurve.PDPairing.iotaDeg0 M M' d hMM' hdd).range).map (Gamma0 M).subtype

omit [NeZero M] in

theorem Gamma_le_PhiDeg : Gamma (M' * d) ≤ PhiDeg M M' d hMM' hdd := by
  intro g hg
  have hg0 : g ∈ Gamma0 M := by
    rw [Gamma0_mem]
    rw [Gamma_mem] at hg
    obtain ⟨_, _, h10, _⟩ := hg
    have hdvd : ((M' * d : ℕ) : ℤ) ∣ (g : SL(2, ℤ)) 1 0 := (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp h10
    rw [ZMod.intCast_zmod_eq_zero_iff_dvd]
    refine dvd_trans ?_ hdvd
    have hM : (M : ℤ) ∣ (M' : ℤ) := by exact_mod_cast hMM'
    exact dvd_trans hM (by push_cast; exact Dvd.intro _ rfl)
  have hr := ModularCurve.PDPairing.Gamma_subgroupOf_le_range_iotaDeg0 M M' d hMM' hdd
    (show (⟨g, hg0⟩ : ↥(Gamma0 M)) ∈ (Gamma (M' * d)).subgroupOf (Gamma0 M) from hg)
  exact ⟨⟨g, hg0⟩, hr, rfl⟩

scoped instance PhiDeg_finiteIndex : (PhiDeg M M' d hMM' hdd).FiniteIndex :=
  haveI : NeZero (M' * d) := ⟨mul_ne_zero (NeZero.ne M') (NeZero.ne d)⟩
  Subgroup.finiteIndex_of_le (Gamma_le_PhiDeg M M' d hMM' hdd)

end InstPD3
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.BaseTwo P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.T1 P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.TD"

section InstPD2

variable (N ℓ : ℕ) [NeZero N] [NeZero ℓ]

end InstPD2
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.BaseTwo P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.T1 P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.TD"

end Inst
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.BaseTwo P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.T1 P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.TD"

section JointInhabitants

p2m_open "CongruenceSubgroup P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov ModularCurve.Period P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Period"

noncomputable scoped instance isFreeGroup_Gamma_four : IsFreeGroup ↥(Gamma 4) :=
  IsFreeGroup.ofMulEquiv (Subgroup.subgroupOfEquivOfLe gamma_four_le_sanov)

noncomputable scoped instance invertibleTwoRat : Invertible (2 : ℚ) := invertibleOfNonzero (by norm_num)
noncomputable scoped instance invertibleSixRat : Invertible (6 : ℚ) := invertibleOfNonzero (by norm_num)

end JointInhabitants
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.BaseTwo P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.T1 P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.TD"

section ShapeDiff

p2m_open "CongruenceSubgroup P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov ModularCurve.Period P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Period"

variable {R : Type*} [CommRing R] [Invertible (2 : R)] [Invertible (6 : R)]

end ShapeDiff
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.BaseTwo P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.T1 P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.TD"

section DefPDInhabitants

p2m_open "CongruenceSubgroup ModularCurve.Period P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Period"

end DefPDInhabitants
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.BaseTwo P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.T1 P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.TD"

section CastLayer

p2m_open "CongruenceSubgroup ModularCurve.Period P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Period"

variable {R : Type*} [CommRing R]

def castChar {G : Type*} [MulOneClass G] {A B : Type*} [AddZeroClass A] [AddZeroClass B] (f : A →+ B)
    (φ : Additive G →+ A) : Additive G →+ B :=
  f.comp φ

@[scoped simp] theorem castChar_apply {G : Type*} [MulOneClass G] {A B : Type*} [AddZeroClass A] [AddZeroClass B]
    (f : A →+ B) (φ : Additive G →+ A) (x : Additive G) : castChar f φ x = f (φ x) := rfl

section PrimCast

variable {Φ : Type*} [Group Φ] {S : Type*} [CommRing S]

variable [IsFreeGroup Φ]

end PrimCast
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.BaseTwo P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.T1 P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.TD"

end CastLayer
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.BaseTwo P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.T1 P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.TD"

section B12

p2m_open "CongruenceSubgroup ModularCurve.Period P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Period"

def sixInt : Subring ℚ where
  carrier := {q | ∃ (k : ℕ) (m : ℤ), q = m / 6 ^ k}
  mul_mem' := by
    rintro a b ⟨k, m, rfl⟩ ⟨k', m', rfl⟩
    refine ⟨k + k', m * m', ?_⟩
    push_cast
    rw [pow_add]
    field_simp
  one_mem' := ⟨0, 1, by norm_num⟩
  add_mem' := by
    rintro a b ⟨k, m, rfl⟩ ⟨k', m', rfl⟩
    refine ⟨k + k', m * 6 ^ k' + m' * 6 ^ k, ?_⟩
    push_cast
    rw [pow_add]
    field_simp
  zero_mem' := ⟨0, 0, by norm_num⟩
  neg_mem' := by
    rintro a ⟨k, m, rfl⟩
    exact ⟨k, -m, by push_cast; ring⟩

theorem coe_two_sixInt : ((2 : ↥sixInt) : ℚ) = 2 := map_ofNat sixInt.subtype 2
theorem coe_six_sixInt : ((6 : ↥sixInt) : ℚ) = 6 := map_ofNat sixInt.subtype 6

noncomputable scoped instance invertibleTwoSix : Invertible (2 : ↥sixInt) where
  invOf := ⟨1 / 2, 1, 3, by norm_num⟩
  invOf_mul_self := Subtype.ext (by push_cast; rw [coe_two_sixInt]; norm_num)
  mul_invOf_self := Subtype.ext (by push_cast; rw [coe_two_sixInt]; norm_num)

noncomputable scoped instance invertibleSixSix : Invertible (6 : ↥sixInt) where
  invOf := ⟨1 / 6, 1, 1, by norm_num⟩
  invOf_mul_self := Subtype.ext (by push_cast; rw [coe_six_sixInt]; norm_num)
  mul_invOf_self := Subtype.ext (by push_cast; rw [coe_six_sixInt]; norm_num)

scoped instance : Group.FG SL(2, ℤ) :=
  Group.fg_iff.mpr ⟨{ModularGroup.S, ModularGroup.T}, SpecialLinearGroup.SL2Z_generators, Set.toFinite _⟩

theorem coe_96_sixInt : ((96 : ↥sixInt) : ℚ) = 96 := map_ofNat sixInt.subtype 96

noncomputable scoped instance invertible96Six : Invertible (96 : ↥sixInt) where
  invOf := ⟨1 / 96, 5, 81, by norm_num⟩
  invOf_mul_self := Subtype.ext (by push_cast; rw [coe_96_sixInt]; norm_num)
  mul_invOf_self := Subtype.ext (by push_cast; rw [coe_96_sixInt]; norm_num)

section PairDLin

variable (Λ Γ : Subgroup SL(2, ℤ)) [Λ.FiniteIndex] [IsFreeGroup Λ] [Γ.FiniteIndex] {S : Type*} [CommRing S]
  [Invertible (2 : S)] [Invertible (6 : S)] [Invertible (((Γ ⊓ Λ).relIndex Γ : ℕ) : S)]

theorem pairD_add_left (φ₁ φ₂ ψ : Additive Γ →+ S) :
    pairD Λ Γ (φ₁ + φ₂) ψ = pairD Λ Γ φ₁ ψ + pairD Λ Γ φ₂ ψ := by
  unfold pairD
  rw [show resInf Λ Γ (φ₁ + φ₂) = resInf Λ Γ φ₁ + resInf Λ Γ φ₂ from rfl, pairF_add_left, mul_add]

theorem pairD_smul_left (r : S) (φ ψ : Additive Γ →+ S) : pairD Λ Γ (r • φ) ψ = r * pairD Λ Γ φ ψ := by
  unfold pairD
  rw [show resInf Λ Γ (r • φ) = r • resInf Λ Γ φ from rfl, pairF_smul_left]
  ring

theorem pairD_add_right (φ ψ₁ ψ₂ : Additive Γ →+ S) :
    pairD Λ Γ φ (ψ₁ + ψ₂) = pairD Λ Γ φ ψ₁ + pairD Λ Γ φ ψ₂ := by
  rw [pairD_swap, pairD_add_left, neg_add, ← pairD_swap, ← pairD_swap]

theorem pairD_smul_right (r : S) (φ ψ : Additive Γ →+ S) : pairD Λ Γ φ (r • ψ) = r * pairD Λ Γ φ ψ := by
  rw [pairD_swap, pairD_smul_left, pairD_swap]
  ring

noncomputable def pairDRight (φ : Additive Γ →+ S) : ↥(parSub Γ S) →ₗ[S] S where
  toFun ψ := pairD Λ Γ φ (ψ : Additive Γ →+ S)
  map_add' ψ₁ ψ₂ := by
    show pairD Λ Γ φ ((ψ₁ : Additive Γ →+ S) + ψ₂) = _
    rw [pairD_add_right]
  map_smul' r ψ := by
    show pairD Λ Γ φ (r • (ψ : Additive Γ →+ S)) = _
    rw [pairD_smul_right, smul_eq_mul]
    rfl

@[scoped simp] theorem pairDRight_apply (φ : Additive Γ →+ S) (ψ : ↥(parSub Γ S)) :
    pairDRight Λ Γ φ ψ = pairD Λ Γ φ (ψ : Additive Γ →+ S) := rfl

end PairDLin
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.BaseTwo P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.T1 P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.TD"

end B12
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.BaseTwo P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.T1 P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.TD"

end ModularCurve.PDPairing.TD
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.BaseTwo P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.T1 P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.TD"
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.BaseTwo P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.T1 P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.TD"
p2m_reactivate "P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.Sanov P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanPM P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.SanThree P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier.TreeTransversal P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.Schreier P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.BaseTwo P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.T1 P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.ModularCurve.PDPairing.TD"

theorem solution :
    IsFreeGroup ↥(CongruenceSubgroup.Gamma 4) :=
  ModularCurve.PDPairing.TD.isFreeGroup_Gamma_four

end S_ModularCurve_PDPairing_isFreeGroup_Gamma_four
end P2MW
end

-- merged from Theorems/Thm_ModularCurve_PDPairing_isFreeGroup_Gamma_four.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-instance] ModularCurve.PDPairing.isFreeGroup_inf ModularCurve.PDPairing.instFintypeCusp ModularCurve.PDPairing.iotaDeg0_range_finiteIndex ModularCurve.PDPairing.CentralExt.instInv ModularCurve.PDPairing.CentralExt.instGroup ModularCurve.PDPairing.CentralExt.instMul ModularCurve.PDPairing.CentralExt.instOne ModularCurve.PDPairing.Gamma0Upper_finiteIndex
attribute [-simp] ModularCurve.PDPairing.CentralExt.lift_apply ModularCurve.PDPairing.mem_Gamma0Upper ModularCurve.PDPairing.CentralExt.snd_apply ModularCurve.PDPairing.pairZ_apply ModularCurve.PDPairing.conjUpperMat_apply_11 ModularCurve.PDPairing.sect_snd ModularCurve.PDPairing.conjUpperMat_apply_10 ModularCurve.Period.IsEquivariantPrimitive.periodHom_apply ModularCurve.Period.IsEquivariantPrimitive.period_one

theorem ModularCurve.PDPairing.isFreeGroup_Gamma_four :
    IsFreeGroup ↥(CongruenceSubgroup.Gamma 4) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_PDPairing_isFreeGroup_Gamma_four.solution

end
