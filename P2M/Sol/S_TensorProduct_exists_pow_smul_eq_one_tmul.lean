import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Homology.HomotopyCategory.HomComplex
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.HopfAlgebra.Basic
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
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Filtered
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
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Quotient
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_TensorProduct_exists_pow_smul_eq_one_tmul

open scoped TensorProduct

namespace FixlFacesD

theorem exists_padicInt_coe_eq_pow_mul (q : ℕ) [Fact q.Prime] (a : ℚ_[q]) :
    ∃ (k : ℕ) (z : ℤ_[q]), (z : ℚ_[q]) = (q : ℚ_[q]) ^ k * a := by
  by_cases ha : a = 0
  · exact ⟨0, 0, by simp [ha]⟩
  have hq1 : (1 : ℝ) ≤ q := by exact_mod_cast (Fact.out : q.Prime).one_lt.le
  have hq0 : (q : ℝ) ≠ 0 := by positivity
  refine ⟨(-a.valuation).toNat, ⟨(q : ℚ_[q]) ^ (-a.valuation).toNat * a, ?_⟩, rfl⟩
  rw [norm_mul, Padic.norm_p_pow, Padic.norm_eq_zpow_neg_valuation ha, ← zpow_add₀ hq0]
  refine zpow_le_one_of_nonpos₀ hq1 ?_
  have := Int.self_le_toNat (-a.valuation)
  omega

theorem coe_tmul (q : ℕ) [Fact q.Prime] (T : Type) [AddCommGroup T] [Module ℤ_[q] T]
    (z : ℤ_[q]) (t : T) : (z : ℚ_[q]) ⊗ₜ[ℤ_[q]] t = (1 : ℚ_[q]) ⊗ₜ[ℤ_[q]] (z • t) := by
  rw [← TensorProduct.smul_tmul, Algebra.smul_def, mul_one]
  rfl

end FixlFacesD

open FixlFacesD in

theorem solution (q : ℕ) [Fact q.Prime]
    (T : Type) [AddCommGroup T] [Module ℤ_[q] T] (w : ℚ_[q] ⊗[ℤ_[q]] T) :
    ∃ (k : ℕ) (t : T), ((q : ℚ_[q]) ^ k) • w = (1 : ℚ_[q]) ⊗ₜ[ℤ_[q]] t := by
  induction w using TensorProduct.induction_on with
  | zero => exact ⟨0, 0, by simp⟩
  | tmul a t =>
    obtain ⟨k, z, hz⟩ := exists_padicInt_coe_eq_pow_mul q a
    refine ⟨k, z • t, ?_⟩
    rw [TensorProduct.smul_tmul', smul_eq_mul, ← hz, coe_tmul]
  | add x y hx hy =>
    obtain ⟨k, t, ht⟩ := hx
    obtain ⟨l, s, hs⟩ := hy
    refine ⟨k + l, ((q : ℤ_[q]) ^ l) • t + ((q : ℤ_[q]) ^ k) • s, ?_⟩
    rw [smul_add, pow_add, mul_comm ((q : ℚ_[q]) ^ k), mul_smul, ht, mul_comm, mul_smul, hs,
      TensorProduct.tmul_add, ← coe_tmul, ← coe_tmul, TensorProduct.smul_tmul',
      TensorProduct.smul_tmul', smul_eq_mul, mul_one, smul_eq_mul, mul_one]
    push_cast
    rfl

end S_TensorProduct_exists_pow_smul_eq_one_tmul
end P2MW

-- merged from Theorems/Thm_TensorProduct_exists_pow_smul_eq_one_tmul.lean
section
open scoped TensorProduct

theorem TensorProduct.exists_pow_smul_eq_one_tmul (q : ℕ) [Fact q.Prime]
    (T : Type) [AddCommGroup T] [Module ℤ_[q] T] (w : ℚ_[q] ⊗[ℤ_[q]] T) :
    ∃ (k : ℕ) (t : T), ((q : ℚ_[q]) ^ k) • w = (1 : ℚ_[q]) ⊗ₜ[ℤ_[q]] t := by p2m_exact_reverting @_root_.P2MW.S_TensorProduct_exists_pow_smul_eq_one_tmul.solution

end
