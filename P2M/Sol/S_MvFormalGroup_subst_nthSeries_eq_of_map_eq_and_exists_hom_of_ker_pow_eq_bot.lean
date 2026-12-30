module
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.AddConstMap.Basic
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.ModuleCat.ExteriorPower
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.Lie.Cochain
import Mathlib.Algebra.Lie.Derivation.Basic
import Mathlib.Algebra.Lie.Free
import Mathlib.Algebra.Lie.Weights.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Subalgebra
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Order.UpperLower
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.Jacobian.Point
import Mathlib.AlgebraicGeometry.EllipticCurve.Projective.Point
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicGeometry.Group.Affine
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Convex.Body
import Mathlib.Analysis.Convex.SimplicialComplex.Basic
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.l2Space
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Normed.Module.MStructure
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Pseudoelements
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.DifferentialObject
import Mathlib.CategoryTheory.Groupoid.Subgroupoid
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Comma
import Mathlib.CategoryTheory.Triangulated.Basic
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.Hypergraph.Basic
import Mathlib.Combinatorics.Quiver.Subquiver
import Mathlib.Combinatorics.SimpleGraph.Finsubgraph
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Combinatorics.Young.SemistandardTableau
import Mathlib.Computability.EpsilonNFA
import Mathlib.Computability.PartrecCode
import Mathlib.Computability.RegularExpressions
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.Finsupp.MonomialOrder.DegLex
import Mathlib.Data.Finsupp.Pointwise
import Mathlib.Data.Holor
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.PEquiv
import Mathlib.Data.PNat.Factors
import Mathlib.Data.Semiquot
import Mathlib.Data.Set.FiniteExhaustion
import Mathlib.Data.UInt
import Mathlib.Data.WSeq.Basic
import Mathlib.Dynamics.Circle.RotationNumber.TranslationNumber
import Mathlib.FieldTheory.Finite.Extension
import Mathlib.FieldTheory.IntermediateField.ExtendRight
import Mathlib.FieldTheory.Minpoly.ConjRootClass
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.FieldTheory.PurelyInseparable.AdjoinPthRoots
import Mathlib.FieldTheory.RatFunc.Valuation
import Mathlib.Geometry.Convex.ConvexSpace.AffineMap
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.Algebra.LeftInvariantDerivation
import Mathlib.Geometry.Manifold.Instances.Real
import Mathlib.Geometry.Manifold.PartitionOfUnity
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.FreeGroup.IsFreeGroup
import Mathlib.GroupTheory.GroupExtension.Defs
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.Perm.Centralizer
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.BilinearForm.Isometry
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.LinearAlgebra.TensorPower.Symmetric
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.MeasureTheory.Category.MeasCat
import Mathlib.MeasureTheory.Measure.AddContent
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Algebra.Ring.Basic
import Mathlib.ModelTheory.Arithmetic.Presburger.Basic
import Mathlib.ModelTheory.ElementarySubstructures
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.HeckeRing.Defs
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.Basic
public import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.Padics.Measure.Basic
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.RamificationInertia.Basic
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Booleanisation
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.CompleteSublattice
import Mathlib.Order.Heyting.Regular
import Mathlib.Order.Nucleus
import Mathlib.Order.Shrink
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Defs
import Mathlib.Probability.ProbabilityMassFunction.Basic
import Mathlib.Probability.Process.Filtration
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.GroupLike
import Mathlib.RingTheory.DedekindDomain.Instances
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Extension.Presentation.Core
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.Perfectoid.BDeRham
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.Valuation.AlgebraInstances
import Mathlib.RingTheory.Valuation.Extension
import Mathlib.SetTheory.Lists
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.SetTheory.ZFC.Class
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Basic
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.PontryaginDual
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.Category.UniformSpace
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.Convenient.ContinuousMapGeneratedBy
import Mathlib.Topology.Hom.Open
import Mathlib.Topology.Homotopy.HomotopyGroup
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.MetricSpace.BundledFun
import Mathlib.Topology.Order.Hom.Esakia
import Mathlib.Topology.Sets.Order
import Mathlib.Topology.UniformSpace.CompareReals
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime.Timestamp
import Batteries.Control.Nondet.Basic
import Lean.Meta.Tactic.Rewrite
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Topology.Basic
import Mathlib.Algebra.DualNumber
import Mathlib.Algebra.FreeNonUnitalNonAssocAlgebra
import Mathlib.Algebra.Group.Action.Pointwise.Set.Finite
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Jordan.Basic
import Mathlib.Algebra.Lie.Engel
import Mathlib.Algebra.Lie.NonUnitalNonAssocAlgebra
import Mathlib.Algebra.Lie.UniversalEnveloping
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.QuaternionBasis
import Mathlib.Algebra.Ring.Divisibility.Lemmas
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.Algebra.Star.LinearMap
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.EllipticCurve.Jacobian.Formula
import Mathlib.AlgebraicGeometry.EllipticCurve.Projective.Formula
import Mathlib.AlgebraicGeometry.Morphisms.Immersion
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.Topology
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.FDeriv.Star
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Complex.UpperHalfPlane.Manifold
import Mathlib.Analysis.Convex.StrictConvexBetween
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.Distribution.TemperateGrowth
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Affine.Convex
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.Normed.Group.ZeroAtInfty
import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.Normed.Module.Bases
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Category.Pointed
import Mathlib.CategoryTheory.Groupoid.Basic
import Mathlib.CategoryTheory.Groupoid.VertexGroup
import Mathlib.CategoryTheory.Limits.Shapes.Countable
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.Hall.Basic
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.Young.YoungDiagram
import Mathlib.Computability.NFA
import Mathlib.Computability.Partrec
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.BitVec
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Finsupp.MonomialOrder
import Mathlib.Data.List.AList
import Mathlib.Data.List.ReduceOption
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Ordering.Lemmas
import Mathlib.Data.Ordmap.Invariants
import Mathlib.Data.Vector3
import Mathlib.FieldTheory.RatFunc.Degree
import Mathlib.Geometry.Convex.ConvexSpace.Defs
import Mathlib.Geometry.Euclidean.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.BumpFunction
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.IsManifold.InteriorBoundary
import Mathlib.Geometry.Manifold.Sheaf.Basic
import Mathlib.Geometry.Manifold.VectorBundle.ContMDiffSection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.DoubleCoset
import Mathlib.GroupTheory.EckmannHilton
import Mathlib.GroupTheory.Nilpotent
import Mathlib.GroupTheory.NoncommCoprod
import Mathlib.GroupTheory.Perm.Cycle.PossibleTypes
import Mathlib.GroupTheory.Perm.DomMulAct
import Mathlib.GroupTheory.SemidirectProduct
import Mathlib.LinearAlgebra.CliffordAlgebra.Star
import Mathlib.LinearAlgebra.Eigenspace.Pi
import Mathlib.LinearAlgebra.ExteriorPower.Basic
import Mathlib.LinearAlgebra.Projectivization.Constructions
import Mathlib.LinearAlgebra.QuadraticForm.Prod
import Mathlib.LinearAlgebra.TensorAlgebra.ToTensorPower
import Mathlib.LinearAlgebra.TensorProduct.Decomposition
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.MeasureTheory.Constructions.Cylinders
import Mathlib.MeasureTheory.Function.ConditionalExpectation.Real
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.MeasurableSpace.PreorderRestrict
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.MeasureTheory.SetSemiring
import Mathlib.ModelTheory.Definability
import Mathlib.ModelTheory.ElementaryMaps
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.BoundedAtCusp
import Mathlib.NumberTheory.ModularForms.SlashInvariantForms
import Mathlib.NumberTheory.NumberField.InfiniteAdeleRing
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.PellMatiyasevic
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Quotient
import Mathlib.Order.SemiconjSup
import Mathlib.Order.Types.Defs
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Binomial
import Mathlib.RingTheory.Coalgebra.GroupLike
import Mathlib.RingTheory.DedekindDomain.FiniteAdeleRing
import Mathlib.RingTheory.DedekindDomain.PID
import Mathlib.RingTheory.DividedPowers.DPMorphism
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.FreeCommRing
import Mathlib.RingTheory.GradedAlgebra.AlgHom
import Mathlib.RingTheory.GradedAlgebra.HomogeneousLocalization
import Mathlib.RingTheory.HahnSeries.PowerSeries
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.Nilpotent.Exp
import Mathlib.RingTheory.Perfectoid.FontaineTheta
import Mathlib.RingTheory.Polynomial.IsIntegral
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.RingTheory.PowerSeries.Substitution
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RingHom.Injective
import Mathlib.RingTheory.Smooth.StandardSmoothCotangent
import Mathlib.RingTheory.TensorProduct.DirectLimitFG
import Mathlib.RingTheory.Valuation.LocalSubring
import Mathlib.SetTheory.Ordinal.Principal
import Mathlib.SetTheory.ZFC.Ordinal
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Basis
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Group.CompactOpen
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.Order.Support
import Mathlib.Topology.Category.Profinite.AsLimit
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.ClopenBox
import Mathlib.Topology.Convenient.GeneratedBy
import Mathlib.Topology.MetricSpace.Cover
import Mathlib.Topology.MetricSpace.PartitionOfUnity
import Mathlib.Topology.Order.Hom.Basic
import Mathlib.Topology.UniformSpace.AbsoluteValue
import Mathlib.Topology.UniformSpace.ProdApproximation
import Std.Data.ExtHashMap.Basic
import Std.Data.ExtTreeMap.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Http.Data.Headers.Basic
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Std.Time.DateTime.WallTime
public import Definitions.Def_MvFormalGroup_NegV2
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
namespace P2MW.S_MvFormalGroup_subst_nthSeries_eq_of_map_eq_and_exists_hom_of_ker_pow_eq_bot

