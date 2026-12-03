import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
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
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPolynomial.IrreducibleQuadratic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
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
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.NoZeroDivisors
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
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
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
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
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_DrinfeldCurve_FunctionField
import P2M.Util
namespace P2MW.S_DrinfeldCurve_isIntegral_of_apply_x_eq_pow_of_apply_y_eq_pow

set_option autoImplicit false

namespace DrinfeldCurve
p2m_export "DrinfeldCurve" "drinfeldFunctionField CoordRing mk_surjective x y"
namespace IntAux
p2m_open "DrinfeldCurve"

open MvPolynomial

variable (q : ℕ) (k : Type) [Field k] [IsDomain (CoordRing q k)]

private theorem _root_.DrinfeldCurve.IntAux.algebraMap_mem (E : IntermediateField k (drinfeldFunctionField q k))
    (hx : algebraMap (CoordRing q k) (drinfeldFunctionField q k) (x q k) ∈ E)
    (hy : algebraMap (CoordRing q k) (drinfeldFunctionField q k) (y q k) ∈ E) (c : CoordRing q k) :
    algebraMap (CoordRing q k) (drinfeldFunctionField q k) c ∈ E := by
  obtain ⟨P, rfl⟩ := mk_surjective q k c
  induction P using MvPolynomial.induction_on with
  | C a =>
    change algebraMap (CoordRing q k) (drinfeldFunctionField q k) (algebraMap k (CoordRing q k) a) ∈ E
    rw [← IsScalarTower.algebraMap_apply]
    exact E.algebraMap_mem a
  | add p₁ p₂ h₁ h₂ =>
    rw [map_add, map_add]
    exact E.add_mem h₁ h₂
  | mul_X p i hp =>
    rw [map_mul, map_mul]
    refine E.mul_mem hp ?_
    fin_cases i
    · exact hx
    · exact hy

p2m_export "DrinfeldCurve.IntAux" "algebraMap_mem"

theorem eq_top_of_mem (E : IntermediateField k (drinfeldFunctionField q k))
    (hx : algebraMap (CoordRing q k) (drinfeldFunctionField q k) (x q k) ∈ E)
    (hy : algebraMap (CoordRing q k) (drinfeldFunctionField q k) (y q k) ∈ E) : E = ⊤ := by
  rw [eq_top_iff]
  intro z _
  obtain ⟨a, b, hb, rfl⟩ := IsFractionRing.div_surjective (A := CoordRing q k) z
  exact E.div_mem (algebraMap_mem q k E hx hy a) (algebraMap_mem q k E hx hy b)

end DrinfeldCurve.IntAux

open _root_.DrinfeldCurve _root_.P2MW.S_DrinfeldCurve_isIntegral_of_apply_x_eq_pow_of_apply_y_eq_pow.DrinfeldCurve in

theorem solution (q : ℕ) [Fact q.Prime] (k : Type) [Field k] [IsDomain (CoordRing q k)]
    (φ : drinfeldFunctionField q k →ₐ[k] drinfeldFunctionField q k) (n : ℕ)
    (hφx : φ (algebraMap (CoordRing q k) (drinfeldFunctionField q k) (x q k)) =
      algebraMap (CoordRing q k) (drinfeldFunctionField q k) (x q k) ^ q ^ n)
    (hφy : φ (algebraMap (CoordRing q k) (drinfeldFunctionField q k) (y q k)) =
      algebraMap (CoordRing q k) (drinfeldFunctionField q k) (y q k) ^ q ^ n) :
    φ.toRingHom.IsIntegral := by
  have hm : q ^ n ≠ 0 := pow_ne_zero _ (Fact.out : q.Prime).ne_zero
  set R : IntermediateField k (drinfeldFunctionField q k) := φ.fieldRange with hR

  have hint : ∀ z : drinfeldFunctionField q k, φ z = z ^ q ^ n → IsIntegral R z := by
    intro z hz
    refine ⟨Polynomial.X ^ q ^ n - Polynomial.C (⟨φ z, ⟨z, rfl⟩⟩ : R), Polynomial.monic_X_pow_sub_C _ hm, ?_⟩
    rw [Polynomial.eval₂_sub, Polynomial.eval₂_X_pow, Polynomial.eval₂_C, sub_eq_zero, ← hz]
    rfl
  set xF := algebraMap (CoordRing q k) (drinfeldFunctionField q k) (x q k) with hxF
  set yF := algebraMap (CoordRing q k) (drinfeldFunctionField q k) (y q k) with hyF

  set E : IntermediateField R (drinfeldFunctionField q k) := IntermediateField.adjoin R {xF, yF} with hE
  haveI : FiniteDimensional R E := by
    apply IntermediateField.finiteDimensional_adjoin
    intro z hz
    rcases hz with rfl | rfl
    · exact hint _ hφx
    · exact hint _ hφy
  have hEtop : E = ⊤ := by
    have h := DrinfeldCurve.IntAux.eq_top_of_mem q k (E.restrictScalars k)
      (IntermediateField.subset_adjoin R _ (Set.mem_insert _ _))
      (IntermediateField.subset_adjoin R _ (Set.mem_insert_of_mem _ (Set.mem_singleton _)))
    rw [eq_top_iff]
    intro z _
    have hz : z ∈ E.restrictScalars k := by rw [h]; trivial
    exact hz
  haveI : Module.Finite R (drinfeldFunctionField q k) :=
    Module.Finite.equiv ((IntermediateField.equivOfEq hEtop).trans IntermediateField.topEquiv).toLinearEquiv

  set g : drinfeldFunctionField q k →+* R := φ.toRingHom.codRestrict R (fun z => ⟨z, rfl⟩) with hg
  have hgs : Function.Surjective g := by
    rintro ⟨w, z, rfl⟩
    exact ⟨z, rfl⟩
  have hcomp : φ.toRingHom = (algebraMap R (drinfeldFunctionField q k)).comp g := RingHom.ext fun z => rfl
  rw [hcomp]
  exact (RingHom.isIntegral_of_surjective g hgs).trans _ _ (algebraMap_isIntegral_iff.mpr (Algebra.IsIntegral.of_finite R (drinfeldFunctionField q k)))
