import Mathlib.Algebra.CharP.Pi
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.Lemmas
import Mathlib.Data.Pi.Interval
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.Basic
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ENatToNat
import Mathlib.Tactic.Linarith.NNRealPreprocessor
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Calculus.FDeriv.Star
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Complex.UpperHalfPlane.Manifold
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Nat.PSub
import Mathlib.Data.Nat.Size
import Mathlib.Data.Num.Bitwise
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.MFDeriv.SpecificFunctions
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.BoundedAtCusp
import Mathlib.NumberTheory.ModularForms.SlashInvariantForms
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.PowerSeries.PiTopology
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_ModularCurve_GenusNumerics
import Theorems.Thm_ModularCurve_cuspCount_prime
namespace P2MW.S_ModularCurve_genusFormula_isNat

set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

namespace ModularCurve
p2m_export "ModularCurve" "nuTwo nuThree cuspCount cuspCount_one genusFormula dedekindPsi dedekindPsi_one ModularPolynomialData ModularPolynomialData.natDegree_eq cuspCount_prime"
p2m_open "ModularCurve"

end ModularCurve

namespace ModularCurve
p2m_export "ModularCurve" "nuTwo nuThree cuspCount cuspCount_one genusFormula dedekindPsi dedekindPsi_one ModularPolynomialData ModularPolynomialData.natDegree_eq cuspCount_prime"
p2m_open "ModularCurve"

theorem not_sq_add_one_eq_zero_zmod_four (y : ZMod 4) : y ^ 2 + 1 ≠ 0 := by
  revert y
  decide

