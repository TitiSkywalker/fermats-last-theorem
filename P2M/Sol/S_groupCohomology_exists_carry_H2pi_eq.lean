module
public import Mathlib
public import Definitions.Def_GroupCohomology_CyclicCarry
public import Theorems.Thm_groupCohomology_carryFun_mem_cocycles2
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_groupCohomology_exists_carry_H2pi_eq

set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option synthInstance.maxHeartbeats 1600000
p2m_open "CategoryTheory groupCohomology P2MW.S_groupCohomology_exists_carry_H2pi_eq.groupCohomology"

namespace groupCohomology
p2m_export "groupCohomology" "d₁₂ H2π congr cocycles₂ d₁₂_hom_apply coboundaries₂ map mem_cocycles₂_iff δ H2π_eq_zero_iff cyclicLog carryFun cyclicInv carryFun_mem_cocycles2"
p2m_open "groupCohomology"
section
variable {G : Type} [Group G]

namespace Ws26HL2

theorem pow_cyclicLog (s : G) (hs : ∀ g : G, g ∈ Subgroup.zpowers s) (hfin : IsOfFinOrder s) (g : G) :
    s ^ cyclicLog s hs hfin g = g := by
  unfold cyclicLog
  have := (finEquivZPowers hfin).apply_symm_apply ⟨g, hs g⟩
  rw [finEquivZPowers_apply] at this
  exact congrArg Subtype.val this

theorem cyclicLog_lt (s : G) (hs : ∀ g : G, g ∈ Subgroup.zpowers s) (hfin : IsOfFinOrder s) (g : G) :
    cyclicLog s hs hfin g < orderOf s :=
  ((finEquivZPowers hfin).symm ⟨g, hs g⟩).isLt

theorem cyclicLog_eq_of_pow_eq (s : G) (hs : ∀ g : G, g ∈ Subgroup.zpowers s) (hfin : IsOfFinOrder s)
    {i : ℕ} (hi : i < orderOf s) {g : G} (h : s ^ i = g) : cyclicLog s hs hfin g = i := by
  apply pow_injOn_Iio_orderOf (x := s)
  · exact cyclicLog_lt s hs hfin g
  · exact hi
  · show s ^ cyclicLog s hs hfin g = s ^ i
    rw [pow_cyclicLog, h]

theorem cyclicLog_mul (s : G) (hs : ∀ g : G, g ∈ Subgroup.zpowers s) (hfin : IsOfFinOrder s) (g h : G) :
    (cyclicLog s hs hfin (g * h) : ℤ) = cyclicLog s hs hfin g + cyclicLog s hs hfin h
      - if orderOf s ≤ cyclicLog s hs hfin g + cyclicLog s hs hfin h then (orderOf s : ℤ) else 0 := by
  set n := orderOf s with hn
  set i := cyclicLog s hs hfin g
  set k := cyclicLog s hs hfin h
  have hi : i < n := cyclicLog_lt s hs hfin g
  have hk : k < n := cyclicLog_lt s hs hfin h
  have hgh : s ^ (i + k) = g * h := by rw [pow_add, pow_cyclicLog, pow_cyclicLog]
  split_ifs with hle
  · have h1 : cyclicLog s hs hfin (g * h) = i + k - n := by
      apply cyclicLog_eq_of_pow_eq s hs hfin (by omega)
      rw [← hgh]
      conv_rhs => rw [show i + k = (i + k - n) + n by omega, pow_add, pow_orderOf_eq_one, mul_one]
    rw [h1]; push_cast [Nat.cast_sub hle]; ring
  · have h1 : cyclicLog s hs hfin (g * h) = i + k := cyclicLog_eq_of_pow_eq s hs hfin (by omega) hgh
    rw [h1]; push_cast; ring

theorem carryFun_apply (s : G) (hs : ∀ g : G, g ∈ Subgroup.zpowers s) (hfin : IsOfFinOrder s)
    {A : Rep ℤ G} (a : A) (g h : G) :
    carryFun s hs hfin a (g, h) = (if orderOf s ≤ cyclicLog s hs hfin g + cyclicLog s hs hfin h then (1 : ℤ) else 0) • a := by
  unfold carryFun
  split_ifs <;> simp

end Ws26HL2

namespace Ws26HL2

variable {G : Type} [Group G]

noncomputable def psum (s : G) {A : Rep ℤ G} (c : G × G → A) (m : ℕ) : A :=
  ∑ k ∈ Finset.range m, c (s ^ k, s)

theorem psum_zero (s : G) {A : Rep ℤ G} (c : G × G → A) : psum s c 0 = 0 := by
  simp [psum]

theorem psum_succ (s : G) {A : Rep ℤ G} (c : G × G → A) (m : ℕ) :
    psum s c (m + 1) = psum s c m + c (s ^ m, s) := by
  simp [psum, Finset.sum_range_succ]

