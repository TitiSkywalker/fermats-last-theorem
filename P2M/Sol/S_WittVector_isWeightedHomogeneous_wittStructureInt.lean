import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.IsPoly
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
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Linear.LinearFunctor
import Mathlib.CategoryTheory.MarkovCategory.Basic
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Types.Basic
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.ContinuousMap.Polynomial
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_WittVector_isWeightedHomogeneous_wittStructureInt

set_option autoImplicit false

universe v

namespace WittVector
p2m_export "WittVector" "coeff map"
namespace WHomog
p2m_open "WittVector"

open MvPolynomial Finset

variable {R : Type*} [CommRing R]

private theorem isWH_sub {σ M : Type*} [AddCommMonoid M] {w : σ → M} {φ ψ : MvPolynomial σ R} {m : M}
    (hφ : IsWeightedHomogeneous w φ m) (hψ : IsWeightedHomogeneous w ψ m) :
    IsWeightedHomogeneous w (φ - ψ) m := by
  rw [← mem_weightedHomogeneousSubmodule] at hφ hψ ⊢
  exact Submodule.sub_mem _ hφ hψ

private theorem isWH_bind₁ {σ τ : Type*} (w : τ → ℕ) (f : σ → MvPolynomial τ R) (m : ℕ)
    (hf : ∀ b, IsWeightedHomogeneous w (f b) m) (Φ : MvPolynomial σ R) (k : ℕ)
    (hΦ : Φ.IsHomogeneous k) : IsWeightedHomogeneous w (bind₁ f Φ) (k * m) := by
  classical
  rw [Φ.as_sum, map_sum]
  refine IsWeightedHomogeneous.sum _ _ _ fun d hd => ?_
  rw [bind₁_monomial]
  have hk : ∑ i ∈ d.support, d i = k := by
    have h := hΦ (mem_support_iff.mp hd)
    rw [Finsupp.weight_apply, Finsupp.sum] at h
    simpa using h
  have h := (IsWeightedHomogeneous.prod d.support (fun i => f i ^ d i) (fun i => d i • m)
    fun i _ => (hf i).pow (d i)).C_mul (MvPolynomial.coeff d Φ)
  rw [← Finset.sum_smul, hk, smul_eq_mul] at h
  exact h

variable (p : ℕ) [hp : Fact p.Prime] {idx : Type*}

omit hp in

private theorem isWH_rename_wittPolynomial (b : idx) (n : ℕ) :
    IsWeightedHomogeneous (fun bi : idx × ℕ => p ^ bi.2) (rename (fun i => (b, i)) (wittPolynomial p R n)) (p ^ n) := by
  rw [wittPolynomial_eq_sum_C_mul_X_pow, map_sum]
  refine IsWeightedHomogeneous.sum _ _ _ fun i hi => ?_
  rw [map_mul, rename_C, map_pow (rename (fun i => (b, i))), rename_X]
  have h := ((isWeightedHomogeneous_X R (fun bi : idx × ℕ => p ^ bi.2) (b, i)).pow (p ^ (n - i))).C_mul
    ((p : R) ^ i)
  rw [smul_eq_mul, ← pow_add, Nat.sub_add_cancel (Nat.lt_succ_iff.mp (mem_range.mp hi))] at h
  exact h

private theorem isWH_wittStructureRat (Φ : MvPolynomial idx ℚ) (k : ℕ) (hΦ : Φ.IsHomogeneous k) (n : ℕ) :
    IsWeightedHomogeneous (fun bi : idx × ℕ => p ^ bi.2) (wittStructureRat p Φ n) (k * p ^ n) := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  rw [wittStructureRat_rec]
  refine (isWH_sub ?_ ?_).C_mul _
  · exact isWH_bind₁ _ _ (p ^ n) (fun b => isWH_rename_wittPolynomial (R := ℚ) p b n) Φ k hΦ
  · refine IsWeightedHomogeneous.sum _ _ _ fun i hi => ?_
    have hi' : i < n := mem_range.mp hi
    have h := ((ih i hi').pow (p ^ (n - i))).C_mul ((p : ℚ) ^ i)
    rw [smul_eq_mul, mul_left_comm, ← pow_add, Nat.sub_add_cancel hi'.le] at h
    exact h

end WittVector.WHomog

theorem solution
    (p : ℕ) [Fact p.Prime] {idx : Type v} (Φ : MvPolynomial idx ℤ) (k : ℕ) (hΦ : Φ.IsHomogeneous k)
    (n : ℕ) :
    MvPolynomial.IsWeightedHomogeneous (fun bi : idx × ℕ => p ^ bi.2) (wittStructureInt p Φ n)
      (k * p ^ n) := by
  intro d hd
  have hΦ' : (MvPolynomial.map (Int.castRingHom ℚ) Φ).IsHomogeneous k := hΦ.map _
  have h := WittVector.WHomog.isWH_wittStructureRat p _ k hΦ' n
  rw [← map_wittStructureInt] at h
  refine h ?_
  rw [MvPolynomial.coeff_map]
  intro h0
  simp only [eq_intCast, Int.cast_eq_zero] at h0
  exact hd h0

end S_WittVector_isWeightedHomogeneous_wittStructureInt
end P2MW

-- merged from Theorems/Thm_WittVector_isWeightedHomogeneous_wittStructureInt.lean
section
universe v

theorem WittVector.isWeightedHomogeneous_wittStructureInt
    (p : ℕ) [Fact p.Prime] {idx : Type v} (Φ : MvPolynomial idx ℤ) (k : ℕ) (hΦ : Φ.IsHomogeneous k)
    (n : ℕ) :
    MvPolynomial.IsWeightedHomogeneous (fun bi : idx × ℕ => p ^ bi.2) (wittStructureInt p Φ n)
      (k * p ^ n) := by p2m_exact_reverting @_root_.P2MW.S_WittVector_isWeightedHomogeneous_wittStructureInt.solution

end
