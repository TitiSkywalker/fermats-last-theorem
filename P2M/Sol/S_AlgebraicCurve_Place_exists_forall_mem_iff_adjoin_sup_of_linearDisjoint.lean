module
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Field.Shrink
import Mathlib.Algebra.Field.ULift
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.Lie.UniversalEnveloping
import Mathlib.Algebra.Lie.Weights.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Subalgebra
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Order.Ring.Ordering.Defs
import Mathlib.Algebra.PresentedMonoid.Basic
import Mathlib.Algebra.QuadraticAlgebra.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Star.Subsemiring
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.AlgebraicTopology.SimplicialObject.Split
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Convex.Cone.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.Fourier.FiniteAbelian.Orthogonality
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.Normed.Module.MStructure
import Mathlib.Analysis.Real.Hyperreal
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Analysis.VonNeumannAlgebra.Basic
import Mathlib.CategoryTheory.Groupoid.Subgroupoid
import Mathlib.CategoryTheory.Limits.FintypeCat
import Mathlib.CategoryTheory.Limits.Shapes.FiniteMultiequalizer
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.CategoryTheory.WithTerminal.FinCategory
import Mathlib.Combinatorics.Additive.VerySmallDoubling
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Derangements.Finite
import Mathlib.Combinatorics.Digraph.Basic
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.Quiver.Subquiver
import Mathlib.Combinatorics.SimpleGraph.Coloring.EdgeLabeling
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Finite
import Mathlib.Combinatorics.SimpleGraph.Ends.Defs
import Mathlib.Combinatorics.SimpleGraph.Finsubgraph
import Mathlib.Combinatorics.SimpleGraph.Prod
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Combinatorics.Young.YoungDiagram
import Mathlib.Computability.Language
import Mathlib.Computability.TuringMachine.ToPartrec
import Mathlib.Data.DFinsupp.FiniteInfinite
import Mathlib.Data.Fin.Fin2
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
import Mathlib.Data.WSeq.Basic
import Mathlib.FieldTheory.Finite.Extension
import Mathlib.FieldTheory.IntermediateField.ExtendRight
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.Minpoly.ConjRootClass
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.FieldTheory.PurelyInseparable.AdjoinPthRoots
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Circumcenter
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.GroupTheory.Abelianization.Finite
import Mathlib.GroupTheory.Coprod.Basic
import Mathlib.GroupTheory.FiniteIndexNormalSubgroup
import Mathlib.GroupTheory.FreeGroup.Reduce
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.SpecificGroups.Alternating
import Mathlib.GroupTheory.SpecificGroups.Quaternion
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.CliffordAlgebra.Basic
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.FixedDetMatrices
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.Projectivization.Subspace
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.MeasureTheory.Measure.MeasuredSets
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Algebra.Ring.Basic
import Mathlib.ModelTheory.Types
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.ClassNumber.FunctionField
import Mathlib.NumberTheory.DirichletCharacter.Orthogonality
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.NumberField.ClassNumber
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.Order.Booleanisation
import Mathlib.Order.Category.FinBoolAlg
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Concept
import Mathlib.Order.Heyting.Regular
import Mathlib.Order.PFilter
import Mathlib.Order.Partition.Basic
import Mathlib.Order.Shrink
import Mathlib.Order.Sublocale
import Mathlib.Order.SuccPred.Tree
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Process.Filtration
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.AdicCompletion.Algebra
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.Homogeneous.Subsemiring
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.Perfection
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.Truncated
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
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.CWComplex.Classical.Basic
import Mathlib.Topology.Category.FinTopCat
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib.Topology.Category.Profinite.Nobeling.Span
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.Compactification.OnePoint.Basic
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.MetricSpace.BundledFun
import Mathlib.Topology.Sets.Order
import Mathlib.Topology.WithTopology
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime.Timestamp
import Batteries.Control.Nondet.Basic
import Lean.Meta.Tactic.Rewrite
import Mathlib.Algebra.BigOperators.Ring.Nat
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.CharP.Pi
import Mathlib.Algebra.CharP.Subring
import Mathlib.Algebra.Group.Action.Pointwise.Set.Finite
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Jordan.Basic
import Mathlib.Algebra.Lie.Engel
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Pointwise.Stabilizer
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Ring.Divisibility.Lemmas
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.Algebra.Star.LinearMap
import Mathlib.Algebra.Star.NonUnitalSubsemiring
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Formula
import Mathlib.AlgebraicGeometry.Morphisms.Immersion
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Convex.Cone.Closure
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.RCLike.Inner
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.CategoryTheory.Groupoid.Basic
import Mathlib.CategoryTheory.Groupoid.VertexGroup
import Mathlib.CategoryTheory.Limits.Shapes.Countable
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Additive.Convolution
import Mathlib.Combinatorics.Derangements.Basic
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.Hall.Basic
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Metric
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Sum
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Computability.Halting
import Mathlib.Computability.TuringMachine.Config
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.List.AList
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Ordering.Lemmas
import Mathlib.Data.Ordmap.Invariants
import Mathlib.Data.Seq.Basic
import Mathlib.FieldTheory.Minpoly.IsConjRoot
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.Algebra.SmoothFunctions
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.IndexNormal
import Mathlib.GroupTheory.Nilpotent
import Mathlib.GroupTheory.Perm.ConjAct
import Mathlib.GroupTheory.SpecificGroups.Dihedral
import Mathlib.LinearAlgebra.Eigenspace.Pi
import Mathlib.LinearAlgebra.FreeModule.Norm
import Mathlib.LinearAlgebra.Projectivization.Constructions
import Mathlib.LinearAlgebra.QuadraticForm.IsometryEquiv
import Mathlib.LinearAlgebra.TensorAlgebra.ToTensorPower
import Mathlib.LinearAlgebra.TensorProduct.Decomposition
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.MeasureTheory.Constructions.Cylinders
import Mathlib.MeasureTheory.Function.ConditionalExpectation.Real
import Mathlib.MeasureTheory.MeasurableSpace.PreorderRestrict
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.MeasureTheory.SetSemiring
import Mathlib.ModelTheory.Satisfiability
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
import Mathlib.NumberTheory.NumberField.Discriminant.Basic
import Mathlib.NumberTheory.NumberField.InfiniteAdeleRing
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNorm
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.RamificationInertia.Galois
import Mathlib.NumberTheory.Real.GoldenRatio
import Mathlib.Order.Category.BoolAlg
import Mathlib.Order.Category.FinBddDistLat
import Mathlib.Order.CompleteLattice.SetLike
import Mathlib.Order.Filter.FilterProduct
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Nucleus
import Mathlib.Order.Types.Defs
import Mathlib.Order.UpperLower.Relative
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Binomial
import Mathlib.RingTheory.DedekindDomain.FiniteAdeleRing
import Mathlib.RingTheory.DividedPowers.DPMorphism
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.GradedAlgebra.AlgHom
import Mathlib.RingTheory.HahnSeries.PowerSeries
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Polynomial.IsIntegral
import Mathlib.RingTheory.Polynomial.Resultant.Basic
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.RingTheory.PowerSeries.Substitution
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RingHom.Injective
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.StandardSmoothCotangent
import Mathlib.RingTheory.Valuation.Discrete.IsDiscreteValuationRing
import Mathlib.RingTheory.Valuation.LocalSubring
import Mathlib.RingTheory.WittVector.InitTail
import Mathlib.SetTheory.Ordinal.Principal
import Mathlib.SetTheory.ZFC.Ordinal
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Corecursion
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Majorized
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.Polynomial.Core
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Group.CompactOpen
import Mathlib.Topology.Algebra.Order.Module
import Mathlib.Topology.Algebra.Order.Support
import Mathlib.Topology.Category.Profinite.AsLimit
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.Category.Profinite.Nobeling.Basic
import Mathlib.Topology.ClopenBox
import Mathlib.Topology.MetricSpace.Cover
import Mathlib.Topology.Separation.Connected
import Mathlib.Util.AliasIn
import Std.Data.ExtHashMap.Basic
import Std.Data.ExtTreeMap.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Http.Data.Headers.Basic
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Std.Time.DateTime.WallTime
public import Definitions.Def_AlgebraicCurve_DivisorClassGroup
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
namespace P2MW.S_AlgebraicCurve_Place_exists_forall_mem_iff_adjoin_sup_of_linearDisjoint

