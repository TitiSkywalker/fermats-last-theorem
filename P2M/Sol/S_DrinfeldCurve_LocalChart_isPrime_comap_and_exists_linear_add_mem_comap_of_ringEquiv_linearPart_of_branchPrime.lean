module
import Batteries.Data.NameSet
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.AddConstMap.Basic
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.HopfAlgCat.Basic
import Mathlib.Algebra.Category.ModuleCat.ExteriorPower
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Category.MonCat.Colimits
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Lie.Cochain
import Mathlib.Algebra.Lie.Derivation.Basic
import Mathlib.Algebra.Lie.UniversalEnveloping
import Mathlib.Algebra.Lie.Weights.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Order.UpperLower
import Mathlib.Algebra.PresentedMonoid.Basic
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewPolynomial.Basic
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialObject.Split
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.Fourier.FiniteAbelian.Orthogonality
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.l2Space
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.FreydMitchell
import Mathlib.CategoryTheory.DifferentialObject
import Mathlib.CategoryTheory.Limits.FintypeCat
import Mathlib.CategoryTheory.Limits.Shapes.FiniteMultiequalizer
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.CategoryTheory.WithTerminal.FinCategory
import Mathlib.Combinatorics.Additive.VerySmallDoubling
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Derangements.Finite
import Mathlib.Combinatorics.Digraph.Basic
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.Coloring.EdgeLabeling
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Finite
import Mathlib.Combinatorics.SimpleGraph.Prod
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Combinatorics.Young.SemistandardTableau
import Mathlib.Computability.Language
import Mathlib.Computability.TuringMachine.ToPartrec
import Mathlib.Data.BitVec
import Mathlib.Data.DFinsupp.FiniteInfinite
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.Finsupp.MonomialOrder.DegLex
import Mathlib.Data.Fintype.Shrink
import Mathlib.Data.Fintype.WithTopBot
import Mathlib.Data.Holor
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.PEquiv
import Mathlib.Data.PNat.Factors
import Mathlib.Data.Semiquot
import Mathlib.Data.Set.Finite.Monad
import Mathlib.Data.Set.FiniteExhaustion
import Mathlib.Data.WSeq.Basic
import Mathlib.Dynamics.Circle.RotationNumber.TranslationNumber
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.Minpoly.ConjRootClass
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Convex.ConvexSpace.AffineMap
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Circumcenter
import Mathlib.Geometry.Manifold.Algebra.LeftInvariantDerivation
import Mathlib.Geometry.Manifold.PartitionOfUnity
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.Abelianization.Finite
import Mathlib.GroupTheory.FreeGroup.Reduce
import Mathlib.GroupTheory.GroupExtension.Defs
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.Perm.Centralizer
import Mathlib.GroupTheory.PushoutI
import Mathlib.GroupTheory.SpecificGroups.Quaternion
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.BilinearForm.Isometry
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.FixedDetMatrices
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.RootSystem.Hom
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.LinearAlgebra.TensorPower.Symmetric
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.MeasureTheory.Category.MeasCat
import Mathlib.MeasureTheory.Measure.AddContent
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.MeasureTheory.VectorMeasure.Basic
import Mathlib.ModelTheory.Algebra.Ring.Basic
import Mathlib.ModelTheory.ElementaryMaps
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.ClassNumber.FunctionField
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.DirichletCharacter.Orthogonality
import Mathlib.NumberTheory.HeckeRing.Defs
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.Basic
import Mathlib.NumberTheory.NumberField.AdeleRing
public import Mathlib.NumberTheory.NumberField.ClassNumber
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.Padics.Measure.Basic
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Category.FinBoolAlg
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Nucleus
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Composition.Comp
import Mathlib.Probability.ProbabilityMassFunction.Basic
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.GroupLike
import Mathlib.RingTheory.DividedPowers.DPMorphism
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Extension.Presentation.Core
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.IdealFilter.Topology
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPowerSeries.Inverse
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.Perfectoid.BDeRham
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.SetTheory.Lists
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.SetTheory.ZFC.Class
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Defs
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
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Category.FinTopCat
import Mathlib.Topology.Category.Profinite.Nobeling.Span
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.Category.UniformSpace
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.Convenient.ContinuousMapGeneratedBy
import Mathlib.Topology.Hom.Open
import Mathlib.Topology.Homotopy.HomotopyGroup
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.MetricSpace.BundledFun
import Mathlib.Topology.Order.Hom.Esakia
import Mathlib.Topology.UniformSpace.CompareReals
import Mathlib.Topology.WithTopology
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime
import Batteries.Control.Nondet.Basic
import Lean.Meta.Tactic.Rewrite
import Mathlib.Algebra.BigOperators.Ring.Nat
import Mathlib.Algebra.Category.BialgCat.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Colimits
import Mathlib.Algebra.DualNumber
import Mathlib.Algebra.Group.Action.Pointwise.Set.Finite
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Jordan.Basic
import Mathlib.Algebra.Lie.Engel
import Mathlib.Algebra.Lie.NonUnitalNonAssocAlgebra
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.QuaternionBasis
import Mathlib.Algebra.Ring.Divisibility.Lemmas
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.Algebra.SkewMonoidAlgebra.Single
import Mathlib.Algebra.SkewMonoidAlgebra.Support
import Mathlib.Algebra.Star.LinearMap
import Mathlib.AlgebraicGeometry.Morphisms.Immersion
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.Topology
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.FDeriv.Star
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Complex.UpperHalfPlane.Manifold
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.Distribution.TemperateGrowth
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.Normed.Group.ZeroAtInfty
import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.Normed.Module.Bases
import Mathlib.Analysis.RCLike.Inner
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.CategoryTheory.Abelian.GrothendieckAxioms.Indization
import Mathlib.CategoryTheory.Abelian.GrothendieckCategory.ModuleEmbedding.Opposite
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.Conv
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
import Mathlib.Combinatorics.Young.YoungDiagram
import Mathlib.Computability.Halting
import Mathlib.Computability.TuringMachine.Config
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Finsupp.MonomialOrder
import Mathlib.Data.List.AList
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Ordering.Lemmas
import Mathlib.Data.Ordmap.Invariants
import Mathlib.Data.Seq.Basic
import Mathlib.Data.Vector3
import Mathlib.Geometry.Convex.ConvexSpace.Defs
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.BumpFunction
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.Geometry.Manifold.VectorBundle.ContMDiffSection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Coprod.Basic
import Mathlib.GroupTheory.CoprodI
import Mathlib.GroupTheory.DoubleCoset
import Mathlib.GroupTheory.EckmannHilton
import Mathlib.GroupTheory.Nilpotent
import Mathlib.GroupTheory.NoncommCoprod
import Mathlib.GroupTheory.Perm.Cycle.PossibleTypes
import Mathlib.GroupTheory.Perm.DomMulAct
import Mathlib.GroupTheory.SemidirectProduct
import Mathlib.GroupTheory.SpecificGroups.Dihedral
import Mathlib.LinearAlgebra.CliffordAlgebra.Star
import Mathlib.LinearAlgebra.Eigenspace.Pi
import Mathlib.LinearAlgebra.ExteriorPower.Basic
import Mathlib.LinearAlgebra.Projectivization.Constructions
import Mathlib.LinearAlgebra.QuadraticForm.Prod
import Mathlib.LinearAlgebra.RootSystem.Basic
import Mathlib.LinearAlgebra.TensorAlgebra.ToTensorPower
import Mathlib.LinearAlgebra.TensorProduct.Decomposition
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.MeasureTheory.SetSemiring
import Mathlib.ModelTheory.Substructures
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
import Mathlib.NumberTheory.ModularForms.BoundedAtCusp
import Mathlib.NumberTheory.ModularForms.SlashInvariantForms
import Mathlib.NumberTheory.MulChar.Duality
import Mathlib.NumberTheory.NumberField.Discriminant.Basic
import Mathlib.NumberTheory.NumberField.InfiniteAdeleRing
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.PellMatiyasevic
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.RamificationInertia.Galois
import Mathlib.NumberTheory.Real.GoldenRatio
import Mathlib.Order.Category.BoolAlg
import Mathlib.Order.Category.FinBddDistLat
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Quotient
import Mathlib.Order.SemiconjSup
import Mathlib.Order.Types.Defs
import Mathlib.Probability.Kernel.MeasurableLIntegral
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Coalgebra.GroupLike
import Mathlib.RingTheory.DedekindDomain.FiniteAdeleRing
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.DividedPowers.Basic
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.FreeCommRing
import Mathlib.RingTheory.GradedAlgebra.AlgHom
import Mathlib.RingTheory.GradedAlgebra.HomogeneousLocalization
import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.RingTheory.HopfAlgebra.Convolution
import Mathlib.RingTheory.HopfAlgebra.TensorProduct
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.IdealFilter.Basic
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.MvPowerSeries.NoZeroDivisors
import Mathlib.RingTheory.Nilpotent.Exp
import Mathlib.RingTheory.Perfectoid.FontaineTheta
import Mathlib.RingTheory.Polynomial.IsIntegral
import Mathlib.RingTheory.PowerSeries.Substitution
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RingHom.Injective
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.StandardSmoothCotangent
import Mathlib.RingTheory.TensorProduct.DirectLimitFG
import Mathlib.RingTheory.Valuation.LocalSubring
import Mathlib.SetTheory.Ordinal.Principal
import Mathlib.SetTheory.ZFC.Ordinal
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Corecursion
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Majorized
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.Polynomial.Core
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Group.CompactOpen
import Mathlib.Topology.Algebra.Order.Support
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.Category.Profinite.Nobeling.Basic
import Mathlib.Topology.Convenient.GeneratedBy
import Mathlib.Topology.MetricSpace.Cover
import Mathlib.Topology.MetricSpace.PartitionOfUnity
import Mathlib.Topology.Order.Hom.Basic
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.UniformSpace.AbsoluteValue
import Mathlib.Topology.UniformSpace.ProdApproximation
import Std.Data.ExtHashMap.Basic
import Std.Data.ExtTreeMap.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Http.Data.Headers.Basic
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Std.Time.DateTime.PlainDateTime
import Std.Time.Zoned.ZoneRules
public import Definitions.Def_DrinfeldCurve_LocalChart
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
namespace P2MW.S_DrinfeldCurve_LocalChart_isPrime_comap_and_exists_linear_add_mem_comap_of_ringEquiv_linearPart_of_branchPrime

