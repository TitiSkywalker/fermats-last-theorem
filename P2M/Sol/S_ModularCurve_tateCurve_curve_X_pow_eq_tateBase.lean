import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Quandle
import Mathlib.AlgebraicGeometry.EllipticCurve.NormalForms
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.Finset.Functor
import Mathlib.Order.Category.Semilat
import Mathlib.Order.Interval.Finset.Box
import Mathlib.Topology.MetricSpace.Ultra.Pi
import Mathlib
import Definitions.Def_LaurentSeries_XAdic
import Definitions.Def_TateCurve_QSeries
import Definitions.Def_ModularCurve_TateSlots
import Definitions.Def_ModularCurve_KatzLevelPCusps
import P2M.Util
namespace P2MW.S_ModularCurve_tateCurve_curve_X_pow_eq_tateBase

set_option autoImplicit false

noncomputable section

open HahnSeries Filter Topology
open scoped LaurentSeries.XAdic

namespace ModularCurve
p2m_export "ModularCurve" "tateBase tateB tateA4 tateA6 tatePowerSeries laurentOfInt laurentOfInt_apply tateLaurent tateLaurent_a₄ tateLaurent_a₆ qExpand tateToricPoint tateToricPoint_fst tateToricPoint_snd"
namespace BridgeX
p2m_open "ModularCurve"

variable {F : Type*} [Field F]

theorem norm_le_norm_X_pow_iff (x : LaurentSeries F) (D : ℕ) :
    ‖x‖ ≤ ‖(HahnSeries.single (1 : ℤ) (1 : F) : LaurentSeries F) ^ D‖ ↔ ∀ n : ℤ, n < D → x.coeff n = 0 := by
  rw [Valued.toNormedField.norm_le_iff, ← HahnSeries.ofPowerSeries_X, LaurentSeries.valuation_X_pow,
    LaurentSeries.valuation_le_iff_coeff_lt_eq_zero]

theorem hasSum_of_coeff {α : Type*} (f : α → LaurentSeries F) (S : LaurentSeries F)
    (hfin : ∀ D : ℤ, Set.Finite {a : α | ∃ n < D, (f a).coeff n ≠ 0})
    (hcoeff : ∀ n : ℤ, S.coeff n = ∑ᶠ a, (f a).coeff n) :
    HasSum f S := by
  classical
  rw [HasSum, SummationFilter.unconditional_filter, Metric.tendsto_atTop]
  intro ε hε
  obtain ⟨D, hD⟩ : ∃ D : ℕ, ‖(HahnSeries.single (1 : ℤ) (1 : F) : LaurentSeries F)‖ ^ D < ε :=
    exists_pow_lt_of_lt_one hε (LaurentSeries.XAdic.norm_X_lt_one F)
  refine ⟨(hfin D).toFinset, fun T hT => ?_⟩
  rw [dist_eq_norm]
  have hD' : ‖(HahnSeries.single (1 : ℤ) (1 : F) : LaurentSeries F) ^ D‖ < ε := by rwa [norm_pow]
  refine lt_of_le_of_lt ?_ hD'
  rw [norm_le_norm_X_pow_iff]
  intro n hn
  have hsupp : (Function.support fun a => (f a).coeff n) ⊆ T := fun a ha =>
    hT ((hfin D).mem_toFinset.mpr ⟨n, hn, ha⟩)
  rw [HahnSeries.coeff_sub, HahnSeries.coeff_sum, hcoeff n, finsum_eq_sum_of_support_subset _ hsupp, sub_self]

end ModularCurve.BridgeX

end

noncomputable section

open HahnSeries Filter Topology
open scoped LaurentSeries.XAdic

namespace ModularCurve
p2m_export "ModularCurve" "tateBase tateB tateA4 tateA6 tatePowerSeries laurentOfInt laurentOfInt_apply tateLaurent tateLaurent_a₄ tateLaurent_a₆ qExpand tateToricPoint tateToricPoint_fst tateToricPoint_snd"
namespace BridgeX
p2m_open "ModularCurve"

