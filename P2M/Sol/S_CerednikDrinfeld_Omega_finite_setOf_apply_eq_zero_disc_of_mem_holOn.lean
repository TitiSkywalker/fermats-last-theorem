module
public import Definitions.Def_CerednikDrinfeld_DrinfeldHolomorphic
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Theorems.Thm_CerednikDrinfeld_Omega_RatPair_identityPrinciple_disc
public import Theorems.Thm_CerednikDrinfeld_Omega_gaussNorm_add_eq_max_of_separated_poles
public import Theorems.Thm_CerednikDrinfeld_Omega_finite_setOf_apply_eq_zero_of_v_sub_lt_of_mem_holOn
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CerednikDrinfeld_Omega_finite_setOf_apply_eq_zero_disc_of_mem_holOn

set_option autoImplicit false
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false

noncomputable section

open Polynomial CerednikDrinfeld.Omega

namespace IdAnn

variable {K : Type} [Field K] {Γ₀ : Type} [LinearOrderedCommGroupWithZero Γ₀] [Valued K Γ₀]

local notation "v" => (Valued.v (R := K) (Γ₀ := Γ₀))

section AlgClosed

variable [IsAlgClosed K]

theorem eq_C_mul_prod (P : K[X]) : P = C P.leadingCoeff * (P.roots.map fun α => X - C α).prod :=
  (C_leadingCoeff_mul_prod_multiset_X_sub_C
    ((splits_iff_card_roots.1 (IsAlgClosed.splits P)).symm ▸ rfl)).symm

