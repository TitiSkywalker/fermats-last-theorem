import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.Lemmas
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Tactic.ReduceModChar
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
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
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Nat.PSub
import Mathlib.Data.Nat.Size
import Mathlib.Data.Num.Bitwise
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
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
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Polynomial_mem_range_aeval_of_isCoprime_of_pow_mul_eq
set_option autoImplicit false
set_option synthInstance.maxHeartbeats 1600000

theorem solution
    {F A : Type*} [Field F] [CommRing A] [IsDomain A] [Algebra F A]
    (x : A) (hx : Transcendental F x) {f g : Polynomial F} (hfg : IsCoprime f g) (z : A) (m n : ℕ)
    (P Q : Polynomial F) (hf : Polynomial.aeval x f ^ m * z = Polynomial.aeval x P)
    (hg : Polynomial.aeval x g ^ n * z = Polynomial.aeval x Q) :
    z ∈ (Polynomial.aeval (R := F) x).range := by
  have hinj : Function.Injective (Polynomial.aeval (R := F) x) := transcendental_iff_injective.mp hx

  have key : P * g ^ n = Q * f ^ m := by
    apply hinj
    rw [map_mul, map_pow, map_mul, map_pow, ← hf, ← hg]
    ring
  have hdvd : f ^ m ∣ P := by
    have hcop : IsCoprime (f ^ m) (g ^ n) := hfg.pow
    exact hcop.dvd_of_dvd_mul_right ⟨Q, by rw [key]; ring⟩
  obtain ⟨P', hP'⟩ := hdvd
  by_cases h0 : Polynomial.aeval x f ^ m = 0
  ·
    have hfm : f ^ m = 0 := hinj (by rw [map_pow, h0, map_zero])
    have hf0 : f = 0 := pow_eq_zero_iff (n := m) (by rintro rfl; rw [pow_zero] at hfm; exact one_ne_zero hfm) |>.mp hfm
    rw [hf0, isCoprime_zero_left] at hfg
    obtain ⟨c, hc, hcg⟩ := Polynomial.isUnit_iff.mp hfg
    have hgn : Polynomial.aeval x g ^ n = algebraMap F A (c ^ n) := by
      rw [← hcg, Polynomial.aeval_C, map_pow]
    rw [hgn] at hg
    have hcn : c ^ n ≠ 0 := pow_ne_zero _ hc.ne_zero
    refine ⟨Polynomial.C (c ^ n)⁻¹ * Q, ?_⟩
    show Polynomial.aeval x (Polynomial.C (c ^ n)⁻¹ * Q) = z
    rw [map_mul, Polynomial.aeval_C, ← hg, ← mul_assoc, ← map_mul, inv_mul_cancel₀ hcn, map_one, one_mul]
  · refine ⟨P', ?_⟩
    show Polynomial.aeval x P' = z
    apply mul_left_cancel₀ h0
    rw [hf, hP', map_mul, map_pow]

end S_Polynomial_mem_range_aeval_of_isCoprime_of_pow_mul_eq
end P2MW

-- merged from Theorems/Thm_Polynomial_mem_range_aeval_of_isCoprime_of_pow_mul_eq.lean
section
set_option synthInstance.maxHeartbeats 400000
set_option autoImplicit false

theorem Polynomial.mem_range_aeval_of_isCoprime_of_pow_mul_eq
    {F A : Type*} [Field F] [CommRing A] [IsDomain A] [Algebra F A]
    (x : A) (hx : Transcendental F x) {f g : Polynomial F} (hfg : IsCoprime f g) (z : A) (m n : ℕ)
    (P Q : Polynomial F) (hf : Polynomial.aeval x f ^ m * z = Polynomial.aeval x P)
    (hg : Polynomial.aeval x g ^ n * z = Polynomial.aeval x Q) :
    z ∈ (Polynomial.aeval (R := F) x).range := by p2m_exact_reverting @_root_.P2MW.S_Polynomial_mem_range_aeval_of_isCoprime_of_pow_mul_eq.solution

end
