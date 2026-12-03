import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Unbundled.AlgebraNorm
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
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
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PowerSeries.Ideal
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ENatToNat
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
import Mathlib.Topology.Sheaves.Presheaf
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Unbundled.RingSeminorm
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Adjunction.Unique
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.Functor.KanExtension.Adjunction
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Filtered
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.MarkovCategory.Basic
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
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.PerfectPairing.Basic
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
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Noetherian.OfPrime
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.RingTheory.PowerSeries.Trunc
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.UniqueFactorizationDomain.Kaplansky
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.TopCat.Opens
import Mathlib.Topology.Sheaves.Init
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_PowerSeries_prime_X_sq_sub_C_X_mul_X_add_C_C

open Polynomial

set_option autoImplicit false

theorem k3prime_aux
    {D : Type*} [CommRing D] [IsDomain D]
    {c : D} (hc0 : c ≠ 0) (hcu : ¬IsUnit c) :
    Irreducible (Polynomial.X ^ 2 - Polynomial.C (PowerSeries.X : PowerSeries D) * Polynomial.X +
      Polynomial.C (PowerSeries.C c) : Polynomial (PowerSeries D)) := by
  set f : Polynomial (PowerSeries D) := Polynomial.X ^ 2 -
      Polynomial.C (PowerSeries.X : PowerSeries D) * Polynomial.X + Polynomial.C (PowerSeries.C c) with hf
  have hf' : f = Polynomial.X ^ 2 + Polynomial.C (-(PowerSeries.X : PowerSeries D)) * Polynomial.X +
      Polynomial.C (PowerSeries.C c) := by
    rw [hf, Polynomial.C_neg]; ring
  have hdeg : f.natDegree = 2 := by
    rw [hf']; compute_degree!
  have hmonic : f.Monic := by
    rw [hf']; monicity!
  by_contra hirr
  obtain ⟨c₁, c₂, h0, h1⟩ := (hmonic.not_irreducible_iff_exists_add_mul_eq_coeff hdeg).mp hirr
  have hc0' : f.coeff 0 = PowerSeries.C c := by
    rw [hf']; simp
  have hc1' : f.coeff 1 = -(PowerSeries.X : PowerSeries D) := by
    rw [hf']; simp
  rw [hc0'] at h0
  rw [hc1'] at h1
  have a0 := congrArg (PowerSeries.coeff 0) h0
  have a1 := congrArg (PowerSeries.coeff 1) h0
  have a2 := congrArg (PowerSeries.coeff 2) h0
  have b0 := congrArg (PowerSeries.coeff 0) h1
  have b1 := congrArg (PowerSeries.coeff 1) h1
  have b2 := congrArg (PowerSeries.coeff 2) h1
  simp only [PowerSeries.coeff_mul, Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk,
    Finset.sum_range_succ, Finset.sum_range_zero, zero_add, map_add, map_neg, PowerSeries.coeff_C,
    PowerSeries.coeff_X, if_true] at a0 a1 a2 b0 b1 b2
  norm_num at a0 a1 a2 b0 b1 b2
  set x0 := PowerSeries.constantCoeff c₁ with hx0def
  set x1 := PowerSeries.coeff 1 c₁
  set x2 := PowerSeries.coeff 2 c₁
  set y0 := PowerSeries.constantCoeff c₂ with hy0def
  set y1 := PowerSeries.coeff 1 c₂
  set y2 := PowerSeries.coeff 2 c₂
  have hx0 : x0 ≠ 0 := by
    intro h; apply hc0; rw [a0, h, zero_mul]
  have hy0 : y0 = -x0 := by linear_combination (-1 : D) * b0
  have h21 : 1 + 2 * x1 = 0 := by
    have : x0 * (1 + 2 * x1) = 0 := by
      linear_combination a1 - x0 * b1 + x1 * hy0
    rcases mul_eq_zero.mp this with h | h
    · exact absurd h hx0
    · exact h
  have h8 : x0 * (8 * x2) = 1 := by
    linear_combination (4 : D) * a2 - (4 * x0) * b2 + (4 * x2) * hy0 - (4 * x1) * b1 - (2 * x1 + 1) * h21
  have hu : IsUnit x0 := IsUnit.of_mul_eq_one (8 * x2) h8
  apply hcu
  rw [a0, hy0]
  exact hu.mul hu.neg

theorem solution
    {D : Type*} [CommRing D] [IsDomain D] [IsPrincipalIdealRing D]
    {c : D} (hc0 : c ≠ 0) (hcu : ¬IsUnit c) :
    Prime (Polynomial.X ^ 2 - Polynomial.C (PowerSeries.X : PowerSeries D) * Polynomial.X +
      Polynomial.C (PowerSeries.C c) : Polynomial (PowerSeries D)) := by
  haveI : UniqueFactorizationMonoid (PowerSeries D) := inferInstance
  haveI : UniqueFactorizationMonoid (Polynomial (PowerSeries D)) := inferInstance
  exact UniqueFactorizationMonoid.irreducible_iff_prime.mp (k3prime_aux hc0 hcu)

end S_PowerSeries_prime_X_sq_sub_C_X_mul_X_add_C_C
end P2MW

-- merged from Theorems/Thm_PowerSeries_prime_X_sq_sub_C_X_mul_X_add_C_C.lean
section
theorem PowerSeries.prime_X_sq_sub_C_X_mul_X_add_C_C
    {D : Type*} [CommRing D] [IsDomain D] [IsPrincipalIdealRing D]
    {c : D} (hc0 : c ≠ 0) (hcu : ¬IsUnit c) :
    Prime (Polynomial.X ^ 2 - Polynomial.C (PowerSeries.X : PowerSeries D) * Polynomial.X +
      Polynomial.C (PowerSeries.C c) : Polynomial (PowerSeries D)) := by p2m_exact_reverting @_root_.P2MW.S_PowerSeries_prime_X_sq_sub_C_X_mul_X_add_C_C.solution

end
