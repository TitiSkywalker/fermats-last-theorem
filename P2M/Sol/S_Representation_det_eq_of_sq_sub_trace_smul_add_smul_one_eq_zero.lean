import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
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
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Finset.MulAntidiagonal
import Mathlib.Data.Finset.SMulAntidiagonal
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.PiTensorProduct.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.HahnSeries.Addition
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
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
import P2M.Util

namespace P2MW.S_Representation_det_eq_of_sq_sub_trace_smul_add_smul_one_eq_zero

set_option autoImplicit false
set_option maxHeartbeats 800000

namespace BLRFaceB

open Polynomial

variable {k : Type} [Field k]

theorem trace_mul_self_fin_two (A : Matrix (Fin 2) (Fin 2) k) :
    Matrix.trace (A * A) = Matrix.trace A ^ 2 - 2 * A.det := by
  simp only [Matrix.trace_fin_two, Matrix.det_fin_two, Matrix.mul_apply, Fin.sum_univ_two]
  ring

theorem poly_identity (t d t₂ : k) :
    (C (t ^ 2 - 2 * d - t₂) * X ^ 2 : k[X]) =
      (X ^ 4 - C t₂ * X ^ 2 + C (d ^ 2)) - (X ^ 2 - C t * X + C d) * (X ^ 2 + C t * X + C d) := by
  simp only [map_sub, map_mul, map_pow, map_ofNat]
  ring

variable {W : Type} [AddCommGroup W] [Module k W]

theorem smul_sq_eq_zero (x : Module.End k W) (t d t₂ : k)
    (h1 : x ^ 2 - t • x + d • (1 : Module.End k W) = 0)
    (h2 : (x ^ 2) ^ 2 - t₂ • x ^ 2 + (d ^ 2) • (1 : Module.End k W) = 0) :
    (t ^ 2 - 2 * d - t₂) • x ^ 2 = 0 := by
  have e1 : aeval x (X ^ 2 - C t * X + C d : k[X]) = 0 := by
    simp only [map_sub, map_add, map_mul, map_pow, aeval_X, aeval_C, Algebra.algebraMap_eq_smul_one,
      smul_mul_assoc, one_mul]
    exact h1
  have e2 : aeval x (X ^ 4 - C t₂ * X ^ 2 + C (d ^ 2) : k[X]) = 0 := by
    simp only [map_sub, map_add, map_mul, map_pow, aeval_X, aeval_C, Algebra.algebraMap_eq_smul_one,
      smul_mul_assoc, one_mul, _root_.smul_pow, one_pow]
    have : x ^ 4 = (x ^ 2) ^ 2 := by rw [← pow_mul]
    rw [this]
    exact h2
  have e3 : aeval x (C (t ^ 2 - 2 * d - t₂) * X ^ 2 : k[X]) = (t ^ 2 - 2 * d - t₂) • x ^ 2 := by
    simp only [map_mul, map_pow, aeval_X, aeval_C, Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul]
  rw [← e3, poly_identity, map_sub, map_mul, e1, e2, zero_mul, sub_zero]

theorem trace_mul_self_of_finrank_two {V : Type} [AddCommGroup V] [Module k V] [FiniteDimensional k V]
    (hV : Module.finrank k V = 2) (f : Module.End k V) :
    LinearMap.trace k V (f * f) = LinearMap.trace k V f ^ 2 - 2 * LinearMap.det f := by
  let b : Module.Basis (Fin 2) k V := Module.finBasisOfFinrankEq k V hV
  rw [LinearMap.trace_eq_matrix_trace k b, LinearMap.trace_eq_matrix_trace k b, LinearMap.toMatrix_mul,
    ← LinearMap.det_toMatrix b, trace_mul_self_fin_two]

end BLRFaceB

theorem solution
    {k : Type} [Field k] (h2 : (2 : k) ≠ 0) {G : Type} [Group G]
    {V : Type} [AddCommGroup V] [Module k V] [FiniteDimensional k V] (hV : Module.finrank k V = 2)
    (ρV : G →* Module.End k V)
    {M : Type} [AddCommGroup M] [Module k M] [Nontrivial M]
    (ρM : G →* Module.End k M) (d : G →* kˣ)
    (hrel : ∀ g : G,
      ρM g * ρM g - (LinearMap.trace k V (ρV g)) • ρM g + ((d g : kˣ) : k) • (1 : Module.End k M) = 0) :
    ∀ g : G, LinearMap.det (ρV g) = d g := by
  intro g
  set x := ρM g with hx
  set t := LinearMap.trace k V (ρV g) with ht
  set dd : k := ((d g : kˣ) : k) with hdd
  have h1 : x ^ 2 - t • x + dd • (1 : Module.End k M) = 0 := by rw [sq]; exact hrel g
  have hgg : ρM (g * g) = x ^ 2 := by rw [map_mul, sq]
  have hdgg : ((d (g * g) : kˣ) : k) = dd ^ 2 := by rw [map_mul, Units.val_mul, sq]
  have h2' := hrel (g * g)
  rw [hgg, hdgg, ← sq] at h2'
  have hs := BLRFaceB.smul_sq_eq_zero x t dd (LinearMap.trace k V (ρV (g * g))) h1 h2'

  have hx2 : x ^ 2 ≠ 0 := by
    intro h0
    obtain ⟨w, hw⟩ := exists_ne (0 : M)
    apply hw
    have hinv : ρM g⁻¹ * ρM g = 1 := by rw [← map_mul, inv_mul_cancel, map_one]
    have : (ρM g⁻¹ * ρM g⁻¹ * (x ^ 2)) w = w := by
      rw [sq, hx, ← mul_assoc, mul_assoc (ρM g⁻¹), hinv, mul_one, hinv, Module.End.one_apply]
    rw [← this, h0, mul_zero, LinearMap.zero_apply]
  have hscalar : t ^ 2 - 2 * dd - LinearMap.trace k V (ρV (g * g)) = 0 := by
    rcases smul_eq_zero.mp hs with h | h
    · exact h
    · exact absurd h hx2
  rw [map_mul, BLRFaceB.trace_mul_self_of_finrank_two hV] at hscalar
  have : (2 : k) * dd = 2 * LinearMap.det (ρV g) := by linear_combination -hscalar
  exact (mul_left_cancel₀ h2 this).symm

end S_Representation_det_eq_of_sq_sub_trace_smul_add_smul_one_eq_zero
end P2MW

-- merged from Theorems/Thm_Representation_det_eq_of_sq_sub_trace_smul_add_smul_one_eq_zero.lean
section
set_option autoImplicit false

theorem Representation.det_eq_of_sq_sub_trace_smul_add_smul_one_eq_zero
    {k : Type} [Field k] (h2 : (2 : k) ≠ 0) {G : Type} [Group G]
    {V : Type} [AddCommGroup V] [Module k V] [FiniteDimensional k V] (hV : Module.finrank k V = 2)
    (ρV : G →* Module.End k V)
    {M : Type} [AddCommGroup M] [Module k M] [Nontrivial M]
    (ρM : G →* Module.End k M) (d : G →* kˣ)
    (hrel : ∀ g : G,
      ρM g * ρM g - (LinearMap.trace k V (ρV g)) • ρM g + ((d g : kˣ) : k) • (1 : Module.End k M) = 0) :
    ∀ g : G, LinearMap.det (ρV g) = d g := by p2m_exact_reverting @_root_.P2MW.S_Representation_det_eq_of_sq_sub_trace_smul_add_smul_one_eq_zero.solution

end
