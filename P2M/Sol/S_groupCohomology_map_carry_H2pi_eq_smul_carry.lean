import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Tactic.Monotonicity.Lemmas
import Mathlib
import Definitions.Def_GroupCohomology_CyclicCarry
import Theorems.Thm_groupCohomology_carryFun_mem_cocycles2
import Theorems.Thm_groupCohomology_exists_carry_H2pi_eq
import Theorems.Thm_groupCohomology_carry_H2pi_eq_zero_iff
namespace P2MW.S_groupCohomology_map_carry_H2pi_eq_smul_carry

set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option synthInstance.maxHeartbeats 1600000
p2m_open "CategoryTheory groupCohomology P2MW.S_groupCohomology_map_carry_H2pi_eq_smul_carry.groupCohomology"

namespace groupCohomology
p2m_export "groupCohomology" "H2π H2π_comp_map congr cocycles₂ map cocycles mem_cocycles₂_iff mapCocycles₂ δ cyclicLog carryFun cyclicInv carryFun_mem_cocycles2 exists_carry_H2pi_eq carry_H2pi_eq_zero_iff"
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

theorem cyclicLog_pow (s : G) (hs : ∀ g : G, g ∈ Subgroup.zpowers s) (hfin : IsOfFinOrder s) (m : ℕ) :
    cyclicLog s hs hfin (s ^ m) = m % orderOf s :=
  cyclicLog_eq_of_pow_eq s hs hfin (Nat.mod_lt _ (orderOf_pos_iff.mpr hfin)) (pow_mod_orderOf s m)

theorem carryFun_zsmul (s : G) (hs : ∀ g : G, g ∈ Subgroup.zpowers s) (hfin : IsOfFinOrder s)
    {A : Rep ℤ G} (k : ℤ) (a : A) : carryFun s hs hfin (k • a) = k • carryFun s hs hfin a := by
  funext p
  obtain ⟨g, h⟩ := p
  rw [Pi.smul_apply, carryFun_apply, carryFun_apply, smul_comm]

theorem H2pi_carry_zsmul (s : G) (hs : ∀ g : G, g ∈ Subgroup.zpowers s) (hfin : IsOfFinOrder s)
    {A : Rep ℤ G} (k : ℤ) (a : A) (ha : carryFun s hs hfin a ∈ cocycles₂ A)
    (hka : carryFun s hs hfin (k • a) ∈ cocycles₂ A) :
    (H2π A).hom ⟨carryFun s hs hfin (k • a), hka⟩ = k • (H2π A).hom ⟨carryFun s hs hfin a, ha⟩ := by
  rw [← map_zsmul]
  congr 1
  apply Subtype.ext
  show carryFun s hs hfin (k • a) = k • carryFun s hs hfin a
  exact carryFun_zsmul s hs hfin k a

