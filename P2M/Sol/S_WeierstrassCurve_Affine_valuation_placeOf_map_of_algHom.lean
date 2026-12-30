module
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Field.Shrink
import Mathlib.Algebra.Field.ULift
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.Lie.UniversalEnveloping
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.QuadraticAlgebra.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Complex.Circle
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.Real.Hyperreal
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Computability.Language
import Mathlib.Computability.PartrecCode
import Mathlib.Data.BitVec
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.Semiquot
import Mathlib.Data.WSeq.Basic
import Mathlib.FieldTheory.Finite.Extension
import Mathlib.FieldTheory.IntermediateField.ExtendRight
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.FieldTheory.PurelyInseparable.AdjoinPthRoots
import Mathlib.FieldTheory.RatFunc.Valuation
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Types.Arithmetic
import Mathlib.RepresentationTheory.Intertwining
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Extension.Presentation.Core
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.Perfectoid.BDeRham
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.Valuation.AlgebraInstances
import Mathlib.RingTheory.Valuation.Extension
import Mathlib.SetTheory.Lists
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.SetTheory.ZFC.Class
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Defs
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
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.UniformSpace.CompareReals
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime.Timestamp
import Batteries.Control.Nondet.Basic
import Lean.Meta.Tactic.Rewrite
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Closed
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Colimits
import Mathlib.Algebra.DualNumber
import Mathlib.Algebra.Group.Action.Pointwise.Set.Finite
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.QuaternionBasis
import Mathlib.Algebra.Ring.SumsOfSquares
import Mathlib.Algebra.Star.LinearMap
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.Morphisms.Immersion
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.Topology
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Convex.StrictConvexBetween
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Affine.Convex
import Mathlib.Analysis.Normed.Field.UnitBall
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.Hall.Basic
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.Partrec
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.List.AList
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Num.Lemmas
import Mathlib.Data.Ordering.Lemmas
import Mathlib.Data.Ordmap.Invariants
import Mathlib.Data.Seq.Basic
import Mathlib.Data.Vector3
import Mathlib.FieldTheory.RatFunc.Degree
import Mathlib.Geometry.Euclidean.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Algebra.SmoothFunctions
import Mathlib.Geometry.Manifold.Sheaf.Basic
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.LinearAlgebra.CliffordAlgebra.Star
import Mathlib.LinearAlgebra.Projectivization.Constructions
import Mathlib.LinearAlgebra.QuadraticForm.Prod
import Mathlib.LinearAlgebra.TensorAlgebra.ToTensorPower
import Mathlib.LinearAlgebra.TensorProduct.Decomposition
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.InfiniteAdeleRing
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.PellMatiyasevic
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Filter.FilterProduct
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.Order.Types.Defs
import Mathlib.RepresentationTheory.Subrepresentation
import Mathlib.RingTheory.Binomial
import Mathlib.RingTheory.DedekindDomain.FiniteAdeleRing
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.FreeCommRing
import Mathlib.RingTheory.GradedAlgebra.AlgHom
import Mathlib.RingTheory.GradedAlgebra.HomogeneousLocalization
import Mathlib.RingTheory.HahnSeries.PowerSeries
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.HopfAlgebra.Convolution
import Mathlib.RingTheory.HopfAlgebra.TensorProduct
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Perfectoid.FontaineTheta
import Mathlib.RingTheory.Polynomial.IsIntegral
import Mathlib.RingTheory.Polynomial.Resultant.Basic
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.RingTheory.PowerSeries.Trunc
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RingHom.Injective
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.StandardSmoothCotangent
import Mathlib.RingTheory.Valuation.LocalSubring
import Mathlib.SetTheory.Ordinal.Principal
import Mathlib.SetTheory.ZFC.Ordinal
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Corecursion
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Majorized
import Mathlib.Tactic.Polynomial.Core
import Mathlib.Topology.MetricSpace.Cover
import Mathlib.Topology.UniformSpace.AbsoluteValue
import Std.Data.ExtHashMap.Basic
import Std.Data.ExtTreeMap.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Http.Data.Headers.Basic
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Std.Time.DateTime.WallTime
public import Definitions.Def_EllipticCurve_FunctionFieldPullback
import Lean.Compiler.LCNF.Main
import Lean.Elab.AssertExists
import Lean.Elab.BinderPredicates
import Lean.Elab.BuiltinCommand
import Lean.Elab.BuiltinDo.For
import Lean.Elab.BuiltinDo.If
import Lean.Elab.BuiltinDo.Jump
import Lean.Elab.BuiltinDo.Let
import Lean.Elab.BuiltinDo.Match
import Lean.Elab.BuiltinDo.MatchExpr
import Lean.Elab.BuiltinDo.Misc
import Lean.Elab.BuiltinDo.Repeat
import Lean.Elab.BuiltinDo.TryCatch
import Lean.Elab.BuiltinEvalCommand
import Lean.Elab.BuiltinTerm
import Lean.Elab.CheckTactic
import Lean.Elab.Command.WithWeakNamespace
import Lean.Elab.ConfigEval.Builtins
import Lean.Elab.Declaration
import Lean.Elab.DocString
import Lean.Elab.ErrorExplanation
import Lean.Elab.Extra
import Lean.Elab.GenInjective
import Lean.Elab.GuardMsgs
import Lean.Elab.Idbg
import Lean.Elab.Inductive
import Lean.Elab.InfoTrees
import Lean.Elab.InheritDoc
import Lean.Elab.LetRec
import Lean.Elab.Macro
import Lean.Elab.MacroRules
import Lean.Elab.MatchExpr
import Lean.Elab.Mixfix
import Lean.Elab.Print
import Lean.Elab.Quotation
import Lean.Elab.RecommendedSpelling
import Lean.Elab.StructInst
import Lean.Elab.Structure
import Lean.Elab.Tactic.AsAuxLemma
import Lean.Elab.Tactic.BVDecide.BVTrace
import Lean.Elab.Tactic.BVDecide.Normalize
import Lean.Elab.Tactic.Calc
import Lean.Elab.Tactic.Cbv
import Lean.Elab.Tactic.CbvSimproc
import Lean.Elab.Tactic.Classical
import Lean.Elab.Tactic.Congr
import Lean.Elab.Tactic.Conv.Cbv
import Lean.Elab.Tactic.Conv.Change
import Lean.Elab.Tactic.Conv.Congr
import Lean.Elab.Tactic.Conv.Delta
import Lean.Elab.Tactic.Conv.Lets
import Lean.Elab.Tactic.Conv.Pattern
import Lean.Elab.Tactic.Conv.Rewrite
import Lean.Elab.Tactic.Conv.Unfold
import Lean.Elab.Tactic.Decide
import Lean.Elab.Tactic.DiscrTreeKey
import Lean.Elab.Tactic.Do.Internal.VCGen.Frontend
import Lean.Elab.Tactic.Do.ProofMode.Cases
import Lean.Elab.Tactic.Do.ProofMode.Clear
import Lean.Elab.Tactic.Do.ProofMode.Constructor
import Lean.Elab.Tactic.Do.ProofMode.Delab
import Lean.Elab.Tactic.Do.ProofMode.Exfalso
import Lean.Elab.Tactic.Do.ProofMode.Have
import Lean.Elab.Tactic.Do.ProofMode.LeftRight
import Lean.Elab.Tactic.Do.ProofMode.Refine
import Lean.Elab.Tactic.Do.ProofMode.RenameI
import Lean.Elab.Tactic.Do.ProofMode.Revert
import Lean.Elab.Tactic.Do.ProofMode.Specialize
import Lean.Elab.Tactic.Do.Spec
import Lean.Elab.Tactic.Do.Syntax
import Lean.Elab.Tactic.ExposeNames
import Lean.Elab.Tactic.Ext
import Lean.Elab.Tactic.Generalize
import Lean.Elab.Tactic.Grind.BuiltinTactic
import Lean.Elab.Tactic.Grind.Cbv
import Lean.Elab.Tactic.Grind.DSimp
import Lean.Elab.Tactic.Grind.DSimprocDSLBuiltin
import Lean.Elab.Tactic.Grind.Have
import Lean.Elab.Tactic.Grind.Lint
import Lean.Elab.Tactic.Grind.RegisterSymDSimp
import Lean.Elab.Tactic.Grind.RegisterSymSimp
import Lean.Elab.Tactic.Grind.Rewrite
import Lean.Elab.Tactic.Grind.ShowState
import Lean.Elab.Tactic.Grind.SimprocDSLBuiltin
import Lean.Elab.Tactic.Grind.Sym
import Lean.Elab.Tactic.Grind.Trace
import Lean.Elab.Tactic.Guard
import Lean.Elab.Tactic.Impossible
import Lean.Elab.Tactic.Injection
import Lean.Elab.Tactic.Match
import Lean.Elab.Tactic.NormCast
import Lean.Elab.Tactic.Omega.Frontend
import Lean.Elab.Tactic.RCases
import Lean.Elab.Tactic.Repeat
import Lean.Elab.Tactic.Rewrites
import Lean.Elab.Tactic.Rfl
import Lean.Elab.Tactic.Show
import Lean.Elab.Tactic.ShowTerm
import Lean.Elab.Tactic.SimpArith
import Lean.Elab.Tactic.Simpa
import Lean.Elab.Tactic.Simproc
import Lean.Elab.Tactic.SolveByElim
import Lean.Elab.Tactic.Symm
import Lean.Elab.Time
import Lean.Compiler.LCNF.CompilerM
import Lean.Elab.BuiltinDo.Basic
import Lean.Elab.BuiltinDo.Forward
import Lean.Elab.Calc
import Lean.Elab.MutualDef
import Lean.Elab.MutualInductive
import Lean.Elab.Notation
import Lean.Elab.StructInstHint
import Lean.Elab.Tactic.BVDecide.BVCheck
import Lean.Elab.Tactic.Change
import Lean.Elab.Tactic.Conv.Simp
import Lean.Elab.Tactic.Delta
import Lean.Elab.Tactic.Do.Internal.VCGen.Driver
import Lean.Elab.Tactic.Do.Internal.VCGen.FrameProcAttr
import Lean.Elab.Tactic.Do.ProofMode.Assumption
import Lean.Elab.Tactic.Do.ProofMode.Frame
import Lean.Elab.Tactic.Do.ProofMode.Intro
import Lean.Elab.Tactic.Do.ProofMode.Pure
import Lean.Elab.Tactic.Do.VCGen
import Lean.Elab.Tactic.Do.VCGen.SuggestInvariant
import Lean.Elab.Tactic.Grind.Filter
import Lean.Elab.Tactic.Induction
import Lean.Elab.Tactic.Lets
import Lean.Elab.Tactic.Omega.Core
import Lean.Elab.Tactic.Unfold
import Lean.Linter.MissingDocs
import Lean.Meta.CheckTactic
import Lean.Meta.Tactic
import Lean.Meta.Tactic.Cbv.CbvSimproc
import Lean.Server.CodeActions.Attr
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_WeierstrassCurve_Affine_valuation_placeOf_map_of_algHom

