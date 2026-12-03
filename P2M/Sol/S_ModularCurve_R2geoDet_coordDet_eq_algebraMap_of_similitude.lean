import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quandle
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
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.Finsupp.Pointwise
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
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
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_ModularCurve_R2geoDet_coordDet_eq_algebraMap_of_similitude

set_option autoImplicit false

noncomputable section

theorem solution
    (K : Type) [Field K] [CharZero K]
    (A : Type) [CommRing A] [Algebra K A]
    (V : Type) [AddCommGroup V] [Module K V] [Module A V] [IsScalarTower K A V]
    (b : Module.Basis (Fin 2) A V)
    (B : V →ₗ[K] V →ₗ[K] K)
    (hbal : ∀ (a : A) (v w : V), B (a • v) w = B v (a • w))
    (halt : ∀ v : V, B v v = 0)
    (hnd : ∀ v : V, (∀ w : V, B v w = 0) → v = 0)
    (f : V →ₗ[K] V) (hfA : ∀ (a : A) (v : V), f (a • v) = a • f v)
    (c : K) (hsim : ∀ v w : V, B (f v) (f w) = c • B v w) :
    (b.repr (f (b 0))) 0 * (b.repr (f (b 1))) 1
      - (b.repr (f (b 1))) 0 * (b.repr (f (b 0))) 1
    = algebraMap K A c := by
  have h2K : (2 : K) ≠ 0 := by norm_num

  have hanti : ∀ v w : V, B v w = - B w v := by
    intro v w
    have h := halt (v + w)
    simp only [map_add, LinearMap.add_apply, halt v, halt w, zero_add, add_zero] at h
    linear_combination h

  have key : ∀ (a : A) (v : V), B v (a • v) = 0 := by
    intro a v
    have h1 : B (a • v) v = - B v (a • v) := hanti (a • v) v
    rw [hbal a v v] at h1
    have h2 : (2 : K) * B v (a • v) = 0 := by
      rw [two_mul]
      nth_rewrite 1 [h1]
      exact neg_add_cancel _
    exact (mul_eq_zero.mp h2).resolve_left h2K

  have flip : ∀ e : A, B (b 1) (e • b 0) = - B (b 0) (e • b 1) := by
    intro e
    rw [← hbal e (b 1) (b 0)]
    exact hanti (e • b 1) (b 0)

  have hf0 : f (b 0) = (b.repr (f (b 0))) 0 • b 0 + (b.repr (f (b 0))) 1 • b 1 := by
    conv_lhs => rw [← b.sum_repr (f (b 0))]
    rw [Fin.sum_univ_two]
  have hf1 : f (b 1) = (b.repr (f (b 1))) 0 • b 0 + (b.repr (f (b 1))) 1 • b 1 := by
    conv_lhs => rw [← b.sum_repr (f (b 1))]
    rw [Fin.sum_univ_two]

  have main : ∀ a : A,
      B (b 0) ((a * ((b.repr (f (b 0))) 0 * (b.repr (f (b 1))) 1
          - (b.repr (f (b 1))) 0 * (b.repr (f (b 0))) 1 - algebraMap K A c)) • b 1) = 0 := by
    intro a
    have hs := hsim (a • b 0) (b 1)
    rw [hfA a (b 0), hbal a (f (b 0)) (f (b 1)), hf0, hf1, smul_add, smul_smul, smul_smul] at hs
    simp only [map_add, LinearMap.add_apply] at hs

    rw [hbal ((b.repr (f (b 0))) 0) (b 0) ((a * (b.repr (f (b 1))) 0) • b 0), smul_smul,
        key ((b.repr (f (b 0))) 0 * (a * (b.repr (f (b 1))) 0)) (b 0)] at hs
    rw [hbal ((b.repr (f (b 0))) 0) (b 0) ((a * (b.repr (f (b 1))) 1) • b 1), smul_smul] at hs
    rw [hbal ((b.repr (f (b 0))) 1) (b 1) ((a * (b.repr (f (b 1))) 0) • b 0), smul_smul,
        flip ((b.repr (f (b 0))) 1 * (a * (b.repr (f (b 1))) 0))] at hs
    rw [hbal ((b.repr (f (b 0))) 1) (b 1) ((a * (b.repr (f (b 1))) 1) • b 1), smul_smul,
        key ((b.repr (f (b 0))) 1 * (a * (b.repr (f (b 1))) 1)) (b 1)] at hs

    rw [hbal a (b 0) (b 1), ← map_smul (B (b 0)) c (a • b 1),
        ← algebraMap_smul A c (a • b 1), smul_smul] at hs

    have hcol :
        B (b 0) (((b.repr (f (b 0))) 0 * (a * (b.repr (f (b 1))) 1)) • b 1)
          - B (b 0) (((b.repr (f (b 0))) 1 * (a * (b.repr (f (b 1))) 0)) • b 1)
          - B (b 0) ((algebraMap K A c * a) • b 1) = 0 := by
      linear_combination hs
    rw [← map_sub, ← sub_smul, ← map_sub, ← sub_smul] at hcol
    have harr : a * ((b.repr (f (b 0))) 0 * (b.repr (f (b 1))) 1
          - (b.repr (f (b 1))) 0 * (b.repr (f (b 0))) 1 - algebraMap K A c)
        = (b.repr (f (b 0))) 0 * (a * (b.repr (f (b 1))) 1)
          - (b.repr (f (b 0))) 1 * (a * (b.repr (f (b 1))) 0)
          - algebraMap K A c * a := by ring
    rw [harr]
    exact hcol

  have main0 : ∀ a : A, B (a • b 0) (((b.repr (f (b 0))) 0 * (b.repr (f (b 1))) 1
      - (b.repr (f (b 1))) 0 * (b.repr (f (b 0))) 1 - algebraMap K A c) • b 1) = 0 := by
    intro a
    rw [hbal, smul_smul]
    exact main a
  have main1 : ∀ a : A, B (a • b 1) (((b.repr (f (b 0))) 0 * (b.repr (f (b 1))) 1
      - (b.repr (f (b 1))) 0 * (b.repr (f (b 0))) 1 - algebraMap K A c) • b 1) = 0 := by
    intro a
    rw [hbal, smul_smul]
    exact key _ _
  have hz : ∀ v : V, B v (((b.repr (f (b 0))) 0 * (b.repr (f (b 1))) 1
      - (b.repr (f (b 1))) 0 * (b.repr (f (b 0))) 1 - algebraMap K A c) • b 1) = 0 := by
    intro v
    conv_lhs => rw [← b.sum_repr v, Fin.sum_univ_two]
    rw [map_add, LinearMap.add_apply, main0, main1, add_zero]
  have hzz : ((b.repr (f (b 0))) 0 * (b.repr (f (b 1))) 1
      - (b.repr (f (b 1))) 0 * (b.repr (f (b 0))) 1 - algebraMap K A c) • b 1 = 0 := by
    refine hnd _ fun w => ?_
    rw [hanti, hz w, neg_zero]

  have h5 : (b.repr (f (b 0))) 0 * (b.repr (f (b 1))) 1
      - (b.repr (f (b 1))) 0 * (b.repr (f (b 0))) 1 - algebraMap K A c = 0 := by
    have h6 := congrArg (fun x => (b.repr x) 1) hzz
    simpa [map_smul, Finsupp.smul_apply, b.repr_self, smul_eq_mul] using h6
  linear_combination (exp := 1) h5