theorem psum_add (s : G) {A : Rep ℤ G} (c : G × G → A) (i j : ℕ) :
    psum s c (i + j) = psum s c i + ∑ k ∈ Finset.range j, c (s ^ (i + k), s) := by
  simp only [psum, Finset.sum_range_add]

theorem psum_orderOf_add (s : G) {A : Rep ℤ G} (c : G × G → A) (r : ℕ) :
    psum s c (orderOf s + r) = psum s c (orderOf s) + psum s c r := by
  rw [psum_add]
  congr 1
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [pow_add, pow_orderOf_eq_one, one_mul]

theorem cyclicInv_eq_psum (s : G) {A : Rep ℤ G} (c : G × G → A) : cyclicInv s c = psum s c (orderOf s) := rfl

theorem cocycle_id {A : Rep ℤ G} (c : cocycles₂ A) (g h j : G) :
    c (g * h, j) + c (g, h) = A.ρ g (c (h, j)) + c (g, h * j) :=
  (mem_cocycles₂_iff (A := A) c).mp c.2 g h j

theorem cocycle_one {A : Rep ℤ G} (c : cocycles₂ A) (g : G) : c (g, 1) = A.ρ g (c (1, 1)) := by
  have := cocycle_id c g 1 1
  rw [mul_one, mul_one] at this

  exact add_right_cancel this

theorem cocycle_pow_pow (s : G) {A : Rep ℤ G} (c : cocycles₂ A) (i j : ℕ) :
    c (s ^ i, s ^ j) = A.ρ (s ^ i) (c (1, 1)) + (∑ k ∈ Finset.range j, c (s ^ (i + k), s))
      - A.ρ (s ^ i) (psum s c j) := by
  induction j with
  | zero => rw [pow_zero, cocycle_one, Finset.sum_range_zero, psum_zero, map_zero, add_zero, sub_zero]
  | succ j ih =>
    have hid := cocycle_id c (s ^ i) (s ^ j) s
    rw [← pow_add, ← pow_succ] at hid

    have h1 : c (s ^ i, s ^ (j + 1)) = c (s ^ i, s ^ j) + c (s ^ (i + j), s) - A.ρ (s ^ i) (c (s ^ j, s)) := by
      calc c (s ^ i, s ^ (j + 1))
          = (A.ρ (s ^ i) (c (s ^ j, s)) + c (s ^ i, s ^ (j + 1))) - A.ρ (s ^ i) (c (s ^ j, s)) := by abel
        _ = (c (s ^ (i + j), s) + c (s ^ i, s ^ j)) - A.ρ (s ^ i) (c (s ^ j, s)) := by rw [← hid]
        _ = _ := by abel
    rw [h1, ih, Finset.sum_range_succ, psum_succ, map_add]
    abel

noncomputable def normCochain (s : G) (hs : ∀ g : G, g ∈ Subgroup.zpowers s) (hfin : IsOfFinOrder s)
    {A : Rep ℤ G} (c : G × G → A) : G → A :=
  fun g => A.ρ g (c (1, 1)) - psum s c (cyclicLog s hs hfin g)

theorem cocycle_eq_carry_add_dOne (s : G) (hs : ∀ g : G, g ∈ Subgroup.zpowers s) (hfin : IsOfFinOrder s)
    {A : Rep ℤ G} (c : cocycles₂ A) (g h : G) :
    c (g, h) = carryFun s hs hfin (cyclicInv s ⇑c) (g, h)
      + (A.ρ g (normCochain s hs hfin ⇑c h) - normCochain s hs hfin ⇑c (g * h) + normCochain s hs hfin ⇑c g) := by
  set n := orderOf s with hn
  set i := cyclicLog s hs hfin g with hi
  set j := cyclicLog s hs hfin h with hj
  have hin : i < n := cyclicLog_lt s hs hfin g
  have hjn : j < n := cyclicLog_lt s hs hfin h
  have hg : s ^ i = g := pow_cyclicLog s hs hfin g
  have hh : s ^ j = h := pow_cyclicLog s hs hfin h

  have hlog : cyclicLog s hs hfin (g * h) = if n ≤ i + j then i + j - n else i + j := by
    have e := cyclicLog_mul s hs hfin g h
    rw [← hi, ← hj, ← hn] at e
    split_ifs at e ⊢ with hle
    · have : (cyclicLog s hs hfin (g * h) : ℤ) = ((i + j - n : ℕ) : ℤ) := by push_cast [Nat.cast_sub hle]; linarith
      exact_mod_cast this
    · have : (cyclicLog s hs hfin (g * h) : ℤ) = ((i + j : ℕ) : ℤ) := by push_cast; linarith
      exact_mod_cast this

  have hc := cocycle_pow_pow s c i j
  rw [hg, hh] at hc
  rw [carryFun_apply, ← hi, ← hj, ← hn, cyclicInv_eq_psum, ← hn]
  simp only [normCochain, hlog, ← hi, ← hj]
  rw [hc, map_sub, show A.ρ g (A.ρ h (c (1, 1))) = A.ρ (g * h) (c (1, 1)) by
    rw [MonoidHom.map_mul]; rfl, ← hg]

  have hsum : (∑ k ∈ Finset.range j, c (s ^ (i + k), s)) = psum s c (i + j) - psum s c i := by
    rw [psum_add]; abel
  rw [hsum]
  split_ifs with hle
  ·
    have hsplit : psum s (⇑c) (i + j) = psum s c n + psum s c (i + j - n) := by
      conv_lhs => rw [show i + j = n + (i + j - n) by omega]
      exact psum_orderOf_add s c _
    rw [hsplit, one_smul, hg]
    abel
  · rw [zero_smul, zero_add, hg]
    abel

