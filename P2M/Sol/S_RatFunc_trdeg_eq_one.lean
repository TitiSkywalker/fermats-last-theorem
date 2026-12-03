import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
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
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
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
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_RatFunc_trdeg_eq_one

set_option autoImplicit false

open Polynomial

namespace E87HL

universe u

variable (K : Type u) [Field K]

theorem isAlgebraic_adjoin_X :
    Algebra.IsAlgebraic (Algebra.adjoin K ({(RatFunc.X : RatFunc K)} : Set (RatFunc K))) (RatFunc K) := by
  classical
  set A := Algebra.adjoin K ({(RatFunc.X : RatFunc K)} : Set (RatFunc K)) with hA

  have hmem : ∀ q : K[X], algebraMap K[X] (RatFunc K) q ∈ A := by
    intro q
    have : algebraMap K[X] (RatFunc K) q = Polynomial.aeval (RatFunc.X : RatFunc K) q := by
      rw [RatFunc.aeval_X_left_eq_algebraMap]
    rw [this, hA, Algebra.adjoin_singleton_eq_range_aeval]
    exact ⟨q, rfl⟩
  refine ⟨fun f => ?_⟩

  let d : A := ⟨algebraMap K[X] (RatFunc K) f.denom, hmem _⟩
  let n : A := ⟨algebraMap K[X] (RatFunc K) f.num, hmem _⟩
  have hd : (d : RatFunc K) ≠ 0 := by
    simp only [d, ne_eq, map_eq_zero_iff _ (IsFractionRing.injective K[X] (RatFunc K))]
    exact RatFunc.denom_ne_zero f
  have hd' : d ≠ 0 := fun h => hd (by rw [h]; rfl)
  refine ⟨Polynomial.C d * Polynomial.X - Polynomial.C n, ?_, ?_⟩
  · intro h
    have := congrArg (fun P => P.coeff 1) h
    simp [Polynomial.coeff_C, hd'] at this
  · rw [map_sub, map_mul, Polynomial.aeval_C, Polynomial.aeval_X, Polynomial.aeval_C]
    change (d : RatFunc K) * f - (n : RatFunc K) = 0
    rw [sub_eq_zero, mul_comm]
    exact ((div_eq_iff hd).mp (RatFunc.num_div_denom f)).symm

theorem trdeg_ratFunc_eq_one : Algebra.trdeg K (RatFunc K) = 1 := by
  apply le_antisymm
  · haveI := isAlgebraic_adjoin_X K
    have h := Algebra.IsAlgebraic.trdeg_le_cardinalMk K ({(RatFunc.X : RatFunc K)} : Set (RatFunc K))
    simpa using h
  · exact Cardinal.one_le_iff_pos.mpr (trdeg_pos (R := K) (A := RatFunc K))

end E87HL

universe u

theorem solution (K : Type u) [Field K] : Algebra.trdeg K (RatFunc K) = 1 := E87HL.trdeg_ratFunc_eq_one K

end S_RatFunc_trdeg_eq_one
end P2MW

-- merged from Theorems/Thm_RatFunc_trdeg_eq_one.lean
section
universe u

theorem RatFunc.trdeg_eq_one (K : Type u) [Field K] : Algebra.trdeg K (RatFunc K) = 1 := by p2m_exact_reverting @_root_.P2MW.S_RatFunc_trdeg_eq_one.solution

end
