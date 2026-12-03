import Definitions.Def_AlgebraicCurve_DivisorClassGroup
import Definitions.Def_AlgebraicCurve_IsCurveOver
import Definitions.Def_CerednikDrinfeld_MumfordPeriod
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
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
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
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
import Mathlib.Topology.Algebra.Ring.Compact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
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
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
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
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.LocalRing.Quotient
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util
namespace P2MW.S_AlgebraicCurve_Divisor_degZero_le_closure_single_sub_single_of_surjective

set_option autoImplicit false

p2m_open "AlgebraicCurve P2MW.S_AlgebraicCurve_Divisor_degZero_le_closure_single_sub_single_of_surjective.AlgebraicCurve CerednikDrinfeld P2MW.S_AlgebraicCurve_Divisor_degZero_le_closure_single_sub_single_of_surjective.CerednikDrinfeld CerednikDrinfeld.Mumford P2MW.S_AlgebraicCurve_Divisor_degZero_le_closure_single_sub_single_of_surjective.CerednikDrinfeld.Mumford ModularCurve"

namespace AlgebraicCurve
p2m_export "AlgebraicCurve" "Place Place.deg Divisor Divisor.degZero IsCurveOver IsCurveOver.finiteResidue"
namespace Divisor
p2m_export "AlgebraicCurve.Divisor" "degree degree_single degZero mem_degZero smul_single"
p2m_open "AlgebraicCurve.Divisor AlgebraicCurve"

theorem degree_eq_sum_of_deg_eq_one {K F : Type} [Field K] [Field F] [Algebra K F]
    (hdeg : ∀ v : Place K F, v.deg = 1) (D : Divisor K F) :
    degree D = ∑ v ∈ D.support, D v := by
  conv_lhs => rw [← Finsupp.sum_single D]
  rw [Finsupp.sum, map_sum]
  refine Finset.sum_congr rfl fun v _ => ?_
  rw [degree_single, hdeg, Nat.cast_one, mul_one]

theorem eq_sum_smul_single_sub_single {K F : Type} [Field K] [Field F] [Algebra K F]
    (D : Divisor K F) (w₀ : Place K F) :
    D = ∑ v ∈ D.support, D v • (Finsupp.single v (1 : ℤ) - Finsupp.single w₀ 1) +
      (∑ v ∈ D.support, D v) • Finsupp.single w₀ (1 : ℤ) := by
  have h : ∀ v : Place K F, D v • (Finsupp.single v (1 : ℤ) - Finsupp.single w₀ 1) =
      Finsupp.single v (D v) - D v • Finsupp.single w₀ (1 : ℤ) := fun v => by
    rw [smul_sub, Finsupp.smul_single, smul_eq_mul, mul_one]
  simp_rw [h]
  rw [Finset.sum_sub_distrib, ← Finset.sum_smul, sub_add_cancel]
  exact (Finsupp.sum_single D).symm

theorem degZero_le_closure_single_sub_single {K F : Type} [Field K] [Field F] [Algebra K F]
    (hdeg : ∀ v : Place K F, v.deg = 1) :
    Divisor.degZero (K := K) (F := F) ≤
      AddSubgroup.closure {D : Divisor K F | ∃ v w : Place K F, D = Finsupp.single v 1 - Finsupp.single w 1} := by
  intro D hD
  rw [mem_degZero, degree_eq_sum_of_deg_eq_one hdeg] at hD
  by_cases hsupp : D.support = ∅
  · rw [Finsupp.support_eq_empty.1 hsupp]; exact AddSubgroup.zero_mem _
  obtain ⟨w₀, -⟩ := Finset.nonempty_of_ne_empty hsupp
  rw [eq_sum_smul_single_sub_single D w₀, hD, zero_smul, add_zero]
  refine AddSubgroup.sum_mem _ fun v _ => AddSubgroup.zsmul_mem _ ?_ _
  exact AddSubgroup.subset_closure (show Finsupp.single v (1 : ℤ) - Finsupp.single w₀ 1 ∈
    {D : Divisor K F | ∃ v w : Place K F, D = Finsupp.single v 1 - Finsupp.single w 1} from ⟨v, w₀, rfl⟩)

end AlgebraicCurve.Divisor

namespace AlgebraicCurve
p2m_export "AlgebraicCurve" "Place Place.deg Divisor Divisor.degZero IsCurveOver IsCurveOver.finiteResidue"
namespace Place
p2m_export "AlgebraicCurve.Place" "ext ResidueField deg"
p2m_open "AlgebraicCurve.Place AlgebraicCurve"

theorem deg_eq_one_of_isAlgClosed {K F : Type} [Field K] [Field F] [Algebra K F] [IsAlgClosed K] [IsCurveOver K F]
    (v : Place K F) : v.deg = 1 := by
  haveI : Module.Finite K v.ResidueField := IsCurveOver.finiteResidue v
  have e : K ≃ₐ[K] v.ResidueField :=
    AlgEquiv.ofBijective (Algebra.ofId K v.ResidueField) IsAlgClosed.algebraMap_bijective_of_isIntegral
  unfold Place.deg
  rw [← e.toLinearEquiv.finrank_eq, Module.finrank_self]

end AlgebraicCurve.Place

namespace CerednikDrinfeld
p2m_export "CerednikDrinfeld" "Mumford.PeriodDatum DegeneracyData ribbonKernel"
namespace Mumford
p2m_export "CerednikDrinfeld.Mumford" "PeriodDatum"
namespace PeriodDatum
p2m_export "CerednikDrinfeld.Mumford.PeriodDatum" "TorusPoints QL_apply periodLattice Q_symm Q"
p2m_open "CerednikDrinfeld.Mumford.PeriodDatum CerednikDrinfeld.Mumford CerednikDrinfeld"

end CerednikDrinfeld.Mumford.PeriodDatum

theorem solution
    (K F : Type) [Field K] [Field F] [Algebra K F] [IsAlgClosed K] [IsCurveOver K F]
    (X : Type) (pt : X → Place K F) (hpt : Function.Surjective pt) :
    Divisor.degZero (K := K) (F := F) ≤
      AddSubgroup.closure {D : Divisor K F | ∃ a b : X, D = Finsupp.single (pt a) 1 - Finsupp.single (pt b) 1} := by
  refine (AlgebraicCurve.Divisor.degZero_le_closure_single_sub_single
    (fun v => AlgebraicCurve.Place.deg_eq_one_of_isAlgClosed v)).trans (AddSubgroup.closure_mono ?_)
  rintro D ⟨v, w, rfl⟩
  obtain ⟨a, rfl⟩ := hpt v
  obtain ⟨b, rfl⟩ := hpt w
  exact ⟨a, b, rfl⟩
