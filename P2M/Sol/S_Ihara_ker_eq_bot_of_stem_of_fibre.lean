module

public import Mathlib.GroupTheory.Transfer
public import Mathlib.GroupTheory.Abelianization.Defs
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.Tactic.Group
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.Data.Int.GCD
public import P2M.Util
public import Mathlib.GroupTheory.Index

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Ihara_ker_eq_bot_of_stem_of_fibre

set_option Elab.async false
set_option Elab.async true

section Inl_P2B_TransferSubgroup

namespace Ihara

open Subgroup

open scoped commutatorElement

variable {E G : Type*} [Group E] [Group G]

theorem pow_index_mem_ker_inf_commutator_comap (π : E →* G) (hπ : Function.Surjective π)
    (hcen : π.ker ≤ center E) (H : Subgroup G) [H.FiniteIndex]
    {x : E} (hx : x ∈ π.ker) (hxcomm : x ∈ commutator E) :
    x ^ H.index ∈ π.ker ⊓ ⁅H.comap π, H.comap π⁆ := by
  classical
  set H' := H.comap π with hH'
  have hidx : H'.index = H.index := H.index_comap_of_surjective hπ
  haveI : H'.FiniteIndex := ⟨by rw [hidx]; exact FiniteIndex.index_ne_zero⟩
  refine ⟨pow_mem hx _, ?_⟩

  let ϕ : ↥H' →* Abelianization ↥H' := Abelianization.of
  have hkey : ∀ (k : ℕ) (g₀ : E), g₀⁻¹ * x ^ k * g₀ ∈ H' → g₀⁻¹ * x ^ k * g₀ = x ^ k := by
    intro k g₀ _
    have hxc : x ^ k ∈ center E := pow_mem (hcen hx) k
    rw [mul_assoc, ← mem_center_iff.mp hxc g₀, inv_mul_cancel_left]
  have htr := MonoidHom.transfer_eq_pow ϕ x hkey

  have hker : MonoidHom.transfer ϕ x = 1 :=
    MonoidHom.mem_ker.mp (Abelianization.commutator_subset_ker (MonoidHom.transfer ϕ) hxcomm)
  rw [htr] at hker
  have hmem : (⟨x ^ H'.index, MonoidHom.transfer_eq_pow_aux x hkey⟩ : ↥H') ∈ commutator ↥H' := by
    rw [← Abelianization.ker_of]
    exact MonoidHom.mem_ker.mpr hker

  have hmap : (commutator ↥H').map H'.subtype = ⁅H', H'⁆ := by
    rw [_root_.commutator_def, map_commutator, ← MonoidHom.range_eq_map, H'.range_subtype]
  rw [← hidx, ← hmap]
  exact ⟨_, hmem, rfl⟩

section LocalTriviality

universe u v

variable {E : Type u} {G : Type v} [Group E] [Group G]

end LocalTriviality

end Ihara

end Inl_P2B_TransferSubgroup

section Inl_P2B_M2Fibre

set_option autoImplicit false

namespace Ihara

open Subgroup

section CommMap

variable {E : Type*} [Group E]

def commMap (M : Subgroup E) [M.Normal] (hM : ∀ x ∈ M, ∀ y ∈ M, x * y = y * x) (t : E) :
    M →* E where
  toFun w := t * w * t⁻¹ * (w : E)⁻¹
  map_one' := by simp
  map_mul' w w' := by
    have h2 : t * (w' : E) * t⁻¹ * (w' : E)⁻¹ ∈ M :=
      M.mul_mem (Normal.conj_mem inferInstance _ w'.2 t) (M.inv_mem w'.2)
    have key : t * (w' : E) * t⁻¹ * (w' : E)⁻¹ * (w : E)⁻¹
        = (w : E)⁻¹ * (t * (w' : E) * t⁻¹ * (w' : E)⁻¹) :=
      hM _ h2 _ (M.inv_mem w.2)
    calc t * ((w * w' : M) : E) * t⁻¹ * ((w * w' : M) : E)⁻¹
        = t * (w : E) * t⁻¹ * (t * (w' : E) * t⁻¹ * (w' : E)⁻¹ * (w : E)⁻¹) := by
          rw [Subgroup.coe_mul]; group
      _ = t * (w : E) * t⁻¹ * (w : E)⁻¹ * (t * (w' : E) * t⁻¹ * (w' : E)⁻¹) := by
          rw [key]; group

variable (M : Subgroup E) [M.Normal] (hM : ∀ x ∈ M, ∀ y ∈ M, x * y = y * x) (t : E)

theorem commMap_apply (w : M) : commMap M hM t w = t * w * t⁻¹ * (w : E)⁻¹ := rfl

theorem conj_mem_range_commMap {n : E} (hn : n ∈ (commMap M hM t).range) :
    t * n * t⁻¹ ∈ (commMap M hM t).range := by
  obtain ⟨w, rfl⟩ := hn
  refine ⟨⟨t * w * t⁻¹, Normal.conj_mem inferInstance _ w.2 t⟩, ?_⟩
  simp only [commMap_apply]
  group

theorem conj_inv_mem_range_commMap {n : E} (hn : n ∈ (commMap M hM t).range) :
    t⁻¹ * n * t ∈ (commMap M hM t).range := by
  obtain ⟨w, rfl⟩ := hn
  have hw : t⁻¹ * w * t⁻¹⁻¹ ∈ M := Normal.conj_mem inferInstance _ w.2 t⁻¹
  refine ⟨⟨t⁻¹ * w * t, by simpa using hw⟩, ?_⟩
  simp only [commMap_apply]
  group

theorem zpow_conj_mem_range_commMap (i : ℤ) {n : E} (hn : n ∈ (commMap M hM t).range) :
    t ^ i * n * t ^ (-i) ∈ (commMap M hM t).range := by
  induction i using Int.induction_on generalizing n with
  | zero => simpa using hn
  | succ i ih =>
    have h := conj_mem_range_commMap M hM t (ih hn)
    have e : t * (t ^ (i : ℤ) * n * t ^ (-(i : ℤ))) * t⁻¹
        = t ^ ((i : ℤ) + 1) * n * t ^ (-((i : ℤ) + 1)) := by group
    rwa [e] at h
  | pred i ih =>
    have h := conj_inv_mem_range_commMap M hM t (ih hn)
    have e : t⁻¹ * (t ^ (-(i : ℤ)) * n * t ^ (-(-(i : ℤ)))) * t
        = t ^ (-(i : ℤ) - 1) * n * t ^ (-(-(i : ℤ) - 1)) := by group
    rwa [e] at h

theorem zpow_comm_mem_range_commMap (i : ℤ) {w : E} (hw : w ∈ M) :
    t ^ i * w * t ^ (-i) * w⁻¹ ∈ (commMap M hM t).range := by
  induction i using Int.induction_on with
  | zero => simp
  | succ i ih =>

    have h1 : t ^ (i : ℤ) * (t * w * t⁻¹ * w⁻¹) * t ^ (-(i : ℤ)) ∈ (commMap M hM t).range :=
      zpow_conj_mem_range_commMap M hM t i ⟨⟨w, hw⟩, rfl⟩
    have e : t ^ ((i : ℤ) + 1) * w * t ^ (-((i : ℤ) + 1)) * w⁻¹
        = t ^ (i : ℤ) * (t * w * t⁻¹ * w⁻¹) * t ^ (-(i : ℤ))
          * (t ^ (i : ℤ) * w * t ^ (-(i : ℤ)) * w⁻¹) := by
      group
    rw [e]
    exact mul_mem h1 ih
  | pred i ih =>

    have h0 : t⁻¹ * (t * w * t⁻¹ * w⁻¹)⁻¹ * t ∈ (commMap M hM t).range :=
      conj_inv_mem_range_commMap M hM t (inv_mem ⟨⟨w, hw⟩, rfl⟩)
    have h1 := zpow_conj_mem_range_commMap M hM t (-(i : ℤ)) h0
    have e : t ^ (-(i : ℤ) - 1) * w * t ^ (-(-(i : ℤ) - 1)) * w⁻¹
        = t ^ (-(i : ℤ)) * (t⁻¹ * (t * w * t⁻¹ * w⁻¹)⁻¹ * t) * t ^ (-(-(i : ℤ)))
          * (t ^ (-(i : ℤ)) * w * t ^ (-(-(i : ℤ))) * w⁻¹) := by
      group
    rw [e]
    exact mul_mem h1 ih

theorem comm_zpow_mul_mem_range_commMap (i j : ℤ) {w₁ w₂ : E} (hw₁ : w₁ ∈ M)
    (hw₂ : w₂ ∈ M) :
    (t ^ i * w₁) * (t ^ j * w₂) * (t ^ i * w₁)⁻¹ * (t ^ j * w₂)⁻¹
      ∈ (commMap M hM t).range := by

  have hcomm : w₁ * w₂ * w₁⁻¹ * w₂⁻¹ = 1 := by
    rw [hM w₁ hw₁ w₂ hw₂]; group
  have p1 : w₁ * (t ^ j * w₂) * w₁⁻¹ * (t ^ j * w₂)⁻¹
      ∈ (commMap M hM t).range := by

    have e : w₁ * (t ^ j * w₂) * w₁⁻¹ * (t ^ j * w₂)⁻¹
        = (t ^ j * w₁ * t ^ (-j) * w₁⁻¹)⁻¹
          * (t ^ j * (w₁ * w₂ * w₁⁻¹ * w₂⁻¹) * t ^ (-j)) := by
      group
    rw [e, hcomm, mul_one, ← zpow_add, add_neg_cancel, zpow_zero, mul_one]
    exact inv_mem (zpow_comm_mem_range_commMap M hM t j hw₁)

  have p2 : t ^ i * (t ^ j * w₂) * t ^ (-i) * (t ^ j * w₂)⁻¹
      ∈ (commMap M hM t).range := by
    have e : t ^ i * (t ^ j * w₂) * t ^ (-i) * (t ^ j * w₂)⁻¹
        = t ^ j * (t ^ i * w₂ * t ^ (-i) * w₂⁻¹) * t ^ (-j) := by group
    rw [e]
    exact zpow_conj_mem_range_commMap M hM t j
      (zpow_comm_mem_range_commMap M hM t i hw₂)

  have e : (t ^ i * w₁) * (t ^ j * w₂) * (t ^ i * w₁)⁻¹ * (t ^ j * w₂)⁻¹
      = t ^ i * (w₁ * (t ^ j * w₂) * w₁⁻¹ * (t ^ j * w₂)⁻¹) * t ^ (-i)
        * (t ^ i * (t ^ j * w₂) * t ^ (-i) * (t ^ j * w₂)⁻¹) := by
    group
  rw [e]
  exact mul_mem (zpow_conj_mem_range_commMap M hM t i p1) p2

end CommMap

section Fibre

variable {E G Q : Type*} [Group E] [Group G] [Group Q]

theorem ker_eq_bot_of_stem_of_fibre_impl (π : E →* G) (hπ : Function.Surjective π)
    (hcen : π.ker ≤ center E) (hC : π.ker ≤ commutator E)
    (K : Subgroup G) [K.Normal]
    (hWab : ∀ x ∈ K.comap π, ∀ y ∈ K.comap π, x * y = y * x)
    {q : ℕ} (hCq : ∀ c ∈ π.ker, c ^ q = 1)
    (ρ : G →* Q) (hK : ρ.ker = K) (u : G)
    [((zpowers (ρ u)).comap ρ).FiniteIndex]
    (hidx : Nat.Coprime ((zpowers (ρ u)).comap ρ).index q)
    (hcent : ∀ k ∈ K, u * k = k * u → k ∈ zpowers u) :
    π.ker = ⊥ := by
  set H : Subgroup G := (zpowers (ρ u)).comap ρ with hH
  haveI : (K.comap π).Normal := Subgroup.normal_comap _
  obtain ⟨ũ, hũ⟩ := hπ u
  refine (Subgroup.eq_bot_iff_forall _).mpr fun c hc => ?_

  have h1 := pow_index_mem_ker_inf_commutator_comap π hπ hcen H hc (hC hc)
  have hcH : c ∈ ⁅H.comap π, H.comap π⁆ := by
    have hbz : (1 : ℤ) = (H.index : ℤ) * H.index.gcdA q + (q : ℤ) * H.index.gcdB q := by
      have h := Nat.gcd_eq_gcd_ab H.index q
      rw [Nat.Coprime.gcd_eq_one hidx] at h
      exact_mod_cast h
    have e : c = (c ^ H.index) ^ H.index.gcdA q * (c ^ q) ^ H.index.gcdB q := by
      conv_lhs => rw [← zpow_one c, hbz]
      rw [zpow_add, zpow_mul, zpow_mul, zpow_natCast, zpow_natCast]
    rw [hCq c hc, one_zpow, mul_one] at e
    rw [e]
    exact Subgroup.zpow_mem _ h1.2 _

  have hdec : ∀ a ∈ H.comap π, ∃ i : ℤ, ∃ w ∈ K.comap π, a = ũ ^ i * w := by
    intro a ha
    rw [mem_comap, hH, mem_comap, mem_zpowers_iff] at ha
    obtain ⟨i, hi⟩ := ha
    refine ⟨i, ũ ^ (-i) * a, ?_, by group⟩
    rw [mem_comap, ← hK, MonoidHom.mem_ker, map_mul, map_zpow, hũ, map_mul, map_zpow,
      ← hi]
    group
  have hle : ⁅H.comap π, H.comap π⁆ ≤ (commMap (K.comap π) hWab ũ).range := by
    rw [Subgroup.commutator_le]
    intro a ha b hb
    obtain ⟨i, w₁, hw₁, rfl⟩ := hdec a ha
    obtain ⟨j, w₂, hw₂, rfl⟩ := hdec b hb
    exact comm_zpow_mul_mem_range_commMap (K.comap π) hWab ũ i j hw₁ hw₂

  obtain ⟨w, hw⟩ := hle hcH
  rw [commMap_apply] at hw
  have hk : u * π w = π w * u := by
    have h := congrArg π hw
    rw [map_mul, map_mul, map_mul, map_inv, map_inv, hũ, (MonoidHom.mem_ker).mp hc] at h
    calc u * π w = u * π w * u⁻¹ * (π w)⁻¹ * (π w * u) := by group
      _ = π w * u := by rw [h, one_mul]
  have hwK : π (w : E) ∈ K := w.2
  obtain ⟨a, ha⟩ := mem_zpowers_iff.mp (hcent _ hwK hk)
  set c' : E := ũ ^ (-a) * w with hc'
  have hc'ker : c' ∈ π.ker := by
    rw [MonoidHom.mem_ker, hc', map_mul, map_zpow, hũ, ← ha]
    group
  have hcc : ∀ g : E, g * c' = c' * g := mem_center_iff.mp (hcen hc'ker)
  have hw' : (w : E) = ũ ^ a * c' := by rw [hc']; group
  rw [← hw, hw']
  calc ũ * (ũ ^ a * c') * ũ⁻¹ * (ũ ^ a * c')⁻¹
      = ũ * ũ ^ a * (c' * ũ⁻¹ * c'⁻¹) * (ũ ^ a)⁻¹ := by group
    _ = ũ * ũ ^ a * ũ⁻¹ * (ũ ^ a)⁻¹ := by rw [← hcc ũ⁻¹, mul_inv_cancel_right]
    _ = 1 := by group

end Fibre

end Ihara

end Inl_P2B_M2Fibre

theorem solution {E G Q : Type*} [Group E] [Group G] [Group Q]
    (π : E →* G) (hπ : Function.Surjective π) (hcen : π.ker ≤ Subgroup.center E)
    (hC : π.ker ≤ commutator E) (K : Subgroup G) [K.Normal]
    (hWab : ∀ x ∈ K.comap π, ∀ y ∈ K.comap π, x * y = y * x) {q : ℕ}
    (hCq : ∀ c ∈ π.ker, c ^ q = 1) (ρ : G →* Q) (hK : ρ.ker = K) (u : G)
    [((Subgroup.zpowers (ρ u)).comap ρ).FiniteIndex]
    (hidx : Nat.Coprime ((Subgroup.zpowers (ρ u)).comap ρ).index q)
    (hcent : ∀ k ∈ K, u * k = k * u → k ∈ Subgroup.zpowers u) : π.ker = ⊥ :=
  Ihara.ker_eq_bot_of_stem_of_fibre_impl π hπ hcen hC K hWab hCq ρ hK u hidx hcent

end S_Ihara_ker_eq_bot_of_stem_of_fibre
end P2MW
end

-- merged from Theorems/Thm_Ihara_ker_eq_bot_of_stem_of_fibre.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem Ihara.ker_eq_bot_of_stem_of_fibre {E G Q : Type*} [Group E] [Group G] [Group Q]
    (π : E →* G) (hπ : Function.Surjective π) (hcen : π.ker ≤ Subgroup.center E)
    (hC : π.ker ≤ commutator E) (K : Subgroup G) [K.Normal]
    (hWab : ∀ x ∈ K.comap π, ∀ y ∈ K.comap π, x * y = y * x) {q : ℕ}
    (hCq : ∀ c ∈ π.ker, c ^ q = 1) (ρ : G →* Q) (hK : ρ.ker = K) (u : G)
    [((Subgroup.zpowers (ρ u)).comap ρ).FiniteIndex]
    (hidx : Nat.Coprime ((Subgroup.zpowers (ρ u)).comap ρ).index q)
    (hcent : ∀ k ∈ K, u * k = k * u → k ∈ Subgroup.zpowers u) : π.ker = ⊥ := by p2m_exact_reverting @_root_.P2MW.S_Ihara_ker_eq_bot_of_stem_of_fibre.solution

end