set_option autoImplicit false

open scoped MatrixGroups

theorem solution
    (q : ℕ) [Fact q.Prime]
    (W : Type) [CommRing W] [IsDomain W] [IsDiscreteValuationRing W]
    [IsAdicComplete (IsLocalRing.maximalIdeal W) W]
    (π : W) (hπ : IsLocalRing.maximalIdeal W = Ideal.span {π})
    (hqW : (q : W) ∈ IsLocalRing.maximalIdeal W)
    (c : W) (hc : c ∈ IsLocalRing.maximalIdeal W) (hc0 : c ≠ 0)
    (f u v : MvPowerSeries (Fin 2) W) (hu : IsUnit u) (hv : IsUnit v)
    (hf : f - DrinfeldCurve.LocalChart.drinfeldForm q W ∈
      (Ideal.span {(MvPowerSeries.X 0 : MvPowerSeries (Fin 2) W), MvPowerSeries.X 1}) ^ (q + 2))

    (θ : (MvPowerSeries (Fin 2) W ⧸ Ideal.span {MvPowerSeries.C c * v - f * u}) ≃+*
      (MvPowerSeries (Fin 2) W ⧸ Ideal.span {MvPowerSeries.C c * v - f * u}))
    (hθW : ∀ w : W, θ (Ideal.Quotient.mk (Ideal.span {MvPowerSeries.C c * v - f * u}) (MvPowerSeries.C w)) =
      Ideal.Quotient.mk (Ideal.span {MvPowerSeries.C c * v - f * u}) (MvPowerSeries.C w))

    (M : Matrix (Fin 2) (Fin 2) W)
    (hθM : ∀ jj : Fin 2, θ (Ideal.Quotient.mk (Ideal.span {MvPowerSeries.C c * v - f * u}) (MvPowerSeries.X jj)) -
        Ideal.Quotient.mk (Ideal.span {MvPowerSeries.C c * v - f * u}) (∑ ii : Fin 2, MvPowerSeries.C (M ii jj) * MvPowerSeries.X ii) ∈
      (Ideal.span {Ideal.Quotient.mk (Ideal.span {MvPowerSeries.C c * v - f * u}) (MvPowerSeries.X 0),
        Ideal.Quotient.mk (Ideal.span {MvPowerSeries.C c * v - f * u}) (MvPowerSeries.X 1)}) ^ 2)

    (c₁ : W) (hc₁ : c₁ ∉ IsLocalRing.maximalIdeal W) (g : SL(2, ℤ))
    (hMg : ∀ ii jj : Fin 2, M ii jj - c₁ * ((g ii jj : ℤ) : W) ∈ IsLocalRing.maximalIdeal W)

    (P : Ideal (MvPowerSeries (Fin 2) W ⧸ Ideal.span {MvPowerSeries.C c * v - f * u})) (hP : P.IsPrime)
    (hPX : Ideal.Quotient.mk (Ideal.span {MvPowerSeries.C c * v - f * u}) (MvPowerSeries.X 0) ∉ P ∨
      Ideal.Quotient.mk (Ideal.span {MvPowerSeries.C c * v - f * u}) (MvPowerSeries.X 1) ∉ P)
    (hPπ : Ideal.Quotient.mk (Ideal.span {MvPowerSeries.C c * v - f * u}) (MvPowerSeries.C π) ∈ P)

    (a b A B : ℤ)
    (hA : (q : ℤ) ∣ A - ((g 0 0 : ℤ) * a + (g 0 1 : ℤ) * b))
    (hB : (q : ℤ) ∣ B - ((g 1 0 : ℤ) * a + (g 1 1 : ℤ) * b))
    (hAB : ∃ h ∈ (Ideal.span {(MvPowerSeries.X 0 : MvPowerSeries (Fin 2) W), MvPowerSeries.X 1}) ^ 2,
      Ideal.Quotient.mk (Ideal.span {MvPowerSeries.C c * v - f * u})
        (MvPowerSeries.C ((A : ℤ) : W) * MvPowerSeries.X 0 + MvPowerSeries.C ((B : ℤ) : W) * MvPowerSeries.X 1 + h) ∈ P) :
    let S := (MvPowerSeries (Fin 2) W ⧸ Ideal.span {MvPowerSeries.C c * v - f * u})
    let mkS : MvPowerSeries (Fin 2) W →+* S := Ideal.Quotient.mk (Ideal.span {MvPowerSeries.C c * v - f * u})
    (P.comap (θ : S →+* S)).IsPrime ∧
    (mkS (MvPowerSeries.X 0) ∉ P.comap (θ : S →+* S) ∨ mkS (MvPowerSeries.X 1) ∉ P.comap (θ : S →+* S)) ∧
    mkS (MvPowerSeries.C π) ∈ P.comap (θ : S →+* S) ∧
    ∃ h ∈ (Ideal.span {(MvPowerSeries.X 0 : MvPowerSeries (Fin 2) W), MvPowerSeries.X 1}) ^ 2,
      mkS (MvPowerSeries.C ((a : ℤ) : W) * MvPowerSeries.X 0 + MvPowerSeries.C ((b : ℤ) : W) * MvPowerSeries.X 1 + h) ∈
        P.comap (θ : S →+* S) := by
  classical
  intro S mkS

  let JX : Ideal (MvPowerSeries (Fin 2) W) := Ideal.span {(MvPowerSeries.X 0 : MvPowerSeries (Fin 2) W), MvPowerSeries.X 1}
  let J : Ideal S := Ideal.span {mkS (MvPowerSeries.X 0), mkS (MvPowerSeries.X 1)}
  have hmkS_surj : Function.Surjective mkS := Ideal.Quotient.mk_surjective
  have hJmap : Ideal.map mkS JX = J := by
    simp only [JX, J, Ideal.map_span, Set.image_insert_eq, Set.image_singleton]
  have hJ2map : Ideal.map mkS (JX ^ 2) = J ^ 2 := by rw [Ideal.map_pow, hJmap]
  have hlift : ∀ s ∈ J ^ 2, ∃ h ∈ JX ^ 2, mkS h = s := by
    intro s hs
    rw [← hJ2map, Ideal.mem_map_iff_of_surjective mkS hmkS_surj] at hs
    exact hs
  have hθ' : ∀ s : S, (θ : S →+* S) s = θ s := fun s => rfl

  haveI : Nontrivial S := ⟨⟨0, 1, fun h01 => hP.ne_top ((Ideal.eq_top_iff_one _).mpr (h01 ▸ P.zero_mem))⟩⟩

  have hXmax : ∀ i : Fin 2, (MvPowerSeries.X i : MvPowerSeries (Fin 2) W) ∈ IsLocalRing.maximalIdeal (MvPowerSeries (Fin 2) W) := by
    intro i
    rw [IsLocalRing.mem_maximalIdeal, mem_nonunits_iff]
    intro hu
    have := MvPowerSeries.isUnit_constantCoeff _ hu
    rw [MvPowerSeries.constantCoeff_X] at this
    exact not_isUnit_zero this
  have hJXjac : JX ≤ Ideal.jacobson (⊥ : Ideal (MvPowerSeries (Fin 2) W)) := by
    refine le_trans ?_ (IsLocalRing.maximalIdeal_le_jacobson ⊥)
    refine Ideal.span_le.mpr ?_
    rintro x hx
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hx
    rcases hx with rfl | rfl
    · exact hXmax 0
    · exact hXmax 1
  have hJXfg : (JX : Submodule (MvPowerSeries (Fin 2) W) (MvPowerSeries (Fin 2) W)).FG := Submodule.fg_span (Set.toFinite _)

  have nak : ∀ (I : Ideal S) (N : Matrix (Fin 2) (Fin 2) W), IsUnit N.det →
      (∀ k : Fin 2, ∃ e ∈ I, e - mkS (∑ i : Fin 2, MvPowerSeries.C (N i k) * MvPowerSeries.X i) ∈ J ^ 2) → J ≤ I := by
    intro I N hN hE
    set I' : Ideal (MvPowerSeries (Fin 2) W) := I.comap mkS with hI'

    have hup : ∀ k : Fin 2, (∑ i : Fin 2, MvPowerSeries.C (N i k) * MvPowerSeries.X i) ∈ I' ⊔ JX ^ 2 := by
      intro k
      obtain ⟨e, heI, he⟩ := hE k
      obtain ⟨r, hr, hre⟩ := hlift _ he
      have : (∑ i : Fin 2, MvPowerSeries.C (N i k) * MvPowerSeries.X i) =
          ((∑ i : Fin 2, MvPowerSeries.C (N i k) * MvPowerSeries.X i) + r) - r := by ring
      rw [this]
      refine Ideal.sub_mem _ (Ideal.mem_sup_left ?_) (Ideal.mem_sup_right hr)
      show mkS ((∑ i : Fin 2, MvPowerSeries.C (N i k) * MvPowerSeries.X i) + r) ∈ I
      rw [map_add, hre]
      have : mkS (∑ i : Fin 2, MvPowerSeries.C (N i k) * MvPowerSeries.X i) +
          (e - mkS (∑ i : Fin 2, MvPowerSeries.C (N i k) * MvPowerSeries.X i)) = e := by ring
      rw [this]
      exact heI

    have h0 := hup 0
    have h1 := hup 1
    simp only [Fin.sum_univ_two] at h0 h1
    have hX0 : MvPowerSeries.C N.det * (MvPowerSeries.X 0 : MvPowerSeries (Fin 2) W) ∈ I' ⊔ JX ^ 2 := by
      have : MvPowerSeries.C N.det * (MvPowerSeries.X 0 : MvPowerSeries (Fin 2) W) =
          MvPowerSeries.C (N 1 1) * (MvPowerSeries.C (N 0 0) * MvPowerSeries.X 0 + MvPowerSeries.C (N 1 0) * MvPowerSeries.X 1) -
          MvPowerSeries.C (N 1 0) * (MvPowerSeries.C (N 0 1) * MvPowerSeries.X 0 + MvPowerSeries.C (N 1 1) * MvPowerSeries.X 1) := by
        rw [Matrix.det_fin_two]; simp only [map_sub, map_mul]; ring
      rw [this]
      exact Ideal.sub_mem _ (Ideal.mul_mem_left _ _ h0) (Ideal.mul_mem_left _ _ h1)
    have hX1 : MvPowerSeries.C N.det * (MvPowerSeries.X 1 : MvPowerSeries (Fin 2) W) ∈ I' ⊔ JX ^ 2 := by
      have : MvPowerSeries.C N.det * (MvPowerSeries.X 1 : MvPowerSeries (Fin 2) W) =
          MvPowerSeries.C (N 0 0) * (MvPowerSeries.C (N 0 1) * MvPowerSeries.X 0 + MvPowerSeries.C (N 1 1) * MvPowerSeries.X 1) -
          MvPowerSeries.C (N 0 1) * (MvPowerSeries.C (N 0 0) * MvPowerSeries.X 0 + MvPowerSeries.C (N 1 0) * MvPowerSeries.X 1) := by
        rw [Matrix.det_fin_two]; simp only [map_sub, map_mul]; ring
      rw [this]
      exact Ideal.sub_mem _ (Ideal.mul_mem_left _ _ h1) (Ideal.mul_mem_left _ _ h0)
    have hCdet : IsUnit (MvPowerSeries.C N.det : MvPowerSeries (Fin 2) W) := hN.map _
    have hJXle : JX ≤ I' ⊔ JX • JX := by
      rw [Ideal.smul_eq_mul, ← pow_two]
      refine Ideal.span_le.mpr ?_
      rintro x hx
      simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hx
      rcases hx with rfl | rfl
      · exact (Ideal.unit_mul_mem_iff_mem _ hCdet).mp hX0
      · exact (Ideal.unit_mul_mem_iff_mem _ hCdet).mp hX1
    have hJXI' : JX ≤ I' := Submodule.le_of_le_smul_of_le_jacobson_bot hJXfg hJXjac hJXle
    calc J = Ideal.map mkS JX := hJmap.symm
      _ ≤ Ideal.map mkS I' := Ideal.map_mono hJXI'
      _ ≤ I := Ideal.map_comap_le

  have hdetM : IsUnit M.det := by
    by_contra hnu
    have hmem : M.det ∈ IsLocalRing.maximalIdeal W := (IsLocalRing.mem_maximalIdeal _).mpr hnu
    have hres : ∀ i j : Fin 2, IsLocalRing.residue W (M i j) = IsLocalRing.residue W c₁ * IsLocalRing.residue W (((g i j : ℤ)) : W) := by
      intro i j
      rw [← map_mul, ← sub_eq_zero, ← map_sub, IsLocalRing.residue_eq_zero_iff]
      exact hMg i j
    have hdetg : (((g 0 0 : ℤ)) : W) * (((g 1 1 : ℤ)) : W) - (((g 0 1 : ℤ)) : W) * (((g 1 0 : ℤ)) : W) = 1 := by
      have hg := Matrix.SpecialLinearGroup.det_coe g
      rw [Matrix.det_fin_two] at hg
      have := congrArg (Int.cast : ℤ → W) hg
      push_cast at this
      exact this
    have h0 : IsLocalRing.residue W M.det = 0 := (IsLocalRing.residue_eq_zero_iff _).mpr hmem
    rw [Matrix.det_fin_two, map_sub, map_mul, map_mul, hres, hres, hres, hres] at h0
    have h2 : IsLocalRing.residue W c₁ ^ 2 * IsLocalRing.residue W
        ((((g 0 0 : ℤ)) : W) * (((g 1 1 : ℤ)) : W) - (((g 0 1 : ℤ)) : W) * (((g 1 0 : ℤ)) : W)) = 0 := by
      rw [map_sub, map_mul, map_mul]
      linear_combination h0
    rw [hdetg, map_one, mul_one] at h2
    have hc1 : IsLocalRing.residue W c₁ ≠ 0 := fun h => hc₁ ((IsLocalRing.residue_eq_zero_iff _).mp h)
    exact hc1 (pow_eq_zero_iff two_ne_zero |>.mp h2)

  have hlinJ : ∀ (N : Matrix (Fin 2) (Fin 2) W) (k : Fin 2),
      mkS (∑ i : Fin 2, MvPowerSeries.C (N i k) * MvPowerSeries.X i) ∈ J := by
    intro N k
    simp only [Fin.sum_univ_two, map_add, map_mul]
    refine Ideal.add_mem _ (Ideal.mul_mem_left _ _ (Ideal.subset_span (by simp)))
      (Ideal.mul_mem_left _ _ (Ideal.subset_span (by simp)))
  have hθJle : Ideal.map (θ : S →+* S) J ≤ J := by
    rw [Ideal.map_span]
    refine Ideal.span_le.mpr ?_
    rintro s ⟨x, hx, rfl⟩
    simp only [Set.mem_insert_iff] at hx
    have aux : ∀ k : Fin 2, (θ : S →+* S) (mkS (MvPowerSeries.X k)) ∈ J := by
      intro k
      have : (θ : S →+* S) (mkS (MvPowerSeries.X k)) =
          (θ (mkS (MvPowerSeries.X k)) - mkS (∑ i : Fin 2, MvPowerSeries.C (M i k) * MvPowerSeries.X i)) +
            mkS (∑ i : Fin 2, MvPowerSeries.C (M i k) * MvPowerSeries.X i) := by rw [hθ']; ring
      rw [this]
      exact Ideal.add_mem _ (Ideal.pow_le_self two_ne_zero (hθM k)) (hlinJ M k)
    rcases hx with rfl | rfl
    · exact aux 0
    · exact aux 1
  have hJθle : J ≤ Ideal.map (θ : S →+* S) J :=
    nak _ M hdetM (fun k => ⟨(θ : S →+* S) (mkS (MvPowerSeries.X k)),
      Ideal.mem_map_of_mem _ (Ideal.subset_span (by fin_cases k <;> simp)), by rw [hθ']; exact hθM k⟩)
  have hθJ : Ideal.map (θ : S →+* S) J = J := le_antisymm hθJle hJθle
  have hθJ2 : Ideal.map (θ : S →+* S) (J ^ 2) = J ^ 2 := by rw [Ideal.map_pow, hθJ]
  have hsymm : ∀ s ∈ J ^ 2, θ.symm s ∈ J ^ 2 := by
    intro s hs
    rw [← hθJ2, Ideal.mem_map_iff_of_surjective (θ : S →+* S) (fun y => ⟨θ.symm y, θ.apply_symm_apply y⟩)] at hs
    obtain ⟨x, hx, hxs⟩ := hs
    rw [hθ'] at hxs
    rw [← hxs, RingEquiv.symm_apply_apply]
    exact hx

  have hQprime : (P.comap (θ : S →+* S)).IsPrime := by
    haveI := hP
    exact Ideal.comap_isPrime _ P
  have hQX : mkS (MvPowerSeries.X 0) ∉ P.comap (θ : S →+* S) ∨ mkS (MvPowerSeries.X 1) ∉ P.comap (θ : S →+* S) := by
    by_contra hboth
    push Not at hboth
    obtain ⟨hb0, hb1⟩ := hboth
    rw [Ideal.mem_comap] at hb0 hb1
    have hJP : J ≤ P := nak P M hdetM (fun k => ⟨(θ : S →+* S) (mkS (MvPowerSeries.X k)),
      by fin_cases k <;> assumption, by rw [hθ']; exact hθM k⟩)
    rcases hPX with h | h
    · exact h (hJP (Ideal.subset_span (Set.mem_insert (mkS (MvPowerSeries.X 0)) _)))
    · exact h (hJP (Ideal.subset_span (Set.mem_insert_of_mem _ (Set.mem_singleton (mkS (MvPowerSeries.X 1))))))
  have hQπ : mkS (MvPowerSeries.C π) ∈ P.comap (θ : S →+* S) := by
    rw [Ideal.mem_comap, hθ']
    exact (hθW π).symm ▸ hPπ
  refine ⟨hQprime, hQX, hQπ, ?_⟩

  obtain ⟨h₀, hh₀, hp₀⟩ := hAB
  have hπmax : ∀ w ∈ IsLocalRing.maximalIdeal W, mkS (MvPowerSeries.C w) ∈ P := by
    intro w hw
    rw [hπ, Ideal.mem_span_singleton'] at hw
    obtain ⟨r, rfl⟩ := hw
    rw [map_mul, map_mul]
    exact Ideal.mul_mem_left _ _ hPπ

  have hcoefAux : ∀ (m0 m1 g0 g1 : W) (Az zq : ℤ),
      m0 - c₁ * g0 ∈ IsLocalRing.maximalIdeal W → m1 - c₁ * g1 ∈ IsLocalRing.maximalIdeal W →
      ((Az : ℤ) : W) = g0 * ((a : ℤ) : W) + g1 * ((b : ℤ) : W) + (q : W) * ((zq : ℤ) : W) →
      ((a : ℤ) : W) * m0 + ((b : ℤ) : W) * m1 - c₁ * ((Az : ℤ) : W) ∈ IsLocalRing.maximalIdeal W := by
    intro m0 m1 g0 g1 Az zq h0 h1 hcast
    rw [hcast]
    have e : ((a : ℤ) : W) * m0 + ((b : ℤ) : W) * m1 - c₁ * (g0 * ((a : ℤ) : W) + g1 * ((b : ℤ) : W) + (q : W) * ((zq : ℤ) : W)) =
        ((a : ℤ) : W) * (m0 - c₁ * g0) + ((b : ℤ) : W) * (m1 - c₁ * g1) - c₁ * ((zq : ℤ) : W) * (q : W) := by ring
    rw [e]
    exact Ideal.sub_mem _ (Ideal.add_mem _ (Ideal.mul_mem_left _ _ h0) (Ideal.mul_mem_left _ _ h1))
      (Ideal.mul_mem_left _ _ hqW)
  have hcoef0 : ((a : ℤ) : W) * M 0 0 + ((b : ℤ) : W) * M 0 1 - c₁ * ((A : ℤ) : W) ∈ IsLocalRing.maximalIdeal W := by
    obtain ⟨zq, hzq⟩ := hA
    refine hcoefAux (M 0 0) (M 0 1) _ _ A zq (hMg 0 0) (hMg 0 1) ?_
    have := congrArg (Int.cast : ℤ → W) (sub_eq_iff_eq_add'.mp hzq)
    push_cast at this
    exact this
  have hcoef1 : ((a : ℤ) : W) * M 1 0 + ((b : ℤ) : W) * M 1 1 - c₁ * ((B : ℤ) : W) ∈ IsLocalRing.maximalIdeal W := by
    obtain ⟨zq, hzq⟩ := hB
    refine hcoefAux (M 1 0) (M 1 1) _ _ B zq (hMg 1 0) (hMg 1 1) ?_
    have := congrArg (Int.cast : ℤ → W) (sub_eq_iff_eq_add'.mp hzq)
    push_cast at this
    exact this

  set T : Ideal S := P ⊔ J ^ 2 with hT
  have hlinT : θ (mkS (MvPowerSeries.C ((a : ℤ) : W) * MvPowerSeries.X 0 + MvPowerSeries.C ((b : ℤ) : W) * MvPowerSeries.X 1)) -
      mkS (MvPowerSeries.C c₁) * mkS (MvPowerSeries.C ((A : ℤ) : W) * MvPowerSeries.X 0 + MvPowerSeries.C ((B : ℤ) : W) * MvPowerSeries.X 1 + h₀) ∈ T := by

    have e1 : θ (mkS (MvPowerSeries.C ((a : ℤ) : W) * MvPowerSeries.X 0 + MvPowerSeries.C ((b : ℤ) : W) * MvPowerSeries.X 1)) =
        mkS (MvPowerSeries.C ((a : ℤ) : W)) * θ (mkS (MvPowerSeries.X 0)) + mkS (MvPowerSeries.C ((b : ℤ) : W)) * θ (mkS (MvPowerSeries.X 1)) := by
      simp only [map_add, map_mul]
      rw [show θ (mkS (MvPowerSeries.C ((a : ℤ) : W))) = mkS (MvPowerSeries.C ((a : ℤ) : W)) from hθW _,
        show θ (mkS (MvPowerSeries.C ((b : ℤ) : W))) = mkS (MvPowerSeries.C ((b : ℤ) : W)) from hθW _]

    have r0 := hθM 0
    have r1 := hθM 1
    simp only [Fin.sum_univ_two] at r0 r1

    have c0 := hπmax _ hcoef0
    have c1' := hπmax _ hcoef1
    simp only [map_sub, map_add, map_mul] at c0 c1'
    have hJ2T : J ^ 2 ≤ T := le_sup_right
    have hPT : P ≤ T := le_sup_left

    have key : θ (mkS (MvPowerSeries.C ((a : ℤ) : W) * MvPowerSeries.X 0 + MvPowerSeries.C ((b : ℤ) : W) * MvPowerSeries.X 1)) -
        mkS (MvPowerSeries.C c₁) * mkS (MvPowerSeries.C ((A : ℤ) : W) * MvPowerSeries.X 0 + MvPowerSeries.C ((B : ℤ) : W) * MvPowerSeries.X 1 + h₀) =
        mkS (MvPowerSeries.C ((a : ℤ) : W)) * (θ (mkS (MvPowerSeries.X 0)) -
            mkS (MvPowerSeries.C (M 0 0) * MvPowerSeries.X 0 + MvPowerSeries.C (M 1 0) * MvPowerSeries.X 1)) +
        mkS (MvPowerSeries.C ((b : ℤ) : W)) * (θ (mkS (MvPowerSeries.X 1)) -
            mkS (MvPowerSeries.C (M 0 1) * MvPowerSeries.X 0 + MvPowerSeries.C (M 1 1) * MvPowerSeries.X 1)) +
        (mkS (MvPowerSeries.C ((a : ℤ) : W)) * mkS (MvPowerSeries.C (M 0 0)) + mkS (MvPowerSeries.C ((b : ℤ) : W)) * mkS (MvPowerSeries.C (M 0 1)) -
            mkS (MvPowerSeries.C c₁) * mkS (MvPowerSeries.C ((A : ℤ) : W))) * mkS (MvPowerSeries.X 0) +
        (mkS (MvPowerSeries.C ((a : ℤ) : W)) * mkS (MvPowerSeries.C (M 1 0)) + mkS (MvPowerSeries.C ((b : ℤ) : W)) * mkS (MvPowerSeries.C (M 1 1)) -
            mkS (MvPowerSeries.C c₁) * mkS (MvPowerSeries.C ((B : ℤ) : W))) * mkS (MvPowerSeries.X 1) -
        mkS (MvPowerSeries.C c₁) * mkS h₀ := by
      rw [e1]; simp only [map_add, map_mul]; ring
    rw [key]
    refine Ideal.sub_mem _ (Ideal.add_mem _ (Ideal.add_mem _ (Ideal.add_mem _ ?_ ?_) ?_) ?_) ?_
    · exact hJ2T (Ideal.mul_mem_left _ _ r0)
    · exact hJ2T (Ideal.mul_mem_left _ _ r1)
    · exact hPT (Ideal.mul_mem_right _ _ c0)
    · exact hPT (Ideal.mul_mem_right _ _ c1')
    · refine hJ2T (Ideal.mul_mem_left _ _ ?_)
      rw [← hJ2map]
      exact Ideal.mem_map_of_mem _ hh₀

  rw [hT, Submodule.mem_sup] at hlinT
  obtain ⟨yP, hyP, zJ, hzJ, hyz⟩ := hlinT
  obtain ⟨h', hh', hh'eq⟩ := hlift _ (hsymm _ (Submodule.neg_mem _ hzJ))
  refine ⟨h', hh', ?_⟩
  rw [Ideal.mem_comap, hθ', map_add mkS, map_add θ]
  have e2 : θ (mkS h') = -zJ := by rw [hh'eq, RingEquiv.apply_symm_apply]
  have hfinal : θ (mkS (MvPowerSeries.C ((a : ℤ) : W) * MvPowerSeries.X 0 + MvPowerSeries.C ((b : ℤ) : W) * MvPowerSeries.X 1)) + θ (mkS h') =
      yP + mkS (MvPowerSeries.C c₁) * mkS (MvPowerSeries.C ((A : ℤ) : W) * MvPowerSeries.X 0 + MvPowerSeries.C ((B : ℤ) : W) * MvPowerSeries.X 1 + h₀) := by
    linear_combination e2 - hyz
  rw [hfinal]
  exact Ideal.add_mem _ hyP (Ideal.mul_mem_left _ _ hp₀)
