import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.GradedMonoid
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.MonoidLocalization.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Topology.Algebra.Localization
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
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
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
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
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.Cyclotomic.Embeddings
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.NumberField.Units.Regulator
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_EllipticCurve_FunctionFieldPullback
import P2M.Util
namespace P2MW.S_WeierstrassCurve_Affine_map_transEquiv_eq_transEquiv_map_of_algHom

set_option autoImplicit false

p2m_open "WeierstrassCurve P2MW.S_WeierstrassCurve_Affine_map_transEquiv_eq_transEquiv_map_of_algHom.WeierstrassCurve WeierstrassCurve.Affine P2MW.S_WeierstrassCurve_Affine_map_transEquiv_eq_transEquiv_map_of_algHom.WeierstrassCurve.Affine IsDedekindDomain WithZero"
open Polynomial
open scoped Polynomial.Bivariate

namespace WeierstrassCurve
p2m_export "WeierstrassCurve" "Affine map mk Affine.Point Affine.Point.map baseChange"
namespace Affine
p2m_export "WeierstrassCurve.Affine" "CoordinateRing Point.baseChange map baseChange FunctionField Point CoordinateRing.mk Point.map Point.map_some genericX genericY genericPoint pointHom_mk Point.xc_map Point.yc_map transEquiv transEquiv_algebraMap"
namespace TransEquivBaseChangeAux
p2m_open "WeierstrassCurve.Affine WeierstrassCurve"

