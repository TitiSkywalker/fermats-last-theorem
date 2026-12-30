module

public import Mathlib
public import Definitions.Def_GroupCohomology_LocallyConstantClasses
public import Theorems.Thm_groupCohomology_inflationImage_antitone
public import Theorems.Thm_groupCohomology_finiteDimensional_inflationImage
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Representation_norm_eq_zero_of_dvd_card

set_option autoImplicit false

universe u

open CategoryTheory

namespace groupCohomology p2m_export "groupCohomology" "congr inflation inflationImage inflationImage_antitone finiteDimensional_inflationImage" end groupCohomology
namespace Submodule p2m_export "Submodule" "eq_of_le_of_finrank_eq zero one rank_le ker_subtype ext" end Submodule
namespace Representation p2m_export "Representation" "norm invariants mem_invariants" end Representation
p2m_open_scoped "Representation" in
theorem Representation.norm_eq_zero_of_dvd_card_s17
    {k Q V : Type*} [Field k] [Group Q] [Fintype Q] [AddCommGroup V] [Module k V] (ρ : Representation k Q V)
    (p : ℕ) [CharP k p] {g : Q} (hg : ∀ x : Q, x ∈ Subgroup.zpowers g) {d : ℕ} (hd : ρ g ^ d = 1) (hpd : p * d ∣ Fintype.card Q) :
    ρ.norm = 0 := by
  classical
  set e := Fintype.card Q with he
  have horder : orderOf g = e := by rw [orderOf_eq_card_of_forall_mem_zpowers hg, Nat.card_eq_fintype_card]

  have himage : Finset.image (fun i : ℕ => g ^ i) (Finset.range e) = Finset.univ := by
    apply Finset.eq_univ_of_forall
    intro x
    have hx : x ∈ (Finset.range (orderOf g)).image (g ^ ·) :=
      (isOfFinOrder_of_finite g).mem_zpowers_iff_mem_range_orderOf.mp (hg x)
    rwa [horder] at hx
  have hnorm : ρ.norm = ∑ i ∈ Finset.range e, ρ g ^ i := by
    rw [Representation.norm, ← himage, Finset.sum_image]
    · exact Finset.sum_congr rfl fun i _ => map_pow ρ g i
    · intro i hi j hj hij
      exact pow_injOn_Iio_orderOf (by simpa [horder] using hi) (by simpa [horder] using hj) hij

  obtain ⟨c, hc⟩ := hpd
  have hsplit : ∀ n : ℕ, ∑ i ∈ Finset.range (d * n), ρ g ^ i = n • ∑ i ∈ Finset.range d, ρ g ^ i := by
    intro n
    induction n with
    | zero => simp
    | succ n ih =>
      rw [Nat.mul_succ, Finset.sum_range_add, ih, succ_nsmul]
      congr 1
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [pow_add, pow_mul, hd, one_pow, one_mul]
  rw [hnorm, hc, show p * d * c = d * (p * c) by ring, hsplit, ← Nat.cast_smul_eq_nsmul k, Nat.cast_mul,
    CharP.cast_eq_zero k p, zero_mul, zero_smul]

theorem solution {k Q V : Type*} [Field k] [Group Q] [Fintype Q] [AddCommGroup V] [Module k V] (ρ : Representation k Q V)
    (p : ℕ) [CharP k p] {g : Q} (hg : ∀ x : Q, x ∈ Subgroup.zpowers g) {d : ℕ} (hd : ρ g ^ d = 1) (hpd : p * d ∣ Fintype.card Q) :
    ρ.norm = 0 :=
  Representation.norm_eq_zero_of_dvd_card_s17 ρ p hg hd hpd

end S_Representation_norm_eq_zero_of_dvd_card
end P2MW
end

-- merged from Theorems/Thm_Representation_norm_eq_zero_of_dvd_card.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open CategoryTheory
theorem Representation.norm_eq_zero_of_dvd_card {k Q V : Type*} [Field k] [Group Q] [Fintype Q] [AddCommGroup V] [Module k V] (ρ : Representation k Q V)
    (p : ℕ) [CharP k p] {g : Q} (hg : ∀ x : Q, x ∈ Subgroup.zpowers g) {d : ℕ} (hd : ρ g ^ d = 1) (hpd : p * d ∣ Fintype.card Q) :
    ρ.norm = 0 := by p2m_exact_reverting @_root_.P2MW.S_Representation_norm_eq_zero_of_dvd_card.solution

end
