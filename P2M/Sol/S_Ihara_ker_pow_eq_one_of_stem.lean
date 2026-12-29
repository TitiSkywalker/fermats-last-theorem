module
public import Definitions.Def_SchurMultiplierTrivial
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Ring
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Ihara_ker_pow_eq_one_of_stem

set_option Elab.async false
set_option Elab.async true

section Inl_P2B_StemDescent

namespace Ihara
p2m_export "Ihara" "HasTrivialSchurMultiplier"
p2m_open "Ihara"

open Subgroup

open scoped commutatorElement

section PowerIdentities

variable {E : Type*} [Group E]

theorem mul_pow_eq_of_commutator_comm {a b z : E} (hza : z * a = a * z) (hzb : z * b = b * z)
    (hab : b * a = z * a * b) (n : ℕ) : (a * b) ^ n = z ^ n.choose 2 * a ^ n * b ^ n := by
  have hpow : ∀ n : ℕ, b ^ n * a = z ^ n * a * b ^ n := by
    intro n
    induction n with
    | zero => simp
    | succ n ih =>
      have hzbn : z ^ n * b = b * z ^ n := ((show Commute z b from hzb).pow_left n).eq
      calc b ^ (n + 1) * a = b * (b ^ n * a) := by rw [pow_succ']; group
        _ = b * (z ^ n * a * b ^ n) := by rw [ih]
        _ = (b * z ^ n) * a * b ^ n := by group
        _ = (z ^ n * b) * a * b ^ n := by rw [hzbn]
        _ = z ^ n * (b * a) * b ^ n := by group
        _ = z ^ n * (z * a * b) * b ^ n := by rw [hab]
        _ = z ^ (n + 1) * a * b ^ (n + 1) := by rw [pow_succ, pow_succ]; group
  induction n with
  | zero => simp
  | succ n ih =>
    have hzan : z ^ n * a ^ n = a ^ n * z ^ n :=
      ((show Commute z a from hza).pow_left n).pow_right n |>.eq
    calc (a * b) ^ (n + 1) = (a * b) ^ n * (a * b) := pow_succ _ _
      _ = z ^ n.choose 2 * a ^ n * (b ^ n * a) * b := by rw [ih]; group
      _ = z ^ n.choose 2 * a ^ n * (z ^ n * a * b ^ n) * b := by rw [hpow]
      _ = z ^ n.choose 2 * (a ^ n * z ^ n) * a * b ^ n * b := by group
      _ = z ^ n.choose 2 * (z ^ n * a ^ n) * a * b ^ n * b := by rw [hzan]
      _ = z ^ (n.choose 2 + n) * a ^ (n + 1) * b ^ (n + 1) := by
        rw [pow_add, pow_succ, pow_succ]; group
      _ = z ^ (n + 1).choose 2 * a ^ (n + 1) * b ^ (n + 1) := by
        have hc : (n + 1).choose 2 = n.choose 2 + n := by
          have := Nat.choose_succ_succ' n 1
          simpa [add_comm] using this
        rw [hc]

theorem pow_mul_mul_pow_inv_eq_of_comm {a b z : E} (hza : z * a = a * z)
    (hab : a * b * a⁻¹ = z * b) (n : ℕ) : a ^ n * b * (a ^ n)⁻¹ = z ^ n * b := by
  induction n with
  | zero => simp
  | succ n ih =>
    have hzan : a * z ^ n = z ^ n * a := ((show Commute z a from hza).pow_left n).eq.symm
    calc a ^ (n + 1) * b * (a ^ (n + 1))⁻¹ = a * (a ^ n * b * (a ^ n)⁻¹) * a⁻¹ := by
          rw [pow_succ']; group
      _ = a * (z ^ n * b) * a⁻¹ := by rw [ih]
      _ = (a * z ^ n) * b * a⁻¹ := by group
      _ = z ^ n * (a * b * a⁻¹) := by rw [hzan]; group
      _ = z ^ (n + 1) * b := by rw [hab, pow_succ]; group

theorem pow_choose_two_eq_one_of_odd {z : E} {q : ℕ} (hq : Odd q) (hz : z ^ q = 1) :
    z ^ q.choose 2 = 1 := by
  obtain ⟨k, rfl⟩ := hq
  have h : (2 * k + 1).choose 2 = (2 * k + 1) * k := by
    rw [Nat.choose_two_right, show 2 * k + 1 - 1 = 2 * k by omega,
      show (2 * k + 1) * (2 * k) = 2 * ((2 * k + 1) * k) by ring, Nat.mul_div_cancel_left _ two_pos]
  rw [h, pow_mul, hz, one_pow]

end PowerIdentities

section StemDescent

universe u

variable {E G : Type u} [Group E] [Group G]

theorem comap_le_commutator_of_stem (π : E →* G) (hπ : Function.Surjective π)
    (hcomm : π.ker ≤ commutator E) (K : Subgroup G) [K.Normal]
    (hK : K ≤ commutator G) (hQ : HasTrivialSchurMultiplier (G ⧸ K)) :
    K.comap π ≤ ⁅(⊤ : Subgroup E), K.comap π⁆ := by
  haveI hWn : (K.comap π).Normal := inferInstance
  set W := K.comap π with hW
  haveI hDn : (⁅(⊤ : Subgroup E), W⁆).Normal := inferInstance
  set D := ⁅(⊤ : Subgroup E), W⁆ with hD

  let ρ : E →* G ⧸ K := (QuotientGroup.mk' K).comp π
  have hρ : ∀ x : E, ρ x = 1 ↔ x ∈ W := fun x => by
    simp only [ρ, MonoidHom.comp_apply, QuotientGroup.mk'_apply, QuotientGroup.eq_one_iff, hW,
      mem_comap]
  have hDle : D ≤ ρ.ker := fun x hx => by
    rw [MonoidHom.mem_ker, hρ]
    exact commutator_le_right (H₁ := ⊤) (H₂ := W) hx
  let ρ' : E ⧸ D →* G ⧸ K := QuotientGroup.lift D ρ hDle
  have hρ' : ∀ x : E, ρ' (x : E ⧸ D) = 1 ↔ x ∈ W := fun x => by
    simp only [ρ']
    exact hρ x
  have hsurj : Function.Surjective ρ' := by
    intro y
    obtain ⟨g, rfl⟩ := QuotientGroup.mk_surjective y
    obtain ⟨e, rfl⟩ := hπ g
    exact ⟨(e : E ⧸ D), by simp only [ρ']; rfl⟩

  have hcent' : ρ'.ker ≤ center (E ⧸ D) := by
    intro x hx
    obtain ⟨x, rfl⟩ := QuotientGroup.mk_surjective x
    rw [MonoidHom.mem_ker, hρ'] at hx
    rw [mem_center_iff]
    intro y
    obtain ⟨y, rfl⟩ := QuotientGroup.mk_surjective y
    have h1 : ((⁅y, x⁆ : E) : E ⧸ D) = 1 :=
      (QuotientGroup.eq_one_iff _).mpr (commutator_mem_commutator (mem_top y) hx)
    have h2 := map_commutatorElement (QuotientGroup.mk' D) y x
    simp only [QuotientGroup.mk'_apply] at h2
    rw [h2, commutatorElement_eq_one_iff_commute] at h1
    exact h1.eq

  have hmapE : (commutator E).map π = commutator G := by
    rw [_root_.commutator_def, _root_.commutator_def, map_commutator, ← MonoidHom.range_eq_map,
      MonoidHom.range_eq_top.mpr hπ]
  have hWcomm : W ≤ commutator E := by
    intro x hx
    have hπx : π x ∈ (commutator E).map π := by rw [hmapE]; exact hK hx
    obtain ⟨y, hy, hyx⟩ := hπx
    have hyx' : y⁻¹ * x ∈ π.ker := by
      rw [MonoidHom.mem_ker, map_mul, map_inv, hyx, inv_mul_cancel]
    rw [show x = y * (y⁻¹ * x) by group]
    exact mul_mem hy (hcomm hyx')
  have hcomm' : ρ'.ker ≤ commutator (E ⧸ D) := by
    intro x hx
    obtain ⟨x, rfl⟩ := QuotientGroup.mk_surjective x
    rw [MonoidHom.mem_ker, hρ'] at hx
    have hmapD : (commutator E).map (QuotientGroup.mk' D) = commutator (E ⧸ D) := by
      rw [_root_.commutator_def, _root_.commutator_def, map_commutator, ← MonoidHom.range_eq_map,
        MonoidHom.range_eq_top.mpr (QuotientGroup.mk'_surjective D)]
    rw [← hmapD]
    exact ⟨x, hWcomm hx, rfl⟩

  have htriv := hQ (E ⧸ D) ρ' hsurj hcent' hcomm'
  intro x hx
  have hx' : (x : E ⧸ D) ∈ ρ'.ker := by rw [MonoidHom.mem_ker, hρ']; exact hx
  rw [htriv, mem_bot, QuotientGroup.eq_one_iff] at hx'
  exact hx'

theorem pow_eq_one_of_stem (π : E →* G) (hπ : Function.Surjective π)
    (hcen : π.ker ≤ center E) (hcomm : π.ker ≤ commutator E) (K : Subgroup G) [K.Normal]
    (hK : K ≤ commutator G) (hQ : HasTrivialSchurMultiplier (G ⧸ K))
    (hKab : ∀ x ∈ K, ∀ y ∈ K, x * y = y * x) {q : ℕ} (hq : Odd q) (hKq : ∀ k ∈ K, k ^ q = 1) :
    ∀ w ∈ K.comap π, w ^ q = 1 := by
  haveI hWn : (K.comap π).Normal := inferInstance
  set W := K.comap π with hW
  have hcenK : ∀ z ∈ π.ker, ∀ e : E, z * e = e * z := fun z hz e =>
    ((mem_center_iff.mp (hcen hz)) e).symm

  have hWq : ∀ w ∈ W, w ^ q ∈ π.ker := fun w hw => by
    rw [MonoidHom.mem_ker, map_pow]
    exact hKq _ hw

  have hWW : ∀ w ∈ W, ∀ w' ∈ W, ⁅w, w'⁆ ∈ π.ker := fun w hw w' hw' => by
    rw [MonoidHom.mem_ker, map_commutatorElement, commutatorElement_eq_one_iff_commute]
    exact hKab _ hw _ hw'
  have hWWq : ∀ w ∈ W, ∀ w' ∈ W, ⁅w, w'⁆ ^ q = 1 := fun w hw w' hw' => by
    set z := ⁅w, w'⁆ with hz
    have hcz := hcenK z (hWW w hw w' hw')
    have h1 : w * w' * w⁻¹ = z * w' := by rw [hz, commutatorElement_def]; group
    have h2 := pow_mul_mul_pow_inv_eq_of_comm (hcz w) h1 q

    rw [hcenK _ (hWq w hw) w', mul_inv_cancel_right] at h2
    have h3 : z ^ q * w' = 1 * w' := by rw [one_mul]; exact h2.symm
    exact mul_right_cancel h3

  have hmul : ∀ x ∈ W, ∀ y ∈ W, (x * y) ^ q = x ^ q * y ^ q := fun x hx y hy => by
    set z := ⁅y, x⁆ with hz
    have hcz := hcenK z (hWW y hy x hx)
    have hyx : y * x = z * x * y := by rw [hz, commutatorElement_def]; group
    rw [mul_pow_eq_of_commutator_comm (hcz x) (hcz y) hyx q,
      pow_choose_two_eq_one_of_odd hq (hWWq y hy x hx), one_mul]

  let T : Subgroup E :=
    { carrier := {x | x ∈ W ∧ x ^ q = 1}
      mul_mem' := by
        rintro x y ⟨hx, hxq⟩ ⟨hy, hyq⟩
        exact ⟨mul_mem hx hy, by rw [hmul x hx y hy, hxq, hyq, one_mul]⟩
      one_mem' := ⟨one_mem _, one_pow _⟩
      inv_mem' := by
        rintro x ⟨hx, hxq⟩
        exact ⟨inv_mem hx, by rw [inv_pow, hxq, inv_one]⟩ }
  have hT : ⁅(⊤ : Subgroup E), W⁆ ≤ T := by
    rw [commutator_le]
    intro e _ w hw
    have hew : e * w * e⁻¹ ∈ W := (inferInstance : W.Normal).conj_mem w hw e
    refine ⟨commutator_le_right (H₁ := ⊤) (H₂ := W) (commutator_mem_commutator (mem_top e) hw), ?_⟩
    calc ⁅e, w⁆ ^ q = ((e * w * e⁻¹) * w⁻¹) ^ q := by rw [commutatorElement_def]
      _ = (e * w * e⁻¹) ^ q * w⁻¹ ^ q := hmul _ hew _ (inv_mem hw)
      _ = e * w ^ q * e⁻¹ * w⁻¹ ^ q := by rw [conj_pow]
      _ = 1 := by rw [← hcenK _ (hWq w hw) e, inv_pow]; group
  intro w hw
  exact (hT (comap_le_commutator_of_stem π hπ hcomm K hK hQ hw)).2

theorem ker_pow_eq_one_of_stem_impl (π : E →* G) (hπ : Function.Surjective π)
    (hcen : π.ker ≤ center E) (hcomm : π.ker ≤ commutator E) (K : Subgroup G) [K.Normal]
    (hK : K ≤ commutator G) (hQ : HasTrivialSchurMultiplier (G ⧸ K))
    (hKab : ∀ x ∈ K, ∀ y ∈ K, x * y = y * x) {q : ℕ} (hq : Odd q) (hKq : ∀ k ∈ K, k ^ q = 1) :
    ∀ c ∈ π.ker, c ^ q = 1 := fun c hc =>
  pow_eq_one_of_stem π hπ hcen hcomm K hK hQ hKab hq hKq c
    (by rw [mem_comap, MonoidHom.mem_ker.mp hc]; exact one_mem K)

end StemDescent

end Ihara

end Inl_P2B_StemDescent

universe u

theorem solution {E G : Type u} [Group E] [Group G] (π : E →* G)
    (hπ : Function.Surjective π) (hcen : π.ker ≤ Subgroup.center E)
    (hcomm : π.ker ≤ commutator E) (K : Subgroup G) [K.Normal] (hK : K ≤ commutator G)
    (hQ : Ihara.HasTrivialSchurMultiplier (G ⧸ K)) (hKab : ∀ x ∈ K, ∀ y ∈ K, x * y = y * x)
    {q : ℕ} (hq : Odd q) (hKq : ∀ k ∈ K, k ^ q = 1) : ∀ c ∈ π.ker, c ^ q = 1 :=
  Ihara.ker_pow_eq_one_of_stem_impl π hπ hcen hcomm K hK hQ hKab hq hKq
