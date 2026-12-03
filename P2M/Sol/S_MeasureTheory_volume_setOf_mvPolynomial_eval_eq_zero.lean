import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Archimedean.Real.Hom
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Countable
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.Primrec.List
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Category.MeasCat
import Mathlib.MeasureTheory.Integral.Pi
import Mathlib.ModelTheory.ElementaryMaps
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Grade
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Topology.Algebra.MvPolynomial
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Nonarchimedean.TotallyDisconnected
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Connected.Separation
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.MetricSpace.Ultra.TotallySeparated
import Mathlib.Topology.Order.Priestley
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Separation.Lemmas
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Archimedean.Hom
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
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
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Computability.Primrec.Basic
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.ModelTheory.Substructures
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
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Order.LowerUpperTopology
import Mathlib.Topology.Separation.CompletelyRegular
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_MeasureTheory_volume_setOf_mvPolynomial_eval_eq_zero

set_option autoImplicit false

open MeasureTheory

namespace NullsetMvPolynomialSol

open MvPolynomial

theorem measurableSet_zeroSet {n : ℕ} (p : MvPolynomial (Fin n) ℝ) :
    MeasurableSet {x : Fin n → ℝ | MvPolynomial.eval x p = 0} :=
  (isClosed_eq (MvPolynomial.continuous_eval p) continuous_const).measurableSet

theorem volume_setOf_polynomial_eval_eq_zero (P : Polynomial ℝ) (hP : P ≠ 0) :
    volume {a : ℝ | Polynomial.eval a P = 0} = 0 :=
  (Polynomial.finite_setOf_isRoot hP).measure_zero volume

theorem main : ∀ (n : ℕ) (p : MvPolynomial (Fin n) ℝ), p ≠ 0 →
    volume {x : Fin n → ℝ | MvPolynomial.eval x p = 0} = 0
  | 0, p, hp => by
    have hset : {x : Fin 0 → ℝ | MvPolynomial.eval x p = 0} = ∅ := by
      ext x
      simp only [Set.mem_setOf_eq, Set.mem_empty_iff_false, iff_false]
      rw [p.eq_C_of_isEmpty] at hp ⊢
      simpa [C_ne_zero] using hp
    rw [hset, measure_empty]
  | n + 1, p, hp => by

    set P : Polynomial (MvPolynomial (Fin n) ℝ) := finSuccEquiv ℝ n p with hPdef
    have hP0 : P ≠ 0 := EmbeddingLike.map_ne_zero_iff.2 hp
    set q : MvPolynomial (Fin n) ℝ := P.leadingCoeff with hqdef
    have hq0 : q ≠ 0 := by simpa [q] using hP0

    have ih : volume {y : Fin n → ℝ | MvPolynomial.eval y q = 0} = 0 := main n q hq0

    let e := MeasurableEquiv.piFinSuccAbove (fun _ : Fin (n + 1) => ℝ) 0
    have he : MeasurePreserving e volume volume :=
      volume_preserving_piFinSuccAbove (fun _ : Fin (n + 1) => ℝ) 0
    set S : Set (Fin (n + 1) → ℝ) := {x | MvPolynomial.eval x p = 0} with hSdef
    have hS : MeasurableSet S := measurableSet_zeroSet p
    set T : Set (ℝ × (Fin n → ℝ)) := e.symm ⁻¹' S with hTdef
    have hT : MeasurableSet T := hS.preimage e.symm.measurable
    have hST : S = e ⁻¹' T := by
      ext x
      simp [T, Set.mem_preimage, e.symm_apply_apply]
    have hsymm : ∀ (a : ℝ) (y : Fin n → ℝ), e.symm (a, y) = Fin.cons a y := by
      intro a y
      simp [e, MeasurableEquiv.piFinSuccAbove_symm_apply, Fin.insertNthEquiv,
        Fin.insertNth_zero']
    rw [hST, he.measure_preimage hT.nullMeasurableSet, Measure.volume_eq_prod,
      Measure.prod_apply_symm hT]

    have hae : (fun y : Fin n → ℝ => volume ((fun a : ℝ => (a, y)) ⁻¹' T)) =ᵐ[volume]
        fun _ => 0 := by
      have hq_ae : ∀ᵐ y : Fin n → ℝ ∂volume, y ∉ {y : Fin n → ℝ | MvPolynomial.eval y q = 0} :=
        measure_eq_zero_iff_ae_notMem.1 ih
      filter_upwards [hq_ae] with y hy
      replace hy : ¬ MvPolynomial.eval y q = 0 := hy

      set Q : Polynomial ℝ := Polynomial.map (MvPolynomial.eval y) P with hQdef
      have hQ0 : Q ≠ 0 := by
        intro hQ
        apply hy
        have h1 : Q.coeff P.natDegree = MvPolynomial.eval y q := by
          rw [hQdef, Polynomial.coeff_map, Polynomial.coeff_natDegree]
        rw [← h1, hQ, Polynomial.coeff_zero]
      have hslice : (fun a : ℝ => (a, y)) ⁻¹' T = {a : ℝ | Polynomial.eval a Q = 0} := by
        ext a
        simp only [Set.mem_preimage, T, S, Set.mem_setOf_eq, hsymm a y]
        rw [MvPolynomial.eval_eq_eval_mv_eval']
      rw [hslice]
      exact volume_setOf_polynomial_eval_eq_zero Q hQ0
    rw [lintegral_congr_ae hae, lintegral_zero]

end NullsetMvPolynomialSol

theorem solution
    {n : ℕ} (p : MvPolynomial (Fin n) ℝ) (hp : p ≠ 0) :
    volume {x : Fin n → ℝ | MvPolynomial.eval x p = 0} = 0 :=
  NullsetMvPolynomialSol.main n p hp

end S_MeasureTheory_volume_setOf_mvPolynomial_eval_eq_zero
end P2MW

-- merged from Theorems/Thm_MeasureTheory_volume_setOf_mvPolynomial_eval_eq_zero.lean
section
set_option autoImplicit false

open MeasureTheory

theorem MeasureTheory.volume_setOf_mvPolynomial_eval_eq_zero
    {n : ℕ} (p : MvPolynomial (Fin n) ℝ) (hp : p ≠ 0) :
    volume {x : Fin n → ℝ | MvPolynomial.eval x p = 0} = 0 := by p2m_exact_reverting @_root_.P2MW.S_MeasureTheory_volume_setOf_mvPolynomial_eval_eq_zero.solution

end
