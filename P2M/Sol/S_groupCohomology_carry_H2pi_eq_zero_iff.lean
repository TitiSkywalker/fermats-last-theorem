import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.Int.Star
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LongExactSequence
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib
import Definitions.Def_GroupCohomology_CyclicCarry
import P2M.Util
namespace P2MW.S_groupCohomology_carry_H2pi_eq_zero_iff

set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option synthInstance.maxHeartbeats 1600000
p2m_open "CategoryTheory groupCohomology P2MW.S_groupCohomology_carry_H2pi_eq_zero_iff.groupCohomology"

namespace groupCohomology
p2m_export "groupCohomology" "d₁₂ H2π congr cocycles₂ d₁₂_hom_apply coboundaries₂ map mem_cocycles₂_iff δ H2π_eq_zero_iff cyclicLog carryFun cyclicInv"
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

end Ws26HL2

namespace Ws26HL2
variable {G : Type} [Group G]

noncomputable def rpsum (s : G) {A : Rep ℤ G} (b : A) (m : ℕ) : A := ∑ k ∈ Finset.range m, A.ρ (s ^ k) b

theorem rpsum_add (s : G) {A : Rep ℤ G} (b : A) (i j : ℕ) :
    rpsum s b (i + j) = rpsum s b i + A.ρ (s ^ i) (rpsum s b j) := by
  simp only [rpsum, Finset.sum_range_add, map_sum]
  congr 1
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [pow_add, MonoidHom.map_mul]; rfl

theorem rpsum_orderOf_add (s : G) {A : Rep ℤ G} (b : A) (r : ℕ) :
    rpsum s b (orderOf s + r) = rpsum s b (orderOf s) + rpsum s b r := by
  rw [rpsum_add, pow_orderOf_eq_one, MonoidHom.map_one]; rfl

theorem sum_range_orderOf_shift (s : G) {A : Rep ℤ G} (γ : G → A) :
    (∑ i ∈ Finset.range (orderOf s), γ (s ^ (i + 1))) = ∑ i ∈ Finset.range (orderOf s), γ (s ^ i) := by
  have := Finset.sum_range_succ' (fun k => γ (s ^ k)) (orderOf s)
  rw [Finset.sum_range_succ, pow_orderOf_eq_one, pow_zero] at this
  exact (add_right_cancel this).symm

end Ws26HL2

namespace Ws26HL2
variable {G : Type} [Group G]

end Ws26HL2

end
end groupCohomology

