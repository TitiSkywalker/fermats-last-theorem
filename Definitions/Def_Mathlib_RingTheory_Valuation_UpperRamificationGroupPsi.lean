module
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.Int.Star
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.Basic
import Mathlib.Data.Pi.Interval
import Mathlib.Data.Rat.Star
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Types.Arithmetic
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.Monotonicity.Lemmas
import Mathlib.Tactic.NormNum.Irrational
import Mathlib.Tactic.NormNum.IsCoprime
import Mathlib.Tactic.NormNum.IsSquare
import Mathlib.Tactic.NormNum.LegendreSymbol
import Mathlib.Tactic.NormNum.ModEq
import Mathlib.Tactic.NormNum.NatFib
import Mathlib.Tactic.NormNum.NatLog
import Mathlib.Tactic.NormNum.NatSqrt
import Mathlib.Tactic.NormNum.Ordinal
import Mathlib.Tactic.NormNum.Parity
import Mathlib.Tactic.NormNum.Prime
import Mathlib.Tactic.NormNum.RealSqrt
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Category.TopCat.Monoidal
import Std.Time.DateTime.Timestamp
import Mathlib
public import Definitions.Def_Mathlib_RingTheory_Valuation_UpperRamificationGroup
import Lean.Meta.Tactic.NormCast
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

namespace IsLocalRing

variable {R : Type*} [CommRing R] [IsLocalRing R]
variable {G : Type*} [Group G] [MulSemiringAction G R]

theorem herbrandPhi_natCast_succ (m : ℕ) :
    herbrandPhi R G ((m : ℚ) + 1) =
      herbrandPhi R G m +
        (lowerRamificationCard R G (m + 1) : ℚ) / (lowerRamificationCard R G 0 : ℚ) := by
  have hcast : ((m : ℚ) + 1) = ((m + 1 : ℕ) : ℚ) := by push_cast; ring
  have hsum : (∑ i ∈ Finset.Icc 1 (m + 1), (lowerRamificationCard R G i : ℚ)) =
      (∑ i ∈ Finset.Icc 1 m, (lowerRamificationCard R G i : ℚ)) +
        (lowerRamificationCard R G (m + 1) : ℚ) :=
    Finset.sum_Icc_succ_top (by omega : 1 ≤ m + 1) _
  rw [hcast, herbrandPhi_natCast, herbrandPhi_natCast, hsum, add_div]

theorem herbrandPhi_segment (m : ℕ) {u : ℚ} (h1 : (m : ℚ) ≤ u) (h2 : u ≤ (m : ℚ) + 1) :
    herbrandPhi R G u = herbrandPhi R G m +
      (u - m) * (lowerRamificationCard R G (m + 1) : ℚ) / (lowerRamificationCard R G 0 : ℚ) := by
  rcases eq_or_lt_of_le h2 with heq | hlt
  ·
    rw [heq, herbrandPhi_natCast_succ]
    ring
  · rcases le_or_gt u 0 with hu | hu
    ·
      have hm0 : m = 0 := by
        by_contra hm
        have hm1 : (1 : ℚ) ≤ (m : ℚ) := by exact_mod_cast Nat.one_le_iff_ne_zero.mpr hm
        linarith
      subst hm0
      have hu0 : u = 0 := le_antisymm hu (h1)
      subst hu0
      simp
    ·
      have hfloor : ⌊u⌋₊ = m := by
        rw [Nat.floor_eq_iff hu.le]
        exact ⟨h1, hlt⟩
      rw [herbrandPhi_of_pos hu, hfloor, herbrandPhi_natCast, add_div]