variable {F K K' : Type*} [Field F] [Field K] [Field K'] [Algebra F K] [Algebra F K']
  (W : WeierstrassCurve F) (f : K →ₐ[F] K')
  (Φ : (W⁄K).FunctionField →+* (W⁄K').FunctionField)
  (hΦ : ∀ p : K[X][Y], Φ (algebraMap (W⁄K).CoordinateRing (W⁄K).FunctionField (CoordinateRing.mk (W⁄K) p)) =
    algebraMap (W⁄K').CoordinateRing (W⁄K').FunctionField (CoordinateRing.mk (W⁄K') (p.map (mapRingHom (f : K →+* K')))))

include hΦ

theorem bc_algebraMap (c : K) :
    Φ (algebraMap K (W⁄K).FunctionField c) = algebraMap K' (W⁄K').FunctionField (f c) := by
  have h := hΦ (C (C c))
  rw [Polynomial.map_C, coe_mapRingHom, Polynomial.map_C, RingHom.coe_coe] at h
  rw [IsScalarTower.algebraMap_apply K (W⁄K).CoordinateRing (W⁄K).FunctionField c,
    IsScalarTower.algebraMap_apply K' (W⁄K').CoordinateRing (W⁄K').FunctionField (f c)]
  exact h

theorem bc_algebraMap_base (c : F) :
    Φ (algebraMap F (W⁄K).FunctionField c) = algebraMap F (W⁄K').FunctionField c := by
  rw [IsScalarTower.algebraMap_apply F K (W⁄K).FunctionField c, bc_algebraMap W f Φ hΦ,
    AlgHom.commutes, IsScalarTower.algebraMap_apply F K' (W⁄K').FunctionField c]

theorem bc_genericX : Φ (genericX W K) = genericX W K' := by
  have h := hΦ (C X)
  rwa [Polynomial.map_C, coe_mapRingHom, Polynomial.map_X] at h

theorem bc_genericY : Φ (genericY W K) = genericY W K' := by
  have h := hΦ Y
  rwa [Polynomial.map_X] at h

noncomputable def bcAlgHom : (W⁄K).FunctionField →ₐ[F] (W⁄K').FunctionField :=
  { Φ with commutes' := bc_algebraMap_base W f Φ hΦ }

@[scoped simp] theorem bcAlgHom_apply (h : (W⁄K).FunctionField) : bcAlgHom W f Φ hΦ h = Φ h := rfl

variable [DecidableEq K] [DecidableEq K']

omit [DecidableEq K] [DecidableEq K'] in

theorem map_bcAlgHom_genericPoint [W.IsElliptic] :
    Point.map (bcAlgHom W f Φ hΦ) (genericPoint W K) = genericPoint W K' := by
  unfold genericPoint
  rw [Point.map_some]
  congr 1
  · exact bc_genericX W f Φ hΦ
  · exact bc_genericY W f Φ hΦ

theorem map_bcAlgHom_baseChange (S : (W⁄K).Point) :
    Point.map (bcAlgHom W f Φ hΦ) (Point.baseChange K (W⁄K).FunctionField S) =
      Point.baseChange K' (W⁄K').FunctionField (Point.map f S) := by
  rcases S with _ | ⟨x, y, hxy⟩
  · rfl
  · simp only [Point.baseChange, Point.map_some]
    congr 1
    · exact bc_algebraMap W f Φ hΦ x
    · exact bc_algebraMap W f Φ hΦ y

theorem main [IsAlgClosed K] [IsAlgClosed K'] [W.IsElliptic] (S : (W⁄K).Point)
    (h : (W⁄K).FunctionField) :
    Φ (transEquiv W K S h) = transEquiv W K' (Point.map f S) (Φ h) := by

  have hQ : Point.map (bcAlgHom W f Φ hΦ)
      (genericPoint W K + Point.baseChange K (W⁄K).FunctionField S) =
      genericPoint W K' + Point.baseChange K' (W⁄K').FunctionField (Point.map f S) := by
    rw [map_add, map_bcAlgHom_genericPoint, map_bcAlgHom_baseChange]
  have hx : Φ (genericPoint W K + Point.baseChange K (W⁄K).FunctionField S).xc =
      (genericPoint W K' + Point.baseChange K' (W⁄K').FunctionField (Point.map f S)).xc := by
    rw [← hQ, Point.xc_map (R := F) (K := F) (W := W)]
    rfl
  have hy : Φ (genericPoint W K + Point.baseChange K (W⁄K).FunctionField S).yc =
      (genericPoint W K' + Point.baseChange K' (W⁄K').FunctionField (Point.map f S)).yc := by
    rw [← hQ, Point.yc_map (R := F) (K := F) (W := W)]
    rfl

  suffices H : Φ.comp (transEquiv W K S : (W⁄K).FunctionField →ₐ[K] (W⁄K).FunctionField).toRingHom =
      (transEquiv W K' (Point.map f S) :
        (W⁄K').FunctionField →ₐ[K'] (W⁄K').FunctionField).toRingHom.comp Φ from
    RingHom.congr_fun H h
  apply IsLocalization.ringHom_ext (nonZeroDivisors (W⁄K).CoordinateRing)
  refine RingHom.ext fun a => ?_
  induction a using AdjoinRoot.induction_on with
  | ih g =>
    change Φ (transEquiv W K S (algebraMap _ (W⁄K).FunctionField (CoordinateRing.mk (W⁄K) g))) =
      transEquiv W K' (Point.map f S)
        (Φ (algebraMap _ (W⁄K).FunctionField (CoordinateRing.mk (W⁄K) g)))
    rw [transEquiv_algebraMap, pointHom_mk, hΦ, transEquiv_algebraMap, pointHom_mk,
      Polynomial.hom_eval₂, Polynomial.eval₂_map, hy]
    congr 1
    apply Polynomial.ringHom_ext
    · intro c
      rw [RingHom.comp_apply, RingHom.comp_apply, AlgHom.toRingHom_eq_coe, RingHom.coe_coe,
        aeval_C, bc_algebraMap W f Φ hΦ, coe_mapRingHom, Polynomial.map_C, AlgHom.toRingHom_eq_coe,
        RingHom.coe_coe, aeval_C]
      rfl
    · rw [RingHom.comp_apply, RingHom.comp_apply, AlgHom.toRingHom_eq_coe, RingHom.coe_coe, aeval_X,
        hx, coe_mapRingHom, Polynomial.map_X, AlgHom.toRingHom_eq_coe, RingHom.coe_coe, aeval_X]

end WeierstrassCurve.Affine.TransEquivBaseChangeAux
p2m_reactivate "P2MW.S_WeierstrassCurve_Affine_map_transEquiv_eq_transEquiv_map_of_algHom.WeierstrassCurve P2MW.S_WeierstrassCurve_Affine_map_transEquiv_eq_transEquiv_map_of_algHom.WeierstrassCurve.Affine P2MW.S_WeierstrassCurve_Affine_map_transEquiv_eq_transEquiv_map_of_algHom.WeierstrassCurve.Affine.TransEquivBaseChangeAux"
p2m_reactivate "P2MW.S_WeierstrassCurve_Affine_map_transEquiv_eq_transEquiv_map_of_algHom.WeierstrassCurve P2MW.S_WeierstrassCurve_Affine_map_transEquiv_eq_transEquiv_map_of_algHom.WeierstrassCurve.Affine"
p2m_reactivate "P2MW.S_WeierstrassCurve_Affine_map_transEquiv_eq_transEquiv_map_of_algHom.WeierstrassCurve"

theorem solution
    {F K K' : Type*} [Field F] [Field K] [Field K'] [Algebra F K] [Algebra F K'] [DecidableEq K] [DecidableEq K']
    [IsAlgClosed K] [IsAlgClosed K'] (W : WeierstrassCurve F) [W.IsElliptic] (f : K →ₐ[F] K')
    (Φ : (W⁄K).FunctionField →+* (W⁄K').FunctionField)
    (hΦ : ∀ p : K[X][Y], Φ (algebraMap (W⁄K).CoordinateRing (W⁄K).FunctionField (CoordinateRing.mk (W⁄K) p)) =
      algebraMap (W⁄K').CoordinateRing (W⁄K').FunctionField (CoordinateRing.mk (W⁄K') (p.map (mapRingHom (f : K →+* K')))))
    (S : (W⁄K).Point) (h : (W⁄K).FunctionField) :
    Φ (transEquiv W K S h) = transEquiv W K' (WeierstrassCurve.Affine.Point.map f S) (Φ h) :=
  WeierstrassCurve.Affine.TransEquivBaseChangeAux.main W f Φ hΦ S h