open _root_.groupCohomology _root_.P2MW.S_groupCohomology_carry_H2pi_eq_zero_iff.groupCohomology groupCohomology.Ws26HL2 in
theorem solution {G : Type} [Group G] (s : G) (hs : ∀ g : G, g ∈ Subgroup.zpowers s) (hfin : IsOfFinOrder s)
    {A : Rep ℤ G} (a : A) (ha : A.ρ s a = a) (h : carryFun s hs hfin a ∈ cocycles₂ A) :
    (H2π A).hom ⟨carryFun s hs hfin a, h⟩ = 0 ↔
      ∃ b : A, (∑ i ∈ Finset.range (orderOf s), A.ρ (s ^ i) b) = a := by
  rw [H2π_eq_zero_iff]
  show carryFun s hs hfin a ∈ coboundaries₂ A ↔ _
  set n := orderOf s with hn
  have hnpos : 0 < n := orderOf_pos_iff.mpr hfin
  constructor
  · rintro ⟨γ, hγ⟩
    by_cases hn1 : n = 1
    ·
      refine ⟨a, ?_⟩
      rw [hn1, Finset.sum_range_one, pow_zero, MonoidHom.map_one]; rfl
    refine ⟨γ s, ?_⟩

    have hsum : (∑ i ∈ Finset.range n, (d₁₂ A).hom γ (s ^ i, s)) = ∑ i ∈ Finset.range n, carryFun s hs hfin a (s ^ i, s) := by
      rw [hγ]

    have hleft : (∑ i ∈ Finset.range n, (d₁₂ A).hom γ (s ^ i, s)) = ∑ i ∈ Finset.range n, A.ρ (s ^ i) (γ s) := by
      simp only [d₁₂_hom_apply, ← pow_succ]
      rw [Finset.sum_add_distrib, Finset.sum_sub_distrib, sum_range_orderOf_shift s γ]
      abel

    have hright : (∑ i ∈ Finset.range n, carryFun s hs hfin a (s ^ i, s)) = a := by
        have hn2 : 2 ≤ n := by omega
        have hlog1 : cyclicLog s hs hfin s = 1 := cyclicLog_eq_of_pow_eq s hs hfin (by omega) (pow_one s)
        have hlogi : ∀ i < n, cyclicLog s hs hfin (s ^ i) = i := fun i hi => cyclicLog_eq_of_pow_eq s hs hfin hi rfl
        have hterm : ∀ i ∈ Finset.range n, carryFun s hs hfin a (s ^ i, s) = if i = n - 1 then a else 0 := by
          intro i hi
          rw [Finset.mem_range] at hi
          rw [carryFun_apply, hlogi i hi, hlog1]
          by_cases h : i = n - 1
          · rw [if_pos h, if_pos (by omega), one_smul]
          · rw [if_neg h, if_neg (by omega), zero_smul]
        rw [Finset.sum_congr rfl hterm, Finset.sum_ite_eq']
        rw [if_pos (Finset.mem_range.mpr (by omega))]
    rw [← hright, ← hsum, hleft]
  · rintro ⟨b, rfl⟩

    refine ⟨fun g => rpsum s b (cyclicLog s hs hfin g), ?_⟩
    funext p
    obtain ⟨g, h'⟩ := p
    rw [d₁₂_hom_apply, carryFun_apply]
    simp only
    set i := cyclicLog s hs hfin g with hi
    set j := cyclicLog s hs hfin h' with hj
    have hg : s ^ i = g := pow_cyclicLog s hs hfin g
    have hlog : cyclicLog s hs hfin (g * h') = if n ≤ i + j then i + j - n else i + j := by
      have e := cyclicLog_mul s hs hfin g h'
      rw [← hi, ← hj, ← hn] at e
      split_ifs at e ⊢ with hle
      · have : (cyclicLog s hs hfin (g * h') : ℤ) = ((i + j - n : ℕ) : ℤ) := by push_cast [Nat.cast_sub hle]; linarith
        exact_mod_cast this
      · have : (cyclicLog s hs hfin (g * h') : ℤ) = ((i + j : ℕ) : ℤ) := by push_cast; linarith
        exact_mod_cast this
    rw [hlog, ← hg]
    have hadd := rpsum_add s b i j
    split_ifs with hle
    · have hsplit : rpsum s b (i + j) = rpsum s b n + rpsum s b (i + j - n) := by
        conv_lhs => rw [show i + j = n + (i + j - n) by omega]
        exact rpsum_orderOf_add s b _
      rw [one_smul]
      show A.ρ (s ^ i) (rpsum s b j) - rpsum s b (i + j - n) + rpsum s b i = ∑ k ∈ Finset.range n, A.ρ (s ^ k) b
      have : rpsum s b n = ∑ k ∈ Finset.range n, A.ρ (s ^ k) b := rfl
      rw [← this]
      calc A.ρ (s ^ i) (rpsum s b j) - rpsum s b (i + j - n) + rpsum s b i
          = (rpsum s b i + A.ρ (s ^ i) (rpsum s b j)) - rpsum s b (i + j - n) := by abel
        _ = rpsum s b n := by rw [← hadd, hsplit]; abel
    · rw [zero_smul]
      show A.ρ (s ^ i) (rpsum s b j) - rpsum s b (i + j) + rpsum s b i = 0
      rw [hadd]; abel
