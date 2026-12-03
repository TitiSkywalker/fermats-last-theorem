import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PiTensorProduct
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.PerfectPairing.Basic
import Mathlib.LinearAlgebra.PiTensorProduct.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.LinearAlgebra.Reflection
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_QuaternionAlgebra_commute_iff_exists_eq_smul_one_add_smul

open QuaternionAlgebra Polynomial
open scoped Quaternion

noncomputable section

namespace Q15e3

section ReducedNorm

variable {R : Type*} [CommRing R] {a b : R}

def nrd (x : ℍ[R, a, b]) : R :=
  x.re ^ 2 - a * x.imI ^ 2 - b * x.imJ ^ 2 + a * b * x.imK ^ 2

def trd (x : ℍ[R, a, b]) : R :=
  2 * x.re

@[scoped simp] theorem nrd_mk (x₀ x₁ x₂ x₃ : R) :
    nrd (⟨x₀, x₁, x₂, x₃⟩ : ℍ[R, a, b]) = x₀ ^ 2 - a * x₁ ^ 2 - b * x₂ ^ 2 + a * b * x₃ ^ 2 :=
  rfl

@[scoped simp] theorem trd_mk (x₀ x₁ x₂ x₃ : R) :
    trd (⟨x₀, x₁, x₂, x₃⟩ : ℍ[R, a, b]) = 2 * x₀ :=
  rfl

@[scoped simp] theorem nrd_zero : nrd (0 : ℍ[R, a, b]) = 0 := by
  simp [nrd]

@[scoped simp] theorem nrd_one : nrd (1 : ℍ[R, a, b]) = 1 := by
  simp [nrd]

@[scoped simp] theorem nrd_neg (x : ℍ[R, a, b]) : nrd (-x) = nrd x := by
  simp [nrd]

@[scoped simp] theorem nrd_star (x : ℍ[R, a, b]) : nrd (star x) = nrd x := by
  obtain ⟨x₀, x₁, x₂, x₃⟩ := x
  simp only [star_mk, nrd_mk]
  ring

@[scoped simp] theorem nrd_coe (r : R) : nrd ((r : R) : ℍ[R, a, b]) = r ^ 2 := by
  simp [nrd]

end ReducedNorm

section Definite

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K] {a b : K}

end Definite

section IsIntegerRat

def IsIntegerRat (r : ℚ) : Prop :=
  ∃ n : ℤ, (n : ℚ) = r

@[scoped simp] theorem isIntegerRat_intCast (n : ℤ) : IsIntegerRat (n : ℚ) :=
  ⟨n, rfl⟩

@[scoped simp] theorem isIntegerRat_zero : IsIntegerRat (0 : ℚ) :=
  ⟨0, by norm_num⟩

@[scoped simp] theorem isIntegerRat_one : IsIntegerRat (1 : ℚ) :=
  ⟨1, by norm_num⟩

theorem IsIntegerRat.mul {r s : ℚ} (hr : IsIntegerRat r) (hs : IsIntegerRat s) :
    IsIntegerRat (r * s) := by
  obtain ⟨m, hm⟩ := hr
  obtain ⟨n, hn⟩ := hs
  exact ⟨m * n, by push_cast [hm, hn]; ring⟩

end IsIntegerRat

section Projections

variable {a b : ℚ}

@[scoped simp] theorem add_re' (x y : ℍ[ℚ, a, b]) : (x + y).re = x.re + y.re := rfl
@[scoped simp] theorem add_imI' (x y : ℍ[ℚ, a, b]) : (x + y).imI = x.imI + y.imI := rfl
@[scoped simp] theorem add_imJ' (x y : ℍ[ℚ, a, b]) : (x + y).imJ = x.imJ + y.imJ := rfl
@[scoped simp] theorem add_imK' (x y : ℍ[ℚ, a, b]) : (x + y).imK = x.imK + y.imK := rfl

@[scoped simp] theorem neg_re' (x : ℍ[ℚ, a, b]) : (-x).re = -x.re := rfl
@[scoped simp] theorem neg_imI' (x : ℍ[ℚ, a, b]) : (-x).imI = -x.imI := rfl
@[scoped simp] theorem neg_imJ' (x : ℍ[ℚ, a, b]) : (-x).imJ = -x.imJ := rfl
@[scoped simp] theorem neg_imK' (x : ℍ[ℚ, a, b]) : (-x).imK = -x.imK := rfl

@[scoped simp] theorem ratsmul_re' (c : ℚ) (x : ℍ[ℚ, a, b]) : (c • x).re = c * x.re := rfl
@[scoped simp] theorem ratsmul_imI' (c : ℚ) (x : ℍ[ℚ, a, b]) : (c • x).imI = c * x.imI := rfl
@[scoped simp] theorem ratsmul_imJ' (c : ℚ) (x : ℍ[ℚ, a, b]) : (c • x).imJ = c * x.imJ := rfl
@[scoped simp] theorem ratsmul_imK' (c : ℚ) (x : ℍ[ℚ, a, b]) : (c • x).imK = c * x.imK := rfl

end Projections

section IsOrderLemmas
variable {a b : ℚ}

end IsOrderLemmas

section Integrality
variable {a b : ℚ}

variable {a b : ℚ}

end Integrality

section P2Range
variable {a b : ℚ}

end P2Range

section ConductorPred
variable {a b : ℚ}

end ConductorPred

section SkolemNoether

variable {a b : ℚ}

end SkolemNoether

section Uniqueness

variable {a b : ℚ}

end Uniqueness