theorem exists_generic (B : Multiset K) : ∃ y : K, v y ≤ 1 ∧ ∀ b ∈ B, v b ≤ 1 → 1 ≤ v (y - b) := by
  classical
  let L : Multiset K := (0 : K) ::ₘ B.filter fun b => v b ≤ 1
  have hL : ∀ b ∈ L, v b ≤ 1 := fun b hb => by
    rcases Multiset.mem_cons.1 hb with rfl | hb
    · rw [map_zero]; exact zero_le'
    · exact (Multiset.mem_filter.1 hb).2
  let F : K[X] := (L.map fun b => X - C b).prod + 1
  have hmonic : (L.map fun b => X - C b).prod.Monic := monic_multiset_prod_of_monic _ _ fun b _ => monic_X_sub_C b
  have hdegprod : (L.map fun b => X - C b).prod.natDegree = Multiset.card L := natDegree_multiset_prod_X_sub_C_eq_card L
  have hcard : 0 < Multiset.card L := Multiset.card_pos.2 (Multiset.cons_ne_zero)
  have hdeg' : (L.map fun b => X - C b).prod.degree = (Multiset.card L : WithBot ℕ) := by
    rw [degree_eq_natDegree hmonic.ne_zero, hdegprod]
  have hFmonic : F.Monic := hmonic.add_of_left (by rw [degree_one, hdeg']; exact_mod_cast hcard)
  have hFdeg : F.degree ≠ 0 := by
    have h1 : F.natDegree = Multiset.card L := by
      rw [show F = (L.map fun b => X - C b).prod + C 1 by rw [C_1], natDegree_add_C, hdegprod]
    rw [degree_eq_natDegree hFmonic.ne_zero, h1]
    exact_mod_cast hcard.ne'
  obtain ⟨y, hy⟩ := IsAlgClosed.exists_root F hFdeg
  have hprod : (L.map fun b => y - b).prod = -1 := by
    have h := hy
    rw [IsRoot, eval_add, eval_one, eval_multiset_prod, Multiset.map_map, add_eq_zero_iff_eq_neg] at h
    simpa using h
  have hvprod : (L.map fun b => v (y - b)).prod = 1 := by
    have := congrArg (Valued.v (R := K) (Γ₀ := Γ₀)) hprod
    rwa [map_multiset_prod, Multiset.map_map, Valuation.map_neg, map_one] at this

  have hy1 : v y ≤ 1 := by
    by_contra hlt
    push Not at hlt
    have heq : (L.map fun b => v (y - b)) = L.map fun _ => v y :=
      Multiset.map_congr rfl fun b hb => Valuation.map_sub_eq_of_lt_left _ ((hL b hb).trans_lt hlt)
    rw [heq, Multiset.map_const', Multiset.prod_replicate] at hvprod
    exact absurd hvprod (ne_of_gt (lt_of_lt_of_le hlt (le_self_pow₀ hlt.le hcard.ne')))
  refine ⟨y, hy1, fun b hb hb1 => ?_⟩
  have hbL : b ∈ L := Multiset.mem_cons_of_mem (Multiset.mem_filter.2 ⟨hb, hb1⟩)

  have hle : ∀ b' ∈ L, v (y - b') ≤ 1 := fun b' hb' => (Valuation.map_sub _ _ _).trans (max_le hy1 (hL b' hb'))
  by_contra hlt
  push Not at hlt
  obtain ⟨L', hL'⟩ := Multiset.exists_cons_of_mem hbL
  have hprod_le : ∀ M : Multiset K, (∀ b' ∈ M, v (y - b') ≤ 1) → (M.map fun b' => v (y - b')).prod ≤ 1 := by
    intro M
    induction M using Multiset.induction_on with
    | empty => intro; simp
    | cons a M ih =>
      intro h
      rw [Multiset.map_cons, Multiset.prod_cons]
      exact mul_le_one' (h a (Multiset.mem_cons_self _ _)) (ih fun b hb => h b (Multiset.mem_cons_of_mem hb))
  have hrest : (L'.map fun b' => v (y - b')).prod ≤ 1 :=
    hprod_le L' fun b' hb' => hle b' (hL' ▸ Multiset.mem_cons_of_mem hb')
  rw [hL', Multiset.map_cons, Multiset.prod_cons] at hvprod
  have : v (y - b) * (L'.map fun b' => v (y - b')).prod < 1 :=
    calc _ ≤ v (y - b) * 1 := mul_le_mul' le_rfl hrest
      _ < 1 := by rw [mul_one]; exact hlt
  exact absurd hvprod this.ne

end AlgClosed

end IdAnn

namespace IdAnn

variable {K : Type} [Field K] {Γ₀ : Type} [LinearOrderedCommGroupWithZero Γ₀] [Valued K Γ₀]

local notation "v" => (Valued.v (R := K) (Γ₀ := Γ₀))

section AlgClosed

variable [IsAlgClosed K]

end AlgClosed

end IdAnn

namespace IdAnn

variable {K : Type} [Field K] {Γ₀ : Type} [LinearOrderedCommGroupWithZero Γ₀] [Valued K Γ₀]

local notation "v" => (Valued.v (R := K) (Γ₀ := Γ₀))

open Classical in
/-!                                                                                             -/

section Split

variable [IsAlgClosed K] (σ : Γ₀)

open scoped Classical

end Split

section AlgClosed

variable [IsAlgClosed K]

end AlgClosed

end IdAnn

namespace IdAnn

variable {K : Type} [Field K] {Γ₀ : Type} [LinearOrderedCommGroupWithZero Γ₀] [Valued K Γ₀]

local notation "v" => (Valued.v (R := K) (Γ₀ := Γ₀))

section Core

variable [IsAlgClosed K]

end Core

end IdAnn

namespace Z1

open IdAnn Polynomial CerednikDrinfeld.Omega

variable {K : Type} [Field K] {Γ₀ : Type} [LinearOrderedCommGroupWithZero Γ₀] [Valued K Γ₀]

local notation "v" => (Valued.v (R := K) (Γ₀ := Γ₀))

theorem v_sub_eq_of_lt {x y : K} (h : v y < v x) : v (x - y) = v x := by
  rw [sub_eq_add_neg]; apply Valuation.map_add_eq_of_lt_left; rwa [Valuation.map_neg]

theorem v_eq_of_v_sub_lt {a b : K} (h : v (a - b) < v b) : v a = v b := by
  have e : a = b + (a - b) := by ring
  rw [e]; exact Valuation.map_add_eq_of_lt_left _ h

def InF (c π : K) (Z : Finset K) (z : K) : Prop := v (z - c) ≤ v π ∧ ∀ ζ ∈ Z, v π ≤ v (z - ζ)

theorem inF_of_v_sub_lt {c π : K} {Z : Finset K} {z w : K} (hz : InF c π Z z) (hw : v (w - z) < v π) : InF c π Z w := by
  refine ⟨?_, fun ζ hζ => ?_⟩
  · have e : w - c = (w - z) + (z - c) := by ring
    rw [e]; exact (Valuation.map_add _ _ _).trans (max_le hw.le hz.1)
  · have h1 := hz.2 ζ hζ
    have e : w - ζ = (z - ζ) - (z - w) := by ring
    rw [e, v_sub_eq_of_lt (by rw [Valuation.map_sub_swap]; exact hw.trans_le h1)]
    exact h1

theorem v_sub_le_of_not_lt {c α z w : K} {ρ : Γ₀} (hz : v (z - c) ≤ ρ) (hzα : ¬ v (z - α) < ρ) (hw : v (w - c) ≤ ρ) :
    v (w - α) ≤ v (z - α) := by
  rw [not_lt] at hzα
  rcases le_or_gt (v (α - c)) ρ with hα | hα
  · have e : w - α = (w - c) - (α - c) := by ring
    rw [e]; exact ((Valuation.map_sub _ _ _).trans (max_le hw hα)).trans hzα
  · have e1 : v (w - α) = v (α - c) := by
      have e : w - α = (w - c) - (α - c) := by ring
      rw [e, Valuation.map_sub_swap, v_sub_eq_of_lt (hw.trans_lt hα)]
    have e2 : v (z - α) = v (α - c) := by
      have e : z - α = (z - c) - (α - c) := by ring
      rw [e, Valuation.map_sub_swap, v_sub_eq_of_lt (hz.trans_lt hα)]
    rw [e1, e2]

variable [IsAlgClosed K]

theorem v_eval_le_of_generic (P : K[X]) {c z w : K} {ρ : Γ₀} (hz : v (z - c) ≤ ρ)
    (hgen : ∀ α ∈ P.roots, ¬ v (z - α) < ρ) (hw : v (w - c) ≤ ρ) :
    v (P.eval w) ≤ v (P.eval z) := by
  conv_lhs => rw [eq_C_mul_prod P]
  conv_rhs => rw [eq_C_mul_prod P]
  simp only [eval_mul, eval_C, eval_multiset_prod, Multiset.map_map, map_mul, map_multiset_prod]
  refine mul_le_mul' le_rfl (Multiset.prod_map_le_prod_map _ _ fun α hα => ?_)
  simp only [Function.comp_apply, eval_sub, eval_X, eval_C]
  exact v_sub_le_of_not_lt hz (hgen α hα) hw

theorem v_eval_eq_of_generic (P : K[X]) {c z w : K} {ρ : Γ₀} (hz : v (z - c) ≤ ρ)
    (hgz : ∀ α ∈ P.roots, ¬ v (z - α) < ρ) (hw : v (w - c) ≤ ρ) (hgw : ∀ α ∈ P.roots, ¬ v (w - α) < ρ) :
    v (P.eval w) = v (P.eval z) :=
  le_antisymm (v_eval_le_of_generic P hz hgz hw) (v_eval_le_of_generic P hw hgw hz)

theorem exists_generic_disc (c π : K) (hπ : π ≠ 0) (B : Multiset K) :
    ∃ y : K, v (y - c) ≤ v π ∧ ∀ b ∈ B, v π ≤ v (y - b) := by
  have hvπ : 0 < v π := (Valuation.pos_iff _).mpr hπ
  obtain ⟨y', hy', hgen⟩ := exists_generic (B.map fun b => (b - c) / π)
  refine ⟨π * y' + c, ?_, fun b hb => ?_⟩
  · rw [add_sub_cancel_right, map_mul]
    calc v π * v y' ≤ v π * 1 := mul_le_mul' le_rfl hy'
      _ = v π := mul_one _
  · have e : π * y' + c - b = π * (y' - (b - c) / π) := by
      rw [mul_sub, mul_div_cancel₀ _ hπ]; ring
    rw [e, map_mul]
    have hmem : (b - c) / π ∈ B.map fun b => (b - c) / π := Multiset.mem_map_of_mem _ hb
    rcases le_or_gt (v ((b - c) / π)) 1 with h1 | h1
    · exact le_mul_of_one_le_right' (hgen _ hmem h1)
    · have : v (y' - (b - c) / π) = v ((b - c) / π) := by
        rw [Valuation.map_sub_swap, v_sub_eq_of_lt (hy'.trans_lt h1)]
      rw [this]
      exact le_mul_of_one_le_right' h1.le

end Z1

open IdAnn Polynomial CerednikDrinfeld.Omega in
theorem solution
    (K : Type) [Field K] {Γ₀ : Type} [LinearOrderedCommGroupWithZero Γ₀] [Valued K Γ₀] [CompleteSpace K] [IsAlgClosed K]
    (hrk : ∀ x y : K, Valued.v x < 1 → y ≠ 0 → ∃ n : ℕ, Valued.v x ^ n ≤ Valued.v y)
    (S : Set K) (c π : K) (hπ : π ≠ 0) (Z : Finset K) (hZ : ∀ ζ ∈ Z, Valued.v π ≤ Valued.v (c - ζ))
    (hS : ∀ z : K, Valued.v (z - c) ≤ Valued.v π → (∀ ζ ∈ Z, Valued.v π ≤ Valued.v (z - ζ)) → z ∈ S)
    {f : ↥S → K} (hf : f ∈ holOn K S) :
    (∀ z : ↥S, Valued.v ((z : K) - c) ≤ Valued.v π → (∀ ζ ∈ Z, Valued.v π ≤ Valued.v ((z : K) - ζ)) → f z = 0) ∨
      Set.Finite {z : ↥S | Valued.v ((z : K) - c) ≤ Valued.v π ∧
        (∀ ζ ∈ Z, Valued.v π ≤ Valued.v ((z : K) - ζ)) ∧ f z = 0} := by
  classical

  by_cases hall : ∀ z : ↥S, Z1.InF c π Z (z : K) → f z = 0
  · exact Or.inl fun z h1 h2 => hall z ⟨h1, h2⟩
  right
  push Not at hall
  obtain ⟨z₁, hz₁F, hfz₁⟩ := hall
  have hvπ : 0 < Valued.v π := (Valuation.pos_iff _).mpr hπ

  obtain ⟨r, hpf, ⟨b, hb⟩, hlim⟩ := (mem_holOn_iff (K := K) f).mp hf
  have hm0 : vRestrict K (f z₁) ≠ 0 := (Valuation.ne_zero_iff _).mpr hfz₁
  rw [tendstoUniformly_iff_vRestrict] at hlim
  obtain ⟨k, hk⟩ := Filter.eventually_atTop.1 (hlim (Units.mk0 _ hm0))
  have happ : ∀ z : ↥S, Valued.v ((r k).evalAt z - f z) < Valued.v (f z₁) := fun z =>
    (v_lt_iff_vRestrict_lt K _ _).2 (by simpa only [Units.val_mk0] using hk k le_rfl z)
  set P : K[X] := (r k).num with hP
  set Q : K[X] := (r k).den with hQ
  have hrz : ∀ z : K, (r k).evalAt z = P.eval z / Q.eval z := fun z => rfl

  have hQz₁ : Q.eval (z₁ : K) ≠ 0 := hpf k z₁ z₁.2
  have hQ0 : Q ≠ 0 := fun h => hQz₁ (by rw [h, eval_zero])
  have hrz₁ : Valued.v ((r k).evalAt z₁) = Valued.v (f z₁) := Z1.v_eq_of_v_sub_lt (happ z₁)
  have hm : 0 < Valued.v (f z₁) := (Valuation.pos_iff _).mpr hfz₁
  have hP0 : P ≠ 0 := by
    intro h
    have : (r k).evalAt z₁ = 0 := by rw [hrz, h, eval_zero, zero_div]
    rw [this, map_zero] at hrz₁
    exact hm.ne' hrz₁.symm

  have hQgen : ∀ z : K, Z1.InF c π Z z → ∀ β ∈ Q.roots, ¬ Valued.v (z - β) < Valued.v π := by
    intro z hz β hβ hlt
    have hβF : Z1.InF c π Z β := Z1.inF_of_v_sub_lt hz (by rw [Valuation.map_sub_swap]; exact hlt)
    have hβS : β ∈ S := hS β hβF.1 hβF.2
    exact hpf k β hβS ((mem_roots hQ0).1 hβ)

  obtain ⟨y, hyc, hygen⟩ := Z1.exists_generic_disc c π hπ (Z.val + P.roots + Q.roots)
  have hyF : Z1.InF c π Z y := ⟨hyc, fun ζ hζ => hygen ζ (Multiset.mem_add.mpr (Or.inl (Multiset.mem_add.mpr (Or.inl hζ))))⟩
  have hyP : ∀ α ∈ P.roots, ¬ Valued.v (y - α) < Valued.v π := fun α hα =>
    not_lt.mpr (hygen α (Multiset.mem_add.mpr (Or.inl (Multiset.mem_add.mpr (Or.inr hα)))))
  have hyQ : ∀ β ∈ Q.roots, ¬ Valued.v (y - β) < Valued.v π := fun β hβ =>
    not_lt.mpr (hygen β (Multiset.mem_add.mpr (Or.inr hβ)))

  have hQconst : ∀ z : K, Z1.InF c π Z z → Valued.v (Q.eval z) = Valued.v (Q.eval y) := fun z hz =>
    Z1.v_eval_eq_of_generic Q hyc hyQ hz.1 (hQgen z hz)
  have hQy0 : 0 < Valued.v (Q.eval y) := by
    rw [← hQconst z₁ hz₁F]; exact (Valuation.pos_iff _).mpr hQz₁
  have hry : Valued.v (f z₁) ≤ Valued.v ((r k).evalAt y) := by
    rw [← hrz₁, hrz, hrz, map_div₀, map_div₀, hQconst z₁ hz₁F]
    exact div_le_div_of_nonneg_right (Z1.v_eval_le_of_generic P hyc hyP hz₁F.1) zero_le'

  have hloc : ∀ z : ↥S, Z1.InF c π Z (z : K) → f z = 0 → ∃ α ∈ P.roots, Valued.v ((z : K) - α) < Valued.v π := by
    intro z hzF hfz
    by_contra hnone
    push Not at hnone
    have hPz : Valued.v (P.eval (z : K)) = Valued.v (P.eval y) :=
      Z1.v_eval_eq_of_generic P hyc hyP hzF.1 (fun α hα => not_lt.mpr (hnone α hα))
    have hrzy : Valued.v ((r k).evalAt z) = Valued.v ((r k).evalAt y) := by
      rw [hrz, hrz, map_div₀, map_div₀, hPz, hQconst z hzF]
    have h1 := happ z
    rw [hfz, sub_zero, hrzy] at h1
    exact absurd hry (not_le.mpr h1)

  have hT : ∀ α ∈ P.roots.toFinset, Set.Finite {z : ↥S | Z1.InF c π Z (z : K) ∧
      Valued.v ((z : K) - α) < Valued.v π ∧ f z = 0} := by
    intro α _
    by_cases hmeet : ∃ w : K, Z1.InF c π Z w ∧ Valued.v (w - α) < Valued.v π
    · obtain ⟨w, hwF, hwα⟩ := hmeet
      have hαF : Z1.InF c π Z α := Z1.inF_of_v_sub_lt hwF (by rw [Valuation.map_sub_swap]; exact hwα)

      set Z' : Finset K := Z.filter fun ζ => Valued.v (c - ζ) ≤ Valued.v π with hZ'
      have hZ'eq : ∀ ζ ∈ Z', Valued.v (α - ζ) = Valued.v π := by
        intro ζ hζ
        obtain ⟨hζZ, hζc⟩ := Finset.mem_filter.mp hζ
        refine le_antisymm ?_ ?_
        · have e : α - ζ = (α - c) + (c - ζ) := by ring
          rw [e]; exact (Valuation.map_add _ _ _).trans (max_le hαF.1 hζc)
        · have h1 := hwF.2 ζ hζZ
          have e : α - ζ = (w - ζ) - (w - α) := by ring
          rw [e, Z1.v_sub_eq_of_lt (hwα.trans_le h1)]
          exact h1
      have hS' : ∀ z : K, Valued.v (z - α) ≤ Valued.v π → (∀ ζ ∈ Z', Valued.v π ≤ Valued.v (z - ζ)) → z ∈ S := by
        intro z hzα hzZ'
        have hzc : Valued.v (z - c) ≤ Valued.v π := by
          have e : z - c = (z - α) + (α - c) := by ring
          rw [e]; exact (Valuation.map_add _ _ _).trans (max_le hzα hαF.1)
        refine hS z hzc fun ζ hζ => ?_
        by_cases hζc : Valued.v (c - ζ) ≤ Valued.v π
        · exact hzZ' ζ (Finset.mem_filter.mpr ⟨hζ, hζc⟩)
        · rw [not_le] at hζc
          have e : z - ζ = (c - ζ) - (c - z) := by ring
          rw [e, Z1.v_sub_eq_of_lt (by rw [Valuation.map_sub_swap]; exact hzc.trans_lt hζc)]
          exact hζc.le
      rcases CerednikDrinfeld.Omega.finite_setOf_apply_eq_zero_of_v_sub_lt_of_mem_holOn K hrk S α π hπ Z' hZ'eq hS' hf
        with hzero | hfinα
      ·
        exfalso
        apply hfz₁
        refine hzero z₁ ?_ fun ζ hζ => hz₁F.2 ζ (Finset.mem_filter.mp hζ).1
        have e : (z₁ : K) - α = ((z₁ : K) - c) - (α - c) := by ring
        rw [e]; exact (Valuation.map_sub _ _ _).trans (max_le hz₁F.1 hαF.1)
      · exact hfinα.subset fun z hz => ⟨hz.2.1, hz.2.2⟩
    ·
      refine (Set.finite_empty : (∅ : Set ↥S).Finite).subset fun z hz => ?_
      exact absurd ⟨(z : K), hz.1, hz.2.1⟩ hmeet

  refine (Set.Finite.biUnion P.roots.toFinset.finite_toSet hT).subset fun z hz => ?_
  obtain ⟨h1, h2, h3⟩ := hz
  obtain ⟨α, hα, hzα⟩ := hloc z ⟨h1, h2⟩ h3
  exact Set.mem_biUnion (Multiset.mem_toFinset.mpr hα) ⟨⟨h1, h2⟩, hzα, h3⟩
