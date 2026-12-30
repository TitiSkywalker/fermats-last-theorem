module
import Batteries.Data.NameSet
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.Lie.UniversalEnveloping
import Mathlib.Algebra.LieRinehartAlgebra.Subalgebra
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Order.Ring.Ordering.Defs
import Mathlib.Algebra.PresentedMonoid.Basic
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Star.Subsemiring
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicGeometry.Group.Affine
public import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Convex.Body
import Mathlib.Analysis.Convex.Cone.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Analysis.VonNeumannAlgebra.Basic
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Groupoid.Subgroupoid
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Ends.Defs
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Combinatorics.Young.YoungDiagram
import Mathlib.Computability.Language
import Mathlib.Computability.PartrecCode
import Mathlib.Data.BitVec
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.Holor
import Mathlib.Data.Int.Star
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.Semiquot
import Mathlib.Data.Set.PowersetCard
import Mathlib.Data.WSeq.Basic
import Mathlib.FieldTheory.Finite.Extension
import Mathlib.FieldTheory.IntermediateField.ExtendRight
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PurelyInseparable.AdjoinPthRoots
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.FieldTheory.RatFunc.Valuation
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.Coprod.Basic
import Mathlib.GroupTheory.FiniteIndexNormalSubgroup
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.MonoidLocalization.Order
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.CliffordAlgebra.Basic
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.Projectivization.Subspace
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.MeasureTheory.Measure.MeasuredSets
import Mathlib.ModelTheory.Types
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.RamificationInertia.Basic
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Extension.Well
import Mathlib.Order.Grade
import Mathlib.Order.PFilter
import Mathlib.Order.Partition.Basic
import Mathlib.Order.Sublocale
import Mathlib.Order.SuccPred.Tree
import Mathlib.Order.Types.Arithmetic
import Mathlib.RepresentationTheory.Intertwining
import Mathlib.RingTheory.DedekindDomain.Instances
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Finiteness.ModuleFinitePresentation
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.Homogeneous.Subsemiring
import Mathlib.RingTheory.GradedAlgebra.HomogeneousLocalization
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.IntegralClosure.GoingDown
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.Perfection
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.Valuation.AlgebraInstances
import Mathlib.RingTheory.Valuation.Extension
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.SetTheory.Descriptive.Tree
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Localization
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Ring.Compact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.CWComplex.Classical.Basic
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.Sets.Order
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime.Timestamp
import Batteries.Control.Nondet.Basic
import Lean.Meta.Tactic.Rewrite
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.CharP.Pi
import Mathlib.Algebra.CharP.Subring
import Mathlib.Algebra.Group.Action.Pointwise.Set.Finite
import Mathlib.Algebra.Group.Submonoid.Finsupp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Jordan.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.Algebra.Star.LinearMap
import Mathlib.Algebra.Star.NonUnitalSubsemiring
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Formula
import Mathlib.AlgebraicGeometry.Morphisms.Immersion
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Convex.Cone.Closure
import Mathlib.Analysis.Convex.StrictConvexBetween
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Affine.Convex
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Groupoid.Basic
import Mathlib.CategoryTheory.Groupoid.VertexGroup
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.Hall.Basic
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Computability.Partrec
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.List.AList
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Ordering.Lemmas
import Mathlib.Data.Ordmap.Invariants
import Mathlib.Data.Seq.Basic
import Mathlib.FieldTheory.RatFunc.Degree
import Mathlib.Geometry.Euclidean.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.FreeModule.Norm
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Constructions
import Mathlib.LinearAlgebra.QuadraticForm.IsometryEquiv
import Mathlib.LinearAlgebra.TensorAlgebra.ToTensorPower
import Mathlib.LinearAlgebra.TensorProduct.Decomposition
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.SetSemiring
import Mathlib.ModelTheory.Satisfiability
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.InfiniteAdeleRing
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CompleteLattice.SetLike
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.Order.Nucleus
import Mathlib.Order.Types.Defs
import Mathlib.Order.UpperLower.Relative
import Mathlib.RepresentationTheory.Subrepresentation
import Mathlib.RingTheory.Binomial
import Mathlib.RingTheory.DedekindDomain.FiniteAdeleRing
import Mathlib.RingTheory.DedekindDomain.PID
import Mathlib.RingTheory.DividedPowers.DPMorphism
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.GradedAlgebra.AlgHom
import Mathlib.RingTheory.GradedAlgebra.FiniteType
import Mathlib.RingTheory.HahnSeries.PowerSeries
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.IntegralClosure.Algebra.Ideal
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalRing.Quotient
import Mathlib.RingTheory.Polynomial.IsIntegral
import Mathlib.RingTheory.Polynomial.Resultant.Basic
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.RingTheory.PowerSeries.Substitution
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RingHom.Injective
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.Valuation.Discrete.IsDiscreteValuationRing
import Mathlib.RingTheory.Valuation.LocalSubring
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.SetTheory.Ordinal.Principal
import Mathlib.SetTheory.ZFC.Ordinal
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Corecursion
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Majorized
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.Polynomial.Core
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.Order.Module
import Mathlib.Topology.Algebra.Order.Support
import Mathlib.Topology.MetricSpace.Cover
import Mathlib.Util.AliasIn
import Std.Data.ExtHashMap.Basic
import Std.Data.ExtTreeMap.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Http.Data.Headers.Basic
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Std.Time.DateTime.WallTime
public import Definitions.Def_AlgebraicCurve_Correspondence
import Definitions.Def_AlgebraicCurve_PlacesOverDVR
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
namespace P2MW.S_Algebra_isUnramifiedAt_of_height_eq_one_of_not_mem_of_ramificationIndexAlong_eq_one_of_centre