set_option autoImplicit false

open AlgebraicCurve IsLocalRing

set_option maxHeartbeats 3200000 in

theorem solution
    {k₀ L F : Type} [Field k₀] [Field L] [Field F] [Algebra k₀ L] [Algebra k₀ F] [Algebra L F] [IsScalarTower k₀ L F]
    (F₀ : IntermediateField k₀ F) (K₁ : IntermediateField k₀ L)
    (hgen : IntermediateField.adjoin k₀ (Set.range (algebraMap L F)) ⊔ F₀ = ⊤)
    (hld : ∀ (n : ℕ) (c : Fin n → L) (a : Fin n → F), (∀ i, a i ∈ IntermediateField.adjoin k₀ (⇑(algebraMap L F) '' (↑K₁ : Set L)) ⊔ F₀) →
      LinearIndependent ↥K₁ c → ∑ i, algebraMap L F (c i) * a i = 0 → ∀ i, a i = 0)
    (hdvr : ∀ O : ValuationSubring F, (∀ x : L, algebraMap L F x ∈ O) → O ≠ ⊤ → IsPrincipalIdealRing ↥O)
    (V₁ : ValuationSubring ↥(IntermediateField.adjoin k₀ (⇑(algebraMap L F) '' (↑K₁ : Set L)) ⊔ F₀))
    (hK₁V : ∀ (x : ↥K₁) (hx : algebraMap L F (x : L) ∈ IntermediateField.adjoin k₀ (⇑(algebraMap L F) '' (↑K₁ : Set L)) ⊔ F₀),
      (⟨algebraMap L F (x : L), hx⟩ : ↥(IntermediateField.adjoin k₀ (⇑(algebraMap L F) '' (↑K₁ : Set L)) ⊔ F₀)) ∈ V₁)
    (hV₁ : V₁ ≠ ⊤) :
    ∃ P : Place L F, ∀ f : ↥(IntermediateField.adjoin k₀ (⇑(algebraMap L F) '' (↑K₁ : Set L)) ⊔ F₀), (f : F) ∈ P.toValuationSubring ↔ f ∈ V₁ := by
  classical
  let ι₁ : ↥(IntermediateField.adjoin k₀ (⇑(algebraMap L F) '' (↑K₁ : Set L)) ⊔ F₀) →+* F := algebraMap ↥(IntermediateField.adjoin k₀ (⇑(algebraMap L F) '' (↑K₁ : Set L)) ⊔ F₀) F
  have hι₁ : ∀ f : ↥(IntermediateField.adjoin k₀ (⇑(algebraMap L F) '' (↑K₁ : Set L)) ⊔ F₀), ι₁ f = (f : F) := fun f => rfl

  have hK₁mem : ∀ x : ↥K₁, algebraMap L F (x : L) ∈ IntermediateField.adjoin k₀ (⇑(algebraMap L F) '' (↑K₁ : Set L)) ⊔ F₀ := fun x =>
    (le_sup_left : IntermediateField.adjoin k₀ (⇑(algebraMap L F) '' (↑K₁ : Set L)) ≤ IntermediateField.adjoin k₀ (⇑(algebraMap L F) '' (↑K₁ : Set L)) ⊔ F₀)
      (IntermediateField.subset_adjoin k₀ _ ⟨(x : L), x.2, rfl⟩)
  let κ₁ : ↥K₁ → ↥(IntermediateField.adjoin k₀ (⇑(algebraMap L F) '' (↑K₁ : Set L)) ⊔ F₀) := fun x => ⟨algebraMap L F (x : L), hK₁mem x⟩
  have hκ₁V : ∀ x : ↥K₁, κ₁ x ∈ V₁ := fun x => hK₁V x (hK₁mem x)
  have hκ₁coe : ∀ x : ↥K₁, ((κ₁ x : ↥(IntermediateField.adjoin k₀ (⇑(algebraMap L F) '' (↑K₁ : Set L)) ⊔ F₀)) : F) = algebraMap L F (x : L) := fun x => rfl

  have hnu_iff : ∀ x : ↥(IntermediateField.adjoin k₀ (⇑(algebraMap L F) '' (↑K₁ : Set L)) ⊔ F₀), x ∈ V₁.nonunits ↔ V₁.valuation x < 1 := fun x => V₁.mem_nonunits_iff
  have hnu_mem : ∀ x : ↥(IntermediateField.adjoin k₀ (⇑(algebraMap L F) '' (↑K₁ : Set L)) ⊔ F₀), x ∈ V₁.nonunits → x ∈ V₁ := fun x hx => V₁.nonunits_subset hx
  have hnu_add : ∀ x y : ↥(IntermediateField.adjoin k₀ (⇑(algebraMap L F) '' (↑K₁ : Set L)) ⊔ F₀), x ∈ V₁.nonunits → y ∈ V₁.nonunits → x + y ∈ V₁.nonunits := by
    intro x y hx hy
    rw [hnu_iff] at hx hy ⊢
    exact lt_of_le_of_lt (V₁.valuation.map_add x y) (max_lt hx hy)
  have hnu_zero : (0 : ↥(IntermediateField.adjoin k₀ (⇑(algebraMap L F) '' (↑K₁ : Set L)) ⊔ F₀)) ∈ V₁.nonunits := by rw [hnu_iff, map_zero]; exact zero_lt_one
  have hnu_mul : ∀ x y : ↥(IntermediateField.adjoin k₀ (⇑(algebraMap L F) '' (↑K₁ : Set L)) ⊔ F₀), x ∈ V₁ → y ∈ V₁.nonunits → x * y ∈ V₁.nonunits := by
    intro x y hx hy
    rw [hnu_iff] at hy ⊢
    rw [map_mul]
    calc V₁.valuation x * V₁.valuation y ≤ 1 * V₁.valuation y := by
          gcongr; exact (V₁.valuation_le_one_iff x).mpr hx
      _ = V₁.valuation y := one_mul _
      _ < 1 := hy
  have hnu_sum : ∀ (n : ℕ) (g : Fin n → ↥(IntermediateField.adjoin k₀ (⇑(algebraMap L F) '' (↑K₁ : Set L)) ⊔ F₀)), (∀ i, g i ∈ V₁.nonunits) → ∑ i, g i ∈ V₁.nonunits := by
    intro n g hg
    induction n with
    | zero => simp [hnu_zero]
    | succ n ih => rw [Fin.sum_univ_castSucc]; exact hnu_add _ _ (ih _ fun i => hg _) (hg _)
  have hnu_inv : ∀ f : ↥(IntermediateField.adjoin k₀ (⇑(algebraMap L F) '' (↑K₁ : Set L)) ⊔ F₀), f ∉ V₁ → f⁻¹ ∈ V₁.nonunits := by
    intro f hf
    have hf0 : f ≠ 0 := fun h => hf (h ▸ V₁.zero_mem)
    rw [hnu_iff, map_inv₀, inv_lt_one₀ (lt_of_le_of_ne zero_le' ((map_ne_zero V₁.valuation).mpr hf0).symm)]
    exact lt_of_not_ge (fun h => hf ((V₁.valuation_le_one_iff f).mp h))

  have hK₁unit : ∀ x : ↥K₁, κ₁ x ∈ V₁.nonunits → x = 0 := by
    intro x hx
    by_contra h0
    rw [hnu_iff] at hx
    have hxL : (x : L) ≠ 0 := fun h => h0 (Subtype.ext h)
    have hxF : (κ₁ x : ↥(IntermediateField.adjoin k₀ (⇑(algebraMap L F) '' (↑K₁ : Set L)) ⊔ F₀)) ≠ 0 := fun h => hxL (by
      have h' := congrArg (fun z : ↥(IntermediateField.adjoin k₀ (⇑(algebraMap L F) '' (↑K₁ : Set L)) ⊔ F₀) => (z : F)) h
      exact (map_eq_zero_iff _ (algebraMap L F).injective).mp h')
    have hinv' : (κ₁ x)⁻¹ ∈ V₁ := by
      have : κ₁ x⁻¹ = (κ₁ x)⁻¹ := Subtype.ext (by
        show algebraMap L F ((x⁻¹ : ↥K₁) : L) = (algebraMap L F (x : L))⁻¹
        rw [← map_inv₀]; rfl)
      rw [← this]; exact hκ₁V x⁻¹
    have h1 : V₁.valuation ((κ₁ x)⁻¹) ≤ 1 := (V₁.valuation_le_one_iff _).mpr hinv'
    rw [map_inv₀, inv_le_one₀ (lt_of_le_of_ne zero_le' ((map_ne_zero V₁.valuation).mpr hxF).symm)] at h1
    exact (not_lt.mpr h1) hx

  let SV : Set F := ι₁ '' (V₁ : Set ↥(IntermediateField.adjoin k₀ (⇑(algebraMap L F) '' (↑K₁ : Set L)) ⊔ F₀))
  let SM : Set F := ι₁ '' (V₁.nonunits : Set ↥(IntermediateField.adjoin k₀ (⇑(algebraMap L F) '' (↑K₁ : Set L)) ⊔ F₀))
  let RL : Submodule L F := Submodule.span L SV
  let IL : Submodule L F := Submodule.span L SM
  have hSVmul : ∀ x ∈ SV, ∀ y ∈ SV, x * y ∈ SV := by
    rintro x ⟨a, ha, rfl⟩ y ⟨b, hb, rfl⟩; exact ⟨a * b, mul_mem ha hb, map_mul _ _ _⟩
  have hSVSM : ∀ x ∈ SV, ∀ y ∈ SM, x * y ∈ SM := by
    rintro x ⟨a, ha, rfl⟩ y ⟨b, hb, rfl⟩; exact ⟨a * b, hnu_mul a b ha hb, map_mul _ _ _⟩
  have hone_SV : (1 : F) ∈ SV := ⟨1, one_mem _, map_one _⟩
  have hRLmul : ∀ x ∈ RL, ∀ y ∈ RL, x * y ∈ RL := by
    intro x hx y hy
    have := Submodule.mul_mem_mul hx hy
    rw [Submodule.span_mul_span] at this
    refine Submodule.span_mono ?_ this
    rintro z ⟨a, ha, b, hb, rfl⟩; exact hSVmul a ha b hb
  have hRLIL : ∀ x ∈ RL, ∀ y ∈ IL, x * y ∈ IL := by
    intro x hx y hy
    have := Submodule.mul_mem_mul hx hy
    rw [Submodule.span_mul_span] at this
    refine Submodule.span_mono ?_ this
    rintro z ⟨a, ha, b, hb, rfl⟩; exact hSVSM a ha b hb
  let R₀ : Subring F :=
    { carrier := RL
      mul_mem' := fun {x y} hx hy => hRLmul x hx y hy
      one_mem' := Submodule.subset_span hone_SV
      add_mem' := fun {x y} hx hy => RL.add_mem hx hy
      zero_mem' := RL.zero_mem
      neg_mem' := fun {x} hx => RL.neg_mem hx }
  let I : Ideal ↥R₀ :=
    { carrier := {a | (a : F) ∈ IL}
      add_mem' := fun {a b} ha hb => IL.add_mem ha hb
      zero_mem' := IL.zero_mem
      smul_mem' := fun r a ha => hRLIL r r.2 a ha }
  have hImem : ∀ a : ↥R₀, a ∈ I ↔ (a : F) ∈ IL := fun a => Iff.rfl

  have hI : I ≠ ⊤ := by
    intro htop
    have h1 : ((1 : ↥R₀) : F) ∈ IL := (hImem 1).mp (htop.symm ▸ Submodule.mem_top)
    rw [OneMemClass.coe_one, Submodule.mem_span_set'] at h1
    obtain ⟨n, c, g, hsum⟩ := h1
    have hg : ∀ i, ∃ a : ↥(IntermediateField.adjoin k₀ (⇑(algebraMap L F) '' (↑K₁ : Set L)) ⊔ F₀), a ∈ V₁.nonunits ∧ ι₁ a = (g i : F) := fun i => by
      obtain ⟨a, ha, hga⟩ := (g i).2; exact ⟨a, ha, hga⟩
    choose a ha using hg
    have hsum' : ∑ i, algebraMap L F (c i) * (a i : F) = 1 := by
      rw [← hsum]; refine Finset.sum_congr rfl fun i _ => ?_
      rw [Algebra.smul_def, ← hι₁, (ha i).2]

    let W : Submodule ↥K₁ L := Submodule.span ↥K₁ (Set.range c)
    haveI : Module.Finite ↥K₁ ↥W := Module.Finite.span_of_finite ↥K₁ (Set.finite_range _)
    haveI : Module.Free ↥K₁ ↥W := Module.Free.of_divisionRing ↥K₁ ↥W
    let b := Module.finBasis ↥K₁ ↥W
    set d := Module.finrank ↥K₁ ↥W with hd
    let ℓ : Fin d → L := fun j => ((b j : ↥W) : L)
    have hℓind : LinearIndependent ↥K₁ ℓ := b.linearIndependent.map' W.subtype (Submodule.ker_subtype W)
    have hcW : ∀ i, c i ∈ W := fun i => Submodule.subset_span ⟨i, rfl⟩
    let β : Fin n → Fin d → ↥K₁ := fun i j => b.repr ⟨c i, hcW i⟩ j
    have hcexp : ∀ i, c i = ∑ j, ((β i j : ↥K₁) : L) * ℓ j := by
      intro i
      have h := b.sum_repr ⟨c i, hcW i⟩
      have h' := congrArg (fun w : ↥W => (w : L)) h
      simp only [Submodule.coe_sum, Submodule.coe_smul] at h'
      rw [← h']
      refine Finset.sum_congr rfl fun j _ => ?_
      rw [Algebra.smul_def, IntermediateField.algebraMap_apply]

    let A : Fin d → ↥(IntermediateField.adjoin k₀ (⇑(algebraMap L F) '' (↑K₁ : Set L)) ⊔ F₀) := fun j => ∑ i, κ₁ (β i j) * a i
    have hA : ∀ j, A j ∈ V₁.nonunits := fun j =>
      hnu_sum n _ fun i => hnu_mul _ _ (hκ₁V _) (ha i).1
    have hsumA : ∑ j, algebraMap L F (ℓ j) * (A j : F) = 1 := by
      rw [← hsum']
      simp only [A, IntermediateField.coe_sum, IntermediateField.coe_mul]
      simp_rw [hcexp, map_sum, map_mul]
      simp_rw [Finset.mul_sum, Finset.sum_mul]
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by ring

    by_cases hone : (1 : L) ∈ Submodule.span ↥K₁ (Set.range ℓ)
    · obtain ⟨γ, hγ⟩ := (Submodule.mem_span_range_iff_exists_fun ↥K₁).mp hone
      have hγ' : ∑ j, algebraMap L F ((γ j : ↥K₁) : L) * algebraMap L F (ℓ j) = 1 := by
        have h := congrArg (algebraMap L F) hγ
        rw [map_sum, map_one] at h
        rw [← h]; refine Finset.sum_congr rfl fun j _ => ?_
        rw [Algebra.smul_def, IntermediateField.algebraMap_apply, map_mul]
      have hrel : ∑ j, algebraMap L F (ℓ j) * ((A j : F) - algebraMap L F ((γ j : ↥K₁) : L)) = 0 := by
        simp_rw [mul_sub]
        rw [Finset.sum_sub_distrib, hsumA]
        have : ∑ j, algebraMap L F (ℓ j) * algebraMap L F ((γ j : ↥K₁) : L) = 1 := by
          rw [← hγ']; exact Finset.sum_congr rfl fun j _ => mul_comm _ _
        rw [this, sub_self]
      have hmemF₁ : ∀ j, (A j : F) - algebraMap L F ((γ j : ↥K₁) : L) ∈ IntermediateField.adjoin k₀ (⇑(algebraMap L F) '' (↑K₁ : Set L)) ⊔ F₀ := fun j =>
        sub_mem (A j).2 (hK₁mem (γ j))
      have hzero := hld d ℓ (fun j => (A j : F) - algebraMap L F ((γ j : ↥K₁) : L)) hmemF₁ hℓind hrel
      have hγ0 : ∀ j, γ j = 0 := by
        intro j
        apply hK₁unit
        have : κ₁ (γ j) = A j := Subtype.ext (by rw [hκ₁coe]; exact (sub_eq_zero.mp (hzero j)).symm)
        rw [this]; exact hA j
      have : (1 : F) = 0 := by
        rw [← hγ']; exact Finset.sum_eq_zero fun j _ => by rw [hγ0 j]; simp
      exact one_ne_zero this
    · let ℓ' : Fin (d + 1) → L := Fin.snoc (α := fun _ => L) ℓ 1
      let A' : Fin (d + 1) → F := Fin.snoc (α := fun _ => F) (fun j => (A j : F)) (-1)
      have hℓ'c : ∀ j : Fin d, ℓ' j.castSucc = ℓ j := fun j => Fin.snoc_castSucc (α := fun _ => L) _ _ j
      have hℓ'l : ℓ' (Fin.last d) = 1 := Fin.snoc_last (α := fun _ => L) _ _
      have hA'c : ∀ j : Fin d, A' j.castSucc = (A j : F) := fun j => Fin.snoc_castSucc (α := fun _ => F) _ _ j
      have hA'l : A' (Fin.last d) = -1 := Fin.snoc_last (α := fun _ => F) _ _
      have hind : LinearIndependent ↥K₁ ℓ' :=
        (linearIndependent_fin_snoc (K := ↥K₁) (x := (1 : L)) (v := ℓ)).mpr ⟨hℓind, hone⟩
      have hmemF₁ : ∀ i, A' i ∈ IntermediateField.adjoin k₀ (⇑(algebraMap L F) '' (↑K₁ : Set L)) ⊔ F₀ := by
        intro i
        refine Fin.lastCases ?_ (fun j => ?_) i
        · rw [hA'l]; exact neg_mem (one_mem _)
        · rw [hA'c]; exact (A j).2
      have hrel : ∑ i, algebraMap L F (ℓ' i) * A' i = 0 := by
        rw [Fin.sum_univ_castSucc]
        simp only [hℓ'c, hℓ'l, hA'c, hA'l, map_one, one_mul]
        rw [hsumA, add_neg_cancel]
      have hzero := hld (d + 1) ℓ' A' hmemF₁ hind hrel (Fin.last d)
      rw [hA'l] at hzero
      exact one_ne_zero (neg_eq_zero.mp hzero)

  obtain ⟨O, hRO, hIO⟩ := Ideal.image_subset_nonunits_valuationSubring I hI
  have hLO : ∀ x : L, algebraMap L F x ∈ O := by
    intro x
    apply hRO
    show algebraMap L F x ∈ RL
    have : algebraMap L F x = x • (1 : F) := by rw [Algebra.smul_def, mul_one]
    rw [this]
    exact RL.smul_mem x (Submodule.subset_span hone_SV)
  have hVO : ∀ f : ↥(IntermediateField.adjoin k₀ (⇑(algebraMap L F) '' (↑K₁ : Set L)) ⊔ F₀), f ∈ V₁ → (f : F) ∈ O := fun f hf =>
    hRO (show (f : F) ∈ RL from Submodule.subset_span ⟨f, hf, rfl⟩)
  have hMO : ∀ f : ↥(IntermediateField.adjoin k₀ (⇑(algebraMap L F) '' (↑K₁ : Set L)) ⊔ F₀), f ∈ V₁.nonunits → (f : F) ∈ O.nonunits := by
    intro f hf
    have hfR : (f : F) ∈ R₀ := Submodule.subset_span ⟨f, hnu_mem f hf, rfl⟩
    have hfI : (⟨(f : F), hfR⟩ : ↥R₀) ∈ I := (hImem _).mpr (Submodule.subset_span ⟨f, hf, rfl⟩)
    exact hIO ⟨⟨(f : F), hfR⟩, hfI, rfl⟩
  have hnot : ∀ x : F, x ≠ 0 → x ∈ O → x⁻¹ ∈ O.nonunits → False := by
    intro x hx0 hx hxi
    rw [ValuationSubring.mem_nonunits_iff] at hxi
    have h2 : O.valuation (x * x⁻¹) < 1 := by
      rw [map_mul]
      calc O.valuation x * O.valuation x⁻¹ ≤ 1 * O.valuation x⁻¹ := by
            gcongr; exact (O.valuation_le_one_iff _).mpr hx
        _ = O.valuation x⁻¹ := one_mul _
        _ < 1 := hxi
    rw [mul_inv_cancel₀ hx0, map_one] at h2
    exact lt_irrefl _ h2
  obtain ⟨f₀, hf₀⟩ : ∃ f : ↥(IntermediateField.adjoin k₀ (⇑(algebraMap L F) '' (↑K₁ : Set L)) ⊔ F₀), f ∉ V₁ := by
    by_contra h
    push Not at h
    exact hV₁ (eq_top_iff.mpr fun x _ => h x)
  have hcoeinv : ∀ f : ↥(IntermediateField.adjoin k₀ (⇑(algebraMap L F) '' (↑K₁ : Set L)) ⊔ F₀), ((f⁻¹ : ↥(IntermediateField.adjoin k₀ (⇑(algebraMap L F) '' (↑K₁ : Set L)) ⊔ F₀)) : F) = ((f : F))⁻¹ := fun f => by push_cast; rfl
  have hOtop : O ≠ ⊤ := by
    intro htop
    have hf₀0 : (f₀ : F) ≠ 0 := fun h => hf₀ (by
      have : f₀ = 0 := Subtype.ext h
      rw [this]; exact V₁.zero_mem)
    refine hnot (f₀ : F) hf₀0 (htop.symm ▸ ValuationSubring.mem_top _) ?_
    rw [← hcoeinv]; exact hMO _ (hnu_inv f₀ hf₀)
  have hPIR : IsPrincipalIdealRing ↥O := hdvr O hLO hOtop
  refine ⟨⟨O, fun x => hLO x, hOtop, hPIR⟩, fun f => ⟨fun hfO => ?_, fun hf => hVO f hf⟩⟩
  by_contra hf
  have hf0 : (f : F) ≠ 0 := fun h => hf (by
    have : f = 0 := Subtype.ext h
    rw [this]; exact V₁.zero_mem)
  refine hnot (f : F) hf0 hfO ?_
  rw [← hcoeinv]; exact hMO _ (hnu_inv f hf)
