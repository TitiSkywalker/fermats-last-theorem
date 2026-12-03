import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Div
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.Fourier.FourierTransform
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Limits.Sifted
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
import Mathlib.Data.Finsupp.MonomialOrder
import Mathlib.Data.NNRat.BigOperators
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Order.LowerUpperTopology
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup
import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps
import Mathlib.AlgebraicTopology.FundamentalGroupoid.PUnit
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Complex.Circle
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.Fourier.Notation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Filtered
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Limits.Preserves.FunctorCategory
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.Closed.Types
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.ExternalProduct.Basic
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Limits.Preserves
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.CategoryTheory.Products.Associator
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Finsupp.WellFounded
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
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
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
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
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Homotopy.Contractible
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_MeasureTheory_sum_norm_sq_integral_mul_conj_le_integral_norm_sq_of_orthonormal

set_option autoImplicit false

open MeasureTheory
open scoped ComplexConjugate

theorem solution
    {X : Type*} [MeasurableSpace X] (μ : Measure X) {n : ℕ} (e : Fin n → X → ℂ)
    (hint : ∀ i j, Integrable (fun x => e i x * conj (e j x)) μ)
    (hon : ∀ i j, ∫ x, e i x * conj (e j x) ∂μ = if i = j then 1 else 0)
    (w : X → ℂ) (hw : Integrable (fun x => ‖w x‖ ^ 2) μ)
    (hwe : ∀ j, Integrable (fun x => w x * conj (e j x)) μ) :
    ∑ j, ‖∫ x, w x * conj (e j x) ∂μ‖ ^ 2 ≤ ∫ x, ‖w x‖ ^ 2 ∂μ := by
  classical

  set a : Fin n → ℂ := fun j => ∫ x, w x * conj (e j x) ∂μ with ha
  set s : X → ℂ := fun x => ∑ j, a j * e j x with hs

  have hI1 : Integrable (fun x => ((‖w x‖ ^ 2 : ℝ) : ℂ)) μ := hw.ofReal
  have hI2 : ∀ j, Integrable (fun x => conj (a j) * (w x * conj (e j x))) μ := fun j => (hwe j).const_mul _
  have hIc : ∀ j, Integrable (fun x => conj (w x * conj (e j x))) μ := fun j => by
    have := Complex.conjCLE.toContinuousLinearMap.integrable_comp (hwe j)
    simpa using this
  have hI3 : ∀ j, Integrable (fun x => a j * conj (w x * conj (e j x))) μ := fun j => (hIc j).const_mul _
  have hI4 : ∀ i j, Integrable (fun x => a i * conj (a j) * (e i x * conj (e j x))) μ :=
    fun i j => (hint i j).const_mul _
  have hS1 : Integrable (fun x => ∑ j, conj (a j) * (w x * conj (e j x))) μ :=
    integrable_finsetSum _ fun j _ => hI2 j
  have hS2 : Integrable (fun x => ∑ j, a j * conj (w x * conj (e j x))) μ :=
    integrable_finsetSum _ fun j _ => hI3 j
  have hS3 : Integrable (fun x => ∑ i, ∑ j, a i * conj (a j) * (e i x * conj (e j x))) μ :=
    integrable_finsetSum _ fun i _ => integrable_finsetSum _ fun j _ => hI4 i j

  have hsq : ∀ z : ℂ, ((‖z‖ ^ 2 : ℝ) : ℂ) = z * conj z := fun z => by
    rw [Complex.mul_conj, Complex.normSq_eq_norm_sq]
  have hexp : ∀ x, ((‖w x - s x‖ ^ 2 : ℝ) : ℂ) =
      ((‖w x‖ ^ 2 : ℝ) : ℂ) - (∑ j, conj (a j) * (w x * conj (e j x)))
        - (∑ j, a j * conj (w x * conj (e j x)))
        + ∑ i, ∑ j, a i * conj (a j) * (e i x * conj (e j x)) := by
    intro x
    have h1 : w x * conj (s x) = ∑ j, conj (a j) * (w x * conj (e j x)) := by
      simp only [hs, map_sum, map_mul, Finset.mul_sum]
      refine Finset.sum_congr rfl fun j _ => ?_
      ring
    have h2 : s x * conj (w x) = ∑ j, a j * conj (w x * conj (e j x)) := by
      simp only [hs, map_mul, Complex.conj_conj, Finset.sum_mul]
      refine Finset.sum_congr rfl fun j _ => ?_
      ring
    have h3 : s x * conj (s x) = ∑ i, ∑ j, a i * conj (a j) * (e i x * conj (e j x)) := by
      simp only [hs, map_sum, map_mul, Finset.sum_mul_sum]
      refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
      ring
    rw [hsq, hsq, ← h1, ← h2, ← h3, map_sub]
    ring

  have hint_exp : ∫ x, ((‖w x - s x‖ ^ 2 : ℝ) : ℂ) ∂μ =
      ((∫ x, ‖w x‖ ^ 2 ∂μ : ℝ) : ℂ) - ∑ j, a j * conj (a j) := by
    have hE : (fun x => ((‖w x - s x‖ ^ 2 : ℝ) : ℂ)) = fun x =>
        ((‖w x‖ ^ 2 : ℝ) : ℂ) - (∑ j, conj (a j) * (w x * conj (e j x)))
          - (∑ j, a j * conj (w x * conj (e j x)))
          + ∑ i, ∑ j, a i * conj (a j) * (e i x * conj (e j x)) := funext hexp
    have hA : Integrable (fun x => ((‖w x‖ ^ 2 : ℝ) : ℂ) - (∑ j, conj (a j) * (w x * conj (e j x)))
        - (∑ j, a j * conj (w x * conj (e j x)))) μ := (hI1.sub hS1).sub hS2
    have hB : Integrable (fun x => ((‖w x‖ ^ 2 : ℝ) : ℂ) - (∑ j, conj (a j) * (w x * conj (e j x)))) μ :=
      hI1.sub hS1
    have h0 : ∫ x, ((‖w x‖ ^ 2 : ℝ) : ℂ) ∂μ = ((∫ x, ‖w x‖ ^ 2 ∂μ : ℝ) : ℂ) := integral_ofReal
    rw [hE, integral_add hA hS3, integral_sub hB hS2, integral_sub hI1 hS1,
      h0, integral_finsetSum _ (fun j _ => hI2 j), integral_finsetSum _ (fun j _ => hI3 j),
      integral_finsetSum _ (fun i _ => integrable_finsetSum _ fun j _ => hI4 i j)]
    have e1 : ∀ j, ∫ x, conj (a j) * (w x * conj (e j x)) ∂μ = conj (a j) * a j := fun j => by
      rw [integral_const_mul]
    have e2 : ∀ j, ∫ x, a j * conj (w x * conj (e j x)) ∂μ = a j * conj (a j) := fun j => by
      rw [integral_const_mul, integral_conj]
    have e3 : ∀ i, ∫ x, ∑ j, a i * conj (a j) * (e i x * conj (e j x)) ∂μ = a i * conj (a i) := fun i => by
      rw [integral_finsetSum _ (fun j _ => hI4 i j)]
      have : ∀ j, ∫ x, a i * conj (a j) * (e i x * conj (e j x)) ∂μ =
          if i = j then a i * conj (a i) else 0 := fun j => by
        rw [integral_const_mul, hon]
        split_ifs with h
        · subst h; ring
        · ring
      rw [Finset.sum_congr rfl fun j _ => this j, Finset.sum_ite_eq]
      simp
    simp only [e1, e2, e3]
    have : ∑ j, conj (a j) * a j = ∑ j, a j * conj (a j) := Finset.sum_congr rfl fun j _ => mul_comm _ _
    rw [this]
    ring

  have hpos : 0 ≤ ∫ x, ‖w x - s x‖ ^ 2 ∂μ := integral_nonneg fun x => by positivity
  have hkey : ((∫ x, ‖w x‖ ^ 2 ∂μ : ℝ) : ℂ) - ∑ j, a j * conj (a j) = ((∫ x, ‖w x - s x‖ ^ 2 ∂μ : ℝ) : ℂ) := by
    rw [← hint_exp]
    exact integral_ofReal
  have hnorm : ∀ j, a j * conj (a j) = ((‖a j‖ ^ 2 : ℝ) : ℂ) := fun j => (hsq (a j)).symm
  simp only [hnorm] at hkey
  have hreal : (∫ x, ‖w x‖ ^ 2 ∂μ) - ∑ j, ‖a j‖ ^ 2 = ∫ x, ‖w x - s x‖ ^ 2 ∂μ := by
    have := hkey
    push_cast at this
    exact_mod_cast this
  have : ∑ j, ‖a j‖ ^ 2 ≤ ∫ x, ‖w x‖ ^ 2 ∂μ := by linarith
  simpa only [ha] using this