theorem herbrandPhi_segment_solve [Finite G] (m : ℕ) {v : ℚ}
    (h1 : herbrandPhi R G m ≤ v) (h2 : v ≤ herbrandPhi R G ((m : ℚ) + 1)) :
    herbrandPhi R G ((m : ℚ) + (v - herbrandPhi R G m) *
      (lowerRamificationCard R G 0 : ℚ) / (lowerRamificationCard R G (m + 1) : ℚ)) = v := by
  have hg0 : (0 : ℚ) < (lowerRamificationCard R G 0 : ℚ) :=
    Nat.cast_pos.mpr (lowerRamificationCard_pos (R := R) (G := G) 0)
  have hgm : (0 : ℚ) < (lowerRamificationCard R G (m + 1) : ℚ) :=
    Nat.cast_pos.mpr (lowerRamificationCard_pos (R := R) (G := G) (m + 1))
  have hg0' : (lowerRamificationCard R G 0 : ℚ) ≠ 0 := hg0.ne'
  have hgm' : (lowerRamificationCard R G (m + 1) : ℚ) ≠ 0 := hgm.ne'

  have hrec : herbrandPhi R G ((m : ℚ) + 1) =
      herbrandPhi R G m +
        (lowerRamificationCard R G (m + 1) : ℚ) / (lowerRamificationCard R G 0 : ℚ) :=
    herbrandPhi_natCast_succ m
  have hsub : (v - herbrandPhi R G m) * (lowerRamificationCard R G 0 : ℚ) ≤
      (lowerRamificationCard R G (m + 1) : ℚ) := by
    have h2' : v - herbrandPhi R G m ≤
        (lowerRamificationCard R G (m + 1) : ℚ) / (lowerRamificationCard R G 0 : ℚ) := by
      rw [hrec] at h2
      linarith
    calc (v - herbrandPhi R G m) * (lowerRamificationCard R G 0 : ℚ)
        ≤ ((lowerRamificationCard R G (m + 1) : ℚ) / (lowerRamificationCard R G 0 : ℚ)) *
            (lowerRamificationCard R G 0 : ℚ) := mul_le_mul_of_nonneg_right h2' hg0.le
      _ = (lowerRamificationCard R G (m + 1) : ℚ) := by
          rw [div_mul_eq_mul_div, mul_div_assoc, div_self hg0', mul_one]
  have ht0 : 0 ≤ (v - herbrandPhi R G m) *
      (lowerRamificationCard R G 0 : ℚ) / (lowerRamificationCard R G (m + 1) : ℚ) :=
    div_nonneg (mul_nonneg (sub_nonneg.mpr h1) hg0.le) hgm.le
  have ht1 : (v - herbrandPhi R G m) *
      (lowerRamificationCard R G 0 : ℚ) / (lowerRamificationCard R G (m + 1) : ℚ) ≤ 1 := by
    rw [div_le_one hgm]
    exact hsub

  have hA : (m : ℚ) ≤ (m : ℚ) + (v - herbrandPhi R G m) *
      (lowerRamificationCard R G 0 : ℚ) / (lowerRamificationCard R G (m + 1) : ℚ) := by
    linarith
  have hB : (m : ℚ) + (v - herbrandPhi R G m) *
      (lowerRamificationCard R G 0 : ℚ) / (lowerRamificationCard R G (m + 1) : ℚ) ≤
      (m : ℚ) + 1 := by
    linarith
  rw [herbrandPhi_segment m hA hB]
  field_simp
  ring

theorem herbrandPhi_surjective [Finite G] : Function.Surjective (herbrandPhi R G) := by
  intro v
  rcases le_or_gt v 0 with hv | hv
  · exact ⟨v, herbrandPhi_of_nonpos hv⟩
  · have hvn : v ≤ herbrandPhi R G (upperRamificationIndex R G v : ℕ) :=
      le_herbrandPhi_upperRamificationIndex v
    have hn0 : upperRamificationIndex R G v ≠ 0 := by
      intro h0
      rw [h0, Nat.cast_zero, herbrandPhi_zero] at hvn
      exact absurd hvn (not_le.mpr hv)
    obtain ⟨m, hm⟩ : ∃ m, upperRamificationIndex R G v = m + 1 :=
      ⟨upperRamificationIndex R G v - 1, by omega⟩
    have hmlt : herbrandPhi R G m < v := by
      by_contra hle
      rw [not_lt] at hle
      have hcontra := upperRamificationIndex_le hle
      omega
    have hvle : v ≤ herbrandPhi R G ((m : ℚ) + 1) := by
      rw [hm] at hvn
      push_cast at hvn
      exact hvn
    exact ⟨_, herbrandPhi_segment_solve m hmlt.le hvle⟩

theorem herbrandPhi_herbrandPsi [Finite G] (v : ℚ) :
    herbrandPhi R G (herbrandPsi R G v) = v :=
  Function.rightInverse_invFun (herbrandPhi_surjective (R := R) (G := G)) v

theorem herbrandPsi_segment [Finite G] (m : ℕ) {v : ℚ}
    (h1 : herbrandPhi R G m ≤ v) (h2 : v ≤ herbrandPhi R G ((m : ℚ) + 1)) :
    herbrandPsi R G v = (m : ℚ) + (v - herbrandPhi R G m) *
      (lowerRamificationCard R G 0 : ℚ) / (lowerRamificationCard R G (m + 1) : ℚ) := by
  have hsolve := herbrandPhi_segment_solve (R := R) (G := G) m h1 h2
  have h3 := herbrandPsi_herbrandPhi (R := R) (G := G) ((m : ℚ) + (v - herbrandPhi R G m) *
      (lowerRamificationCard R G 0 : ℚ) / (lowerRamificationCard R G (m + 1) : ℚ))
  rw [hsolve] at h3
  exact h3

theorem upperRamificationIndex_eq_zero_iff [Finite G] {v : ℚ} :
    upperRamificationIndex R G v = 0 ↔ v ≤ 0 := by
  constructor
  · intro h
    by_contra hv
    rw [not_le] at hv
    have hvn := le_herbrandPhi_upperRamificationIndex (R := R) (G := G) v
    rw [h, Nat.cast_zero, herbrandPhi_zero] at hvn
    exact absurd hvn (not_le.mpr hv)
  · exact upperRamificationIndex_of_nonpos

theorem upperRamificationIndex_eq_succ_iff [Finite G] {v : ℚ} {m : ℕ} :
    upperRamificationIndex R G v = m + 1 ↔
      herbrandPhi R G m < v ∧ v ≤ herbrandPhi R G ((m : ℚ) + 1) := by
  constructor
  · intro h
    constructor
    · by_contra hle
      rw [not_lt] at hle
      have hcontra := upperRamificationIndex_le hle
      omega
    · have hvn := le_herbrandPhi_upperRamificationIndex (R := R) (G := G) v
      rw [h] at hvn
      push_cast at hvn
      exact hvn
  · rintro ⟨h1, h2⟩
    have hub : upperRamificationIndex R G v ≤ m + 1 := by
      apply upperRamificationIndex_le
      push_cast
      exact h2
    have hlb : m < upperRamificationIndex R G v := by
      by_contra hle
      rw [not_lt] at hle
      have h3 : herbrandPhi R G ((upperRamificationIndex R G v : ℕ) : ℚ) ≤
          herbrandPhi R G (m : ℚ) :=
        herbrandPhi_monotone (R := R) (G := G) (by exact_mod_cast hle)
      have h4 := le_herbrandPhi_upperRamificationIndex (R := R) (G := G) v
      linarith
    omega

end IsLocalRing

namespace ValuationSubring

variable {K : Type*} {L : Type*} [Field K] [Field L] [Algebra K L] {A : ValuationSubring L}

end ValuationSubring

section Gates

example {R : Type*} [CommRing R] [IsLocalRing R]
    {G : Type*} [Group G] [MulSemiringAction G R] [Subsingleton G] :
    IsLocalRing.herbrandPsi R G 1 = 1 := by
  have hphi : IsLocalRing.herbrandPhi R G ((1 : ℕ) : ℚ) = 1 := by
    rw [IsLocalRing.herbrandPhi_natCast, Finset.Icc_self, Finset.sum_singleton,
      IsLocalRing.lowerRamificationCard_of_subsingleton,
      IsLocalRing.lowerRamificationCard_of_subsingleton]
    norm_num
  have h := IsLocalRing.herbrandPsi_herbrandPhi (R := R) (G := G) ((1 : ℕ) : ℚ)
  rw [hphi] at h
  simpa using h

end Gates