theorem card_carries (n f : ℕ) (hn : 0 < n) :
    ((Finset.range (n / Nat.gcd n f)).filter (fun b => n ≤ f * b % n + f % n)).card = f % n / Nat.gcd n f := by
  set g := Nat.gcd n f with hg
  have hgpos : 0 < g := Nat.gcd_pos_of_pos_left f hn
  obtain ⟨n', hn'⟩ : g ∣ n := Nat.gcd_dvd_left n f
  obtain ⟨f', hf'⟩ : g ∣ f := Nat.gcd_dvd_right n f
  have hn'pos : 0 < n' := Nat.pos_of_ne_zero fun h => by rw [h, mul_zero] at hn'; omega
  have hndiv : n / g = n' := by rw [hn', Nat.mul_div_cancel_left _ hgpos]
  have hcop : Nat.Coprime n' f' := by
    have := Nat.coprime_div_gcd_div_gcd (m := n) (n := f) hgpos
    rw [← hg] at this
    conv at this => rw [hn', hf']; rw [Nat.mul_div_cancel_left _ hgpos, Nat.mul_div_cancel_left _ hgpos]
    exact this
  have hmod : ∀ b, f * b % n = g * (f' * b % n') := by
    intro b; rw [hf', hn', mul_assoc, Nat.mul_mod_mul_left]
  have hfmod : f % n = g * (f' % n') := by rw [hf', hn', Nat.mul_mod_mul_left]
  set r' := f' % n' with hr'
  have hr'lt : r' < n' := Nat.mod_lt _ hn'pos
  have hcond : ∀ b, (n ≤ f * b % n + f % n ↔ n' ≤ f' * b % n' + r') := by
    intro b
    rw [hmod, hfmod, ← mul_add]
    conv_lhs => rw [hn']
    exact Nat.mul_le_mul_left_iff hgpos
  rw [Finset.filter_congr (fun b _ => hcond b), hndiv, hfmod, Nat.mul_div_cancel_left _ hgpos]

  set hmap : ℕ → ℕ := fun b => f' * b % n' with hhmap
  have hinj : Set.InjOn hmap (Finset.range n' : Set ℕ) := by
    intro b₁ hb₁ b₂ hb₂ heq
    rw [Finset.coe_range, Set.mem_Iio] at hb₁ hb₂
    have h1 : f' * b₁ ≡ f' * b₂ [MOD n'] := heq
    have h2 : b₁ ≡ b₂ [MOD n'] := Nat.ModEq.cancel_left_of_coprime hcop h1
    exact Nat.ModEq.eq_of_lt_of_lt h2 hb₁ hb₂
  have himage : (Finset.range n').image hmap = Finset.range n' := by
    apply Finset.eq_of_subset_of_card_le
    · intro k hk
      rw [Finset.mem_image] at hk
      obtain ⟨b, -, rfl⟩ := hk
      exact Finset.mem_range.mpr (Nat.mod_lt _ hn'pos)
    · rw [Finset.card_image_of_injOn hinj]
  have hfi : (Finset.range n').filter (fun b => n' ≤ f' * b % n' + r')
      = (Finset.range n').filter (fun b => n' ≤ hmap b + r') := rfl
  rw [hfi, ← Finset.card_image_of_injOn (hinj.mono (by intro x hx; exact Finset.mem_of_mem_filter x hx))]
  have hswap : (Finset.filter (fun b => n' ≤ hmap b + r') (Finset.range n')).image hmap
      = (Finset.image hmap (Finset.range n')).filter (fun k => n' ≤ k + r') := by
    ext k
    simp only [Finset.mem_image, Finset.mem_filter, Finset.mem_range]
    constructor
    · rintro ⟨b, ⟨hb, hc⟩, rfl⟩; exact ⟨⟨b, hb, rfl⟩, hc⟩
    · rintro ⟨⟨b, hb, rfl⟩, hc⟩; exact ⟨b, ⟨hb, hc⟩, rfl⟩
  rw [hswap, himage]
  have : (Finset.range n').filter (fun k => n' ≤ k + r') = Finset.Ico (n' - r') n' := by
    ext k
    simp only [Finset.mem_filter, Finset.mem_range, Finset.mem_Ico]
    omega
  rw [this, Nat.card_Ico]
  omega

theorem div_gcd_eq (n f : ℕ) (hn : 0 < n) :
    f / Nat.gcd n f = (n / Nat.gcd n f) * (f / n) + f % n / Nat.gcd n f := by
  set g := Nat.gcd n f with hg
  have hgpos : 0 < g := Nat.gcd_pos_of_pos_left f hn
  obtain ⟨n', hn'⟩ : g ∣ n := Nat.gcd_dvd_left n f
  obtain ⟨f', hf'⟩ : g ∣ f := Nat.gcd_dvd_right n f
  have hmodf : f % n = g * (f' % n') := by rw [hf', hn', Nat.mul_mod_mul_left]
  have hdivf : f / n = f' / n' := by
    rw [hf', hn']
    exact Nat.mul_div_mul_left _ _ hgpos
  rw [hmodf, hdivf]
  conv_lhs => rw [hf']
  conv_rhs => rw [hn']
  rw [Nat.mul_div_cancel_left _ hgpos, Nat.mul_div_cancel_left _ hgpos, Nat.mul_div_cancel_left _ hgpos]
  exact (Nat.div_add_mod f' n').symm

end Ws26HL2

end
end groupCohomology

open _root_.groupCohomology _root_.P2MW.S_groupCohomology_map_carry_H2pi_eq_smul_carry.groupCohomology groupCohomology.Ws26HL2 in
theorem solution {G : Type} [Group G] {H : Type} [Group H] (j : H →* G) (hj : Function.Injective j)
    (s : G) (hs : ∀ g : G, g ∈ Subgroup.zpowers s) (hfins : IsOfFinOrder s)
    (f : ℕ) (t : H) (hjt : j t = s ^ f) (ht : ∀ h : H, h ∈ Subgroup.zpowers t) (hfint : IsOfFinOrder t)
    (A : Rep ℤ G) (B : Rep ℤ H) (φ : Rep.res j A ⟶ B)
    (a : A) (ha : A.ρ s a = a)
    (hza : carryFun s hs hfins a ∈ cocycles₂ A)
    (hzb : carryFun t ht hfint (φ.hom a) ∈ cocycles₂ B) :
    (groupCohomology.map j φ 2).hom ((H2π A).hom ⟨carryFun s hs hfins a, hza⟩) =
      (f / Nat.gcd (orderOf s) f) • (H2π B).hom ⟨carryFun t ht hfint (φ.hom a), hzb⟩ := by
  set n := orderOf s with hn
  have hnpos : 0 < n := orderOf_pos_iff.mpr hfins
  set g := Nat.gcd n f with hg
  set n' := orderOf t with hn'
  have hordt : n' = n / g := by
    rw [hn', ← orderOf_injective j hj t, hjt, hfins.orderOf_pow]

  set x : cocycles₂ A := ⟨carryFun s hs hfins a, hza⟩ with hx
  have h0 := H2π_comp_map (A := A) (B := B) j φ
  have hfunc : (groupCohomology.map j φ 2).hom ((H2π A).hom x) = (H2π B).hom ((ModuleCat.Hom.hom (mapCocycles₂ j φ)) x) := by
    change (ModuleCat.Hom.hom (H2π A ≫ groupCohomology.map j φ 2)) x = (ModuleCat.Hom.hom (mapCocycles₂ j φ ≫ H2π B)) x
    rw [h0]
  rw [hfunc]
  set c' : cocycles₂ B := (ModuleCat.Hom.hom (mapCocycles₂ j φ)) x with hc'
  have hc'app : ∀ p : H × H, (c' : H × H → B) p = φ.hom (carryFun s hs hfins a (j p.1, j p.2)) := fun _ => rfl

  obtain ⟨-, hmem, hb1⟩ := exists_carry_H2pi_eq t ht hfint c'
  rw [← hb1]

  have hφinv : B.ρ t (φ.hom a) = φ.hom a := by
    have h1 : φ.hom ((Rep.res j A).ρ t a) = B.ρ t (φ.hom a) := Rep.hom_comm_apply φ t a
    rw [← h1]
    show φ.hom (A.ρ (j t) a) = φ.hom a
    rw [hjt, rho_eq_self_of_generator s hs ha]
  have hterm : ∀ b : ℕ, (c' : H × H → B) (t ^ b, t) = (if n ≤ f * b % n + f % n then (1:ℤ) else 0) • φ.hom a := by
    intro b
    rw [hc'app]
    simp only
    rw [map_pow, hjt, ← pow_mul, carryFun_apply, cyclicLog_pow, cyclicLog_pow, ← hn, map_zsmul]
  set C := ((Finset.range n').filter (fun b => n ≤ f * b % n + f % n)).card with hC
  have hinv : cyclicInv t ⇑c' = (C : ℤ) • φ.hom a := by
    rw [cyclicInv, ← hn']
    simp_rw [hterm]
    rw [← Finset.sum_smul, Finset.sum_boole]

  have hcount : C = f % n / g := by rw [hC, hordt]; exact card_carries n f hnpos
  have hdiv := div_gcd_eq n f hnpos
  have hkey : ((f / g : ℕ) : ℤ) = (n' : ℤ) * ((f / n : ℕ) : ℤ) + (C : ℤ) := by
    rw [hcount, hordt]; exact_mod_cast hdiv

  have hφinv' : ∀ i : ℕ, B.ρ (t ^ i) (φ.hom a) = φ.hom a := fun i => rho_eq_self_of_generator t ht hφinv (t ^ i)
  have hn'a_inv : B.ρ t ((n' : ℤ) • φ.hom a) = (n' : ℤ) • φ.hom a := by rw [map_zsmul, hφinv]
  have hzn : carryFun t ht hfint ((n' : ℤ) • φ.hom a) ∈ cocycles₂ B :=
    carryFun_mem_cocycles2 t ht hfint _ hn'a_inv
  have hvanish : (n' : ℤ) • (H2π B).hom ⟨carryFun t ht hfint (φ.hom a), hzb⟩ = 0 := by
    rw [← H2pi_carry_zsmul t ht hfint (n' : ℤ) (φ.hom a) hzb hzn, carry_H2pi_eq_zero_iff t ht hfint _ hn'a_inv hzn]
    refine ⟨φ.hom a, ?_⟩
    simp_rw [hφinv']
    simp only [Finset.sum_const, Finset.card_range, natCast_zsmul, hn']

  have hzC : carryFun t ht hfint ((C : ℤ) • φ.hom a) ∈ cocycles₂ B := by rw [← hinv]; exact hmem
  have hsub : (⟨carryFun t ht hfint (cyclicInv t ⇑c'), hmem⟩ : cocycles₂ B)
      = ⟨carryFun t ht hfint ((C : ℤ) • φ.hom a), hzC⟩ := by
    apply Subtype.ext
    show carryFun t ht hfint (cyclicInv t ⇑c') = carryFun t ht hfint ((C : ℤ) • φ.hom a)
    rw [hinv]
  rw [hsub, H2pi_carry_zsmul t ht hfint (C : ℤ) (φ.hom a) hzb hzC, ← natCast_zsmul, hkey, add_zsmul, mul_comm,
    mul_zsmul, hvanish, zsmul_zero, zero_add]