theorem rho_cyclicInv (s : G) {A : Rep ℤ G} (c : cocycles₂ A) :
    A.ρ s (cyclicInv s ⇑c) = cyclicInv s ⇑c := by

  have hk : ∀ k : ℕ, A.ρ s (c (s ^ k, s)) = c (s ^ (k + 1), s) + c (s, s ^ k) - c (s, s ^ (k + 1)) := by
    intro k
    have := cocycle_id c s (s ^ k) s
    rw [← pow_succ', ← pow_succ] at this
    calc A.ρ s (c (s ^ k, s))
        = (A.ρ s (c (s ^ k, s)) + c (s, s ^ (k + 1))) - c (s, s ^ (k + 1)) := by abel
      _ = (c (s ^ (k + 1), s) + c (s, s ^ k)) - c (s, s ^ (k + 1)) := by rw [← this]
      _ = _ := by abel
  rw [cyclicInv, map_sum]
  simp_rw [hk]
  rw [Finset.sum_sub_distrib, Finset.sum_add_distrib]
  have h1 : (∑ k ∈ Finset.range (orderOf s), c (s ^ (k + 1), s)) = ∑ k ∈ Finset.range (orderOf s), c (s ^ k, s) := by
    have := Finset.sum_range_succ' (fun k => c (s ^ k, s)) (orderOf s)
    rw [Finset.sum_range_succ, pow_orderOf_eq_one, pow_zero] at this
    exact (add_right_cancel this).symm
  have h2 : (∑ k ∈ Finset.range (orderOf s), c (s, s ^ k)) - ∑ k ∈ Finset.range (orderOf s), c (s, s ^ (k + 1)) = 0 := by
    rw [← Finset.sum_sub_distrib, Finset.sum_range_sub', pow_zero, pow_orderOf_eq_one, sub_self]
  rw [add_sub_assoc, h2, add_zero, h1]

end Ws26HL2

namespace Ws26HL2
variable {G : Type} [Group G]

end Ws26HL2

namespace Ws26HL2
variable {G : Type} [Group G]

end Ws26HL2

end
end groupCohomology

open _root_.groupCohomology _root_.P2MW.S_groupCohomology_exists_carry_H2pi_eq.groupCohomology groupCohomology.Ws26HL2 in
theorem solution {G : Type} [Group G] (s : G) (hs : ∀ g : G, g ∈ Subgroup.zpowers s) (hfin : IsOfFinOrder s)
    {A : Rep ℤ G} (c : cocycles₂ A) :
    A.ρ s (cyclicInv s ⇑c) = cyclicInv s ⇑c ∧
    ∃ h : carryFun s hs hfin (cyclicInv s ⇑c) ∈ cocycles₂ A,
      (H2π A).hom ⟨carryFun s hs hfin (cyclicInv s ⇑c), h⟩ = (H2π A).hom c := by
  have hinv := rho_cyclicInv s c
  refine ⟨hinv, carryFun_mem_cocycles2 s hs hfin _ hinv, ?_⟩
  set β := normCochain s hs hfin ⇑c with hβ
  have hfun : carryFun s hs hfin (cyclicInv s ⇑c) = ⇑c - (d₁₂ A).hom β := by
    funext p
    obtain ⟨g, h⟩ := p
    rw [Pi.sub_apply, d₁₂_hom_apply, cocycle_eq_carry_add_dOne s hs hfin c g h]
    abel
  symm
  rw [← sub_eq_zero, ← map_sub, H2π_eq_zero_iff]
  show ⇑c - carryFun s hs hfin (cyclicInv s ⇑c) ∈ coboundaries₂ A
  rw [hfun, sub_sub_cancel]
  exact ⟨β, rfl⟩
