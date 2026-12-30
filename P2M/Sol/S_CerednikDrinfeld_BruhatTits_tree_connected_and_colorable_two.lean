module
import Batteries.Data.ByteArray
import Batteries.Recycling.RBTree.Basic
import Batteries.Tactic.OpenPrivate
import Mathlib.Algebra.AddConstMap.Equiv
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Category.MonCat.Colimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Field.Shrink
import Mathlib.Algebra.Field.ULift
import Mathlib.Algebra.Free
import Mathlib.Algebra.Group.Equiv.Finite
import Mathlib.Algebra.Lie.UniversalEnveloping
import Mathlib.Algebra.Lie.Weights.Basic
import Mathlib.Algebra.Module.Lattice
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Positive.Field
import Mathlib.Algebra.PresentedMonoid.Basic
import Mathlib.Algebra.QuadraticAlgebra.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicGeometry.Group.Affine
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.AlgebraicTopology.SimplicialObject.Split
import Mathlib.AlgebraicTopology.SimplicialSet.NerveCodiscrete
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.Fourier.FiniteAbelian.Orthogonality
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.Normed.Module.MStructure
import Mathlib.Analysis.Real.Hyperreal
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Bicategory.LocallyDiscrete
import Mathlib.CategoryTheory.Limits.FintypeCat
import Mathlib.CategoryTheory.Limits.Shapes.FiniteMultiequalizer
import Mathlib.CategoryTheory.Limits.Shapes.Reflexive
import Mathlib.CategoryTheory.Limits.Shapes.WideEqualizers
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.CategoryTheory.Sites.NonabelianCohomology.H1
import Mathlib.CategoryTheory.WithTerminal.FinCategory
import Mathlib.Combinatorics.Additive.VerySmallDoubling
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Derangements.Finite
import Mathlib.Combinatorics.Digraph.Basic
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Coloring.EdgeLabeling
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Finite
import Mathlib.Combinatorics.SimpleGraph.Finsubgraph
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Combinatorics.Young.YoungDiagram
import Mathlib.Computability.ContextFreeGrammar
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Computability.TuringMachine.ToPartrec
import Mathlib.Data.BitVec
import Mathlib.Data.DFinsupp.FiniteInfinite
import Mathlib.Data.DFinsupp.Multiset
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.Fintype.Shrink
import Mathlib.Data.Fintype.WithTopBot
import Mathlib.Data.Holor
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.Semiquot
import Mathlib.Data.Set.Finite.Monad
import Mathlib.Data.Set.PowersetCard
import Mathlib.Data.TwoPointing
import Mathlib.Data.WSeq.Basic
import Mathlib.Dynamics.Circle.RotationNumber.TranslationNumber
import Mathlib.FieldTheory.Finite.Extension
import Mathlib.FieldTheory.IntermediateField.ExtendRight
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.Minpoly.ConjRootClass
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.FieldTheory.PurelyInseparable.AdjoinPthRoots
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Circumcenter
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.Abelianization.Finite
import Mathlib.GroupTheory.FiniteIndexNormalSubgroup
import Mathlib.GroupTheory.FreeGroup.Reduce
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.MonoidLocalization.GrothendieckGroup
import Mathlib.GroupTheory.PushoutI
import Mathlib.GroupTheory.RegularWreathProduct
import Mathlib.GroupTheory.SemidirectProduct
import Mathlib.GroupTheory.SpecificGroups.Alternating
import Mathlib.GroupTheory.SpecificGroups.Quaternion
import Mathlib.InformationTheory.Hamming
import Mathlib.Lean.Thunk
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.FixedDetMatrices
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.RootSystem.Hom
import Mathlib.LinearAlgebra.SpecialLinearGroup
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basis
import Mathlib.LinearAlgebra.SymplecticGroup
import Mathlib.LinearAlgebra.TensorAlgebra.Basis
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.ModelTheory.Algebra.Ring.Basic
import Mathlib.ModelTheory.Arithmetic.Presburger.Basic
import Mathlib.ModelTheory.Graph
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.ClassNumber.FunctionField
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.DirichletCharacter.Orthogonality
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.NumberField.CMField
public import Mathlib.NumberTheory.NumberField.ClassNumber
import Mathlib.NumberTheory.RamificationInertia.Basic
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Booleanisation
import Mathlib.Order.Category.FinBoolAlg
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Concept
import Mathlib.Order.SuccPred.Tree
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Composition.Comp
import Mathlib.Probability.Process.Filtration
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.DedekindDomain.Instances
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.GroupLike
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.Perfectoid.BDeRham
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.Spectrum.Prime.ConstructibleSet
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.Valuation.AlgebraInstances
import Mathlib.RingTheory.Valuation.Extension
import Mathlib.RingTheory.WittVector.DiscreteValuationRing
import Mathlib.SetTheory.Lists
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.SetTheory.ZFC.Class
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Defs
import Mathlib.Tactic.ITauto
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.NormNum.Irrational
import Mathlib.Tactic.NormNum.IsCoprime
import Mathlib.Tactic.NormNum.IsSquare
import Mathlib.Tactic.NormNum.LegendreSymbol
import Mathlib.Tactic.NormNum.ModEq
import Mathlib.Tactic.NormNum.NatLog
import Mathlib.Tactic.NormNum.NatSqrt
import Mathlib.Tactic.NormNum.Ordinal
import Mathlib.Tactic.NormNum.Parity
import Mathlib.Tactic.NormNum.RealSqrt
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.PontryaginDual
import Mathlib.Topology.Category.FinTopCat
import Mathlib.Topology.Category.Profinite.Nobeling.Span
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.Compactification.OnePoint.Basic
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.MetricSpace.BundledFun
import Mathlib.Topology.Sets.Order
import Mathlib.Topology.UniformSpace.CompareReals
import Mathlib.Topology.WithTopology
import Std.Async.Process
import Std.Async.Signal
import Std.Async.System
import Std.Http.Data.Chunk
import Std.Http.Data.Method
import Std.Sync.Broadcast
import Std.Sync.Channel
import Batteries.Control.Nondet.Basic
import Lean.Meta.Tactic.Rewrite
import Mathlib.Algebra.AddConstMap.Basic
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.BigOperators.Ring.Nat
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Closed
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Topology.Basic
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.DualNumber
import Mathlib.Algebra.Exact
import Mathlib.Algebra.Group.Action.Pointwise.Set.Finite
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Jordan.Basic
import Mathlib.Algebra.Lie.Engel
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Pointwise.Stabilizer
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.QuaternionBasis
import Mathlib.Algebra.Ring.Divisibility.Lemmas
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Star.LinearMap
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Formula
import Mathlib.AlgebraicGeometry.Morphisms.Immersion
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.Topology
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.RCLike.Inner
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.CodiscreteCategory
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Additive.Convolution
import Mathlib.Combinatorics.Derangements.Basic
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.Hall.Basic
import Mathlib.Combinatorics.SimpleGraph.Acyclic
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Computability.Halting
import Mathlib.Computability.Language
import Mathlib.Computability.TuringMachine.Config
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.List.AList
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Ordering.Lemmas
import Mathlib.Data.Ordmap.Invariants
import Mathlib.Data.Seq.Basic
import Mathlib.Data.Vector3
import Mathlib.FieldTheory.Minpoly.IsConjRoot
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.Algebra.SmoothFunctions
import Mathlib.Geometry.Manifold.Sheaf.Basic
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Coprod.Basic
import Mathlib.GroupTheory.CoprodI
import Mathlib.GroupTheory.IndexNormal
import Mathlib.GroupTheory.Nilpotent
import Mathlib.GroupTheory.Perm.ConjAct
import Mathlib.GroupTheory.SpecificGroups.Dihedral
import Mathlib.LinearAlgebra.CliffordAlgebra.Star
import Mathlib.LinearAlgebra.Eigenspace.Pi
import Mathlib.LinearAlgebra.FreeAlgebra
import Mathlib.LinearAlgebra.FreeModule.Norm
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
import Mathlib.LinearAlgebra.Projectivization.Cardinality
import Mathlib.LinearAlgebra.Projectivization.Constructions
import Mathlib.LinearAlgebra.QuadraticForm.Prod
import Mathlib.LinearAlgebra.RootSystem.Basic
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.LinearAlgebra.TensorAlgebra.ToTensorPower
import Mathlib.LinearAlgebra.TensorProduct.Decomposition
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.MeasureTheory.Constructions.Cylinders
import Mathlib.MeasureTheory.Function.ConditionalExpectation.Real
import Mathlib.MeasureTheory.MeasurableSpace.PreorderRestrict
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.ClassNumber.AdmissibleAbs
import Mathlib.NumberTheory.ClassNumber.AdmissibleCardPowDegree
import Mathlib.NumberTheory.ClassNumber.Finite
import Mathlib.NumberTheory.DirichletCharacter.Basic
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.FunctionField
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.MulChar.Duality
import Mathlib.NumberTheory.NumberField.Cyclotomic.Embeddings
import Mathlib.NumberTheory.NumberField.Discriminant.Basic
import Mathlib.NumberTheory.NumberField.InfiniteAdeleRing
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.NumberField.Units.Regulator
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.PellMatiyasevic
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.RamificationInertia.Galois
import Mathlib.NumberTheory.Real.GoldenRatio
import Mathlib.Order.Category.BoolAlg
import Mathlib.Order.Category.FinBddDistLat
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Filter.FilterProduct
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.Order.SemiconjSup
import Mathlib.Order.Types.Defs
import Mathlib.Order.UpperLower.Relative
import Mathlib.Probability.Kernel.MeasurableLIntegral
import Mathlib.RepresentationTheory.Intertwining
import Mathlib.RingTheory.Bialgebra.GroupLike
import Mathlib.RingTheory.Binomial
import Mathlib.RingTheory.DedekindDomain.FiniteAdeleRing
import Mathlib.RingTheory.DedekindDomain.PID
import Mathlib.RingTheory.DividedPowers.DPMorphism
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.FreeCommRing
import Mathlib.RingTheory.GradedAlgebra.AlgHom
import Mathlib.RingTheory.GradedAlgebra.HomogeneousLocalization
import Mathlib.RingTheory.HahnSeries.PowerSeries
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.MvPolynomial
import Mathlib.RingTheory.Perfectoid.FontaineTheta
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
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.RingTheory.Valuation.LocalSubring
import Mathlib.RingTheory.WittVector.MulCoeff
import Mathlib.SetTheory.Ordinal.Principal
import Mathlib.SetTheory.ZFC.Ordinal
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Corecursion
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Majorized
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.Polynomial.Core
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Group.CompactOpen
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.Order.Support
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.Category.Profinite.Nobeling.Basic
import Mathlib.Topology.MetricSpace.Cover
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.UniformSpace.AbsoluteValue
import Std.Async.IO
import Std.Data
import Std.Http.Data.Headers
import Std.Internal.Do
import Std.Internal.UV.Signal
import Std.Internal.UV.System
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Std.Time
public import Definitions.Def_CerednikDrinfeld_BruhatTitsTree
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
import Lean.Linter.EnvLinter.Frontend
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
import Lean.Linter.EnvLinter.Basic
import Lean.Linter.MissingDocs
import Lean.Meta.CheckTactic
import Lean.Meta.Tactic
import Lean.Meta.Tactic.Cbv.CbvSimproc
import Lean.Server.CodeActions.Attr
import Aesop.Tree.Data
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CerednikDrinfeld_BruhatTits_tree_connected_and_colorable_two