end Q15e3
p2m_reactivate "P2MW.S_QuaternionAlgebra_commute_iff_exists_eq_smul_one_add_smul.Q15e3"

def q15_plane {a b : ℚ} (α : ℍ[ℚ, a, b]) : Set ℍ[ℚ, a, b] := {x | ∃ c e : ℚ, x = c • (1 : ℍ[ℚ, a, b]) + e • α}

namespace Q15e3
section Transport
variable {a b : ℚ}

end Transport
p2m_reactivate "P2MW.S_QuaternionAlgebra_commute_iff_exists_eq_smul_one_add_smul.Q15e3"
end Q15e3
p2m_reactivate "P2MW.S_QuaternionAlgebra_commute_iff_exists_eq_smul_one_add_smul.Q15e3"

namespace Q15e3
section ConjOrder
variable {a b : ℚ}

end ConjOrder
p2m_reactivate "P2MW.S_QuaternionAlgebra_commute_iff_exists_eq_smul_one_add_smul.Q15e3"
end Q15e3
p2m_reactivate "P2MW.S_QuaternionAlgebra_commute_iff_exists_eq_smul_one_add_smul.Q15e3"

theorem q15_mem_plane_of_commute_of_ne {a b : ℚ} (ha : a ≠ 0) (hb : b ≠ 0) {α x : ℍ[ℚ, a, b]}
    (hnc : ¬ (α.imI = 0 ∧ α.imJ = 0 ∧ α.imK = 0)) (h : x * α = α * x) : x ∈ q15_plane α := by
  obtain ⟨r, i, j, k⟩ := α
  obtain ⟨w, p, q, s⟩ := x
  have hre := congrArg QuaternionAlgebra.re h
  have hI := congrArg QuaternionAlgebra.imI h
  have hJ := congrArg QuaternionAlgebra.imJ h
  have hK := congrArg QuaternionAlgebra.imK h
  simp only [QuaternionAlgebra.mk_mul_mk] at hI hJ hK

  have eK : p * j = q * i := by
    linear_combination (1/2 : ℚ) * hK
  have eJ : p * k = s * i := by
    have h2 : a * (p * k - s * i) = 0 := by
      linear_combination (1/2 : ℚ) * hJ
    have := (mul_eq_zero.mp h2).resolve_left ha
    linear_combination this
  have eI : s * j = q * k := by
    have h2 : b * (s * j - q * k) = 0 := by
      linear_combination (1/2 : ℚ) * hI
    have := (mul_eq_zero.mp h2).resolve_left hb
    linear_combination this
  simp only [not_and_or] at hnc
  show ∃ c e : ℚ, (⟨w, p, q, s⟩ : ℍ[ℚ, a, b]) = c • (1 : ℍ[ℚ, a, b]) + e • ⟨r, i, j, k⟩
  rcases hnc with hi | hj | hk
  · refine ⟨w - p / i * r, p / i, ?_⟩
    ext <;> simp
    · field_simp
    · rw [div_mul_eq_mul_div, eq_div_iff hi]; linear_combination -eK
    · rw [div_mul_eq_mul_div, eq_div_iff hi]; linear_combination -eJ
  · refine ⟨w - q / j * r, q / j, ?_⟩
    ext <;> simp
    · rw [div_mul_eq_mul_div, eq_div_iff hj]; linear_combination eK
    · field_simp
    · rw [div_mul_eq_mul_div, eq_div_iff hj]; linear_combination eI
  · refine ⟨w - s / k * r, s / k, ?_⟩
    ext <;> simp
    · rw [div_mul_eq_mul_div, eq_div_iff hk]; linear_combination eJ
    · rw [div_mul_eq_mul_div, eq_div_iff hk]; linear_combination -eI
    · field_simp

end
p2m_reactivate "P2MW.S_QuaternionAlgebra_commute_iff_exists_eq_smul_one_add_smul.Q15e3"

theorem solution {a b : ℚ} (ha : a ≠ 0) (hb : b ≠ 0) (α : ℍ[ℚ, a, b])
    (hnc : ¬ (α.imI = 0 ∧ α.imJ = 0 ∧ α.imK = 0)) (x : ℍ[ℚ, a, b]) :
    x * α = α * x ↔ ∃ c e : ℚ, x = c • (1 : ℍ[ℚ, a, b]) + e • α := by
  constructor
  · exact fun h => q15_mem_plane_of_commute_of_ne ha hb hnc h
  · rintro ⟨c, e, rfl⟩
    simp only [add_mul, mul_add, smul_mul_assoc, mul_smul_comm, one_mul, mul_one]

end S_QuaternionAlgebra_commute_iff_exists_eq_smul_one_add_smul
end P2MW

-- merged from Theorems/Thm_QuaternionAlgebra_commute_iff_exists_eq_smul_one_add_smul.lean
section
open scoped Quaternion

theorem QuaternionAlgebra.commute_iff_exists_eq_smul_one_add_smul
    {a b : ℚ} (ha : a ≠ 0) (hb : b ≠ 0) (α : ℍ[ℚ, a, b])
    (hnc : ¬ (α.imI = 0 ∧ α.imJ = 0 ∧ α.imK = 0)) (x : ℍ[ℚ, a, b]) :
    x * α = α * x ↔ ∃ c e : ℚ, x = c • (1 : ℍ[ℚ, a, b]) + e • α := by p2m_exact_reverting @_root_.P2MW.S_QuaternionAlgebra_commute_iff_exists_eq_smul_one_add_smul.solution

end