end

end S_ModularCurve_R2geoDet_coordDet_eq_algebraMap_of_similitude
end P2MW

-- merged from Theorems/Thm_ModularCurve_R2geoDet_coordDet_eq_algebraMap_of_similitude.lean
section
theorem ModularCurve.R2geoDet.coordDet_eq_algebraMap_of_similitude
    {K : Type} [Field K] [CharZero K]
    {A : Type} [CommRing A] [Algebra K A]
    {V : Type} [AddCommGroup V] [Module K V] [Module A V] [IsScalarTower K A V]
    (b : Module.Basis (Fin 2) A V)
    (B : V →ₗ[K] V →ₗ[K] K)
    (hbal : ∀ (a : A) (v w : V), B (a • v) w = B v (a • w))
    (halt : ∀ v : V, B v v = 0)
    (hnd : ∀ v : V, (∀ w : V, B v w = 0) → v = 0)
    (f : V →ₗ[K] V) (hfA : ∀ (a : A) (v : V), f (a • v) = a • f v)
    (c : K) (hsim : ∀ v w : V, B (f v) (f w) = c • B v w) :
    (b.repr (f (b 0))) 0 * (b.repr (f (b 1))) 1
      - (b.repr (f (b 1))) 0 * (b.repr (f (b 0))) 1
    = algebraMap K A c := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_R2geoDet_coordDet_eq_algebraMap_of_similitude.solution

end