variable {F : Type*} [Field F]

variable (F) in

def expand (N : ℕ) (hN : 0 < N) : LaurentSeries F →+* LaurentSeries F :=
  HahnSeries.embDomainRingHom (AddMonoidHom.mulLeft (N : ℤ))
    (mul_right_injective₀ (by exact_mod_cast hN.ne'))
    (fun _ _ => mul_le_mul_iff_of_pos_left (by exact_mod_cast hN))

theorem expand_eq_qExpand (N : ℕ) [NeZero N] (hN : 0 < N) : expand F N hN = qExpand F N := rfl

theorem expand_coeff_mul (N : ℕ) (hN : 0 < N) (f : LaurentSeries F) (k : ℤ) :
    (expand F N hN f).coeff ((N : ℤ) * k) = f.coeff k :=
  HahnSeries.embDomain_coeff

theorem expand_coeff_of_not_dvd (N : ℕ) (hN : 0 < N) (f : LaurentSeries F) {i : ℤ}
    (hi : ¬ (N : ℤ) ∣ i) : (expand F N hN f).coeff i = 0 := by
  refine HahnSeries.embDomain_notin_range ?_
  rintro ⟨m, rfl⟩
  exact hi ⟨m, rfl⟩

theorem expand_single (N : ℕ) (hN : 0 < N) (k : ℤ) (a : F) :
    expand F N hN (single k a) = single ((N : ℤ) * k) a :=
  HahnSeries.embDomain_single

theorem expand_C (N : ℕ) (hN : 0 < N) (a : F) : expand F N hN (HahnSeries.C a) = HahnSeries.C a :=
  HahnSeries.embDomainRingHom_C

theorem X_pow_eq_single (N : ℕ) :
    (single (1 : ℤ) (1 : F) : LaurentSeries F) ^ N = single (N : ℤ) 1 := by
  induction N with
  | zero => simp
  | succ n ih =>
    rw [pow_succ, ih, HahnSeries.single_mul_single, mul_one]
    push_cast
    rfl

theorem expand_X (N : ℕ) (hN : 0 < N) :
    expand F N hN (single 1 1) = (single (1 : ℤ) (1 : F) : LaurentSeries F) ^ N := by
  rw [expand_single, mul_one, X_pow_eq_single]

theorem expand_ofPowerSeries_coeff (N : ℕ) (hN : 0 < N) (g : PowerSeries F) (i : ℤ) :
    (expand F N hN (ofPowerSeries ℤ F g)).coeff i
      = if (N : ℤ) ∣ i ∧ 0 ≤ i then PowerSeries.coeff (i / N).toNat g else 0 := by
  by_cases hdvd : (N : ℤ) ∣ i
  · obtain ⟨k, rfl⟩ := hdvd
    rw [expand_coeff_mul, PowerSeries.coeff_coe]
    have hN0 : (N : ℤ) ≠ 0 := by exact_mod_cast hN.ne'
    rw [Int.mul_ediv_cancel_left _ hN0]
    by_cases hk : k < 0
    · rw [if_pos hk, if_neg]
      rintro ⟨-, h⟩
      have : 0 ≤ k := by
        rcases (mul_nonneg_iff_of_pos_left (show (0:ℤ) < N by exact_mod_cast hN)).mp h with h'
        exact h'
      omega
    · rw [if_neg hk, if_pos ⟨⟨k, rfl⟩, mul_nonneg (by positivity) (by omega)⟩, show k.natAbs = k.toNat by omega]
  · rw [expand_coeff_of_not_dvd N hN _ hdvd, if_neg (fun h => hdvd h.1)]

theorem hasSum_expand (p : ℕ) (hp : 0 < p) (g : ℕ → PowerSeries F)
    (hg : ∀ n, PowerSeries.coeff 0 (g n) = 0) (E : ℕ → LaurentSeries F) (hE0 : E 0 = 0)
    (hE : ∀ n, 0 < n → ∀ hn : 0 < p * n, E n = expand F (p * n) hn (ofPowerSeries ℤ F (g n))) :
    HasSum E (expand F p hp (ofPowerSeries ℤ F
      (PowerSeries.mk fun M => ∑ n ∈ M.divisors, PowerSeries.coeff (M / n) (g n)))) := by

  have hcoeffE : ∀ n i, (E n).coeff i ≠ 0 →
      0 < n ∧ ((p * n : ℕ) : ℤ) ∣ i ∧ 0 < i ∧ (E n).coeff i = PowerSeries.coeff (i / (p * n : ℕ)).toNat (g n) := by
    intro n i h
    rcases Nat.eq_zero_or_pos n with rfl | hn
    · exact absurd (by rw [hE0, HahnSeries.coeff_zero]) h
    have hpn : 0 < p * n := Nat.mul_pos hp hn
    rw [hE n hn hpn, expand_ofPowerSeries_coeff] at h ⊢
    split_ifs at h ⊢ with hc
    · refine ⟨hn, hc.1, ?_, rfl⟩
      rcases hc.2.lt_or_eq with hlt | heq
      · exact hlt
      · exfalso; apply h
        subst heq
        rw [Int.zero_ediv, Int.toNat_zero]
        exact hg n
    · exact absurd rfl h
  apply hasSum_of_coeff
  · intro D
    refine (Set.finite_lt_nat D.toNat).subset ?_
    rintro n ⟨i, hi, hne⟩
    obtain ⟨hn, hdvd, hipos, -⟩ := hcoeffE n i hne
    have hle : ((p * n : ℕ) : ℤ) ≤ i := Int.le_of_dvd hipos hdvd
    show n < D.toNat
    have : (n : ℤ) ≤ p * n := by exact_mod_cast Nat.le_mul_of_pos_left n hp
    push_cast at hle
    omega
  · intro i
    rw [expand_ofPowerSeries_coeff]
    split_ifs with hc
    · obtain ⟨⟨k, rfl⟩, hk⟩ := hc
      have hp0 : (p : ℤ) ≠ 0 := by exact_mod_cast hp.ne'
      have hk0 : 0 ≤ k := by
        rcases (mul_nonneg_iff_of_pos_left (show (0:ℤ) < p by exact_mod_cast hp)).mp hk with h'
        exact h'
      obtain ⟨M, rfl⟩ := Int.eq_ofNat_of_zero_le hk0
      rw [Int.mul_ediv_cancel_left _ hp0, Int.toNat_natCast, PowerSeries.coeff_mk]

      symm
      rw [finsum_eq_sum_of_support_subset (s := M.divisors)]
      · refine Finset.sum_congr rfl fun n hn => ?_
        obtain ⟨hnM, hM0⟩ := Nat.mem_divisors.mp hn
        have hn0 : 0 < n := Nat.pos_of_dvd_of_pos hnM (Nat.pos_of_ne_zero hM0)
        have hpn : 0 < p * n := Nat.mul_pos hp hn0
        rw [hE n hn0 hpn, expand_ofPowerSeries_coeff, if_pos]
        · congr 1
          obtain ⟨m, rfl⟩ := hnM
          push_cast
          rw [show (p : ℤ) * ((n : ℤ) * m) = ((p : ℤ) * n) * m by ring,
            Int.mul_ediv_cancel_left _ (by positivity), Int.toNat_natCast, Nat.mul_div_cancel_left _ hn0]
        · refine ⟨?_, by positivity⟩
          obtain ⟨m, rfl⟩ := hnM
          exact ⟨m, by push_cast; ring⟩
      · intro n hn
        rw [Function.mem_support] at hn
        obtain ⟨hn0, hdvd, hipos, -⟩ := hcoeffE n _ hn
        rw [Finset.mem_coe, Nat.mem_divisors]
        refine ⟨?_, ?_⟩
        · have : ((p : ℤ) * n) ∣ (p : ℤ) * M := by push_cast at hdvd; exact hdvd
          exact_mod_cast Int.dvd_of_mul_dvd_mul_left hp0 this
        · rintro rfl
          simp at hipos
    ·
      symm
      apply finsum_eq_zero_of_forall_eq_zero
      intro n
      by_contra hne
      obtain ⟨hn0, hdvd, hipos, -⟩ := hcoeffE n i hne
      apply hc
      refine ⟨?_, hipos.le⟩
      exact (Int.dvd_mul_right (p : ℤ) n).trans (by push_cast at hdvd; exact hdvd)

end ModularCurve.BridgeX

end

noncomputable section

open HahnSeries Filter Topology
open scoped LaurentSeries.XAdic

namespace ModularCurve
p2m_export "ModularCurve" "tateBase tateB tateA4 tateA6 tatePowerSeries laurentOfInt laurentOfInt_apply tateLaurent tateLaurent_a₄ tateLaurent_a₆ qExpand tateToricPoint tateToricPoint_fst tateToricPoint_snd"
namespace BridgeX
p2m_open "ModularCurve"

variable {F : Type*} [Field F]

theorem lambertSeries_mul_one_sub_X (a : F) :
    (PowerSeries.mk fun k => if k = 0 then (0 : F) else a) * (1 - PowerSeries.X) = PowerSeries.C a * PowerSeries.X := by
  ext k
  rw [mul_sub, mul_one, map_sub, PowerSeries.coeff_C_mul, PowerSeries.coeff_X]
  rcases k with _ | k
  · simp
  · rw [PowerSeries.coeff_succ_mul_X, PowerSeries.coeff_mk, PowerSeries.coeff_mk, if_neg (Nat.succ_ne_zero k)]
    rcases k with _ | k
    · simp
    · rw [if_neg (Nat.succ_ne_zero k), if_neg (by omega)]
      simp

theorem X_pow_ne_one {N : ℕ} (hN : 0 < N) : (single (1 : ℤ) (1 : F) : LaurentSeries F) ^ N ≠ 1 := by
  intro h
  have := LaurentSeries.XAdic.norm_X_lt_one F
  have h1 : ‖(single (1 : ℤ) (1 : F) : LaurentSeries F) ^ N‖ = 1 := by rw [h, norm_one]
  rw [norm_pow] at h1
  exact absurd h1 (ne_of_lt (pow_lt_one₀ (norm_nonneg _) this hN.ne'))

theorem term_X_pow_eq_expand (p : ℕ) (hp : 0 < p) (c : ℕ → ℕ) (n : ℕ) (hn : 0 < n) (hpn : 0 < p * n) :
    TateCurve.term c ((single (1 : ℤ) (1 : F) : LaurentSeries F) ^ p) n
      = expand F (p * n) hpn (ofPowerSeries ℤ F (PowerSeries.mk fun k => if k = 0 then (0 : F) else (c n : F))) := by
  set φ : PowerSeries F →+* LaurentSeries F := (expand F (p * n) hpn).comp (ofPowerSeries ℤ F) with hφ
  have hX : φ PowerSeries.X = ((single (1 : ℤ) (1 : F) : LaurentSeries F) ^ p) ^ n := by
    rw [hφ, RingHom.comp_apply, HahnSeries.ofPowerSeries_X, expand_X, pow_mul]
  have h1 : (1 : LaurentSeries F) - ((single (1 : ℤ) (1 : F) : LaurentSeries F) ^ p) ^ n ≠ 0 := by
    rw [sub_ne_zero, ← pow_mul]
    exact (X_pow_ne_one (Nat.mul_pos hp hn)).symm
  have hC : φ (PowerSeries.C (c n : F)) = (c n : LaurentSeries F) := by
    rw [hφ, RingHom.comp_apply, HahnSeries.ofPowerSeries_C, expand_C, map_natCast]
  have key := congrArg φ (lambertSeries_mul_one_sub_X (c n : F))
  rw [map_mul, map_sub, map_one, map_mul, hX, hC] at key
  rw [TateCurve.term, mul_div_assoc']
  show _ = φ _
  exact (eq_div_of_mul_eq h1 key).symm

end ModularCurve.BridgeX

end

noncomputable section

open HahnSeries Filter Topology
open scoped LaurentSeries.XAdic

namespace ModularCurve
p2m_export "ModularCurve" "tateBase tateB tateA4 tateA6 tatePowerSeries laurentOfInt laurentOfInt_apply tateLaurent tateLaurent_a₄ tateLaurent_a₆ qExpand tateToricPoint tateToricPoint_fst tateToricPoint_snd"
namespace BridgeX
p2m_open "ModularCurve"

variable {F : Type*} [Field F]

theorem coeffSum_X_pow (p : ℕ) (hp : 0 < p) (c : ℕ → ℕ) :
    TateCurve.coeffSum c ((single (1 : ℤ) (1 : F) : LaurentSeries F) ^ p)
      = expand F p hp (ofPowerSeries ℤ F (PowerSeries.mk fun M => ∑ n ∈ M.divisors, (c n : F))) := by
  have h := hasSum_expand p hp (fun n => PowerSeries.mk fun k => if k = 0 then (0 : F) else (c n : F))
    (fun n => by rw [PowerSeries.coeff_mk, if_pos rfl])
    (fun n => TateCurve.term c ((single (1 : ℤ) (1 : F) : LaurentSeries F) ^ p) n)
    (TateCurve.term_zero _ _)
    (fun n hn hpn => term_X_pow_eq_expand p hp c n hn hpn)
  have hmk : (PowerSeries.mk fun M => ∑ n ∈ M.divisors,
        PowerSeries.coeff (M / n) ((fun n => PowerSeries.mk fun k => if k = 0 then (0 : F) else (c n : F)) n))
      = PowerSeries.mk fun M => ∑ n ∈ M.divisors, (c n : F) := by
    ext M
    simp only [PowerSeries.coeff_mk]
    refine Finset.sum_congr rfl fun n hn => ?_
    obtain ⟨hnM, hM0⟩ := Nat.mem_divisors.mp hn
    rw [if_neg]
    exact (Nat.div_pos (Nat.le_of_dvd (Nat.pos_of_ne_zero hM0) hnM)
      (Nat.pos_of_dvd_of_pos hnM (Nat.pos_of_ne_zero hM0))).ne'
  rw [TateCurve.coeffSum, h.tsum_eq, hmk]

theorem laurentOfInt_mk (f : ℕ → ℤ) :
    laurentOfInt F (PowerSeries.mk f) = ofPowerSeries ℤ F (PowerSeries.mk fun n => (f n : F)) := by
  rw [laurentOfInt_apply]
  congr 1

theorem a₄_X_pow (p : ℕ) [NeZero p] :
    TateCurve.a₄ ((single (1 : ℤ) (1 : F) : LaurentSeries F) ^ p) = (tateBase F p).a₄ := by
  have hp : 0 < p := Nat.pos_of_ne_zero (NeZero.ne p)
  rw [TateCurve.a₄, coeffSum_X_pow p hp, tateBase, WeierstrassCurve.map_a₄, tateLaurent_a₄, tateA4,
    laurentOfInt_mk, ← expand_eq_qExpand p hp, ← map_neg, ← map_neg]
  congr 2
  ext M
  simp only [map_neg, PowerSeries.coeff_mk, Int.cast_neg, Int.cast_sum, Int.cast_mul, Int.cast_pow,
    Int.cast_ofNat, Int.cast_natCast, Nat.cast_mul, Nat.cast_pow, Nat.cast_ofNat]

theorem a₆_X_pow (p : ℕ) [NeZero p] :
    TateCurve.a₆ ((single (1 : ℤ) (1 : F) : LaurentSeries F) ^ p) = (tateBase F p).a₆ := by
  have hp : 0 < p := Nat.pos_of_ne_zero (NeZero.ne p)
  have hb : ∀ n : ℕ, ((TateCurve.b n : ℕ) : ℤ) = tateB n := by
    intro n
    rw [TateCurve.b, tateB, Int.natCast_div]
    push_cast
    ring_nf
  rw [TateCurve.a₆, coeffSum_X_pow p hp, tateBase, WeierstrassCurve.map_a₆, tateLaurent_a₆, tateA6,
    laurentOfInt_mk, ← expand_eq_qExpand p hp, ← map_neg, ← map_neg]
  congr 2
  ext M
  simp only [map_neg, PowerSeries.coeff_mk, Int.cast_neg, Int.cast_sum, ← hb, Int.cast_natCast]

theorem curve_X_pow_eq_tateBase (p : ℕ) [NeZero p] :
    TateCurve.curve ((single (1 : ℤ) (1 : F) : LaurentSeries F) ^ p) = tateBase F p := by
  ext
  · rw [TateCurve.curve_a₁, tateBase, WeierstrassCurve.map_a₁]
    simp [tateLaurent, tatePowerSeries, WeierstrassCurve.map]
  · rw [TateCurve.curve_a₂, tateBase, WeierstrassCurve.map_a₂]
    simp [tateLaurent, tatePowerSeries, WeierstrassCurve.map]
  · rw [TateCurve.curve_a₃, tateBase, WeierstrassCurve.map_a₃]
    simp [tateLaurent, tatePowerSeries, WeierstrassCurve.map]
  · rw [TateCurve.curve_a₄, a₄_X_pow]
  · rw [TateCurve.curve_a₆, a₆_X_pow]

end ModularCurve.BridgeX

end

noncomputable section

open HahnSeries Filter Topology
open scoped LaurentSeries.XAdic

namespace ModularCurve
p2m_export "ModularCurve" "tateBase tateB tateA4 tateA6 tatePowerSeries laurentOfInt laurentOfInt_apply tateLaurent tateLaurent_a₄ tateLaurent_a₆ qExpand tateToricPoint tateToricPoint_fst tateToricPoint_snd"
namespace BridgeX
p2m_open "ModularCurve"

variable {F : Type*} [Field F]

end ModularCurve.BridgeX

end

noncomputable section

open HahnSeries Filter Topology
open scoped LaurentSeries.XAdic

namespace ModularCurve
p2m_export "ModularCurve" "tateBase tateB tateA4 tateA6 tatePowerSeries laurentOfInt laurentOfInt_apply tateLaurent tateLaurent_a₄ tateLaurent_a₆ qExpand tateToricPoint tateToricPoint_fst tateToricPoint_snd"
namespace BridgeX
p2m_open "ModularCurve"

variable {F : Type*} [Field F]

end ModularCurve.BridgeX

end

noncomputable section

open HahnSeries Filter Topology
open scoped LaurentSeries.XAdic

namespace ModularCurve
p2m_export "ModularCurve" "tateBase tateB tateA4 tateA6 tatePowerSeries laurentOfInt laurentOfInt_apply tateLaurent tateLaurent_a₄ tateLaurent_a₆ qExpand tateToricPoint tateToricPoint_fst tateToricPoint_snd"
namespace BridgeX
p2m_open "ModularCurve"

variable {F : Type*} [Field F]

end ModularCurve.BridgeX

end

open scoped LaurentSeries.XAdic in
theorem solution (F : Type*) [Field F] (p : ℕ) [NeZero p] :
    TateCurve.curve ((HahnSeries.single (1 : ℤ) (1 : F) : LaurentSeries F) ^ p) = ModularCurve.tateBase F p :=
  ModularCurve.BridgeX.curve_X_pow_eq_tateBase p