set_option autoImplicit false

universe u

open IsLocalRing

namespace E9Bridge

theorem exists_valuationSubring_of_height_eq_one
    (R : Type u) [CommRing R] [IsDomain R] [IsNoetherianRing R] [IsIntegrallyClosed R]
    (K : Type u) [Field K] [Algebra R K] [IsFractionRing R K]
    (Q : Ideal R) [Q.IsPrime] (hQ : Q.height = 1) :
    ∃ V : ValuationSubring K,
      (∀ x : K, x ∈ V ↔ ∃ r s : R, s ∉ Q ∧ x * algebraMap R K s = algebraMap R K r) ∧
      IsPrincipalIdealRing V ∧
      (∀ r : R, algebraMap R K r ∈ V) ∧
      (∀ r : R, algebraMap R K r ∈ V.nonunits ↔ r ∈ Q) := by
  classical

  set S := Localization.AtPrime Q with hS
  have hQ0 : Q ≠ ⊥ := by
    rintro rfl
    rw [Ideal.height_bot] at hQ
    exact zero_ne_one hQ
  have hle : Q.primeCompl ≤ nonZeroDivisors R := Q.primeCompl_le_nonZeroDivisors
  haveI : IsIntegrallyClosed S := isIntegrallyClosed_of_isLocalization S Q.primeCompl hle
  have hmne : maximalIdeal S ≠ ⊥ := by
    intro h
    apply hQ0
    have := IsLocalization.AtPrime.comap_maximalIdeal S Q
    rw [h] at this
    rw [← this]
    exact Ideal.comap_bot_of_injective _ (IsLocalization.injective S hle)
  have hnf : ¬ IsField S := (IsLocalRing.isField_iff_maximalIdeal_eq).not.mpr hmne
  haveI : Ring.KrullDimLE 1 S := ⟨by
    change ringKrullDim S ≤ 1
    rw [IsLocalization.AtPrime.ringKrullDim_eq_height Q S, hQ]
    exact le_rfl⟩
  have hexu : ∃! P : Ideal S, P ≠ ⊥ ∧ P.IsPrime := by
    refine ⟨maximalIdeal S, ⟨hmne, inferInstance⟩, fun P hP => ?_⟩
    haveI := hP.2
    exact IsLocalRing.eq_maximalIdeal (Ideal.IsPrime.isMaximal_of_ne_bot hP.2 hP.1)
  have h03 := (IsDiscreteValuationRing.TFAE S hnf).out 0 3
  haveI hdvr : IsDiscreteValuationRing S := h03.mpr (And.intro inferInstance hexu)

  letI algSK : Algebra S K := (IsLocalization.lift (M := Q.primeCompl) (g := algebraMap R K)
    (fun s => IsUnit.mk0 _ ((map_ne_zero_iff _ (IsFractionRing.injective R K)).mpr
      (nonZeroDivisors.ne_zero (hle s.2))))).toAlgebra
  haveI : IsScalarTower R S K := IsScalarTower.of_algebraMap_eq fun r =>
    (IsLocalization.lift_eq _ r).symm
  haveI : IsFractionRing S K := IsFractionRing.isFractionRing_of_isDomain_of_isLocalization Q.primeCompl S K
  have hinjSK : Function.Injective (algebraMap S K) := IsFractionRing.injective S K

  let V : ValuationSubring K :=
    { (algebraMap S K).range with
      mem_or_inv_mem' := fun x => by
        rcases ValuationRing.isInteger_or_isInteger S x with ⟨y, hy⟩ | ⟨y, hy⟩
        · exact Or.inl ⟨y, hy⟩
        · exact Or.inr ⟨y, hy⟩ }
  have hVmem : ∀ x : K, x ∈ V ↔ ∃ y : S, algebraMap S K y = x := fun x => Iff.rfl

  let e : S ≃+* V := RingEquiv.ofBijective
    ((algebraMap S K).codRestrict V.toSubring fun y => ⟨y, rfl⟩)
    ⟨fun a b h => hinjSK (congrArg Subtype.val h), fun ⟨x, y, hy⟩ => ⟨y, Subtype.ext hy⟩⟩
  refine ⟨V, ?_, ?_, ?_, ?_⟩
  · intro x
    rw [hVmem]
    constructor
    · rintro ⟨y, rfl⟩
      obtain ⟨⟨r, s⟩, rfl⟩ := IsLocalization.mk'_surjective Q.primeCompl y
      refine ⟨r, s, s.2, ?_⟩
      rw [IsScalarTower.algebraMap_apply R S K, IsScalarTower.algebraMap_apply R S K, ← map_mul,
        IsLocalization.mk'_spec]
    · rintro ⟨r, s, hs, hx⟩
      refine ⟨IsLocalization.mk' S r (⟨s, hs⟩ : Q.primeCompl), ?_⟩
      have hs0 : algebraMap R K s ≠ 0 :=
        (map_ne_zero_iff _ (IsFractionRing.injective R K)).mpr fun h => hs (h ▸ Q.zero_mem)
      apply mul_right_cancel₀ hs0
      rw [hx, IsScalarTower.algebraMap_apply R S K s, ← map_mul, IsLocalization.mk'_spec,
        ← IsScalarTower.algebraMap_apply]
  · exact IsPrincipalIdealRing.of_surjective e.toRingHom e.surjective
  · intro r
    exact ⟨algebraMap R S r, (IsScalarTower.algebraMap_apply R S K r).symm⟩
  · intro r
    have hmem : algebraMap R K r ∈ V := ⟨algebraMap R S r, (IsScalarTower.algebraMap_apply R S K r).symm⟩
    have hcoe : algebraMap R K r = ((⟨algebraMap R K r, hmem⟩ : V) : K) := rfl
    rw [hcoe, ValuationSubring.coe_mem_nonunits_iff, IsLocalRing.mem_maximalIdeal, mem_nonunits_iff]
    have he : e (algebraMap R S r) = ⟨algebraMap R K r, hmem⟩ :=
      Subtype.ext (IsScalarTower.algebraMap_apply R S K r).symm
    rw [← he]
    constructor
    · intro hnu
      by_contra hrQ
      exact hnu ((IsLocalization.map_units S (⟨r, hrQ⟩ : Q.primeCompl)).map e)
    · intro hrQ hu
      have hu' : IsUnit (algebraMap R S r) := by
        simpa using hu.map e.symm
      exact ((IsLocalization.AtPrime.isUnit_to_map_iff S Q r).mp hu') hrQ

theorem exists_place_of_height_eq_one
    (L : Type) [Field L] (F : Type) [Field F] [Algebra L F]
    (R : Type) [CommRing R] [IsDomain R] [IsNoetherianRing R] [IsIntegrallyClosed R]
    [Algebra R F] [IsFractionRing R F]
    (Q : Ideal R) [Q.IsPrime] (hQ : Q.height = 1)
    (hL : ∀ c : L, ∃ a b : R, b ∉ Q ∧ algebraMap L F c * algebraMap R F b = algebraMap R F a) :
    ∃ w : AlgebraicCurve.Place L F,
      (∀ x : F, x ∈ w.toValuationSubring ↔ ∃ r s : R, s ∉ Q ∧ x * algebraMap R F s = algebraMap R F r) ∧
      (∀ r : R, algebraMap R F r ∈ w.toValuationSubring) ∧
      (∀ r : R, algebraMap R F r ∈ w.toValuationSubring.nonunits ↔ r ∈ Q) ∧
      (∀ r : R, 0 ≤ w.ord (algebraMap R F r)) ∧
      (∀ r : R, r ≠ 0 → (0 < w.ord (algebraMap R F r) ↔ r ∈ Q)) := by
  classical
  obtain ⟨V, hV, hPIR, hRV, hnu⟩ := exists_valuationSubring_of_height_eq_one R F Q hQ
  have hQ0 : Q ≠ ⊥ := by
    rintro rfl
    rw [Ideal.height_bot] at hQ
    exact zero_ne_one hQ

  have hLV : ∀ c : L, algebraMap L F c ∈ V := by
    intro c
    obtain ⟨a, b, hb, hab⟩ := hL c
    have hbV : algebraMap R F b ∈ V := hRV b
    have hbu : IsUnit (⟨algebraMap R F b, hbV⟩ : V) := by
      by_contra hnu'
      have : algebraMap R F b ∈ V.nonunits := by
        have hcoe : algebraMap R F b = ((⟨algebraMap R F b, hbV⟩ : V) : F) := rfl
        rw [hcoe, ValuationSubring.coe_mem_nonunits_iff, IsLocalRing.mem_maximalIdeal]
        exact hnu'
      exact hb ((hnu b).mp this)
    have hb0 : algebraMap R F b ≠ 0 := by
      intro h0
      apply hbu.ne_zero
      exact Subtype.ext h0
    have hc : algebraMap L F c = algebraMap R F a * (algebraMap R F b)⁻¹ := by
      rw [← hab, mul_inv_cancel_right₀ hb0]
    rw [hc]
    have hval : V.valuation (algebraMap R F b) = 1 := (V.valuation_eq_one_iff ⟨_, hbV⟩).mp hbu
    have hinv : (algebraMap R F b)⁻¹ ∈ V := (V.valuation_le_one_iff _).mp (by rw [map_inv₀, hval, inv_one])
    exact mul_mem (hRV a) hinv

  have hVtop : V ≠ ⊤ := by
    obtain ⟨q, hqQ, hq0⟩ := Q.ne_bot_iff.mp hQ0
    intro htop
    have hqnu : algebraMap R F q ∈ V.nonunits := (hnu q).mpr hqQ
    rw [ValuationSubring.mem_nonunits_iff_or] at hqnu
    rcases hqnu with h0 | hninv
    · exact hq0 ((map_eq_zero_iff _ (IsFractionRing.injective R F)).mp h0)
    · exact hninv (htop ▸ Subring.mem_top _)
  let w : AlgebraicCurve.Place L F :=
    { toValuationSubring := V
      algebraMap_mem' := hLV
      ne_top' := hVtop
      isPrincipalIdealRing' := hPIR }
  have hwV : w.toValuationSubring = V := rfl

  have hord0 : ∀ r : R, 0 ≤ w.ord (algebraMap R F r) := by
    intro r
    rcases eq_or_ne r 0 with rfl | hr
    · simp
    have hr0 : algebraMap R F r ≠ 0 := (map_ne_zero_iff _ (IsFractionRing.injective R F)).mpr hr
    by_cases hu : IsUnit (⟨algebraMap R F r, hRV r⟩ : w.toValuationSubring)
    · obtain ⟨u, hu⟩ := hu
      have := w.ord_coe_unit u
      rw [hu] at this
      exact this.symm.le
    · have hmax : (⟨algebraMap R F r, hRV r⟩ : w.toValuationSubring) ∈
          IsLocalRing.maximalIdeal w.toValuationSubring := by
        rwa [IsLocalRing.mem_maximalIdeal]
      exact ((w.mem_maximalIdeal_iff_ord_pos hr0 (hRV r)).mp hmax).le
  have hordQ : ∀ r : R, r ≠ 0 → (0 < w.ord (algebraMap R F r) ↔ r ∈ Q) := by
    intro r hr
    have hr0 : algebraMap R F r ≠ 0 := (map_ne_zero_iff _ (IsFractionRing.injective R F)).mpr hr
    rw [← w.mem_maximalIdeal_iff_ord_pos hr0 (hRV r), ← ValuationSubring.coe_mem_nonunits_iff]
    exact hnu r
  exact ⟨w, hV, hRV, hnu, hord0, hordQ⟩

theorem height_under_eq_one
    (R : Type) [CommRing R] [IsDomain R] [IsNoetherianRing R] [IsIntegrallyClosed R]
    (S : Type) [CommRing S] [IsDomain S] [IsNoetherianRing S] [Algebra R S] [Module.Finite R S] [FaithfulSMul R S]
    (Q : Ideal S) [Q.IsPrime] (hQ : Q.height = 1) : (Q.under R).height = 1 := by
  apply le_antisymm
  · obtain ⟨l, hlast, hlen⟩ := Ideal.exists_ltSeries_length_eq_height (Q.under R)
    haveI : Q.LiesOver l.last.asIdeal := by rw [hlast]; infer_instance
    obtain ⟨L, hLlen, hLlast, -⟩ := Ideal.exists_ltSeries_of_hasGoingDown l Q
    have h1 : (L.length : ℕ∞) ≤ Order.height L.last := Order.length_le_height_last
    rw [hLlast, ← PrimeSpectrum.height_eq_orderHeight, hLlen] at h1
    calc (Q.under R).height = l.length := by exact_mod_cast hlen.symm
      _ ≤ Q.height := h1
      _ = 1 := hQ
  · have hQ0 : Q ≠ ⊥ := by
      rintro rfl; rw [Ideal.height_bot] at hQ; exact zero_ne_one hQ
    obtain ⟨q, hqQ, hq0⟩ := Q.ne_bot_iff.mp hQ0
    have hne : Q.under R ≠ ⊥ :=
      Ideal.comap_ne_bot_of_integral_mem hq0 hqQ (Algebra.IsIntegral.isIntegral q)
    have hlt : (⊥ : Ideal R) < Q.under R := bot_lt_iff_ne_bot.mpr hne
    have := Ideal.height_add_one_le_of_lt_of_isPrime hlt
    rw [Ideal.height_bot, zero_add] at this
    exact this

theorem isAlgebraic_residueField
    (R S : Type) [CommRing R] [CommRing S] [Algebra R S] [Algebra.IsIntegral R S]
    (P : Ideal R) [P.IsPrime] (Q : Ideal S) [Q.IsPrime] [Q.LiesOver P]
    [Algebra (Localization.AtPrime P) (Localization.AtPrime Q)] [Localization.AtPrime.IsLiesOverAlgebra P Q] :
    Algebra.IsAlgebraic (IsLocalRing.ResidueField (Localization.AtPrime P))
      (IsLocalRing.ResidueField (Localization.AtPrime Q)) := by
  classical
  have hcomp : (algebraMap (IsLocalRing.ResidueField (Localization.AtPrime P))
      (IsLocalRing.ResidueField (Localization.AtPrime Q))).comp
        ((IsLocalRing.residue (Localization.AtPrime P)).comp (algebraMap R (Localization.AtPrime P))) =
      ((IsLocalRing.residue (Localization.AtPrime Q)).comp (algebraMap S (Localization.AtPrime Q))).comp
        (algebraMap R S) := by
    ext r
    simp only [RingHom.comp_apply]
    change IsLocalRing.ResidueField.map _ (IsLocalRing.residue _ _) = _
    rw [IsLocalRing.ResidueField.map_residue, ← IsScalarTower.algebraMap_apply, IsScalarTower.algebraMap_apply R S]
  have hint : ∀ a : S, IsIntegral (IsLocalRing.ResidueField (Localization.AtPrime P))
      (IsLocalRing.residue (Localization.AtPrime Q) (algebraMap S (Localization.AtPrime Q) a)) := fun a =>
    (Algebra.IsIntegral.isIntegral (R := R) a).map_of_comp_eq _ _ hcomp
  refine ⟨fun x => ?_⟩
  obtain ⟨y, rfl⟩ := IsLocalRing.residue_surjective x
  obtain ⟨⟨a, t⟩, rfl⟩ := IsLocalization.mk'_surjective Q.primeCompl y

  have ht : IsUnit (algebraMap S (Localization.AtPrime Q) t) := IsLocalization.map_units _ t
  have ht0 : IsLocalRing.residue (Localization.AtPrime Q) (algebraMap S _ t) ≠ 0 := by
    rw [Ne, IsLocalRing.residue_eq_zero_iff, IsLocalRing.mem_maximalIdeal, mem_nonunits_iff, not_not]
    exact ht
  have hmk : IsLocalRing.residue (Localization.AtPrime Q) (IsLocalization.mk' (Localization.AtPrime Q) a t) =
      IsLocalRing.residue _ (algebraMap S _ a) * (IsLocalRing.residue _ (algebraMap S _ t))⁻¹ := by
    rw [eq_mul_inv_iff_mul_eq₀ ht0, ← map_mul, IsLocalization.mk'_spec]
  rw [hmk]
  exact (hint a).isAlgebraic.mul (hint t).isAlgebraic.inv

theorem isUnramifiedAt_of_map_le
    (R S : Type) [CommRing R] [CommRing S] [IsDomain S] [Algebra R S] [Algebra.IsIntegral R S]
    [Algebra.EssFiniteType R S]
    (Q : Ideal S) [Q.IsPrime]
    (h0 : ∀ n : ℕ, n ≠ 0 → (n : R) ∉ Q.under R)
    (key : Q.map (algebraMap S (Localization.AtPrime Q)) ≤
      (Q.under R).map (algebraMap R (Localization.AtPrime Q))) :
    Algebra.IsUnramifiedAt R Q := by
  classical
  letI := Localization.AtPrime.algebraOfLiesOver (Q.under R) Q
  haveI : IsScalarTower R (Localization.AtPrime (Q.under R)) (Localization.AtPrime Q) :=
    IsScalarTower.of_algebraMap_eq fun x => by
      rw [RingHom.algebraMap_toAlgebra, Localization.localRingHom_to_map, ← IsScalarTower.algebraMap_apply]
  have hmap : (IsLocalRing.maximalIdeal (Localization.AtPrime (Q.under R))).map
      (algebraMap _ (Localization.AtPrime Q)) = IsLocalRing.maximalIdeal (Localization.AtPrime Q) := by
    rw [← Localization.AtPrime.map_eq_maximalIdeal, Ideal.map_map,
      ← IsScalarTower.algebraMap_eq R (Localization.AtPrime (Q.under R)) (Localization.AtPrime Q),
      ← Localization.AtPrime.map_eq_maximalIdeal]
    apply le_antisymm
    · rw [IsScalarTower.algebraMap_eq R S (Localization.AtPrime Q), ← Ideal.map_map]
      exact Ideal.map_mono Ideal.map_comap_le
    · exact key
  haveI : Algebra.EssFiniteType S (Localization.AtPrime Q) := Algebra.EssFiniteType.of_isLocalization _ Q.primeCompl
  haveI : Algebra.EssFiniteType R (Localization.AtPrime Q) := Algebra.EssFiniteType.comp R S (Localization.AtPrime Q)
  haveI : Algebra.EssFiniteType (Localization.AtPrime (Q.under R)) (Localization.AtPrime Q) :=
    Algebra.EssFiniteType.of_comp R _ _
  haveI : CharZero (IsLocalRing.ResidueField (Localization.AtPrime (Q.under R))) := by
    refine charZero_of_inj_zero fun n hn => ?_
    by_contra hn0
    have hu : IsUnit (algebraMap R (Localization.AtPrime (Q.under R)) (n : R)) :=
      IsLocalization.map_units _ (⟨_, h0 n hn0⟩ : (Q.under R).primeCompl)
    have hres : IsLocalRing.residue _ (algebraMap R (Localization.AtPrime (Q.under R)) (n : R)) = (n : _) := by
      simp only [map_natCast]
    rw [hn, IsLocalRing.residue_eq_zero_iff, IsLocalRing.mem_maximalIdeal, mem_nonunits_iff] at hres
    exact hres hu
  haveI : Algebra.IsAlgebraic (IsLocalRing.ResidueField (Localization.AtPrime (Q.under R)))
      (IsLocalRing.ResidueField (Localization.AtPrime Q)) := isAlgebraic_residueField R S (Q.under R) Q
  have hFU : Algebra.FormallyUnramified (Localization.AtPrime (Q.under R)) (Localization.AtPrime Q) :=
    Algebra.FormallyUnramified.of_map_maximalIdeal hmap
  haveI : Algebra.FormallyUnramified R (Localization.AtPrime (Q.under R)) :=
    Algebra.FormallyUnramified.of_isLocalization (Q.under R).primeCompl
  exact Algebra.FormallyUnramified.comp R (Localization.AtPrime (Q.under R)) (Localization.AtPrime Q)

theorem mem_of_ord_nonneg {L F : Type} [Field L] [Field F] [Algebra L F] (w : AlgebraicCurve.Place L F)
    {x : F} (hx : x ≠ 0) (h : 0 ≤ w.ord x) : x ∈ w.toValuationSubring := by
  by_contra hxn
  rcases w.toValuationSubring.mem_or_inv_mem x with hmem | hinv
  · exact hxn hmem
  · have hnu : ¬ IsUnit (⟨x⁻¹, hinv⟩ : w.toValuationSubring) := by
      intro hu
      apply hxn
      have hval : w.toValuationSubring.valuation x⁻¹ = 1 :=
        (w.toValuationSubring.valuation_eq_one_iff ⟨_, hinv⟩).mp hu
      refine (w.toValuationSubring.valuation_le_one_iff _).mp ?_
      rw [← inv_inv x, map_inv₀, hval, inv_one]
    have hpos := (w.mem_maximalIdeal_iff_ord_pos (inv_ne_zero hx) hinv).mp
      (by rwa [IsLocalRing.mem_maximalIdeal])
    rw [w.ord_inv] at hpos
    omega

open AlgebraicCurve in
set_option maxHeartbeats 6400000 in
set_option synthInstance.maxHeartbeats 1600000 in

theorem isUnramifiedAt_of_height_eq_one_of_not_mem_of_ramificationIndexAlong_eq_one
    (L : Type) [Field L] [CharZero L]
    (A : Type) [CommRing A] [IsDomain A] [IsDiscreteValuationRing A] [Algebra A L] [IsFractionRing A L]
    (F : Type) [Field F] [Algebra L F] [Algebra A F] [IsScalarTower A L F]
    (F' : Type) [Field F'] [Algebra L F'] [Algebra A F'] [IsScalarTower A L F']
    (φ : F' →ₐ[L] F)
    (B : Type) [CommRing B] [IsDomain B] [IsIntegrallyClosed B] [Algebra A B] [Algebra B F] [IsScalarTower A B F]
    [IsFractionRing B F]
    (B' : Type) [CommRing B'] [IsDomain B'] [IsNoetherianRing B'] [IsIntegrallyClosed B'] [Algebra A B'] [Algebra B' F']
    [IsScalarTower A B' F'] [IsFractionRing B' F']
    [Algebra B' B] [IsScalarTower A B' B] [Module.Finite B' B]
    (hι : ∀ x : B', algebraMap B F (algebraMap B' B x) = φ (algebraMap B' F' x))
    (hint : φ.toRingHom.IsIntegral)
    (Q : Ideal B) [Q.IsPrime] (hQ1 : Q.height = 1)
    (he : ∀ w : AlgebraicCurve.Place L F, (∀ r : B, 0 ≤ w.ord (algebraMap B F r)) →
      (∀ r : B, r ≠ 0 → (0 < w.ord (algebraMap B F r) ↔ r ∈ Q)) →
      AlgebraicCurve.Place.ramificationIndexAlong φ w = 1)
    (ϖ : A) (hϖ : IsLocalRing.maximalIdeal A = Ideal.span {ϖ})
    (hϖQ : algebraMap A B ϖ ∉ Q) :
    Algebra.IsUnramifiedAt B' Q := by
  classical
  haveI : IsNoetherianRing B :=
    isNoetherian_of_tower B' (inferInstance : IsNoetherian B' B)
  have hinjBF : Function.Injective (algebraMap B F) := IsFractionRing.injective B F
  have hinjB'F' : Function.Injective (algebraMap B' F') := IsFractionRing.injective B' F'
  have hinjφ : Function.Injective φ := φ.toRingHom.injective
  have hinjι : Function.Injective (algebraMap B' B) := by
    intro x y hxy
    have h := congrArg (algebraMap B F) hxy
    rw [hι, hι] at h
    exact hinjB'F' (hinjφ h)
  haveI : FaithfulSMul B' B := (faithfulSMul_iff_algebraMap_injective _ _).mpr hinjι
  have hirr : Irreducible ϖ := (IsDiscreteValuationRing.irreducible_iff_uniformizer ϖ).mpr hϖ
  have hϖQ' : algebraMap A B' ϖ ∉ Q.under B' := by
    rw [Ideal.under_def, Ideal.mem_comap, ← IsScalarTower.algebraMap_apply]; exact hϖQ

  have hAQ : ∀ (C : Type) [CommRing C] [Algebra A C] (P : Ideal C) [P.IsPrime],
      algebraMap A C ϖ ∉ P → ∀ a : A, a ≠ 0 → algebraMap A C a ∉ P := by
    intro C _ _ P _ hP a ha haP
    obtain ⟨n, u, rfl⟩ := IsDiscreteValuationRing.eq_unit_mul_pow_irreducible ha hirr
    rw [map_mul, map_pow] at haP
    rcases (Ideal.IsPrime.mem_or_mem inferInstance haP) with hu | hpow
    · exact (Ideal.IsPrime.ne_top inferInstance) (Ideal.eq_top_of_isUnit_mem _ hu ((Units.isUnit u).map _))
    · exact hP (Ideal.IsPrime.mem_of_pow_mem inferInstance n hpow)

  have hLfrac : ∀ (E : Type) [Field E] [Algebra L E] [Algebra A E] [IsScalarTower A L E]
      (C : Type) [CommRing C] [Algebra A C] [Algebra C E] [IsScalarTower A C E] (P : Ideal C) [P.IsPrime],
      algebraMap A C ϖ ∉ P →
      ∀ c : L, ∃ a b : C, b ∉ P ∧ algebraMap L E c * algebraMap C E b = algebraMap C E a := by
    intro E _ _ _ _ C _ _ _ _ P _ hP c
    obtain ⟨x, y, hy, rfl⟩ := IsFractionRing.div_surjective (A := A) c
    have hy0 : y ≠ 0 := nonZeroDivisors.ne_zero hy
    refine ⟨algebraMap A C x, algebraMap A C y, hAQ C P hP y hy0, ?_⟩
    have hyL : algebraMap A L y ≠ 0 := (map_ne_zero_iff _ (IsFractionRing.injective A L)).mpr hy0
    rw [← IsScalarTower.algebraMap_apply A C E, ← IsScalarTower.algebraMap_apply A C E,
      IsScalarTower.algebraMap_apply A L E y, IsScalarTower.algebraMap_apply A L E x, map_div₀,
      div_mul_cancel₀ _ ((map_ne_zero_iff _ (algebraMap L E).injective).mpr hyL)]

  obtain ⟨w, hwmem, hwA, hwnu, hword0, hwordQ⟩ :=
    exists_place_of_height_eq_one L F B Q hQ1 (hLfrac F B Q hϖQ)

  obtain ⟨f, hf0, hf1⟩ : ∃ f : F', f ≠ 0 ∧ w.ord (φ f) = 1 := by
    letI := AlgebraicCurve.algebraAlong φ
    haveI := AlgebraicCurve.isIntegral_along φ hint
    obtain ⟨f, hf0, hf⟩ := w.exists_ord_eq_ramificationIndex (F := F')
    refine ⟨f, hf0, ?_⟩
    have : AlgebraicCurve.Place.ramificationIndex (F := F') w = AlgebraicCurve.Place.ramificationIndexAlong φ w := rfl
    rw [this, he w hword0 hwordQ] at hf
    exact_mod_cast hf

  have hQ'1 : (Q.under B').height = 1 := height_under_eq_one B' B Q hQ1
  obtain ⟨w', hw'mem, hw'A, hw'nu, hw'ord0, hw'ordQ⟩ :=
    exists_place_of_height_eq_one L F' B' (Q.under B') hQ'1 (hLfrac F' B' (Q.under B') hϖQ')

  let W : ValuationSubring F' := w.toValuationSubring.comap φ.toRingHom
  have hW : ∀ x : F', x ∈ W ↔ φ x ∈ w.toValuationSubring := fun _ => Iff.rfl
  have hw'W : w'.toValuationSubring ≤ W := by
    intro x hx
    rw [hW]
    obtain ⟨r, s, hs, hx⟩ := (hw'mem x).mp hx
    refine (hwmem _).mpr ⟨algebraMap _ _ r, algebraMap _ _ s, fun h => hs h, ?_⟩
    have := congrArg φ hx
    rw [map_mul] at this
    rw [hι, hι]
    exact this
  have hQ'0 : Q.under B' ≠ ⊥ := by
    intro h; rw [h, Ideal.height_bot] at hQ'1; exact zero_ne_one hQ'1
  have hWtop : W ≠ ⊤ := by
    obtain ⟨q, hqQ, hq0⟩ := (Q.under B').ne_bot_iff.mp hQ'0
    intro htop
    have hmemW : (algebraMap B' F' q)⁻¹ ∈ W := htop ▸ Subring.mem_top _
    rw [hW, map_inv₀, ← hι] at hmemW
    have hnu : algebraMap B F (algebraMap B' B q) ∈ w.toValuationSubring.nonunits := (hwnu _).mpr hqQ
    rw [ValuationSubring.mem_nonunits_iff_or] at hnu
    rcases hnu with h0 | hninv
    · exact hq0 (hinjι (hinjBF (by rw [h0, map_zero, map_zero])))
    · exact hninv hmemW
  have hWeq : w'.toValuationSubring = W := ValuationSubring.eq_of_le_of_ne_top _ hw'W hWtop

  have hordA' : ∀ s : B', s ∉ Q.under B' → w.ord (φ (algebraMap B' F' s)) = 0 := by
    intro s hs
    rw [← hι]
    have hs' : algebraMap B' B s ∉ Q := hs
    have hne : algebraMap B' B s ≠ 0 := fun h => hs' (h ▸ Q.zero_mem)
    have h0 := hword0 (algebraMap B' B s)
    have h1 := (hwordQ _ hne).not.mpr hs'
    omega

  obtain ⟨r, hrQ', hr1⟩ : ∃ r : B', r ∈ Q.under B' ∧ w.ord (algebraMap B F (algebraMap B' B r)) = 1 := by
    have hif0 : φ f ≠ 0 := fun h => hf0 (hinjφ (h.trans (map_zero φ).symm))
    have hfW : f ∈ W := (hW f).mpr (mem_of_ord_nonneg w hif0 (by rw [hf1]; norm_num))
    rw [← hWeq] at hfW
    obtain ⟨r, s, hs, hrs⟩ := (hw'mem f).mp hfW
    have hs0 : algebraMap B' F' s ≠ 0 := fun h =>
      hs ((show s = 0 from hinjB'F' (by rw [h, map_zero])) ▸ Ideal.zero_mem _)
    have := congrArg φ hrs
    rw [map_mul] at this
    have hs0K : φ (algebraMap B' F' s) ≠ 0 := fun h => hs0 (hinjφ (h.trans (map_zero φ).symm))
    have hord := congrArg w.ord this
    rw [w.ord_mul hif0 hs0K, hf1, hordA' s hs, add_zero] at hord
    refine ⟨r, ?_, by rw [hι]; exact hord.symm⟩
    have hr0 : algebraMap B' B r ≠ 0 := by
      intro h
      have : w.ord (φ (algebraMap B' F' r)) = 0 := by rw [← hι, h]; simp
      omega
    change algebraMap B' B r ∈ Q
    refine (hwordQ _ hr0).mp ?_
    rw [hι, ← hord]; norm_num

  have hr0K : algebraMap B F (algebraMap B' B r) ≠ 0 := by
    intro h; rw [h] at hr1; simp at hr1
  have key : Q.map (algebraMap B (Localization.AtPrime Q)) ≤ (Q.under B').map (algebraMap B' (Localization.AtPrime Q)) := by
    rw [Ideal.map_le_iff_le_comap]
    intro q hq
    rw [Ideal.mem_comap]
    rcases eq_or_ne q 0 with rfl | hq0
    · rw [map_zero]; exact Ideal.zero_mem _
    have hq0K : algebraMap B F q ≠ 0 := (map_ne_zero_iff _ hinjBF).mpr hq0
    have hordq : 1 ≤ w.ord (algebraMap B F q) := (hwordQ q hq0).mpr hq
    have hx : algebraMap B F q * (algebraMap B F (algebraMap B' B r))⁻¹ ∈ w.toValuationSubring := by
      refine mem_of_ord_nonneg w (mul_ne_zero hq0K (inv_ne_zero hr0K)) ?_
      rw [w.ord_mul hq0K (inv_ne_zero hr0K), w.ord_inv, hr1]
      omega
    obtain ⟨b, t, ht, hbt⟩ := (hwmem _).mp hx
    have heq : q * t = algebraMap B' B r * b := by
      apply hinjBF
      rw [map_mul, map_mul, ← hbt]
      field_simp
    have htu : IsUnit (algebraMap B (Localization.AtPrime Q) t) :=
      IsLocalization.map_units _ (⟨t, ht⟩ : Q.primeCompl)
    have := congrArg (algebraMap B (Localization.AtPrime Q)) heq
    rw [map_mul, map_mul] at this
    have hq' : algebraMap B (Localization.AtPrime Q) q =
        algebraMap B (Localization.AtPrime Q) (algebraMap B' B r) *
          (algebraMap B (Localization.AtPrime Q) b * ↑(htu.unit⁻¹)) := by
      rw [← mul_assoc, ← this, mul_assoc, IsUnit.mul_val_inv, mul_one]
    rw [hq', ← IsScalarTower.algebraMap_apply]
    exact Ideal.mul_mem_right _ _ (Ideal.mem_map_of_mem _ hrQ')

  haveI : CharZero A := (algebraMap A L).charZero
  refine isUnramifiedAt_of_map_le B' B Q (fun n hn => ?_) key
  have hnA : (n : A) ≠ 0 := Nat.cast_ne_zero.mpr hn
  have := hAQ B' (Q.under B') hϖQ' (n : A) hnA
  rwa [map_natCast] at this

end E9Bridge

open E9Bridge in

theorem solution
    (L : Type) [Field L] [CharZero L]
    (A : Type) [CommRing A] [IsDomain A] [IsDiscreteValuationRing A] [Algebra A L] [IsFractionRing A L]
    (F : Type) [Field F] [Algebra L F] [Algebra A F] [IsScalarTower A L F]
    (F' : Type) [Field F'] [Algebra L F'] [Algebra A F'] [IsScalarTower A L F']
    (φ : F' →ₐ[L] F)
    (B : Type) [CommRing B] [IsDomain B] [IsIntegrallyClosed B] [Algebra A B] [Algebra B F] [IsScalarTower A B F]
    [IsFractionRing B F]
    (B' : Type) [CommRing B'] [IsDomain B'] [IsNoetherianRing B'] [IsIntegrallyClosed B'] [Algebra A B'] [Algebra B' F']
    [IsScalarTower A B' F'] [IsFractionRing B' F']
    [Algebra B' B] [IsScalarTower A B' B] [Module.Finite B' B]
    (hι : ∀ x : B', algebraMap B F (algebraMap B' B x) = φ (algebraMap B' F' x))
    (hint : φ.toRingHom.IsIntegral)
    (Q : Ideal B) [Q.IsPrime] (hQ1 : Q.height = 1)
    (he : ∀ w : AlgebraicCurve.Place L F, (∀ r : B, 0 ≤ w.ord (algebraMap B F r)) →
      (∀ r : B, r ≠ 0 → (0 < w.ord (algebraMap B F r) ↔ r ∈ Q)) →
      AlgebraicCurve.Place.ramificationIndexAlong φ w = 1)
    (ϖ : A) (hϖ : IsLocalRing.maximalIdeal A = Ideal.span {ϖ})
    (hϖQ : algebraMap A B ϖ ∉ Q) :
    Algebra.IsUnramifiedAt B' Q :=
  isUnramifiedAt_of_height_eq_one_of_not_mem_of_ramificationIndexAlong_eq_one L A F F' φ B B' hι hint Q hQ1 he ϖ hϖ hϖQ