set_option autoImplicit false

universe u

namespace P2mKcLawRigidity

open MvPowerSeries MvFormalGroup

variable {R : Type u} [CommRing R]

section CoeffsIn

variable {τ : Type*}

def CoeffsIn (J : Ideal R) (s : MvPowerSeries τ R) : Prop := ∀ d, coeff d s ∈ J

theorem CoeffsIn.mono {J J' : Ideal R} (h : J ≤ J') {s : MvPowerSeries τ R} (hs : CoeffsIn J s) :
    CoeffsIn J' s := fun d => h (hs d)

theorem coeffsIn_top (s : MvPowerSeries τ R) : CoeffsIn ⊤ s := fun _ => Submodule.mem_top

theorem CoeffsIn.mul {J J' : Ideal R} {s t : MvPowerSeries τ R} (hs : CoeffsIn J s)
    (ht : CoeffsIn J' t) : CoeffsIn (J * J') (s * t) := by
  classical
  intro d
  rw [coeff_mul]
  exact Ideal.sum_mem _ fun x _ => Ideal.mul_mem_mul (hs x.1) (ht x.2)

theorem CoeffsIn.pow {J : Ideal R} {s : MvPowerSeries τ R} (hs : CoeffsIn J s) :
    ∀ m : ℕ, CoeffsIn (J ^ m) (s ^ m)
  | 0 => by rw [pow_zero, pow_zero, Ideal.one_eq_top]; exact coeffsIn_top _
  | m + 1 => by rw [pow_succ, pow_succ]; exact (hs.pow m).mul hs

theorem coeffsIn_prod {α : Type*} (J : Ideal R) (s : Finset α) (t : α → MvPowerSeries τ R)
    (k : α → ℕ) (h : ∀ a ∈ s, CoeffsIn (J ^ k a) (t a)) :
    CoeffsIn (J ^ (∑ a ∈ s, k a)) (∏ a ∈ s, t a) := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    rw [Finset.sum_empty, Finset.prod_empty, pow_zero, Ideal.one_eq_top]
    exact coeffsIn_top _
  | insert a s ha ih =>
    rw [Finset.sum_insert ha, Finset.prod_insert ha, pow_add]
    exact (h a (Finset.mem_insert_self a s)).mul
      (ih fun b hb => h b (Finset.mem_insert_of_mem hb))

theorem coeffsIn_finsuppProd {σ' : Type*} (J : Ideal R) {c : σ' → MvPowerSeries τ R}
    (hc : ∀ j, CoeffsIn J (c j)) (e : σ' →₀ ℕ) :
    CoeffsIn (J ^ e.degree) (e.prod fun s m => c s ^ m) := by
  rw [Finsupp.prod, Finsupp.degree_apply]
  exact coeffsIn_prod J e.support (fun s => c s ^ e s) (fun s => e s) fun s _ => (hc s).pow (e s)

theorem coeffsIn_ker_iff_map_eq_zero {S : Type*} [CommRing S] (π : R →+* S) (s : MvPowerSeries τ R) :
    CoeffsIn (RingHom.ker π) s ↔ MvPowerSeries.map π s = 0 := by
  constructor
  · intro h
    ext d
    rw [coeff_map, map_zero]
    exact h d
  · intro h d
    have := congrArg (coeff d) h
    rw [coeff_map, map_zero] at this
    exact this

theorem CoeffsIn.eq_zero_of_le_bot {J : Ideal R} (hJ : J ≤ ⊥) {s : MvPowerSeries τ R}
    (hs : CoeffsIn J s) : s = 0 := by
  ext d
  rw [map_zero]
  exact (Submodule.mem_bot R).mp (hJ (hs d))

end CoeffsIn

section Linearise

variable {σ' τ : Type*} [Finite σ']

theorem coeffsIn_sq_subst (J : Ideal R) {c : σ' → MvPowerSeries τ R}
    (hc0 : ∀ j, (c j).constantCoeff = 0) (hc : ∀ j, CoeffsIn J (c j))
    (f : MvPowerSeries σ' R) (hf : ∀ e : σ' →₀ ℕ, e.degree ≤ 1 → coeff e f = 0) :
    CoeffsIn (J ^ 2) (subst c f) := by
  intro d
  rw [coeff_subst (hasSubst_of_constantCoeff_zero hc0)]
  refine finsum_induction (fun x : R => x ∈ J ^ 2) (J ^ 2).zero_mem
    (fun x y hx hy => (J ^ 2).add_mem hx hy) fun e => ?_
  by_cases he : e.degree ≤ 1
  · rw [hf e he, zero_smul]
    exact (J ^ 2).zero_mem
  · rw [smul_eq_mul]
    apply (J ^ 2).mul_mem_left
    have h2 : 2 ≤ e.degree := by omega
    exact (coeffsIn_finsuppProd J hc e).mono (Ideal.pow_le_pow_right h2) d

end Linearise

section NthSeries

variable {h : ℕ} (G : MvFormalGroup h R)

omit [CommRing R] in

theorem exists_eq_single_of_degree_eq_one {σ' : Type*} (e : σ' →₀ ℕ) (he : e.degree = 1) :
    ∃ k, e = Finsupp.single k 1 := by
  classical
  have hne : e ≠ 0 := by
    intro h0
    rw [h0, map_zero] at he
    exact zero_ne_one he
  obtain ⟨k, hk⟩ := Finsupp.support_nonempty_iff.mpr hne
  have hk1 : e k = 1 := by
    have hle : e k ≤ 1 := he ▸ Finsupp.le_degree k e
    have hpos : e k ≠ 0 := Finsupp.mem_support_iff.mp hk
    omega
  refine ⟨k, ?_⟩

  have hsplit : e = Finsupp.single k 1 + (e - Finsupp.single k 1) := by
    ext j
    simp only [Finsupp.coe_add, Finsupp.coe_tsub, Pi.add_apply, Pi.sub_apply,
      Finsupp.single_apply]
    split_ifs with hkj
    · subst hkj; omega
    · omega
  have hdeg : (e - Finsupp.single k 1).degree = 0 := by
    have := congrArg Finsupp.degree hsplit
    rw [map_add, Finsupp.degree_single, he] at this
    omega
  rw [(Finsupp.degree_eq_zero_iff _).mp hdeg, add_zero] at hsplit
  exact hsplit

theorem coeff_nthSeries_eq_zero_of_degree_le_one (p n : ℕ) (hp : (p : R) ^ n = 0) (i : Fin h)
    (e : Fin h →₀ ℕ) (he : e.degree ≤ 1) : coeff e (G.nthSeries (p ^ n) i) = 0 := by
  rcases Nat.lt_or_ge e.degree 1 with h0 | h1
  · have he0 : e = 0 := (Finsupp.degree_eq_zero_iff e).mp (by omega)
    subst he0
    rw [coeff_zero_eq_constantCoeff_apply]
    exact constantCoeff_nthSeries G (p ^ n) i
  · have he1 : e.degree = 1 := le_antisymm he h1
    obtain ⟨k, rfl⟩ := exists_eq_single_of_degree_eq_one e he1
    have hlin := congrFun (congrFun (linearPart_nthSeries G (p ^ n)) i) k
    change coeff (Finsupp.single k 1) (G.nthSeries (p ^ n) i) = _ at hlin
    rw [hlin, Matrix.smul_apply, Matrix.one_apply, nsmul_eq_mul, Nat.cast_pow, hp, zero_mul]

variable [G.IsComm]

noncomputable def step (p n : ℕ) {τ : Type*} (c : Fin h → MvPowerSeries τ R) : Fin h → MvPowerSeries τ R :=
  fun i => subst c (G.nthSeries (p ^ n) i)

omit [G.IsComm] in
theorem constantCoeff_step (p n : ℕ) {τ : Type*} {c : Fin h → MvPowerSeries τ R}
    (hc0 : ∀ j, (c j).constantCoeff = 0) (i : Fin h) : (step G p n c i).constantCoeff = 0 :=
  constantCoeff_subst_eq_zero (hasSubst_of_constantCoeff_zero hc0) hc0
    (constantCoeff_nthSeries G _ i)

omit [G.IsComm] in

theorem coeffsIn_step (p n : ℕ) (hp : (p : R) ^ n = 0) (I : Ideal R) (j : ℕ) {τ : Type*}
    {c : Fin h → MvPowerSeries τ R} (hc0 : ∀ j, (c j).constantCoeff = 0)
    (hc : ∀ i, CoeffsIn (I ^ (j + 1)) (c i)) (i : Fin h) :
    CoeffsIn (I ^ (j + 2)) (step G p n c i) := by
  have h2 := coeffsIn_sq_subst (I ^ (j + 1)) hc0 hc (G.nthSeries (p ^ n) i)
    (coeff_nthSeries_eq_zero_of_degree_le_one G p n hp i)
  rw [← pow_mul] at h2
  exact h2.mono (Ideal.pow_le_pow_right (by omega))

omit [G.IsComm] in

theorem coeffsIn_iterate_step (p n : ℕ) (hp : (p : R) ^ n = 0) (I : Ideal R) {τ : Type*} (k : ℕ) :
    ∀ {c : Fin h → MvPowerSeries τ R}, (∀ j, (c j).constantCoeff = 0) →
      (∀ i, CoeffsIn (I ^ 1) (c i)) →
      (∀ j, ((step G p n)^[k] c j).constantCoeff = 0) ∧
        ∀ i, CoeffsIn (I ^ (k + 1)) ((step G p n)^[k] c i) := by
  induction k with
  | zero => intro c hc0 hc; exact ⟨hc0, hc⟩
  | succ k ih =>
    intro c hc0 hc
    rw [Function.iterate_succ_apply']
    obtain ⟨h0, h1⟩ := ih hc0 hc
    exact ⟨fun j => constantCoeff_step G p n h0 j, fun i => coeffsIn_step G p n hp I k h0 h1 i⟩

theorem toPowerSeries_natCast_pow (q k : ℕ) :
    Hom.toPowerSeries (((q : End G)) ^ k) = G.nthSeries (q ^ k) := by
  rw [← Nat.cast_pow, End.toPowerSeries_natCast]

theorem subst_pow_eq_iterate (p n : ℕ) {τ : Type*} (k : ℕ) :
    ∀ {c : Fin h → MvPowerSeries τ R}, (∀ j, (c j).constantCoeff = 0) → ∀ i,
      subst c (Hom.toPowerSeries ((((p ^ n : ℕ) : End G)) ^ k) i) = (step G p n)^[k] c i := by
  induction k with
  | zero =>
    intro c hc0 i
    rw [pow_zero, End.toPowerSeries_one, Function.iterate_zero, id_eq]
    exact subst_X (hasSubst_of_constantCoeff_zero hc0) i
  | succ k ih =>
    intro c hc0 i
    rw [pow_succ, End.toPowerSeries_mul, Function.iterate_succ_apply]
    have hq : HasSubst (Hom.toPowerSeries ((p ^ n : ℕ) : End G)) :=
      Hom.hasSubst_toPowerSeries _
    rw [subst_comp_subst_apply hq (hasSubst_of_constantCoeff_zero hc0)]
    have hfam : (fun j => subst c (Hom.toPowerSeries ((p ^ n : ℕ) : End G) j)) = step G p n c := by
      funext j
      rw [End.toPowerSeries_natCast]
      rfl
    rw [hfam]
    exact ih (fun j => constantCoeff_step G p n hc0 j) i

theorem subst_nthSeries_eq_zero_of_coeffsIn (p n μ : ℕ) (hp : (p : R) ^ n = 0) (I : Ideal R)
    (hI : I ^ (μ + 1) = ⊥) {τ : Type*} {c : Fin h → MvPowerSeries τ R}
    (hc0 : ∀ j, (c j).constantCoeff = 0) (hc : ∀ i, CoeffsIn I (c i)) (i : Fin h) :
    subst c (G.nthSeries (p ^ (n * μ)) i) = 0 := by
  have hc' : ∀ i, CoeffsIn (I ^ 1) (c i) := fun i => by rw [pow_one]; exact hc i
  obtain ⟨-, hk⟩ := coeffsIn_iterate_step G p n hp I μ hc0 hc'
  have hE : G.nthSeries (p ^ (n * μ)) = Hom.toPowerSeries ((((p ^ n : ℕ) : End G)) ^ μ) := by
    rw [toPowerSeries_natCast_pow, ← pow_mul]
  rw [hE, subst_pow_eq_iterate G p n μ hc0 i]
  exact (hk i).eq_zero_of_le_bot hI.le

end NthSeries

section GroupStep

variable {g h : ℕ}

theorem hom_subst_elim (F : MvFormalGroup g R) (G : MvFormalGroup h R) (φ : F.Hom G) {τ : Type*}
    {a b : Fin g → MvPowerSeries τ R} (ha : ∀ j, (a j).constantCoeff = 0)
    (hb : ∀ j, (b j).constantCoeff = 0) (i : Fin h) :
    subst (fun j => subst (Sum.elim a b) (F.toPowerSeries j)) (φ.toPowerSeries i) =
      subst (Sum.elim (fun j => subst a (φ.toPowerSeries j)) fun j => subst b (φ.toPowerSeries j))
        (G.toPowerSeries i) := by
  have hab : HasSubst (Sum.elim a b) := hasSubst_elim ha hb
  have hsa : HasSubst a := hasSubst_of_constantCoeff_zero ha
  have hsb : HasSubst b := hasSubst_of_constantCoeff_zero hb
  have hXl : HasSubst (fun l : Fin g => (X (Sum.inl l) : MvPowerSeries (Fin g ⊕ Fin g) R)) :=
    hasSubst_of_constantCoeff_zero fun l => constantCoeff_X _
  have hXr : HasSubst (fun l : Fin g => (X (Sum.inr l) : MvPowerSeries (Fin g ⊕ Fin g) R)) :=
    hasSubst_of_constantCoeff_zero fun l => constantCoeff_X _
  have hA : HasSubst (Sum.elim
      (fun j => subst (fun l => (X (Sum.inl l) : MvPowerSeries (Fin g ⊕ Fin g) R))
        (φ.toPowerSeries j))
      fun j => subst (fun l => (X (Sum.inr l) : MvPowerSeries (Fin g ⊕ Fin g) R))
        (φ.toPowerSeries j)) := by
    apply hasSubst_of_constantCoeff_zero
    rintro (j | j) <;>
      exact constantCoeff_subst_eq_zero (hasSubst_of_constantCoeff_zero fun l => constantCoeff_X _)
        (fun l => constantCoeff_X _) (φ.constantCoeff_eq_zero j)
  have key := congrArg (subst (Sum.elim a b)) (φ.subst_eq i)
  rw [subst_comp_subst_apply F.hasSubst_toPowerSeries hab, subst_comp_subst_apply hA hab] at key
  have hfam : (fun s => subst (Sum.elim a b) ((Sum.elim
      (fun j => subst (fun l => (X (Sum.inl l) : MvPowerSeries (Fin g ⊕ Fin g) R))
        (φ.toPowerSeries j))
      fun j => subst (fun l => (X (Sum.inr l) : MvPowerSeries (Fin g ⊕ Fin g) R))
        (φ.toPowerSeries j)) s))
      = Sum.elim (fun j => subst a (φ.toPowerSeries j)) fun j => subst b (φ.toPowerSeries j) := by
    funext s
    rcases s with j | j
    · show subst (Sum.elim a b) (subst (fun l => (X (Sum.inl l) : MvPowerSeries (Fin g ⊕ Fin g) R))
          (φ.toPowerSeries j)) = subst a (φ.toPowerSeries j)
      rw [subst_comp_subst_apply hXl hab]
      congr 1
      funext l
      exact subst_X hab (Sum.inl l)
    · show subst (Sum.elim a b) (subst (fun l => (X (Sum.inr l) : MvPowerSeries (Fin g ⊕ Fin g) R))
          (φ.toPowerSeries j)) = subst b (φ.toPowerSeries j)
      rw [subst_comp_subst_apply hXr hab]
      congr 1
      funext l
      exact subst_X hab (Sum.inr l)
  rw [hfam] at key
  exact key

variable (G : MvFormalGroup h R) [G.IsComm]

omit [G.IsComm] in

theorem map_negSeries {S : Type*} [CommRing S] (π : R →+* S) {τ : Type*}
    {b : Fin h → MvPowerSeries τ R} (hb : ∀ j, (b j).constantCoeff = 0) :
    (fun j => MvPowerSeries.map π (negSeries G b j)) =
      negSeries (G.map π) fun j => MvPowerSeries.map π (b j) := by
  have hnb : ∀ j, (negSeries G b j).constantCoeff = 0 := constantCoeff_negSeries G b
  refine negSeries_unique (G.map π) (fun j => by rw [constantCoeff_map, hb j, map_zero])
    (fun j => by rw [constantCoeff_map, hnb j, map_zero]) fun i => ?_
  have key := congrArg (MvPowerSeries.map π) (subst_elim_negSeries G hb i)
  rw [map_subst (hasSubst_elim hb hnb), map_zero] at key
  have hfam : (fun s => MvPowerSeries.map π (Sum.elim b (negSeries G b) s)) =
      Sum.elim (fun j => MvPowerSeries.map π (b j)) fun j => MvPowerSeries.map π (negSeries G b j) := by
    funext s; rcases s with j | j <;> rfl
  rw [hfam] at key
  exact key

theorem subst_nthSeries_eq_of_map_eq {S : Type*} [CommRing S] (π : R →+* S) (μ : ℕ)
    (hI : RingHom.ker π ^ (μ + 1) = ⊥) (p n : ℕ) (hp : (p : R) ^ n = 0) {τ : Type*}
    {a b : Fin h → MvPowerSeries τ R} (ha : ∀ j, (a j).constantCoeff = 0)
    (hb : ∀ j, (b j).constantCoeff = 0)
    (hab : ∀ i, MvPowerSeries.map π (a i) = MvPowerSeries.map π (b i)) (i : Fin h) :
    subst a (G.nthSeries (p ^ (n * μ)) i) = subst b (G.nthSeries (p ^ (n * μ)) i) := by

  set nb := negSeries G b with hnb_def
  have hnb : ∀ j, (nb j).constantCoeff = 0 := constantCoeff_negSeries G b
  let c : Fin h → MvPowerSeries τ R := fun j => subst (Sum.elim a nb) (G.toPowerSeries j)
  have hc0 : ∀ j, (c j).constantCoeff = 0 := fun j => constantCoeff_subst_elim G ha hnb j

  have hc : ∀ j, CoeffsIn (RingHom.ker π) (c j) := by
    intro j
    rw [coeffsIn_ker_iff_map_eq_zero]
    show MvPowerSeries.map π (subst (Sum.elim a nb) (G.toPowerSeries j)) = 0
    rw [map_subst (hasSubst_elim ha hnb)]
    have hfam : (fun s => MvPowerSeries.map π (Sum.elim a nb s)) =
        Sum.elim (fun j => MvPowerSeries.map π (b j))
          (negSeries (G.map π) fun j => MvPowerSeries.map π (b j)) := by
      rw [← map_negSeries G π hb]
      funext s
      rcases s with j | j
      · exact hab j
      · rfl
    rw [hfam]
    exact subst_elim_negSeries (G.map π) (fun j => by rw [constantCoeff_map, hb j, map_zero]) j

  have hacb : a = fun j => subst (Sum.elim c b) (G.toPowerSeries j) := by
    funext j
    show a j = subst (Sum.elim (fun j' => subst (Sum.elim a nb) (G.toPowerSeries j')) b)
      (G.toPowerSeries j)
    rw [subst_elim_assoc G ha hnb hb j]
    have hin : (fun j' => subst (Sum.elim nb b) (G.toPowerSeries j')) = fun _ => 0 := by
      funext j'
      exact subst_elim_negSeries_left G hb j'
    rw [hin, subst_elim_zero_right G ha j]

  set E : End G := ((p ^ (n * μ) : ℕ) : End G) with hE_def
  have hE : G.nthSeries (p ^ (n * μ)) = Hom.toPowerSeries E := by
    rw [hE_def, End.toPowerSeries_natCast]
  rw [hE, hacb, hom_subst_elim G G E hc0 hb i]
  have hEc : (fun j => subst c (Hom.toPowerSeries E j)) = fun _ => 0 := by
    funext j
    rw [← hE]
    exact subst_nthSeries_eq_zero_of_coeffsIn G p n μ hp (RingHom.ker π) hI hc0 hc j
  rw [hEc]
  exact subst_elim_zero_left G
    (fun j => constantCoeff_subst_eq_zero (hasSubst_of_constantCoeff_zero hb) hb
      (E.constantCoeff_eq_zero j)) i

end GroupStep

section LiftHom

variable {g h : ℕ} (F : MvFormalGroup g R) (G : MvFormalGroup h R) [G.IsComm]

theorem exists_hom {S : Type*} [CommRing S] (π : R →+* S) (μ : ℕ)
    (hI : RingHom.ker π ^ (μ + 1) = ⊥) (p n : ℕ) (hp : (p : R) ^ n = 0)
    (φ : Fin h → MvPowerSeries (Fin g) R) (hφ : ∀ i, (φ i).constantCoeff = 0)
    (f₀ : (F.map π).Hom (G.map π)) (hf₀ : ∀ i, f₀.toPowerSeries i = MvPowerSeries.map π (φ i)) :
    ∃ f : F.Hom G, ∀ i, f.toPowerSeries i = subst φ (G.nthSeries (p ^ (n * μ)) i) := by

  let Xl : Fin g → MvPowerSeries (Fin g ⊕ Fin g) R := fun l => X (Sum.inl l)
  let Xr : Fin g → MvPowerSeries (Fin g ⊕ Fin g) R := fun l => X (Sum.inr l)
  have hXl0 : ∀ l, (Xl l).constantCoeff = 0 := fun l => constantCoeff_X _
  have hXr0 : ∀ l, (Xr l).constantCoeff = 0 := fun l => constantCoeff_X _
  have hXl : HasSubst Xl := hasSubst_of_constantCoeff_zero hXl0
  have hXr : HasSubst Xr := hasSubst_of_constantCoeff_zero hXr0
  have hφs : HasSubst φ := hasSubst_of_constantCoeff_zero hφ
  let φl : Fin h → MvPowerSeries (Fin g ⊕ Fin g) R := fun j => subst Xl (φ j)
  let φr : Fin h → MvPowerSeries (Fin g ⊕ Fin g) R := fun j => subst Xr (φ j)
  have hφl : ∀ j, (φl j).constantCoeff = 0 := fun j => constantCoeff_subst_eq_zero hXl hXl0 (hφ j)
  have hφr : ∀ j, (φr j).constantCoeff = 0 := fun j => constantCoeff_subst_eq_zero hXr hXr0 (hφ j)
  let A : Fin h → MvPowerSeries (Fin g ⊕ Fin g) R := fun j => subst F.toPowerSeries (φ j)
  let B : Fin h → MvPowerSeries (Fin g ⊕ Fin g) R := fun j => subst (Sum.elim φl φr) (G.toPowerSeries j)
  have hA0 : ∀ j, (A j).constantCoeff = 0 := fun j =>
    constantCoeff_subst_eq_zero F.hasSubst_toPowerSeries F.constantCoeff_eq_zero (hφ j)
  have hB0 : ∀ j, (B j).constantCoeff = 0 := fun j => constantCoeff_subst_elim G hφl hφr j

  have hAB : ∀ j, MvPowerSeries.map π (A j) = MvPowerSeries.map π (B j) := by
    intro j
    show MvPowerSeries.map π (subst F.toPowerSeries (φ j)) =
      MvPowerSeries.map π (subst (Sum.elim φl φr) (G.toPowerSeries j))
    rw [map_subst F.hasSubst_toPowerSeries, map_subst (hasSubst_elim hφl hφr), ← hf₀ j]
    have h1 : (fun s => MvPowerSeries.map π (F.toPowerSeries s)) = (F.map π).toPowerSeries := rfl
    have h2 : (fun s => MvPowerSeries.map π (Sum.elim φl φr s)) =
        Sum.elim (fun j => subst (fun l => (X (Sum.inl l) : MvPowerSeries (Fin g ⊕ Fin g) S))
            (f₀.toPowerSeries j))
          fun j => subst (fun l => (X (Sum.inr l) : MvPowerSeries (Fin g ⊕ Fin g) S))
            (f₀.toPowerSeries j) := by
      funext s
      rcases s with j | j
      · show MvPowerSeries.map π (subst Xl (φ j)) =
          subst (fun l => (X (Sum.inl l) : MvPowerSeries (Fin g ⊕ Fin g) S)) (f₀.toPowerSeries j)
        rw [map_subst hXl, hf₀ j]
        congr 1
        funext l
        exact map_X π (Sum.inl l)
      · show MvPowerSeries.map π (subst Xr (φ j)) =
          subst (fun l => (X (Sum.inr l) : MvPowerSeries (Fin g ⊕ Fin g) S)) (f₀.toPowerSeries j)
        rw [map_subst hXr, hf₀ j]
        congr 1
        funext l
        exact map_X π (Sum.inr l)
    rw [h1, h2]
    exact f₀.subst_eq j
  have hN := fun i => subst_nthSeries_eq_of_map_eq G π μ hI p n hp hA0 hB0 hAB i

  set E : End G := ((p ^ (n * μ) : ℕ) : End G) with hE_def
  have hE : G.nthSeries (p ^ (n * μ)) = Hom.toPowerSeries E := by
    rw [hE_def, End.toPowerSeries_natCast]
  refine ⟨⟨fun i => subst φ (G.nthSeries (p ^ (n * μ)) i), fun i =>
    constantCoeff_subst_eq_zero hφs hφ (constantCoeff_nthSeries G _ i), fun i => ?_⟩, fun i => rfl⟩

  rw [subst_comp_subst_apply hφs F.hasSubst_toPowerSeries]
  change subst A (G.nthSeries (p ^ (n * μ)) i) = _
  rw [hN i, hE]
  change subst (fun j => subst (Sum.elim φl φr) (G.toPowerSeries j)) (Hom.toPowerSeries E i) = _
  rw [hom_subst_elim G G E hφl hφr i]
  congr 1
  funext s
  rcases s with j | j
  · show subst φl (Hom.toPowerSeries E j) = subst Xl (subst φ (Hom.toPowerSeries E j))
    rw [subst_comp_subst_apply hφs hXl]
  · show subst φr (Hom.toPowerSeries E j) = subst Xr (subst φ (Hom.toPowerSeries E j))
    rw [subst_comp_subst_apply hφs hXr]

end LiftHom

end P2mKcLawRigidity

open P2mKcLawRigidity in
theorem solution
    {R S : Type u} [CommRing R] [CommRing S] (π : R →+* S) (μ : ℕ)
    (hI : RingHom.ker π ^ (μ + 1) = ⊥) (p n : ℕ) (hp : (p : R) ^ n = 0)
    {h : ℕ} (G : MvFormalGroup h R) [G.IsComm] :
    (∀ (τ : Type) (a b : Fin h → MvPowerSeries τ R),
        (∀ i, (a i).constantCoeff = 0) → (∀ i, (b i).constantCoeff = 0) →
        (∀ i, MvPowerSeries.map π (a i) = MvPowerSeries.map π (b i)) →
        ∀ i, MvPowerSeries.subst a (G.nthSeries (p ^ (n * μ)) i) =
          MvPowerSeries.subst b (G.nthSeries (p ^ (n * μ)) i)) ∧
    (∀ (g : ℕ) (F : MvFormalGroup g R) (φ : Fin h → MvPowerSeries (Fin g) R),
        (∀ i, (φ i).constantCoeff = 0) →
        (∃ f₀ : (F.map π).Hom (G.map π), ∀ i, f₀.toPowerSeries i = MvPowerSeries.map π (φ i)) →
        ∃ f : F.Hom G, ∀ i, f.toPowerSeries i = MvPowerSeries.subst φ (G.nthSeries (p ^ (n * μ)) i)) :=
  ⟨fun _ _ _ ha hb hab i => subst_nthSeries_eq_of_map_eq G π μ hI p n hp ha hb hab i,
    fun _ F φ hφ ⟨f₀, hf₀⟩ => exists_hom F G π μ hI p n hp φ hφ f₀ hf₀⟩