set_option autoImplicit false

open WeierstrassCurve WeierstrassCurve.Affine IsDedekindDomain IsDedekindDomain.HeightOneSpectrum WithZero
open Polynomial
open scoped Polynomial.Bivariate

namespace K8T3a

section BCRing

variable {F K K' : Type*} [Field F] [Field K] [Field K'] [Algebra F K] [Algebra F K'] (W : WeierstrassCurve F)
  (f : K →ₐ[F] K')

noncomputable def bcHom : (W⁄K).CoordinateRing →+* (W⁄K').CoordinateRing :=
  AdjoinRoot.lift ((AdjoinRoot.of _).comp <| mapRingHom (f : K →+* K'))
    (AdjoinRoot.root (W⁄K').polynomial) <| by
      rw [← eval₂_map, ← baseChange_polynomial (W := W) (f := f), AdjoinRoot.eval₂_root]

theorem bcHom_mk (p : K[X][Y]) :
    bcHom W f (CoordinateRing.mk (W⁄K) p) = CoordinateRing.mk (W⁄K') (p.map (mapRingHom (f : K →+* K'))) := by
  rw [bcHom, CoordinateRing.mk, AdjoinRoot.lift_mk, ← eval₂_map]
  exact AdjoinRoot.aeval_eq <| p.map <| mapRingHom (f : K →+* K')

theorem map_XYIdeal (x y : K) :
    (CoordinateRing.XYIdeal (W⁄K) x (C y)).map (bcHom W f) = CoordinateRing.XYIdeal (W⁄K') (f x) (C (f y)) := by
  rw [CoordinateRing.XYIdeal, Ideal.map_span, Set.image_pair, CoordinateRing.XClass,
    CoordinateRing.YClass, bcHom_mk, bcHom_mk]
  simp only [Polynomial.map_sub, Polynomial.map_C, Polynomial.map_X, coe_mapRingHom]
  rfl

variable [DecidableEq K] [DecidableEq K']

theorem xc_map (P : (W⁄K).Point) : (WeierstrassCurve.Affine.Point.map f P).xc = f P.xc := by
  rcases P with _ | ⟨x, y, h⟩
  · exact (map_zero f).symm
  · rfl

theorem yc_map (P : (W⁄K).Point) : (WeierstrassCurve.Affine.Point.map f P).yc = f P.yc := by
  rcases P with _ | ⟨x, y, h⟩
  · exact (map_zero f).symm
  · rfl

variable [IsDedekindDomain (W⁄K).CoordinateRing] [IsDedekindDomain (W⁄K').CoordinateRing]

theorem map_placeOf (P : (W⁄K).Point) (hP : P ≠ 0) (hfP : WeierstrassCurve.Affine.Point.map f P ≠ 0) :
    (placeOf W K P hP).asIdeal.map (bcHom W f) = (placeOf W K' (WeierstrassCurve.Affine.Point.map f P) hfP).asIdeal := by
  rw [placeOf_asIdeal, placeOf_asIdeal, map_XYIdeal, xc_map, yc_map]

theorem comap_placeOf (P : (W⁄K).Point) (hP : P ≠ 0) (hfP : WeierstrassCurve.Affine.Point.map f P ≠ 0) :
    (placeOf W K' (WeierstrassCurve.Affine.Point.map f P) hfP).asIdeal.comap (bcHom W f) = (placeOf W K P hP).asIdeal := by
  have hmax : (placeOf W K P hP).asIdeal.IsMaximal := by
    rw [placeOf_asIdeal]
    exact CoordinateRing.XYIdeal_isMaximal (Point.nonsingular_xc_yc hP).left
  symm
  apply hmax.eq_of_le
  · exact Ideal.comap_ne_top _ (placeOf W K' _ hfP).isPrime.ne_top
  · rw [← Ideal.map_le_iff_le_comap, map_placeOf W f P hP hfP]

end BCRing

section Transfer

variable {R S : Type*} [CommRing R] [IsDedekindDomain R] [CommRing S] [IsDedekindDomain S]
  (φ : R →+* S) (v : HeightOneSpectrum R) (w : HeightOneSpectrum S)
  (hmap : v.asIdeal.map φ = w.asIdeal) (hcomap : w.asIdeal.comap φ = v.asIdeal)

include hmap in
theorem mem_pow_of_mem_pow {r : R} {n : ℕ} (h : r ∈ v.asIdeal ^ n) : φ r ∈ w.asIdeal ^ n := by
  rw [← hmap, ← Ideal.map_pow]; exact Ideal.mem_map_of_mem _ h

include hmap hcomap in
theorem mem_pow_iff (r : R) (hr : r ≠ 0) (n : ℕ) : φ r ∈ w.asIdeal ^ n ↔ r ∈ v.asIdeal ^ n := by
  classical
  refine ⟨fun h => ?_, mem_pow_of_mem_pow φ v w hmap⟩

  obtain ⟨m, hm, hm'⟩ : ∃ m : ℕ, r ∈ v.asIdeal ^ m ∧ r ∉ v.asIdeal ^ (m + 1) := by
    have hv : v.intValuation r = WithZero.exp (-((Associates.mk v.asIdeal).count (Associates.mk (Ideal.span {r})).factors : ℤ)) :=
      v.intValuation_if_neg hr
    refine ⟨_, (v.intValuation_le_pow_iff_mem r _).mp hv.le, fun h' => ?_⟩
    have := (v.intValuation_le_pow_iff_mem r _).mpr h'
    rw [hv, WithZero.exp_le_exp] at this
    push_cast at this; omega

  obtain ⟨J, hJ⟩ : v.asIdeal ^ m ∣ Ideal.span {r} := by
    rw [Ideal.dvd_iff_le, Ideal.span_singleton_le_iff_mem]; exact hm
  have hJv : ¬ J ≤ v.asIdeal := by
    intro hle; apply hm'
    rw [← Ideal.span_singleton_le_iff_mem, hJ, pow_succ]
    exact Ideal.mul_mono_right hle

  have hJw : ¬ J.map φ ≤ w.asIdeal := by
    intro hle; apply hJv
    rw [Ideal.map_le_iff_le_comap, hcomap] at hle; exact hle
  have hspan : Ideal.span {φ r} = w.asIdeal ^ m * J.map φ := by
    rw [← Set.image_singleton, ← Ideal.map_span, hJ, Ideal.map_mul, Ideal.map_pow, hmap]
  have hnot : φ r ∉ w.asIdeal ^ (m + 1) := by
    intro h'
    rw [← Ideal.span_singleton_le_iff_mem, hspan, ← Ideal.dvd_iff_le, pow_succ] at h'
    have hw0 : w.asIdeal ^ m ≠ 0 := pow_ne_zero _ w.ne_bot
    have := (mul_dvd_mul_iff_left hw0).mp h'
    rw [Ideal.dvd_iff_le] at this
    exact hJw this

  have hnm : n ≤ m := by
    by_contra hlt
    exact hnot (Ideal.pow_le_pow_right (by omega) h)
  exact Ideal.pow_le_pow_right hnm hm

include hmap hcomap in
theorem intValuation_eq (r : R) : w.intValuation (φ r) = v.intValuation r := by
  classical
  by_cases hr : r = 0
  · simp [hr]
  have hφr : φ r ≠ 0 := by
    intro h0
    obtain ⟨m, -, hm'⟩ : ∃ m : ℕ, r ∈ v.asIdeal ^ m ∧ r ∉ v.asIdeal ^ (m + 1) := by
      have hv : v.intValuation r = WithZero.exp (-((Associates.mk v.asIdeal).count (Associates.mk (Ideal.span {r})).factors : ℤ)) :=
        v.intValuation_if_neg hr
      refine ⟨_, (v.intValuation_le_pow_iff_mem r _).mp hv.le, fun h' => ?_⟩
      have := (v.intValuation_le_pow_iff_mem r _).mpr h'
      rw [hv, WithZero.exp_le_exp] at this
      push_cast at this; omega
    exact hm' ((mem_pow_iff φ v w hmap hcomap r hr _).mp (by rw [h0]; exact zero_mem _))
  obtain ⟨m₁, hm₁⟩ : ∃ m : ℕ, v.intValuation r = WithZero.exp (-(m : ℤ)) := ⟨_, v.intValuation_if_neg hr⟩
  obtain ⟨m₂, hm₂⟩ : ∃ m : ℕ, w.intValuation (φ r) = WithZero.exp (-(m : ℤ)) := ⟨_, w.intValuation_if_neg hφr⟩
  apply le_antisymm
  · rw [hm₁, intValuation_le_pow_iff_mem, mem_pow_iff φ v w hmap hcomap r hr, ← intValuation_le_pow_iff_mem, ← hm₁]
  · rw [hm₂, intValuation_le_pow_iff_mem, ← mem_pow_iff φ v w hmap hcomap r hr, ← intValuation_le_pow_iff_mem, ← hm₂]

end Transfer

end K8T3a

theorem solution
    {F K K' : Type*} [Field F] [Field K] [Field K'] [Algebra F K] [Algebra F K'] [DecidableEq K] [DecidableEq K']
    [IsAlgClosed K] (W : WeierstrassCurve F) [W.IsElliptic]
    [IsDedekindDomain (W⁄K).CoordinateRing] [IsDedekindDomain (W⁄K').CoordinateRing]
    (f : K →ₐ[F] K')
    (Φ : (W⁄K).FunctionField →+* (W⁄K').FunctionField)
    (hΦ : ∀ p : K[X][Y], Φ (algebraMap (W⁄K).CoordinateRing (W⁄K).FunctionField (CoordinateRing.mk (W⁄K) p)) =
      algebraMap (W⁄K').CoordinateRing (W⁄K').FunctionField (CoordinateRing.mk (W⁄K') (p.map (mapRingHom (f : K →+* K')))))
    (h : (W⁄K).FunctionField) :
    (∀ (P : (W⁄K).Point) (hP : P ≠ 0) (hfP : WeierstrassCurve.Affine.Point.map f P ≠ 0),
        (placeOf W K' (WeierstrassCurve.Affine.Point.map f P) hfP).valuation (W⁄K').FunctionField (Φ h) =
          (placeOf W K P hP).valuation (W⁄K).FunctionField h) ∧
    (h ≠ 0 → ∀ (P' : (W⁄K').Point) (hP' : P' ≠ 0),
        (∀ P : (W⁄K).Point, WeierstrassCurve.Affine.Point.map f P ≠ P') →
        (placeOf W K' P' hP').valuation (W⁄K').FunctionField (Φ h) = 1) := by
  classical
  let φ := K8T3a.bcHom W f
  have hΦφ : ∀ a : (W⁄K).CoordinateRing, Φ (algebraMap _ (W⁄K).FunctionField a) =
      algebraMap _ (W⁄K').FunctionField (φ a) := by
    intro a
    induction a using AdjoinRoot.induction_on with
    | ih g => exact (hΦ g).trans (congrArg _ (K8T3a.bcHom_mk W f g).symm)
  refine ⟨?_, ?_⟩
  ·
    intro P hP hfP
    obtain ⟨a, b, hb, rfl⟩ := IsFractionRing.div_surjective (A := (W⁄K).CoordinateRing) h
    have key := K8T3a.intValuation_eq φ (placeOf W K P hP) (placeOf W K' _ hfP)
      (K8T3a.map_placeOf W f P hP hfP) (K8T3a.comap_placeOf W f P hP hfP)
    rw [map_div₀, hΦφ, hΦφ, map_div₀, map_div₀, valuation_of_algebraMap, valuation_of_algebraMap,
      valuation_of_algebraMap, valuation_of_algebraMap, key, key]
  ·
    intro hh Q hQ hnot
    obtain ⟨a, b, hb, rfl⟩ := IsFractionRing.div_surjective (A := (W⁄K).CoordinateRing) h
    have ha : a ≠ 0 := by
      rintro rfl; apply hh; rw [map_zero, zero_div]
    have hb0 : b ≠ 0 := nonZeroDivisors.ne_zero hb

    have hone : ∀ c : (W⁄K).CoordinateRing, c ≠ 0 →
        (placeOf W K' Q hQ).intValuation (φ c) = 1 := by
      intro c hc
      by_contra hne
      have hlt : (placeOf W K' Q hQ).intValuation (φ c) < 1 :=
        lt_of_le_of_ne ((placeOf W K' Q hQ).intValuation_le_one _) hne
      rw [IsDedekindDomain.HeightOneSpectrum.intValuation_lt_one_iff_mem] at hlt

      let 𝔭 : Ideal (W⁄K).CoordinateRing := (placeOf W K' Q hQ).asIdeal.comap φ
      have h𝔭prime : 𝔭.IsPrime := Ideal.comap_isPrime φ _
      have h𝔭ne : 𝔭 ≠ ⊥ := by
        intro h0
        have : c ∈ 𝔭 := hlt
        rw [h0, Ideal.mem_bot] at this
        exact hc this
      obtain ⟨P, hP, hPv⟩ := placeOf_surjective W K ⟨𝔭, h𝔭prime, h𝔭ne⟩
      have hfP : WeierstrassCurve.Affine.Point.map f P ≠ 0 := by
        intro h0; apply hP
        exact Point.map_injective _ (by rw [h0, map_zero])
      apply hnot P
      apply placeOf_injective W K' hfP hQ
      apply IsDedekindDomain.HeightOneSpectrum.ext
      have h1 : (placeOf W K P hP).asIdeal = 𝔭 := congrArg IsDedekindDomain.HeightOneSpectrum.asIdeal hPv
      have hle : (placeOf W K' (WeierstrassCurve.Affine.Point.map f P) hfP).asIdeal ≤ (placeOf W K' Q hQ).asIdeal := by
        rw [← K8T3a.map_placeOf W f P hP hfP, Ideal.map_le_iff_le_comap, h1]
      have hmax : (placeOf W K' (WeierstrassCurve.Affine.Point.map f P) hfP).asIdeal.IsMaximal := by
        rw [placeOf_asIdeal]
        exact CoordinateRing.XYIdeal_isMaximal (Point.nonsingular_xc_yc hfP).left
      exact hmax.eq_of_le (placeOf W K' Q hQ).isPrime.ne_top hle
    rw [map_div₀, hΦφ, hΦφ, map_div₀, valuation_of_algebraMap, valuation_of_algebraMap, hone a ha, hone b hb0,
      div_one]