end S_MeasureTheory_sum_norm_sq_integral_mul_conj_le_integral_norm_sq_of_orthonormal
end P2MW

-- merged from Theorems/Thm_MeasureTheory_sum_norm_sq_integral_mul_conj_le_integral_norm_sq_of_orthonormal.lean
section
set_option autoImplicit false

open MeasureTheory
open scoped ComplexConjugate

theorem MeasureTheory.sum_norm_sq_integral_mul_conj_le_integral_norm_sq_of_orthonormal
    {X : Type*} [MeasurableSpace X] (μ : Measure X) {n : ℕ} (e : Fin n → X → ℂ)
    (hint : ∀ i j, Integrable (fun x => e i x * conj (e j x)) μ)
    (hon : ∀ i j, ∫ x, e i x * conj (e j x) ∂μ = if i = j then 1 else 0)
    (w : X → ℂ) (hw : Integrable (fun x => ‖w x‖ ^ 2) μ)
    (hwe : ∀ j, Integrable (fun x => w x * conj (e j x)) μ) :
    ∑ j, ‖∫ x, w x * conj (e j x) ∂μ‖ ^ 2 ≤ ∫ x, ‖w x‖ ^ 2 ∂μ := by p2m_exact_reverting @_root_.P2MW.S_MeasureTheory_sum_norm_sq_integral_mul_conj_le_integral_norm_sq_of_orthonormal.solution

end
