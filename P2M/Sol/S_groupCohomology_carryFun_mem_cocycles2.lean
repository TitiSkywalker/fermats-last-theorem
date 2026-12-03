import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LongExactSequence
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ENatToNat
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib
import Definitions.Def_GroupCohomology_CyclicCarry
import P2M.Util
namespace P2MW.S_groupCohomology_carryFun_mem_cocycles2

set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option synthInstance.maxHeartbeats 1600000
p2m_open "CategoryTheory groupCohomology P2MW.S_groupCohomology_carryFun_mem_cocycles2.groupCohomology"

namespace groupCohomology
p2m_export "groupCohomology" "H2π congr cocycles₂ map mem_cocycles₂_iff δ cyclicLog carryFun cyclicInv"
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

theorem rho_eq_self_of_generator (s : G) (hs : ∀ g : G, g ∈ Subgroup.zpowers s) {A : Rep ℤ G} {a : A}
    (ha : A.ρ s a = a) (g : G) : A.ρ g a = a := by
  obtain ⟨m, rfl⟩ := (Subgroup.mem_zpowers_iff).mp (hs g)
  have hpow : ∀ k : ℕ, A.ρ (s ^ k) a = a := by
    intro k
    induction k with
    | zero => rw [pow_zero, MonoidHom.map_one]; rfl
    | succ k ih =>
      rw [pow_succ, MonoidHom.map_mul]
      show A.ρ (s ^ k) (A.ρ s a) = a
      rw [ha, ih]
  cases m with
  | ofNat k => show A.ρ (s ^ (k : ℤ)) a = a; rw [zpow_natCast]; exact hpow k
  | negSucc k =>
    rw [zpow_negSucc]
    have h1 := hpow (k + 1)
    have : A.ρ (s ^ (k + 1))⁻¹ (A.ρ (s ^ (k + 1)) a) = a := by
      rw [show A.ρ (s ^ (k + 1))⁻¹ (A.ρ (s ^ (k + 1)) a) = (A.ρ (s ^ (k + 1))⁻¹ * A.ρ (s ^ (k + 1))) a from rfl,
        ← MonoidHom.map_mul, inv_mul_cancel, MonoidHom.map_one]; rfl
    rw [h1] at this
    exact this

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

end Ws26HL2

namespace Ws26HL2
variable {G : Type} [Group G]

end Ws26HL2

end
end groupCohomology

open _root_.groupCohomology _root_.P2MW.S_groupCohomology_carryFun_mem_cocycles2.groupCohomology groupCohomology.Ws26HL2 in
theorem solution {G : Type} [Group G] (s : G) (hs : ∀ g : G, g ∈ Subgroup.zpowers s) (hfin : IsOfFinOrder s)
    {A : Rep ℤ G} (a : A) (ha : A.ρ s a = a) :
    carryFun s hs hfin a ∈ cocycles₂ A := by
  rw [mem_cocycles₂_iff]
  intro g h j
  have hn : (orderOf s : ℤ) ≠ 0 := by exact_mod_cast (orderOf_pos_iff.mpr hfin).ne'
  simp only [carryFun_apply, map_zsmul, rho_eq_self_of_generator s hs ha]

  rw [← add_smul, ← add_smul]
  congr 1
  have e1 := cyclicLog_mul s hs hfin h j
  have e2 := cyclicLog_mul s hs hfin (g * h) j
  have e3 := cyclicLog_mul s hs hfin g (h * j)
  have e4 := cyclicLog_mul s hs hfin g h
  rw [mul_assoc] at e2
  have hind : ∀ (P : Prop) [Decidable P], (if P then (1 : ℤ) else 0) * (orderOf s : ℤ) =
      (if P then (orderOf s : ℤ) else 0) := by
    intro P _; split_ifs <;> simp
  apply mul_right_cancel₀ hn
  rw [add_mul, add_mul, hind, hind, hind, hind]
  linear_combination e2 + e4 - e1 - e3