set_option autoImplicit false
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false

open scoped MatrixGroups Matrix
open CerednikDrinfeld.BruhatTits LT.LatticeTree

noncomputable section

namespace R1BTTree

variable {R : Type} [CommRing R] [IsDomain R] [IsDiscreteValuationRing R]
variable {K : Type} [Field K] [Algebra R K] [IsFractionRing R K]
variable {ϖ : R}

theorem alg_ne_zero {x : R} (hx : x ≠ 0) : algebraMap R K x ≠ 0 :=
  fun h => hx (IsFractionRing.injective R K (by rw [h, map_zero]))

theorem sc_le_iff (c : Kˣ) (L L' : Submodule R (Fin 2 → K)) :
    latticeMap (scalarGL c) L ≤ L' ↔ ∀ w ∈ L, (c : K) • w ∈ L' := by
  constructor
  · intro h w hw
    exact h (mem_latticeMap_scalarGL.mpr ⟨w, hw, rfl⟩)
  · intro h v hv
    obtain ⟨w, hw, rfl⟩ := mem_latticeMap_scalarGL.mp hv
    exact h w hw

theorem algebraMap_smul_mem (L : Submodule R (Fin 2 → K)) (r : R) {w : Fin 2 → K} (hw : w ∈ L) :
    algebraMap R K r • w ∈ L := by
  rw [algebraMap_smul]
  exact L.smul_mem r hw

theorem sc_unit_eq (u : Rˣ) (c : Kˣ) (hc : (c : K) = algebraMap R K u)
    (L : Submodule R (Fin 2 → K)) : latticeMap (scalarGL c) L = L := by
  apply le_antisymm
  · rw [sc_le_iff]
    intro w hw
    rw [hc]
    exact algebraMap_smul_mem L _ hw
  · intro w hw
    refine mem_latticeMap_scalarGL.mpr ⟨((c⁻¹ : Kˣ) : K) • w, ?_, by rw [smul_smul, Units.mul_inv, one_smul]⟩
    have : ((c⁻¹ : Kˣ) : K) = algebraMap R K ↑u⁻¹ := by
      rw [map_units_inv, ← hc, Units.val_inv_eq_inv_val]
    rw [this]
    exact algebraMap_smul_mem L _ hw

def piU (hϖ : Irreducible ϖ) : Kˣ := unitOfNeZero (K := K) hϖ.ne_zero

theorem piU_coe (hϖ : Irreducible ϖ) : ((piU (K := K) hϖ : Kˣ) : K) = algebraMap R K ϖ := rfl

theorem piU_pow_coe (hϖ : Irreducible ϖ) (n : ℕ) :
    ((piU (K := K) hϖ ^ n : Kˣ) : K) = algebraMap R K (ϖ ^ n) := by
  rw [Units.val_pow_eq_pow_val, piU_coe, map_pow]

theorem pow_smul_mem (hϖ : Irreducible ϖ) (L : Submodule R (Fin 2 → K)) (n : ℕ) {w : Fin 2 → K}
    (hw : w ∈ L) : ((piU (K := K) hϖ ^ n : Kˣ) : K) • w ∈ L := by
  rw [piU_pow_coe]
  exact algebraMap_smul_mem L _ hw

theorem sc_pow_le (hϖ : Irreducible ϖ) (L : Submodule R (Fin 2 → K)) (n : ℕ) :
    latticeMap (scalarGL (piU (K := K) hϖ ^ n)) L ≤ L :=
  (sc_le_iff _ _ _).2 fun w hw => pow_smul_mem hϖ L n hw

theorem sc_one_le (hϖ : Irreducible ϖ) (L : Submodule R (Fin 2 → K)) :
    latticeMap (scalarGL (piU (K := K) hϖ)) L ≤ L :=
  (sc_le_iff _ _ _).2 fun w hw => by
    rw [piU_coe]
    exact algebraMap_smul_mem L ϖ hw

theorem sc_sc (c d : Kˣ) (L : Submodule R (Fin 2 → K)) :
    latticeMap (scalarGL c) (latticeMap (scalarGL d) L) = latticeMap (scalarGL (c * d)) L := by
  rw [scalarGL_mul, latticeMap_mul]

theorem sc_one_sc_pow (hϖ : Irreducible ϖ) (L : Submodule R (Fin 2 → K)) (n : ℕ) :
    latticeMap (scalarGL (piU (K := K) hϖ)) (latticeMap (scalarGL (piU (K := K) hϖ ^ n)) L) =
      latticeMap (scalarGL (piU (K := K) hϖ ^ (n + 1))) L := by
  rw [sc_sc, ← pow_succ']

theorem sc_pow_sc_one (hϖ : Irreducible ϖ) (L : Submodule R (Fin 2 → K)) (n : ℕ) :
    latticeMap (scalarGL (piU (K := K) hϖ ^ n)) (latticeMap (scalarGL (piU (K := K) hϖ)) L) =
      latticeMap (scalarGL (piU (K := K) hϖ ^ (n + 1))) L := by
  rw [sc_sc, ← pow_succ]

theorem latticeMap_sup (g : GL (Fin 2) K) (L L' : Submodule R (Fin 2 → K)) :
    latticeMap g (L ⊔ L') = latticeMap g L ⊔ latticeMap g L' :=
  Submodule.map_sup _ _ _

theorem sc_irreducible_eq (hϖ : Irreducible ϖ) {ϖ' : R} (hϖ' : Irreducible ϖ')
    (L : Submodule R (Fin 2 → K)) :
    latticeMap (scalarGL (unitOfNeZero (K := K) hϖ'.ne_zero)) L =
      latticeMap (scalarGL (piU (K := K) hϖ)) L := by
  obtain ⟨u, hu⟩ := IsDiscreteValuationRing.associated_of_irreducible R hϖ hϖ'
  have hunit : (Units.mk0 (algebraMap R K u) (alg_ne_zero u.ne_zero) : K) = algebraMap R K u := rfl
  have hfac : (unitOfNeZero (K := K) hϖ'.ne_zero : Kˣ) =
      piU (K := K) hϖ * Units.mk0 (algebraMap R K u) (alg_ne_zero u.ne_zero) := by
    ext
    rw [Units.val_mul, unitOfNeZero_coe, piU_coe, ← hu, map_mul]
    rfl
  rw [hfac, ← sc_sc, sc_unit_eq u _ hunit]

theorem exists_pow_smul_mem (hϖ : Irreducible ϖ) {L : Submodule R (Fin 2 → K)}
    (hL : IsFullLattice L) (v : Fin 2 → K) :
    ∃ n : ℕ, ((piU (K := K) hϖ ^ n : Kˣ) : K) • v ∈ L := by
  have hv : v ∈ Submodule.span K (L : Set (Fin 2 → K)) := by
    rw [hL.2]
    exact Submodule.mem_top
  induction hv using Submodule.span_induction with
  | mem x hx => exact ⟨0, by rwa [pow_zero, Units.val_one, one_smul]⟩
  | zero => exact ⟨0, by rw [smul_zero]; exact L.zero_mem⟩
  | add x y _ _ hx hy =>
      obtain ⟨m, hm⟩ := hx
      obtain ⟨n, hn⟩ := hy
      refine ⟨m + n, ?_⟩
      rw [smul_add]
      refine L.add_mem ?_ ?_
      · rw [add_comm, pow_add, Units.val_mul, mul_smul]
        exact pow_smul_mem hϖ L n hm
      · rw [pow_add, Units.val_mul, mul_smul]
        exact pow_smul_mem hϖ L m hn
  | smul c x _ hx =>
      obtain ⟨n, hn⟩ := hx
      obtain ⟨a, b, hb, rfl⟩ := IsFractionRing.div_surjective (A := R) c
      have hb0 : b ≠ 0 := nonZeroDivisors.ne_zero hb
      obtain ⟨e, u, hbu⟩ := IsDiscreteValuationRing.eq_unit_mul_pow_irreducible hb0 hϖ
      refine ⟨e + n, ?_⟩
      have hπ : algebraMap R K ϖ ≠ 0 := alg_ne_zero hϖ.ne_zero
      have hu : algebraMap R K u ≠ 0 := alg_ne_zero u.ne_zero
      have key : ((piU (K := K) hϖ ^ (e + n) : Kˣ) : K) * (algebraMap R K a / algebraMap R K b) =
          algebraMap R K (a * ↑u⁻¹) * ((piU (K := K) hϖ ^ n : Kˣ) : K) := by
        rw [hbu, piU_pow_coe, piU_pow_coe, map_mul, map_mul, map_pow, map_pow, map_pow,
          map_units_inv, pow_add]
        field_simp
      rw [smul_smul, key, mul_smul, algebraMap_smul]
      exact L.smul_mem _ hn

theorem exists_sc_pow_le (hϖ : Irreducible ϖ) {L M : Submodule R (Fin 2 → K)}
    (hL : IsFullLattice L) (hM : IsFullLattice M) :
    ∃ n : ℕ, latticeMap (scalarGL (piU (K := K) hϖ ^ n)) M ≤ L := by
  obtain ⟨s, hs⟩ := hM.1
  choose f hf using fun v : Fin 2 → K => exists_pow_smul_mem hϖ hL v
  refine ⟨s.sup f, (sc_le_iff _ _ _).2 ?_⟩
  rw [← hs]
  intro w hw
  induction hw using Submodule.span_induction with
  | mem x hx =>
      have hle : f x ≤ s.sup f := Finset.le_sup (Finset.mem_coe.mp hx)
      obtain ⟨k, hk⟩ := Nat.exists_eq_add_of_le hle
      rw [hk, add_comm, pow_add, Units.val_mul, mul_smul]
      exact pow_smul_mem hϖ L k (hf x)
  | zero =>
      rw [smul_zero]
      exact L.zero_mem
  | add x y _ _ hx hy =>
      rw [smul_add]
      exact L.add_mem hx hy
  | smul r x _ hx =>
      rw [smul_comm]
      exact L.smul_mem r hx

theorem isFullLattice_of_le_of_le {L L' : Submodule R (Fin 2 → K)} (hL : IsFullLattice L)
    (hL'fg : L'.FG) {c : Kˣ} (hle : latticeMap (scalarGL c) L ≤ L') : IsFullLattice L' := by
  refine ⟨hL'fg, ?_⟩
  rw [eq_top_iff, ← (hL.map (scalarGL c)).2]
  exact Submodule.span_mono hle

theorem reachable_of_adjacentLattice {L L' : Submodule R (Fin 2 → K)} (hL : IsFullLattice L)
    (hL' : IsFullLattice L') (h : AdjacentLattice L L') :
    (tree R K).Reachable (Vertex.mk R K L hL) (Vertex.mk R K L' hL') := by
  by_cases heq : Vertex.mk R K L hL = Vertex.mk R K L' hL'
  · rw [heq]
  · exact SimpleGraph.Adj.reachable
      ((tree_adj_iff _ _).2 ⟨heq, Or.inl ⟨L, L', hL, hL', rfl, rfl, h⟩⟩)

theorem sup_sc_pow_eq_of_sup_sc_eq (hϖ : Irreducible ϖ) {L N : Submodule R (Fin 2 → K)}
    (h : N ⊔ latticeMap (scalarGL (piU (K := K) hϖ)) L = L) :
    ∀ k : ℕ, N ⊔ latticeMap (scalarGL (piU (K := K) hϖ ^ (k + 1))) L = L
  | 0 => by rwa [zero_add, pow_one]
  | (k + 1) => by
      have ih := sup_sc_pow_eq_of_sup_sc_eq hϖ h k
      have hN : latticeMap (scalarGL (piU (K := K) hϖ)) N ≤ N := sc_one_le hϖ N
      calc N ⊔ latticeMap (scalarGL (piU (K := K) hϖ ^ (k + 1 + 1))) L
          = N ⊔ (latticeMap (scalarGL (piU (K := K) hϖ)) N ⊔
              latticeMap (scalarGL (piU (K := K) hϖ ^ (k + 1 + 1))) L) := by
            rw [← sup_assoc, sup_eq_left.2 hN]
        _ = N ⊔ latticeMap (scalarGL (piU (K := K) hϖ))
              (N ⊔ latticeMap (scalarGL (piU (K := K) hϖ ^ (k + 1))) L) := by
            rw [latticeMap_sup, sc_one_sc_pow]
        _ = L := by rw [ih, h]

theorem reachable_of_sc_pow_le (hϖ : Irreducible ϖ) :
    ∀ (n : ℕ) (L N : Submodule R (Fin 2 → K)) (hL : IsFullLattice L) (hN : IsFullLattice N),
      latticeMap (scalarGL (piU (K := K) hϖ ^ n)) L ≤ N → N ≤ L →
      (tree R K).Reachable (Vertex.mk R K L hL) (Vertex.mk R K N hN)
  | 0, L, N, hL, hN, h1, h2 => by
      have h1' : L ≤ N := by rwa [pow_zero, scalarGL_one, latticeMap_one] at h1
      obtain rfl : L = N := le_antisymm h1' h2
      rfl
  | (n + 1), L, N, hL, hN, h1, h2 => by
      by_cases hc : N ≤ latticeMap (scalarGL (piU (K := K) hϖ)) L
      ·
        have hN' : IsFullLattice (latticeMap (scalarGL (piU (K := K) hϖ)⁻¹) N) := hN.map _
        have e : Vertex.mk R K N hN = Vertex.mk R K _ hN' :=
          Vertex.mk_eq_mk_iff.2 ⟨(piU (K := K) hϖ)⁻¹, rfl⟩
        rw [e]
        apply reachable_of_sc_pow_le hϖ n L _ hL hN'
        · have := latticeMap_mono (scalarGL (piU (K := K) hϖ)⁻¹) h1
          rwa [sc_sc, pow_succ', inv_mul_cancel_left] at this
        · have := latticeMap_mono (scalarGL (piU (K := K) hϖ)⁻¹) hc
          rwa [sc_sc, inv_mul_cancel, scalarGL_one, latticeMap_one] at this
      ·
        by_cases htop : N ⊔ latticeMap (scalarGL (piU (K := K) hϖ)) L = L
        · have hall := sup_sc_pow_eq_of_sup_sc_eq hϖ htop n
          have hNL : L ≤ N := by
            calc L = N ⊔ latticeMap (scalarGL (piU (K := K) hϖ ^ (n + 1))) L := hall.symm
              _ ≤ N := sup_le le_rfl h1
          obtain rfl : L = N := le_antisymm hNL h2
          rfl
        · have hL'fg : (N ⊔ latticeMap (scalarGL (piU (K := K) hϖ)) L).FG :=
            hN.1.sup (hL.map _).1
          have hL'full : IsFullLattice (N ⊔ latticeMap (scalarGL (piU (K := K) hϖ)) L) :=
            isFullLattice_of_le_of_le hL hL'fg le_sup_right
          have hlt1 : latticeMap (scalarGL (piU (K := K) hϖ)) L <
              N ⊔ latticeMap (scalarGL (piU (K := K) hϖ)) L :=
            lt_of_le_of_ne le_sup_right fun h => hc (h ▸ le_sup_left)
          have hlt2 : N ⊔ latticeMap (scalarGL (piU (K := K) hϖ)) L < L :=
            lt_of_le_of_ne (sup_le h2 (sc_one_le hϖ L)) htop
          have hadj : AdjacentLattice L (N ⊔ latticeMap (scalarGL (piU (K := K) hϖ)) L) :=
            ⟨ϖ, hϖ, hlt1, hlt2⟩
          refine (reachable_of_adjacentLattice hL hL'full hadj).trans ?_
          apply reachable_of_sc_pow_le hϖ n _ N hL'full hN
          · rw [latticeMap_sup, sc_pow_sc_one]
            exact sup_le (sc_pow_le hϖ N n) h1
          · exact le_sup_left

theorem tree_connected : (tree R K).Connected := by
  obtain ⟨ϖ, hϖ⟩ := IsDiscreteValuationRing.exists_irreducible R
  rw [SimpleGraph.connected_iff_exists_forall_reachable]
  refine ⟨stdVertex R K, fun y => ?_⟩
  induction y using Quotient.inductionOn with
  | h M =>
    obtain ⟨M, hM⟩ := M
    change (tree R K).Reachable (Vertex.mk R K (stdLattice R K) isFullLattice_stdLattice)
      (Vertex.mk R K M hM)
    obtain ⟨n, hn⟩ := exists_sc_pow_le hϖ (isFullLattice_stdLattice (R := R) (K := K)) hM
    have hN : IsFullLattice (latticeMap (scalarGL (piU (K := K) hϖ ^ n)) M) := hM.map _
    have e : Vertex.mk R K M hM = Vertex.mk R K _ hN :=
      Vertex.mk_eq_mk_iff.2 ⟨piU (K := K) hϖ ^ n, rfl⟩
    rw [e]
    obtain ⟨m, hm⟩ := exists_sc_pow_le hϖ hN (isFullLattice_stdLattice (R := R) (K := K))
    exact reachable_of_sc_pow_le hϖ m _ _ isFullLattice_stdLattice hN hm hn

theorem exists_gl_latticeMap_stdLattice_eq {L : Submodule R (Fin 2 → K)} (hL : IsFullLattice L) :
    ∃ g : GL (Fin 2) K, latticeMap g (stdLattice R K) = L := by
  haveI : Submodule.IsLattice K L := ⟨hL.1, hL.2⟩
  have hrank : Module.finrank R L = 2 := by
    rw [Submodule.IsLattice.finrank_of_pi K L, Fintype.card_fin]
  let b : Module.Basis (Fin 2) R L := Module.finBasisOfFinrankEq R L hrank
  let bK : Module.Basis (Fin 2) K (Fin 2 → K) := b.extendOfIsLattice K
  let e : Module.Basis (Fin 2) K (Fin 2 → K) := Pi.basisFun K (Fin 2)
  let g : GL (Fin 2) K :=
    ⟨e.toMatrix bK, bK.toMatrix e, e.toMatrix_mul_toMatrix_flip bK, bK.toMatrix_mul_toMatrix_flip e⟩
  refine ⟨g, ?_⟩
  have hcol : ∀ j, mulVecLinR (R := R) g (Pi.single j 1) = ((b j : L) : Fin 2 → K) := by
    intro j
    rw [mulVecLinR_apply, mulVec_single_one]
    funext i
    change e.toMatrix bK i j = _
    rw [Module.Basis.toMatrix_apply, Pi.basisFun_repr, Module.Basis.extendOfIsLattice_apply]
  rw [latticeMap, stdLattice_eq_span, Submodule.map_span, ← Set.range_comp]
  have hfun : (mulVecLinR (R := R) g) ∘ (fun j => (Pi.single j 1 : Fin 2 → K)) =
      fun j => ((b j : L) : Fin 2 → K) := funext hcol
  rw [hfun]
  have h2 := congrArg (Submodule.map L.subtype) b.span_eq
  rw [Submodule.map_span, Submodule.map_top, Submodule.range_subtype, ← Set.range_comp] at h2
  exact h2

theorem exists_gl_smul_stdVertex_eq (x : Vertex R K) : ∃ g : GL (Fin 2) K, g • stdVertex R K = x := by
  induction x using Quotient.inductionOn with
  | h L =>
    obtain ⟨L, hL⟩ := L
    obtain ⟨g, hg⟩ := exists_gl_latticeMap_stdLattice_eq hL
    refine ⟨g, ?_⟩
    change Vertex.mk R K (latticeMap g (stdLattice R K)) _ = Vertex.mk R K L hL
    exact Vertex.mk_eq_mk_iff.2 (hg ▸ Homothetic.refl _)

theorem exists_unit_mul_zpow (hϖ : Irreducible ϖ) (c : Kˣ) :
    ∃ (m : ℤ) (u : Rˣ), (c : K) = algebraMap R K u * algebraMap R K ϖ ^ m := by
  obtain ⟨a, b, hb, hab⟩ := IsFractionRing.div_surjective (A := R) (c : K)
  have hb0 : b ≠ 0 := nonZeroDivisors.ne_zero hb
  have ha0 : a ≠ 0 := by
    rintro rfl
    rw [map_zero, zero_div] at hab
    exact c.ne_zero hab.symm
  obtain ⟨i, u, hu⟩ := IsDiscreteValuationRing.eq_unit_mul_pow_irreducible ha0 hϖ
  obtain ⟨j, w, hw⟩ := IsDiscreteValuationRing.eq_unit_mul_pow_irreducible hb0 hϖ
  refine ⟨(i : ℤ) - j, u * w⁻¹, ?_⟩
  have hπ : algebraMap R K ϖ ≠ 0 := alg_ne_zero hϖ.ne_zero
  have hwK : algebraMap R K w ≠ 0 := alg_ne_zero w.ne_zero
  rw [← hab, hu, hw, Units.val_mul, map_mul, map_mul, map_mul, map_pow, map_pow, map_units_inv,
    zpow_sub₀ hπ, zpow_natCast, zpow_natCast]
  field_simp

theorem zpow_exp_unique_aux (hϖ : Irreducible ϖ) {m m' : ℤ} {u u' : Rˣ} (hle : m ≤ m')
    (h : algebraMap R K u * algebraMap R K ϖ ^ m = algebraMap R K u' * algebraMap R K ϖ ^ m') :
    m = m' := by
  obtain ⟨k, rfl⟩ := Int.le.dest hle
  have hπ : algebraMap R K ϖ ≠ 0 := alg_ne_zero hϖ.ne_zero
  rw [zpow_add₀ hπ, zpow_natCast, mul_comm (algebraMap R K ϖ ^ m), ← mul_assoc] at h
  have h' : (u : R) * ϖ ^ 0 = u' * ϖ ^ k := by
    apply IsFractionRing.injective R K
    rw [pow_zero, mul_one, map_mul, map_pow]
    exact mul_right_cancel₀ (zpow_ne_zero m hπ) h
  have hk : 0 = k := IsDiscreteValuationRing.unit_mul_pow_congr_pow hϖ hϖ u u' 0 k h'
  subst hk
  simp

theorem zpow_exp_unique (hϖ : Irreducible ϖ) {m m' : ℤ} {u u' : Rˣ}
    (h : algebraMap R K u * algebraMap R K ϖ ^ m = algebraMap R K u' * algebraMap R K ϖ ^ m') :
    m = m' := by
  rcases le_total m m' with hle | hle
  · exact zpow_exp_unique_aux hϖ hle h
  · exact (zpow_exp_unique_aux hϖ hle h.symm).symm

def zv (hϖ : Irreducible ϖ) (c : Kˣ) : ℤ := (exists_unit_mul_zpow (K := K) hϖ c).choose

theorem zv_spec (hϖ : Irreducible ϖ) (c : Kˣ) :
    ∃ u : Rˣ, (c : K) = algebraMap R K u * algebraMap R K ϖ ^ zv hϖ c :=
  (exists_unit_mul_zpow (K := K) hϖ c).choose_spec

theorem zv_eq (hϖ : Irreducible ϖ) {c : Kˣ} {m : ℤ} (u : Rˣ)
    (h : (c : K) = algebraMap R K u * algebraMap R K ϖ ^ m) : zv hϖ c = m := by
  obtain ⟨u', hu'⟩ := zv_spec hϖ c
  exact zpow_exp_unique hϖ (hu'.symm.trans h)

theorem zv_mul (hϖ : Irreducible ϖ) (c d : Kˣ) : zv hϖ (c * d) = zv hϖ c + zv hϖ d := by
  obtain ⟨u, hu⟩ := zv_spec hϖ c
  obtain ⟨w, hw⟩ := zv_spec hϖ d
  apply zv_eq hϖ (u * w)
  rw [Units.val_mul, hu, hw, Units.val_mul, map_mul, zpow_add₀ (alg_ne_zero hϖ.ne_zero)]
  ring

theorem zv_of_eq_unit (hϖ : Irreducible ϖ) {c : Kˣ} (u : Rˣ) (h : (c : K) = algebraMap R K u) :
    zv hϖ c = 0 :=
  zv_eq hϖ u (by rw [h, zpow_zero, mul_one])

theorem zv_of_eq_unit_mul_pow (hϖ : Irreducible ϖ) {c : Kˣ} (u : Rˣ) (k : ℕ)
    (h : (c : K) = algebraMap R K (u * ϖ ^ k)) : zv hϖ c = k :=
  zv_eq hϖ u (by rw [h, map_mul, map_pow, zpow_natCast])

theorem zv_inv (hϖ : Irreducible ϖ) (c : Kˣ) : zv hϖ c⁻¹ = -zv hϖ c := by
  have h1 : zv hϖ (c⁻¹ * c) = 0 := by
    rw [inv_mul_cancel]
    exact zv_of_eq_unit hϖ 1 (by rw [Units.val_one, Units.val_one, map_one])
  rw [zv_mul] at h1
  omega

theorem exists_matrix_of_latticeMap_le {h : GL (Fin 2) K}
    (hle : latticeMap h (stdLattice R K) ≤ stdLattice R K) :
    ∃ M : Matrix (Fin 2) (Fin 2) R, M.map (algebraMap R K) = (h : Matrix (Fin 2) (Fin 2) K) := by
  have hcol : ∀ i j, IsLocalization.IsInteger R ((h : Matrix (Fin 2) (Fin 2) K) i j) := by
    intro i j
    have hj : (h : Matrix (Fin 2) (Fin 2) K) *ᵥ (Pi.single j 1) ∈ stdLattice R K :=
      hle (mulVec_mem_latticeMap (single_one_mem_stdLattice R K j))
    have := hj i
    rwa [mulVec_single_one] at this
  choose a ha using hcol
  exact ⟨Matrix.of fun i j => a i j, by ext i j; exact ha i j⟩

theorem det_coe_eq {h : GL (Fin 2) K} {M : Matrix (Fin 2) (Fin 2) R}
    (hM : M.map (algebraMap R K) = (h : Matrix (Fin 2) (Fin 2) K)) :
    (h : Matrix (Fin 2) (Fin 2) K).det = algebraMap R K M.det := by
  rw [← hM, RingHom.map_det, RingHom.mapMatrix_apply]

theorem latticeMap_eq_of_isUnit_det {h : GL (Fin 2) K} {M : Matrix (Fin 2) (Fin 2) R}
    (hM : M.map (algebraMap R K) = (h : Matrix (Fin 2) (Fin 2) K)) (hdet : IsUnit M.det) :
    latticeMap h (stdLattice R K) = stdLattice R K := by
  obtain ⟨Mu, hMu⟩ := (Matrix.isUnit_iff_isUnit_det M).mpr hdet
  refine (latticeMap_stdLattice_eq_iff_mem_range h).mpr ⟨Mu, ?_⟩
  ext i j
  rw [Matrix.GeneralLinearGroup.map_apply, ← hM, hMu, Matrix.map_apply]

theorem zv_det_eq_one (hϖ : Irreducible ϖ) (h : GL (Fin 2) K)
    (h1 : latticeMap (scalarGL (piU (K := K) hϖ)) (stdLattice R K) < latticeMap h (stdLattice R K))
    (h2 : latticeMap h (stdLattice R K) < stdLattice R K) :
    zv hϖ (Matrix.GeneralLinearGroup.det h) = 1 := by
  set h' : GL (Fin 2) K := h⁻¹ * scalarGL (piU (K := K) hϖ) with hh'
  have hhh' : h * h' = scalarGL (piU (K := K) hϖ) := by rw [hh', mul_inv_cancel_left]
  have h1' : latticeMap h' (stdLattice R K) ≤ stdLattice R K := by
    have := latticeMap_mono h⁻¹ h1.le
    rwa [latticeMap_inv_latticeMap, ← latticeMap_mul] at this
  obtain ⟨M, hM⟩ := exists_matrix_of_latticeMap_le h2.le
  obtain ⟨M', hM'⟩ := exists_matrix_of_latticeMap_le h1'
  have hdet : M.det * M'.det = ϖ ^ 2 := by
    apply IsFractionRing.injective R K
    rw [map_mul, ← det_coe_eq hM, ← det_coe_eq hM', ← Matrix.det_mul,
      ← Matrix.GeneralLinearGroup.coe_mul, hhh', scalarGL_coe, Matrix.det_smul, Matrix.det_one,
      mul_one, Fintype.card_fin, map_pow, piU_coe]
  have hM0 : M.det ≠ 0 := fun h0 => by
    rw [h0, zero_mul] at hdet
    exact pow_ne_zero 2 hϖ.ne_zero hdet.symm
  have hM'0 : M'.det ≠ 0 := fun h0 => by
    rw [h0, mul_zero] at hdet
    exact pow_ne_zero 2 hϖ.ne_zero hdet.symm
  obtain ⟨a, u, hu⟩ := IsDiscreteValuationRing.eq_unit_mul_pow_irreducible hM0 hϖ
  obtain ⟨b, u', hu'⟩ := IsDiscreteValuationRing.eq_unit_mul_pow_irreducible hM'0 hϖ
  have hab : a + b = 2 := by
    apply IsDiscreteValuationRing.unit_mul_pow_congr_pow hϖ hϖ (u * u') 1 (a + b) 2
    rw [Units.val_one, one_mul, ← hdet, hu, hu', Units.val_mul]
    ring
  have ha : a ≠ 0 := by
    rintro rfl
    apply h2.ne
    apply latticeMap_eq_of_isUnit_det hM
    rw [hu, pow_zero, mul_one]
    exact u.isUnit
  have hb : b ≠ 0 := by
    rintro rfl
    apply h1.ne
    have e : latticeMap h' (stdLattice R K) = stdLattice R K :=
      latticeMap_eq_of_isUnit_det hM' (by rw [hu', pow_zero, mul_one]; exact u'.isUnit)
    calc latticeMap (scalarGL (piU (K := K) hϖ)) (stdLattice R K)
        = latticeMap h (latticeMap h' (stdLattice R K)) := by rw [← latticeMap_mul, hhh']
      _ = latticeMap h (stdLattice R K) := by rw [e]
  have ha1 : a = 1 := by omega
  apply zv_of_eq_unit_mul_pow hϖ u 1
  rw [Matrix.GeneralLinearGroup.val_det_apply, det_coe_eq hM, hu, ha1]

def rep (x : Vertex R K) : GL (Fin 2) K := (exists_gl_smul_stdVertex_eq x).choose

theorem rep_spec (x : Vertex R K) : rep x • stdVertex R K = x :=
  (exists_gl_smul_stdVertex_eq x).choose_spec

def color (hϖ : Irreducible ϖ) (x : Vertex R K) : ZMod 2 :=
  (zv (K := K) hϖ (Matrix.GeneralLinearGroup.det (rep x)) : ZMod 2)

theorem two_mul_cast_zmod_two (k : ℤ) : ((2 * k : ℤ) : ZMod 2) = 0 := by
  rw [Int.cast_mul]
  have : ((2 : ℤ) : ZMod 2) = 0 := by decide
  rw [this, zero_mul]

theorem color_eq (hϖ : Irreducible ϖ) {x : Vertex R K} {g : GL (Fin 2) K}
    (hg : g • stdVertex R K = x) :
    color hϖ x = (zv (K := K) hϖ (Matrix.GeneralLinearGroup.det g) : ZMod 2) := by
  have hfix : Vertex.act (g⁻¹ * rep x) (stdVertex R K) = stdVertex R K := by
    rw [← gl_smul_def, mul_smul, rep_spec, ← hg, inv_smul_smul]
  obtain ⟨c, M, hM⟩ := (Vertex.act_stdVertex_eq_iff _).mp hfix

  have hdetM : zv (K := K) hϖ (Matrix.GeneralLinearGroup.det (scalarGL c * (g⁻¹ * rep x))) = 0 := by
    rw [← hM, Matrix.GeneralLinearGroup.map_det]
    exact zv_of_eq_unit hϖ (Matrix.GeneralLinearGroup.det M) rfl
  have hsc : Matrix.GeneralLinearGroup.det (scalarGL c : GL (Fin 2) K) = c * c := by
    ext
    rw [Matrix.GeneralLinearGroup.val_det_apply, scalarGL_coe, Matrix.det_smul, Matrix.det_one,
      mul_one, Fintype.card_fin, Units.val_mul, pow_two]
  rw [map_mul, map_mul, map_inv, hsc, zv_mul, zv_mul, zv_mul, zv_inv] at hdetM
  have hz : zv (K := K) hϖ (Matrix.GeneralLinearGroup.det (rep x)) =
      zv (K := K) hϖ (Matrix.GeneralLinearGroup.det g) + 2 * (-zv hϖ c) := by omega
  unfold color
  rw [hz, Int.cast_add, two_mul_cast_zmod_two, add_zero]

theorem color_ne_of_vertRel (hϖ : Irreducible ϖ) {x y : Vertex R K} (h : VertRel R K x y) :
    color hϖ x ≠ color hϖ y := by
  obtain ⟨L, L', hL, hL', rfl, rfl, ϖ', hϖ', h1, h2⟩ := h
  rw [sc_irreducible_eq hϖ hϖ'] at h1
  obtain ⟨g, rfl⟩ := exists_gl_latticeMap_stdLattice_eq hL
  obtain ⟨g', rfl⟩ := exists_gl_latticeMap_stdLattice_eq hL'
  have hx : g • stdVertex R K = Vertex.mk R K (latticeMap g (stdLattice R K)) hL := rfl
  have hy : g' • stdVertex R K = Vertex.mk R K (latticeMap g' (stdLattice R K)) hL' := rfl
  rw [color_eq hϖ hx, color_eq hϖ hy]
  have k1 : latticeMap (scalarGL (piU (K := K) hϖ)) (stdLattice R K) <
      latticeMap (g⁻¹ * g') (stdLattice R K) := by
    have := (latticeMap_lt_latticeMap_iff g⁻¹).2 h1
    rwa [← latticeMap_mul, ← latticeMap_mul, ← latticeMap_mul, ← scalarGL_mul_comm,
      inv_mul_cancel_right] at this
  have k2 : latticeMap (g⁻¹ * g') (stdLattice R K) < stdLattice R K := by
    have := (latticeMap_lt_latticeMap_iff g⁻¹).2 h2
    rwa [← latticeMap_mul, latticeMap_inv_latticeMap] at this
  have hone := zv_det_eq_one hϖ (g⁻¹ * g') k1 k2
  rw [map_mul, map_inv, zv_mul, zv_inv] at hone
  have hz : zv (K := K) hϖ (Matrix.GeneralLinearGroup.det g') =
      zv (K := K) hϖ (Matrix.GeneralLinearGroup.det g) + 1 := by omega
  rw [hz, Int.cast_add, Int.cast_one]
  have key : ∀ t : ZMod 2, t ≠ t + 1 := by decide
  exact key _

theorem color_ne_of_adj (hϖ : Irreducible ϖ) {x y : Vertex R K} (h : (tree R K).Adj x y) :
    color hϖ x ≠ color hϖ y := by
  rw [tree_adj_iff] at h
  obtain ⟨-, h | h⟩ := h
  · exact color_ne_of_vertRel hϖ h
  · exact (color_ne_of_vertRel hϖ h).symm

theorem tree_colorable_two : (tree R K).Colorable 2 := by
  obtain ⟨ϖ, hϖ⟩ := IsDiscreteValuationRing.exists_irreducible R
  have C : (tree R K).Coloring (ZMod 2) :=
    SimpleGraph.Coloring.mk (color hϖ) fun hadj => color_ne_of_adj hϖ hadj
  have := C.colorable
  rwa [ZMod.card] at this

end R1BTTree

end

open R1BTTree in
theorem solution
    (R : Type) [CommRing R] [IsDomain R] [IsDiscreteValuationRing R]
    (K : Type) [Field K] [Algebra R K] [IsFractionRing R K] :
    (tree R K).Connected ∧ (tree R K).Colorable 2 :=
  ⟨tree_connected, tree_colorable_two⟩