theorem nuTwo_eq_zero_of_four_dvd {N : ℕ} (h : 4 ∣ N) : nuTwo N = 0 := by
  have hempty : IsEmpty {x : ZMod N // x ^ 2 + 1 = 0} := by
    refine ⟨fun z => ?_⟩
    obtain ⟨x, hx⟩ := z
    refine not_sq_add_one_eq_zero_zmod_four (ZMod.castHom h (ZMod 4) x) ?_
    have hx4 := congrArg (ZMod.castHom h (ZMod 4)) hx
    simpa only [map_add, map_pow, map_one, map_zero] using hx4
  exact @Nat.card_of_isEmpty _ hempty

section Prime

variable {p : ℕ}

theorem sq_add_one_eq_zero_iff_of_prime (hp : p.Prime) {s x : ZMod p}
    (hs : s ^ 2 + 1 = 0) : x ^ 2 + 1 = 0 ↔ x = s ∨ x = -s := by
  haveI : Fact p.Prime := ⟨hp⟩
  constructor
  · intro hx
    have hfac : (x - s) * (x + s) = 0 := by linear_combination hx - hs
    rcases mul_eq_zero.mp hfac with hd | hd
    · exact Or.inl (by linear_combination hd)
    · exact Or.inr (by linear_combination hd)
  · rintro (rfl | rfl)
    · exact hs
    · linear_combination hs

theorem ne_zero_of_sq_add_one_eq_zero (hp : p.Prime) {s : ZMod p} (hs : s ^ 2 + 1 = 0) :
    s ≠ 0 := by
  haveI : Fact p.Prime := ⟨hp⟩
  rintro rfl
  exact one_ne_zero (α := ZMod p) (by linear_combination hs)

theorem ne_neg_self_of_sq_add_one_eq_zero (hp : p.Prime) (hp2 : p ≠ 2) {s : ZMod p}
    (hs : s ^ 2 + 1 = 0) : s ≠ -s := by
  haveI : Fact p.Prime := ⟨hp⟩
  intro hcontra
  have h2s : (2 : ZMod p) * s = 0 := by linear_combination hcontra
  rcases mul_eq_zero.mp h2s with h2 | hs0
  ·
    have hcast : ((2 : ℕ) : ZMod p) = 0 := by exact_mod_cast h2
    have hdvd : p ∣ 2 := (CharP.cast_eq_zero_iff (ZMod p) p 2).mp hcast
    exact hp2 ((Nat.prime_dvd_prime_iff_eq hp Nat.prime_two).mp hdvd)
  · exact ne_zero_of_sq_add_one_eq_zero hp hs hs0

theorem nuTwo_prime (hp : p.Prime) (hp2 : p ≠ 2) :
    nuTwo p = if p % 4 = 1 then 2 else 0 := by
  haveI : Fact p.Prime := ⟨hp⟩
  by_cases h1 : p % 4 = 1
  ·

    rw [if_pos h1]
    obtain ⟨s, hs⟩ : IsSquare (-1 : ZMod p) :=
      ZMod.exists_sq_eq_neg_one_iff.mpr (by omega)
    have hs2 : s ^ 2 + 1 = 0 := by linear_combination -hs
    have hns2 : (-s) ^ 2 + 1 = 0 := by linear_combination hs2
    have hne : s ≠ -s := ne_neg_self_of_sq_add_one_eq_zero hp hp2 hs2
    show Nat.card {x : ZMod p // x ^ 2 + 1 = 0} = 2
    rw [Nat.card_eq_two_iff]
    refine ⟨⟨s, hs2⟩, ⟨-s, hns2⟩, ?_, ?_⟩
    · simp only [ne_eq, Subtype.mk.injEq]
      exact hne
    · rw [Set.eq_univ_iff_forall]
      rintro ⟨x, hx⟩
      simp only [Set.mem_insert_iff, Set.mem_singleton_iff, Subtype.mk.injEq]
      exact (sq_add_one_eq_zero_iff_of_prime hp hs2).mp hx
  ·
    rw [if_neg h1]

    have hodd : p % 2 = 1 := Nat.odd_iff.mp (hp.odd_of_ne_two hp2)
    have hns : ¬IsSquare (-1 : ZMod p) := by
      rw [ZMod.exists_sq_eq_neg_one_iff]
      omega
    have hempty : IsEmpty {x : ZMod p // x ^ 2 + 1 = 0} := by
      refine ⟨fun z => ?_⟩
      obtain ⟨x, hx⟩ := z
      exact hns ⟨x, by linear_combination -hx⟩
    exact @Nat.card_of_isEmpty _ hempty

theorem nuTwo_eq_zero_of_mod_four_eq_three (hp : p.Prime) (h3 : p % 4 = 3) :
    nuTwo p = 0 := by
  have hp2 : p ≠ 2 := by
    rintro rfl
    omega
  have hne1 : ¬p % 4 = 1 := by omega
  rw [nuTwo_prime hp hp2, if_neg hne1]

theorem nuTwo_eq_two_of_mod_four_eq_one (hp : p.Prime) (h1 : p % 4 = 1) :
    nuTwo p = 2 := by
  have hp2 : p ≠ 2 := by
    rintro rfl
    omega
  rw [nuTwo_prime hp hp2, if_pos h1]

end Prime

section Multiplicative

variable {A B : Type*} [Ring A] [Ring B]

end Multiplicative

end ModularCurve

namespace ModularCurve
p2m_export "ModularCurve" "nuTwo nuThree cuspCount cuspCount_one genusFormula dedekindPsi dedekindPsi_one ModularPolynomialData ModularPolynomialData.natDegree_eq cuspCount_prime"
p2m_open "ModularCurve"

theorem not_sq_add_self_add_one_eq_zero_zmod_nine (y : ZMod 9) : y ^ 2 + y + 1 ≠ 0 := by
  revert y
  decide

theorem nuThree_eq_zero_of_nine_dvd {N : ℕ} (h : 9 ∣ N) : nuThree N = 0 := by
  have hempty : IsEmpty {x : ZMod N // x ^ 2 + x + 1 = 0} := by
    refine ⟨fun z => ?_⟩
    obtain ⟨x, hx⟩ := z
    refine not_sq_add_self_add_one_eq_zero_zmod_nine (ZMod.castHom h (ZMod 9) x) ?_
    have hx9 := congrArg (ZMod.castHom h (ZMod 9)) hx
    simpa only [map_add, map_pow, map_one, map_zero] using hx9
  exact @Nat.card_of_isEmpty _ hempty

section Prime

variable {p : ℕ}

theorem sq_add_self_add_one_eq_zero_iff_orderOf_eq_three (hp : p.Prime) (hp3 : p ≠ 3)
    (x : ZMod p) : x ^ 2 + x + 1 = 0 ↔ orderOf x = 3 := by
  haveI : Fact p.Prime := ⟨hp⟩
  haveI : Fact (Nat.Prime 3) := ⟨by norm_num⟩
  constructor
  · intro hx
    refine orderOf_eq_prime ?_ ?_
    ·
      linear_combination (x - 1) * hx
    ·
      rintro rfl
      have h3 : (3 : ZMod p) = 0 := by linear_combination hx
      have hcast : ((3 : ℕ) : ZMod p) = 0 := by exact_mod_cast h3
      have hdvd : p ∣ 3 := (CharP.cast_eq_zero_iff (ZMod p) p 3).mp hcast
      exact hp3 ((Nat.prime_dvd_prime_iff_eq hp Nat.prime_three).mp hdvd)
  · intro hx
    have hx3 : x ^ 3 = 1 := by rw [← hx]; exact pow_orderOf_eq_one x
    have hx1 : x ≠ 1 := by
      rintro rfl
      rw [orderOf_one] at hx
      omega
    have hfac : (x - 1) * (x ^ 2 + x + 1) = 0 := by linear_combination hx3
    rcases mul_eq_zero.mp hfac with h | h
    · exact absurd (by linear_combination h : x = 1) hx1
    · exact h

theorem sq_add_self_add_one_eq_zero_iff_of_prime (hp : p.Prime) {ζ x : ZMod p}
    (hζ : ζ ^ 2 + ζ + 1 = 0) : x ^ 2 + x + 1 = 0 ↔ x = ζ ∨ x = -1 - ζ := by
  haveI : Fact p.Prime := ⟨hp⟩
  constructor
  · intro hx
    have hfac : (x - ζ) * (x + ζ + 1) = 0 := by linear_combination hx - hζ
    rcases mul_eq_zero.mp hfac with hd | hd
    · exact Or.inl (by linear_combination hd)
    · exact Or.inr (by linear_combination hd)
  · rintro (rfl | rfl)
    · exact hζ
    · linear_combination hζ

theorem ne_neg_one_sub_of_sq_add_self_add_one_eq_zero (hp : p.Prime) (hp3 : p ≠ 3)
    {ζ : ZMod p} (hζ : ζ ^ 2 + ζ + 1 = 0) : ζ ≠ -1 - ζ := by
  haveI : Fact p.Prime := ⟨hp⟩
  intro hcontra
  have h3 : (3 : ZMod p) = 0 := by linear_combination 4 * hζ - (2 * ζ + 1) * hcontra
  have hcast : ((3 : ℕ) : ZMod p) = 0 := by exact_mod_cast h3
  have hdvd : p ∣ 3 := (CharP.cast_eq_zero_iff (ZMod p) p 3).mp hcast
  exact hp3 ((Nat.prime_dvd_prime_iff_eq hp Nat.prime_three).mp hdvd)

theorem exists_orderOf_eq_three (hp : p.Prime) (h1 : p % 3 = 1) :
    ∃ x : ZMod p, orderOf x = 3 := by
  haveI : Fact p.Prime := ⟨hp⟩
  haveI : Fact (Nat.Prime 3) := ⟨by norm_num⟩
  have hdvd : 3 ∣ Fintype.card (ZMod p)ˣ := by
    rw [ZMod.card_units p]
    have := hp.two_le
    omega
  obtain ⟨u, hu⟩ := exists_prime_orderOf_dvd_card 3 hdvd
  exact ⟨(u : ZMod p), by rw [orderOf_units]; exact hu⟩

theorem nuThree_prime (hp : p.Prime) (hp3 : p ≠ 3) :
    nuThree p = if p % 3 = 1 then 2 else 0 := by
  haveI : Fact p.Prime := ⟨hp⟩
  by_cases h1 : p % 3 = 1
  ·

    rw [if_pos h1]
    obtain ⟨ζ, hζord⟩ := exists_orderOf_eq_three hp h1
    have hζ : ζ ^ 2 + ζ + 1 = 0 :=
      (sq_add_self_add_one_eq_zero_iff_orderOf_eq_three hp hp3 ζ).mpr hζord
    have hζ' : (-1 - ζ) ^ 2 + (-1 - ζ) + 1 = 0 := by linear_combination hζ
    have hne : ζ ≠ -1 - ζ := ne_neg_one_sub_of_sq_add_self_add_one_eq_zero hp hp3 hζ
    show Nat.card {x : ZMod p // x ^ 2 + x + 1 = 0} = 2
    rw [Nat.card_eq_two_iff]
    refine ⟨⟨ζ, hζ⟩, ⟨-1 - ζ, hζ'⟩, ?_, ?_⟩
    · simp only [ne_eq, Subtype.mk.injEq]
      exact hne
    · rw [Set.eq_univ_iff_forall]
      rintro ⟨x, hx⟩
      simp only [Set.mem_insert_iff, Set.mem_singleton_iff, Subtype.mk.injEq]
      exact (sq_add_self_add_one_eq_zero_iff_of_prime hp hζ).mp hx
  ·

    rw [if_neg h1]
    have hempty : IsEmpty {x : ZMod p // x ^ 2 + x + 1 = 0} := by
      refine ⟨fun z => ?_⟩
      obtain ⟨x, hx⟩ := z
      have hord : orderOf x = 3 :=
        (sq_add_self_add_one_eq_zero_iff_orderOf_eq_three hp hp3 x).mp hx
      have hx0 : x ≠ 0 := by
        rintro rfl
        exact one_ne_zero (α := ZMod p) (by linear_combination hx)
      have hdvd : (3 : ℕ) ∣ p - 1 := by
        rw [← hord]
        exact ZMod.orderOf_dvd_card_sub_one hx0
      have := hp.two_le
      omega
    exact @Nat.card_of_isEmpty _ hempty

theorem nuThree_eq_zero_of_mod_three_eq_two (hp : p.Prime) (h2 : p % 3 = 2) :
    nuThree p = 0 := by
  have hp3 : p ≠ 3 := by rintro rfl; omega
  have hne1 : ¬p % 3 = 1 := by omega
  rw [nuThree_prime hp hp3, if_neg hne1]

theorem nuThree_eq_two_of_mod_three_eq_one (hp : p.Prime) (h1 : p % 3 = 1) :
    nuThree p = 2 := by
  have hp3 : p ≠ 3 := by rintro rfl; omega
  rw [nuThree_prime hp hp3, if_pos h1]

end Prime

section Multiplicative

variable {A B : Type*} [Ring A] [Ring B]

end Multiplicative

end ModularCurve

namespace ModularCurve
p2m_export "ModularCurve" "nuTwo nuThree cuspCount cuspCount_one genusFormula dedekindPsi dedekindPsi_one ModularPolynomialData ModularPolynomialData.natDegree_eq cuspCount_prime"
p2m_open "ModularCurve"

p2m_open "Finset Nat Finset.Nat ArithmeticFunction"

def squarefreeIndicator : ArithmeticFunction ℕ :=
  ⟨fun n => if Squarefree n then 1 else 0, by simp [not_squarefree_zero]⟩

@[scoped simp]
theorem squarefreeIndicator_apply {n : ℕ} :
    squarefreeIndicator n = if Squarefree n then 1 else 0 :=
  rfl

theorem squarefree_prime_pow_iff {p : ℕ} (hp : p.Prime) (j : ℕ) :
    Squarefree (p ^ j) ↔ j ≤ 1 := by
  constructor
  · intro hsq
    by_contra hj
    exact hp.one_lt.ne'
      (Nat.isUnit_iff.mp (hsq p (by rw [← pow_two]; exact pow_dvd_pow p (by omega))))
  · intro hj
    interval_cases j
    · simp
    · simpa using hp.prime.squarefree

theorem filter_squarefree_divisors_prime_pow {p : ℕ} (hp : p.Prime) {k : ℕ} (hk : k ≠ 0) :
    {d ∈ (p ^ k).divisors | Squarefree d} = {1, p} := by
  ext d
  simp only [Finset.mem_filter, Nat.mem_divisors, Finset.mem_insert, Finset.mem_singleton]
  constructor
  · rintro ⟨⟨hdvd, -⟩, hsq⟩
    obtain ⟨j, hj, rfl⟩ := (Nat.dvd_prime_pow hp).mp hdvd
    have : j ≤ 1 := (squarefree_prime_pow_iff hp j).mp hsq
    interval_cases j
    · exact Or.inl (pow_zero p)
    · exact Or.inr (pow_one p)
  · rintro (rfl | rfl)
    · exact ⟨⟨one_dvd _, pow_ne_zero _ hp.pos.ne'⟩, squarefree_one⟩
    · exact ⟨⟨dvd_pow_self _ hk, pow_ne_zero _ hp.pos.ne'⟩, hp.prime.squarefree⟩

theorem dedekindPsi_prime_pow (p k : ℕ) (hp : p.Prime) (hk : k ≠ 0) :
    dedekindPsi (p ^ k) = p ^ k + p ^ (k - 1) := by
  have hdiv : p ^ k / p = p ^ (k - 1) := by
    conv_lhs => rw [show k = (k - 1) + 1 by omega, pow_succ]
    exact Nat.mul_div_cancel _ hp.pos
  rw [dedekindPsi, filter_squarefree_divisors_prime_pow hp hk,
    Finset.sum_pair hp.one_lt.ne, Nat.div_one, hdiv]

end ModularCurve
p2m_reactivate "P2MW.S_ModularCurve_genusFormula_isNat.ModularCurve"

open Finset

namespace ModularCurve
p2m_export "ModularCurve" "nuTwo nuThree cuspCount cuspCount_one genusFormula dedekindPsi dedekindPsi_one ModularPolynomialData ModularPolynomialData.natDegree_eq cuspCount_prime"
p2m_open "ModularCurve"

section Multiplicativity

end Multiplicativity
p2m_reactivate "P2MW.S_ModularCurve_genusFormula_isNat.ModularCurve"

namespace CuspSpace

variable {N : ℕ}

end CuspSpace
p2m_reactivate "P2MW.S_ModularCurve_genusFormula_isNat.ModularCurve"

end ModularCurve
p2m_reactivate "P2MW.S_ModularCurve_genusFormula_isNat.ModularCurve"

namespace ModularCurve
p2m_export "ModularCurve" "nuTwo nuThree cuspCount cuspCount_one genusFormula dedekindPsi dedekindPsi_one ModularPolynomialData ModularPolynomialData.natDegree_eq cuspCount_prime"
p2m_open "ModularCurve"

end ModularCurve
p2m_reactivate "P2MW.S_ModularCurve_genusFormula_isNat.ModularCurve"

namespace ModularCurve
p2m_export "ModularCurve" "nuTwo nuThree cuspCount cuspCount_one genusFormula dedekindPsi dedekindPsi_one ModularPolynomialData ModularPolynomialData.natDegree_eq cuspCount_prime"
p2m_open "ModularCurve"

private theorem nuTwo_eq_of_card_GenusTab {N : ℕ} [NeZero N] {v : ℕ}
    (h : Fintype.card {x : ZMod N // x ^ 2 + 1 = 0} = v) : nuTwo N = v := by
  have hcard : nuTwo N = Fintype.card {x : ZMod N // x ^ 2 + 1 = 0} :=
    Nat.card_eq_fintype_card
  rw [hcard, h]

theorem nuTwo_three : nuTwo 3 = 0 := nuTwo_eq_of_card_GenusTab (by decide)
private theorem nuThree_eq_of_card_GenusTab {N : ℕ} [NeZero N] {v : ℕ}
    (h : Fintype.card {x : ZMod N // x ^ 2 + x + 1 = 0} = v) : nuThree N = v := by
  have hcard : nuThree N = Fintype.card {x : ZMod N // x ^ 2 + x + 1 = 0} :=
    Nat.card_eq_fintype_card
  rw [hcard, h]

theorem nuThree_two : nuThree 2 = 0 := nuThree_eq_of_card_GenusTab (by decide)
end ModularCurve
p2m_reactivate "P2MW.S_ModularCurve_genusFormula_isNat.ModularCurve"

set_option autoImplicit false

namespace ModularCurve
p2m_export "ModularCurve" "nuTwo nuThree cuspCount cuspCount_one genusFormula dedekindPsi dedekindPsi_one ModularPolynomialData ModularPolynomialData.natDegree_eq cuspCount_prime"
p2m_open "ModularCurve"

open Finset

theorem squarefree_iff_forall_Icc {d : ℕ} (hd : d ≠ 0) :
    Squarefree d ↔ ∀ m ∈ Finset.Icc 2 d, ¬ m * m ∣ d := by
  constructor
  · intro hsq m hm hmm
    rw [Finset.mem_Icc] at hm
    exact absurd (Nat.isUnit_iff.mp (hsq m hmm)) (by omega)
  · intro h x hx
    rw [Nat.isUnit_iff]
    rcases Nat.lt_or_ge x 2 with hx2 | hx2
    · interval_cases x
      · exact absurd (Nat.eq_zero_of_zero_dvd (by simpa using hx)) hd
      · rfl
    · exact absurd hx (h x (Finset.mem_Icc.mpr
        ⟨hx2, le_trans (Nat.le_mul_of_pos_left x (by omega)) (Nat.le_of_dvd (by omega) hx)⟩))

def squarefreeFin (d : ℕ) : Prop := ∀ m ∈ Finset.Icc 2 d, ¬ m * m ∣ d

scoped instance (d : ℕ) : Decidable (squarefreeFin d) := Finset.decidableDforallFinset

def dedekindPsiFin (N : ℕ) : ℕ :=
  ∑ d ∈ N.divisors with squarefreeFin d, N / d

theorem dedekindPsiFin_eq (N : ℕ) : dedekindPsiFin N = dedekindPsi N := by
  unfold dedekindPsiFin dedekindPsi
  refine Finset.sum_congr ?_ (fun _ _ => rfl)
  refine Finset.filter_congr (fun d hd => ?_)
  exact (squarefree_iff_forall_Icc (Nat.pos_of_mem_divisors hd).ne').symm

def nuTwoFin (N : ℕ) : ℕ :=
  ((Finset.range N).filter fun x => (x ^ 2 + 1) % N = 0).card

def nuThreeFin (N : ℕ) : ℕ :=
  ((Finset.range N).filter fun x => (x ^ 2 + x + 1) % N = 0).card

private theorem zmod_poly2_eq_zero_iff_GenusOne {N : ℕ} (x : ℕ) :
    ((x : ZMod N) ^ 2 + 1 = 0) ↔ N ∣ (x ^ 2 + 1) := by
  rw [show ((x : ZMod N) ^ 2 + 1 : ZMod N) = ((x ^ 2 + 1 : ℕ) : ZMod N) by push_cast; ring,
    ZMod.natCast_eq_zero_iff]

private theorem zmod_poly3_eq_zero_iff_GenusOne {N : ℕ} (x : ℕ) :
    ((x : ZMod N) ^ 2 + (x : ZMod N) + 1 = 0) ↔ N ∣ (x ^ 2 + x + 1) := by
  rw [show ((x : ZMod N) ^ 2 + (x : ZMod N) + 1 : ZMod N) = ((x ^ 2 + x + 1 : ℕ) : ZMod N) by
    push_cast; ring, ZMod.natCast_eq_zero_iff]

theorem nuTwoFin_eq {N : ℕ} (hN : N ≠ 0) : nuTwoFin N = nuTwo N := by
  haveI : NeZero N := ⟨hN⟩
  unfold nuTwoFin nuTwo
  rw [Nat.card_eq_fintype_card, Fintype.card_subtype]
  refine Finset.card_bij' (fun x _ => (x : ZMod N)) (fun y _ => ZMod.val y) ?_ ?_ ?_ ?_
  · intro x hx
    rw [Finset.mem_filter, Finset.mem_range] at hx
    exact Finset.mem_filter.mpr
      ⟨Finset.mem_univ _, (zmod_poly2_eq_zero_iff_GenusOne x).mpr (Nat.dvd_of_mod_eq_zero hx.2)⟩
  · intro y hy
    rw [Finset.mem_filter] at hy
    refine Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (ZMod.val_lt y), ?_⟩
    show (ZMod.val y ^ 2 + 1) % N = 0
    obtain ⟨c, hc⟩ := (zmod_poly2_eq_zero_iff_GenusOne (ZMod.val y)).mp
      (by rw [ZMod.natCast_zmod_val]; exact hy.2)
    simp [hc]
  · intro x hx
    rw [Finset.mem_filter, Finset.mem_range] at hx
    exact ZMod.val_natCast_of_lt hx.1
  · intro y _
    exact ZMod.natCast_zmod_val y

theorem nuThreeFin_eq {N : ℕ} (hN : N ≠ 0) : nuThreeFin N = nuThree N := by
  haveI : NeZero N := ⟨hN⟩
  unfold nuThreeFin nuThree
  rw [Nat.card_eq_fintype_card, Fintype.card_subtype]
  refine Finset.card_bij' (fun x _ => (x : ZMod N)) (fun y _ => ZMod.val y) ?_ ?_ ?_ ?_
  · intro x hx
    rw [Finset.mem_filter, Finset.mem_range] at hx
    exact Finset.mem_filter.mpr
      ⟨Finset.mem_univ _, (zmod_poly3_eq_zero_iff_GenusOne x).mpr (Nat.dvd_of_mod_eq_zero hx.2)⟩
  · intro y hy
    rw [Finset.mem_filter] at hy
    refine Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (ZMod.val_lt y), ?_⟩
    show (ZMod.val y ^ 2 + ZMod.val y + 1) % N = 0
    obtain ⟨c, hc⟩ := (zmod_poly3_eq_zero_iff_GenusOne (ZMod.val y)).mp
      (by rw [ZMod.natCast_zmod_val]; exact hy.2)
    simp [hc]
  · intro x hx
    rw [Finset.mem_filter, Finset.mem_range] at hx
    exact ZMod.val_natCast_of_lt hx.1
  · intro y _
    exact ZMod.natCast_zmod_val y

def genusFormulaNum (N : ℕ) : ℤ :=
  12 + (dedekindPsiFin N : ℤ) - 3 * (nuTwoFin N : ℤ) - 4 * (nuThreeFin N : ℤ)
    - 6 * (cuspCount N : ℤ)

end ModularCurve
p2m_reactivate "P2MW.S_ModularCurve_genusFormula_isNat.ModularCurve"

set_option autoImplicit false

namespace ModularCurve
p2m_export "ModularCurve" "nuTwo nuThree cuspCount cuspCount_one genusFormula dedekindPsi dedekindPsi_one ModularPolynomialData ModularPolynomialData.natDegree_eq cuspCount_prime"
p2m_open "ModularCurve"

open Finset

section HenselFree

variable {p k : ℕ}

theorem ZMod.isUnit_iff_castHom_ne_zero (hp : p.Prime) (hk : 0 < k) (u : ZMod (p ^ k)) :
    IsUnit u ↔ ZMod.castHom (dvd_pow_self p hk.ne') (ZMod p) u ≠ 0 := by
  haveI : NeZero (p ^ k) := ⟨pow_ne_zero k hp.pos.ne'⟩
  have hcast : ZMod.castHom (dvd_pow_self p hk.ne') (ZMod p) u = (u.val : ZMod p) := by
    conv_lhs => rw [← ZMod.natCast_zmod_val u]; simp only [map_natCast]
  rw [hcast, Ne, ZMod.natCast_eq_zero_iff, ← hp.coprime_iff_not_dvd, Nat.coprime_comm,
    ← Nat.coprime_pow_right_iff hk, ← ZMod.isUnit_iff_coprime, ZMod.natCast_zmod_val]

private theorem castHom_sq_add_one_PsiGrowt {p k : ℕ} (hk : 0 < k) {x : ZMod (p ^ k)}
    (hx : x ^ 2 + 1 = 0) :
    (ZMod.castHom (dvd_pow_self p hk.ne') (ZMod p) x) ^ 2 + 1 = 0 := by
  have h := congrArg (ZMod.castHom (dvd_pow_self p hk.ne') (ZMod p)) hx
  simpa only [map_add, map_pow, map_one, map_zero] using h

theorem nuTwo_prime_pow_le_nuTwo_prime (hp : p.Prime) (hp2 : p ≠ 2) (hk : 0 < k) :
    nuTwo (p ^ k) ≤ nuTwo p := by
  haveI : Fact p.Prime := ⟨hp⟩
  haveI : NeZero (p ^ k) := ⟨pow_ne_zero k hp.pos.ne'⟩
  unfold nuTwo
  rw [Nat.card_eq_fintype_card, Nat.card_eq_fintype_card]
  refine Fintype.card_le_of_injective
    (fun z => ⟨ZMod.castHom (dvd_pow_self p hk.ne') (ZMod p) z.1,
      castHom_sq_add_one_PsiGrowt hk z.2⟩) ?_
  rintro ⟨x, hx⟩ ⟨y, hy⟩ heq
  simp only [Subtype.mk.injEq] at heq ⊢
  set f := ZMod.castHom (dvd_pow_self p hk.ne') (ZMod p)

  have hprod : (x - y) * (x + y) = 0 := by linear_combination hx - hy

  have hxne : f x ≠ 0 := ne_zero_of_sq_add_one_eq_zero hp (castHom_sq_add_one_PsiGrowt hk hx)
  have hsum_ne : f (x + y) ≠ 0 := by
    rw [map_add, ← heq, ← two_mul]
    have h2u : (2 : ZMod p) ≠ 0 := by
      have : ((2 : ℕ) : ZMod p) ≠ 0 := fun h =>
        hp2 ((Nat.prime_dvd_prime_iff_eq hp Nat.prime_two).mp
          ((ZMod.natCast_eq_zero_iff 2 p).mp h))
      exact_mod_cast this
    exact mul_ne_zero h2u hxne

  obtain ⟨u, hu⟩ := (ZMod.isUnit_iff_castHom_ne_zero hp hk (x + y)).mpr hsum_ne
  have hxy : x - y = 0 := by
    have := congrArg (· * (↑u⁻¹ : ZMod (p ^ k))) hprod
    simpa [mul_assoc, ← hu] using this
  exact sub_eq_zero.mp hxy

private theorem castHom_sq_add_self_add_one_PsiGrowt {p k : ℕ} (hk : 0 < k) {x : ZMod (p ^ k)}
    (hx : x ^ 2 + x + 1 = 0) :
    (ZMod.castHom (dvd_pow_self p hk.ne') (ZMod p) x) ^ 2
      + ZMod.castHom (dvd_pow_self p hk.ne') (ZMod p) x + 1 = 0 := by
  have h := congrArg (ZMod.castHom (dvd_pow_self p hk.ne') (ZMod p)) hx
  simpa only [map_add, map_pow, map_one, map_zero] using h

theorem nuThree_prime_pow_le_nuThree_prime (hp : p.Prime) (hp3 : p ≠ 3) (hk : 0 < k) :
    nuThree (p ^ k) ≤ nuThree p := by
  haveI : Fact p.Prime := ⟨hp⟩
  haveI : NeZero (p ^ k) := ⟨pow_ne_zero k hp.pos.ne'⟩
  unfold nuThree
  rw [Nat.card_eq_fintype_card, Nat.card_eq_fintype_card]
  refine Fintype.card_le_of_injective
    (fun z => ⟨ZMod.castHom (dvd_pow_self p hk.ne') (ZMod p) z.1,
      castHom_sq_add_self_add_one_PsiGrowt hk z.2⟩) ?_
  rintro ⟨x, hx⟩ ⟨y, hy⟩ heq
  simp only [Subtype.mk.injEq] at heq ⊢
  set f := ZMod.castHom (dvd_pow_self p hk.ne') (ZMod p)

  have hprod : (x - y) * (x + y + 1) = 0 := by linear_combination hx - hy

  have hxp : f x ^ 2 + f x + 1 = 0 := castHom_sq_add_self_add_one_PsiGrowt hk hx
  have hsum_ne : f (x + y + 1) ≠ 0 := by
    rw [map_add, map_add, map_one, ← heq]
    intro hcon
    have h3 : (3 : ZMod p) = 0 := by
      linear_combination 4 * hxp - (2 * f x + 1) * hcon
    have hcast : ((3 : ℕ) : ZMod p) = 0 := by exact_mod_cast h3
    exact hp3 ((Nat.prime_dvd_prime_iff_eq hp Nat.prime_three).mp
      ((ZMod.natCast_eq_zero_iff 3 p).mp hcast))
  obtain ⟨u, hu⟩ := (ZMod.isUnit_iff_castHom_ne_zero hp hk (x + y + 1)).mpr hsum_ne
  have hxy : x - y = 0 := by
    have := congrArg (· * (↑u⁻¹ : ZMod (p ^ k))) hprod
    simpa [mul_assoc, ← hu] using this
  exact sub_eq_zero.mp hxy

end HenselFree
p2m_reactivate "P2MW.S_ModularCurve_genusFormula_isNat.ModularCurve"

section CuspCountPrimePow

variable {p : ℕ}

theorem gcd_pow_pow_eq_pow_min (p a b : ℕ) :
    Nat.gcd (p ^ a) (p ^ b) = p ^ min a b := by
  rcases le_total a b with h | h
  · rw [min_eq_left h, Nat.gcd_eq_left (pow_dvd_pow p h)]
  · rw [min_eq_right h, Nat.gcd_eq_right (pow_dvd_pow p h)]

theorem sum_totient_pow_range (hp : p.Prime) (m : ℕ) :
    ∑ j ∈ Finset.range (m + 1), Nat.totient (p ^ j) = p ^ m := by
  have h := Nat.sum_totient (p ^ m)
  rwa [Nat.sum_divisors_prime_pow hp] at h

theorem cuspCount_prime_pow (hp : p.Prime) {k : ℕ} (hk : 0 < k) :
    cuspCount (p ^ k) = p ^ (k / 2) + p ^ ((k - 1) / 2) := by

  rw [cuspCount, Nat.sum_divisors_prime_pow hp]
  have hsummand : ∀ j ∈ Finset.range (k + 1),
      Nat.totient (Nat.gcd (p ^ j) (p ^ k / p ^ j)) = Nat.totient (p ^ min j (k - j)) := by
    intro j hj
    rw [Finset.mem_range] at hj
    rw [Nat.pow_div (by omega) hp.pos, gcd_pow_pow_eq_pow_min]
  rw [Finset.sum_congr rfl hsummand]

  rw [show k + 1 = (k / 2 + 1) + (k - k / 2) by omega, Finset.sum_range_add]
  have hfirst : ∑ j ∈ Finset.range (k / 2 + 1), Nat.totient (p ^ min j (k - j))
      = p ^ (k / 2) := by
    rw [← sum_totient_pow_range hp (k / 2)]
    refine Finset.sum_congr rfl (fun j hj => ?_)
    rw [Finset.mem_range] at hj
    rw [show min j (k - j) = j from by omega]
  have hsecond : ∑ j ∈ Finset.range (k - k / 2),
        Nat.totient (p ^ min (k / 2 + 1 + j) (k - (k / 2 + 1 + j)))
      = p ^ ((k - 1) / 2) := by
    have hrange : k - k / 2 = (k - 1) / 2 + 1 := by omega
    rw [hrange, ← sum_totient_pow_range hp ((k - 1) / 2), ← Finset.sum_range_reflect]
    refine Finset.sum_congr rfl (fun j hj => ?_)
    rw [Finset.mem_range] at hj
    have hmin : min (k / 2 + 1 + ((k - 1) / 2 + 1 - 1 - j))
        (k - (k / 2 + 1 + ((k - 1) / 2 + 1 - 1 - j))) = j := by omega
    rw [hmin]
  rw [hfirst, hsecond]

end CuspCountPrimePow
p2m_reactivate "P2MW.S_ModularCurve_genusFormula_isNat.ModularCurve"

section NuLeBounds

end NuLeBounds
p2m_reactivate "P2MW.S_ModularCurve_genusFormula_isNat.ModularCurve"

section PrimePowGrowth

variable {p k : ℕ}

private theorem half_add_half_pred_PsiGrowt (hk : 0 < k) : k / 2 + (k - 1) / 2 = k - 1 := by omega

end PrimePowGrowth
p2m_reactivate "P2MW.S_ModularCurve_genusFormula_isNat.ModularCurve"

section CoprimeSplit

theorem genusFormulaNum_eq {N : ℕ} (hN : N ≠ 0) :
    genusFormulaNum N = 12 + (dedekindPsi N : ℤ) - 3 * (nuTwo N : ℤ)
      - 4 * (nuThree N : ℤ) - 6 * (cuspCount N : ℤ) := by
  unfold genusFormulaNum
  rw [dedekindPsiFin_eq, nuTwoFin_eq hN, nuThreeFin_eq hN]

end CoprimeSplit
p2m_reactivate "P2MW.S_ModularCurve_genusFormula_isNat.ModularCurve"

section Residual

end Residual
p2m_reactivate "P2MW.S_ModularCurve_genusFormula_isNat.ModularCurve"

end ModularCurve
p2m_reactivate "P2MW.S_ModularCurve_genusFormula_isNat.ModularCurve"

set_option autoImplicit false

namespace ModularCurve
p2m_export "ModularCurve" "nuTwo nuThree cuspCount cuspCount_one genusFormula dedekindPsi dedekindPsi_one ModularPolynomialData ModularPolynomialData.natDegree_eq cuspCount_prime"
p2m_open "ModularCurve"

open Finset

end ModularCurve
p2m_reactivate "P2MW.S_ModularCurve_genusFormula_isNat.ModularCurve"

set_option autoImplicit false

open CongruenceSubgroup

namespace ModularCurve
p2m_export "ModularCurve" "nuTwo nuThree cuspCount cuspCount_one genusFormula dedekindPsi dedekindPsi_one ModularPolynomialData ModularPolynomialData.natDegree_eq cuspCount_prime"
p2m_open "ModularCurve"

open CuspForm

end ModularCurve
p2m_reactivate "P2MW.S_ModularCurve_genusFormula_isNat.ModularCurve"

set_option autoImplicit false

open CongruenceSubgroup

namespace ModularCurve
p2m_export "ModularCurve" "nuTwo nuThree cuspCount cuspCount_one genusFormula dedekindPsi dedekindPsi_one ModularPolynomialData ModularPolynomialData.natDegree_eq cuspCount_prime"
p2m_open "ModularCurve"

open CuspForm

private lemma three_dvd_aux_HIBGenus {p : ℕ} (hp : p.Prime) (hp3 : p ≠ 3) :
    (3 : ℤ) ∣ (p : ℤ) + 1 - 4 * (nuThree p : ℤ) := by

  have h3nd : ¬(3 : ℕ) ∣ p :=
    fun h => hp3 ((Nat.prime_dvd_prime_iff_eq Nat.prime_three hp).mp h).symm
  have hq : p = 3 * (p / 3) + p % 3 := (Nat.div_add_mod p 3).symm
  have hmod := Nat.mod_lt p (show 0 < 3 by norm_num)
  have hmodne : p % 3 ≠ 0 := fun h => h3nd (Nat.dvd_of_mod_eq_zero h)
  by_cases h1 : p % 3 = 1
  · rw [nuThree_eq_two_of_mod_three_eq_one hp h1]
    refine ⟨p / 3 - 2, ?_⟩; push_cast; omega
  · have h2 : p % 3 = 2 := by omega
    rw [nuThree_eq_zero_of_mod_three_eq_two hp h2]
    refine ⟨p / 3 + 1, ?_⟩; push_cast; omega

private lemma four_dvd_aux_HIBGenus {p : ℕ} (hp : p.Prime) (hp2 : p ≠ 2) :
    (4 : ℤ) ∣ (p : ℤ) + 1 - 3 * (nuTwo p : ℤ) := by

  have hodd : p % 2 = 1 := Nat.odd_iff.mp (hp.odd_of_ne_two hp2)
  have hq : p = 4 * (p / 4) + p % 4 := (Nat.div_add_mod p 4).symm
  have hmod := Nat.mod_lt p (show 0 < 4 by norm_num)
  by_cases h1 : p % 4 = 1
  · rw [nuTwo_eq_two_of_mod_four_eq_one hp h1]
    refine ⟨p / 4 - 1, ?_⟩; push_cast; omega
  · have h3 : p % 4 = 3 := by omega
    rw [nuTwo_eq_zero_of_mod_four_eq_three hp h3]
    refine ⟨p / 4 + 1, ?_⟩; push_cast; omega

private lemma nuThree_two_pow_HIBGenus {k : ℕ} (hk : 0 < k) : nuThree (2 ^ k) = 0 :=
  Nat.le_zero.mp <| nuThree_two ▸
    nuThree_prime_pow_le_nuThree_prime Nat.prime_two (by norm_num) hk

private lemma nuTwo_three_pow_HIBGenus {k : ℕ} (hk : 0 < k) : nuTwo (3 ^ k) = 0 :=
  Nat.le_zero.mp <| nuTwo_three ▸
    nuTwo_prime_pow_le_nuTwo_prime Nat.prime_three (by norm_num) hk

private lemma genusFormulaNum_two_pow_eq_HIBGenus {k : ℕ} (hk : 2 ≤ k) :
    genusFormulaNum (2 ^ k) = 12 + 3 * 2 ^ (k - 1)
      - 6 * ((2 : ℤ) ^ (k / 2) + 2 ^ ((k - 1) / 2)) := by
  have h4dvd : (4 : ℕ) ∣ 2 ^ k := by
    have : (2 : ℕ) ^ 2 ∣ 2 ^ k := pow_dvd_pow 2 hk; simpa using this
  rw [genusFormulaNum_eq (pow_ne_zero k two_ne_zero),
    dedekindPsi_prime_pow 2 k Nat.prime_two (by omega),
    nuTwo_eq_zero_of_four_dvd h4dvd, nuThree_two_pow_HIBGenus (by omega),
    cuspCount_prime_pow Nat.prime_two (show 0 < k by omega)]
  have hpk : (2 : ℕ) ^ k = 2 * 2 ^ (k - 1) := by
    conv_lhs => rw [show k = (k - 1) + 1 from (Nat.sub_add_cancel (by omega)).symm, pow_succ]
    ring
  push_cast [hpk]; ring

private lemma genusFormulaNum_three_pow_eq_HIBGenus {k : ℕ} (hk : 2 ≤ k) :
    genusFormulaNum (3 ^ k) = 12 + 4 * 3 ^ (k - 1)
      - 6 * ((3 : ℤ) ^ (k / 2) + 3 ^ ((k - 1) / 2)) := by
  have h9dvd : (9 : ℕ) ∣ 3 ^ k := by
    have : (3 : ℕ) ^ 2 ∣ 3 ^ k := pow_dvd_pow 3 hk; simpa using this
  rw [genusFormulaNum_eq (pow_ne_zero k three_ne_zero),
    dedekindPsi_prime_pow 3 k Nat.prime_three (by omega),
    nuTwo_three_pow_HIBGenus (by omega), nuThree_eq_zero_of_nine_dvd h9dvd,
    cuspCount_prime_pow Nat.prime_three (show 0 < k by omega)]
  have hpk : (3 : ℕ) ^ k = 3 * 3 ^ (k - 1) := by
    conv_lhs => rw [show k = (k - 1) + 1 from (Nat.sub_add_cancel (by omega)).symm, pow_succ]
    ring
  push_cast [hpk]; ring

private lemma dvd_pow_sub_one_of_dvd_sub_one_HIBGenus {c a : ℤ} (ha : c ∣ a - 1) (n : ℕ) :
    c ∣ a ^ n - 1 := by
  induction n with
  | zero => simp
  | succ n ih =>
    obtain ⟨t, ht⟩ := ih; obtain ⟨s, hs⟩ := ha
    refine ⟨a * t + s, ?_⟩
    have hcalc : a ^ (n + 1) - 1 = a * (a ^ n - 1) + (a - 1) := by rw [pow_succ]; ring
    rw [hcalc, ht, hs]; ring

end ModularCurve
p2m_reactivate "P2MW.S_ModularCurve_genusFormula_isNat.ModularCurve"

set_option autoImplicit false

namespace ModularCurve
p2m_export "ModularCurve" "nuTwo nuThree cuspCount cuspCount_one genusFormula dedekindPsi dedekindPsi_one ModularPolynomialData ModularPolynomialData.natDegree_eq cuspCount_prime"
p2m_open "ModularCurve"

section HenselStep

variable {p k : ℕ}

private theorem pk_sq_eq_zero_HIBHense (hk : 0 < k) :
    ((p ^ k : ℕ) : ZMod (p ^ (k + 1))) * ((p ^ k : ℕ) : ZMod (p ^ (k + 1))) = 0 := by
  rw [← Nat.cast_mul, ← pow_add]
  exact (ZMod.natCast_eq_zero_iff _ _).mpr (pow_dvd_pow p (by omega))

private theorem pk_mul_eq_zero_iff_HIBHense (hp : p.Prime) (z : ZMod (p ^ (k + 1))) :
    ((p ^ k : ℕ) : ZMod (p ^ (k + 1))) * z = 0 ↔
      ZMod.castHom (dvd_pow_self p (Nat.succ_ne_zero k)) (ZMod p) z = 0 := by
  haveI : NeZero (p ^ (k + 1)) := ⟨pow_ne_zero _ hp.pos.ne'⟩
  conv_lhs => rw [← ZMod.natCast_zmod_val z, ← Nat.cast_mul, ZMod.natCast_eq_zero_iff]
  rw [ZMod.castHom_apply, ← ZMod.natCast_val, ZMod.natCast_eq_zero_iff]
  constructor
  · rintro ⟨t, ht⟩
    rcases Nat.eq_zero_or_pos z.val with hv | hv
    · exact hv ▸ dvd_zero p
    · refine ⟨t, Nat.eq_of_mul_eq_mul_left (pow_pos hp.pos k) ?_⟩
      rw [ht, pow_succ]; ring
  · rintro ⟨t, ht⟩; exact ⟨t, by rw [ht, pow_succ]; ring⟩

private theorem castHom_natCast_val_HIBHense (hp : p.Prime) (hk : 0 < k) (x : ZMod (p ^ k)) :
    ZMod.castHom (dvd_pow_self p (Nat.succ_ne_zero k)) (ZMod p)
        ((x.val : ℕ) : ZMod (p ^ (k + 1)))
      = ZMod.castHom (dvd_pow_self p hk.ne') (ZMod p) x := by
  haveI : NeZero (p ^ k) := ⟨pow_ne_zero _ hp.pos.ne'⟩
  rw [map_natCast, ZMod.castHom_apply, ZMod.natCast_val]

private theorem castHom_k_natCast_val_HIBHense (hp : p.Prime) (x : ZMod (p ^ k)) :
    ZMod.castHom (pow_dvd_pow p (Nat.le_succ k)) (ZMod (p ^ k))
        ((x.val : ℕ) : ZMod (p ^ (k + 1))) = x := by
  haveI : NeZero (p ^ k) := ⟨pow_ne_zero _ hp.pos.ne'⟩
  rw [map_natCast, ZMod.natCast_zmod_val]

private theorem exists_pk_mul_of_castHom_eq_zero_HIBHense (hp : p.Prime)
    {w : ZMod (p ^ (k + 1))}
    (hw : ZMod.castHom (pow_dvd_pow p (Nat.le_succ k)) (ZMod (p ^ k)) w = 0) :
    ∃ δ : ZMod (p ^ (k + 1)), w = ((p ^ k : ℕ) : ZMod (p ^ (k + 1))) * δ := by
  haveI : NeZero (p ^ (k + 1)) := ⟨pow_ne_zero _ hp.pos.ne'⟩
  rw [ZMod.castHom_apply, ← ZMod.natCast_val, ZMod.natCast_eq_zero_iff] at hw
  obtain ⟨d, hd⟩ := hw
  exact ⟨(d : ZMod (p ^ (k + 1))),
    by rw [← ZMod.natCast_zmod_val w, hd, Nat.cast_mul]⟩

private theorem two_mul_add_one_ne_zero_of_root_HIBHense (hp : p.Prime) (hp3 : p ≠ 3)
    {ζ : ZMod p} (hζ : ζ ^ 2 + ζ + 1 = 0) : 2 * ζ + 1 ≠ 0 := by
  haveI : Fact p.Prime := ⟨hp⟩
  intro hcontra
  have h3 : (3 : ZMod p) = 0 := by
    linear_combination 4 * hζ - (2 * ζ + 1) * hcontra
  have hcast : ((3 : ℕ) : ZMod p) = 0 := by exact_mod_cast h3
  exact hp3 ((Nat.prime_dvd_prime_iff_eq hp Nat.prime_three).mp
    ((ZMod.natCast_eq_zero_iff 3 p).mp hcast))

end HenselStep
p2m_reactivate "P2MW.S_ModularCurve_genusFormula_isNat.ModularCurve"

section Surjective

variable {p k : ℕ}

end Surjective
p2m_reactivate "P2MW.S_ModularCurve_genusFormula_isNat.ModularCurve"

end ModularCurve
p2m_reactivate "P2MW.S_ModularCurve_genusFormula_isNat.ModularCurve"

set_option autoImplicit false

namespace ModularCurve
p2m_export "ModularCurve" "nuTwo nuThree cuspCount cuspCount_one genusFormula dedekindPsi dedekindPsi_one ModularPolynomialData ModularPolynomialData.natDegree_eq cuspCount_prime"
p2m_open "ModularCurve"

section Parity

private lemma odd_prime_pow_ne_two_HIBHense {p n : ℕ} (hn : 0 < n)
    (hodd : Odd (p ^ n)) : p ≠ 2 := by
  rintro rfl
  obtain ⟨c, hc⟩ : (2 : ℕ) ∣ 2 ^ n := dvd_pow_self 2 hn.ne'
  obtain ⟨m, hm⟩ := hodd
  omega

end Parity
p2m_reactivate "P2MW.S_ModularCurve_genusFormula_isNat.ModularCurve"

end ModularCurve
p2m_reactivate "P2MW.S_ModularCurve_genusFormula_isNat.ModularCurve"

