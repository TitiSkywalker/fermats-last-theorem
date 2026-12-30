module
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.AddConstMap.Equiv
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.ModuleCat.ExteriorPower
import Mathlib.Algebra.Category.Semigrp.Basic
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
import Mathlib.Algebra.Order.Positive.Field
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Order.Ring.Ordering.Defs
import Mathlib.Algebra.Order.UpperLower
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
import Mathlib.AlgebraicGeometry.EllipticCurve.Jacobian.Point
import Mathlib.AlgebraicGeometry.EllipticCurve.Projective.Point
import Mathlib.AlgebraicGeometry.IdealSheaf.Basic
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.AlgebraicTopology.SimplicialObject.Split
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Convex.Cone.Basic
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.Fourier.FiniteAbelian.Orthogonality
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.l2Space
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Normed.Module.MStructure
import Mathlib.Analysis.Normed.Unbundled.AlgebraNorm
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Analysis.VonNeumannAlgebra.Basic
import Mathlib.CategoryTheory.Abelian.Pseudoelements
import Mathlib.CategoryTheory.DifferentialObject
import Mathlib.CategoryTheory.Galois.Prorepresentability
import Mathlib.CategoryTheory.Groupoid.Subgroupoid
import Mathlib.CategoryTheory.Limits.Shapes.FiniteMultiequalizer
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Comma
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.CategoryTheory.Sites.NonabelianCohomology.H1
import Mathlib.CategoryTheory.Triangulated.Basic
import Mathlib.CategoryTheory.WithTerminal.FinCategory
import Mathlib.Combinatorics.Additive.VerySmallDoubling
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Derangements.Finite
import Mathlib.Combinatorics.Digraph.Basic
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.Coloring.EdgeLabeling
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Finite
import Mathlib.Combinatorics.SimpleGraph.Ends.Defs
import Mathlib.Combinatorics.SimpleGraph.Prod
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Combinatorics.Young.SemistandardTableau
import Mathlib.Computability.EpsilonNFA
import Mathlib.Computability.RegularExpressions
import Mathlib.Computability.TuringMachine.ToPartrec
import Mathlib.Data.BitVec
import Mathlib.Data.DFinsupp.FiniteInfinite
import Mathlib.Data.DFinsupp.Multiset
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.Finsupp.MonomialOrder.DegLex
import Mathlib.Data.Finsupp.Pointwise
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
import Mathlib.FieldTheory.AbsoluteGaloisGroup
import Mathlib.FieldTheory.Minpoly.ConjRootClass
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Convex.ConvexSpace.AffineMap
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Circumcenter
import Mathlib.Geometry.Manifold.Algebra.LeftInvariantDerivation
import Mathlib.Geometry.Manifold.Instances.Real
import Mathlib.Geometry.Manifold.PartitionOfUnity
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.Coxeter.Basic
import Mathlib.GroupTheory.FiniteIndexNormalSubgroup
import Mathlib.GroupTheory.FreeGroup.Reduce
import Mathlib.GroupTheory.GroupExtension.Defs
import Mathlib.GroupTheory.HNNExtension
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.MonoidLocalization.GrothendieckGroup
import Mathlib.GroupTheory.Perm.Centralizer
import Mathlib.GroupTheory.PushoutI
import Mathlib.GroupTheory.RegularWreathProduct
import Mathlib.GroupTheory.SpecificGroups.Quaternion
import Mathlib.GroupTheory.SpecificGroups.ZGroup
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.BilinearForm.Isometry
import Mathlib.LinearAlgebra.CliffordAlgebra.SpinGroup
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.FixedDetMatrices
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.Projectivization.Subspace
import Mathlib.LinearAlgebra.RootSystem.Hom
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.LinearAlgebra.SymplecticGroup
import Mathlib.LinearAlgebra.TensorPower.Symmetric
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.MeasureTheory.Category.MeasCat
import Mathlib.MeasureTheory.Measure.AddContent
import Mathlib.MeasureTheory.Measure.MeasuredSets
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.MeasureTheory.VectorMeasure.Decomposition.Jordan
import Mathlib.ModelTheory.Algebra.Ring.Basic
import Mathlib.ModelTheory.Arithmetic.Presburger.Basic
import Mathlib.ModelTheory.Types
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.ClassNumber.FunctionField
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.DirichletCharacter.Orthogonality
import Mathlib.NumberTheory.HeckeRing.Defs
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.Basic
import Mathlib.NumberTheory.NumberField.ClassNumber
import Mathlib.NumberTheory.Padics.Measure.Basic
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Pell
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.FinBoolAlg
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.PFilter
import Mathlib.Order.Partition.Basic
import Mathlib.Order.Sublocale
import Mathlib.Order.SuccPred.Tree
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Defs
import Mathlib.Probability.ProbabilityMassFunction.Basic
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.AdicCompletion.Algebra
import Mathlib.RingTheory.DedekindDomain.FiniteAdeleRing
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.Homogeneous.Subsemiring
import Mathlib.RingTheory.GradedAlgebra.HomogeneousLocalization
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.HopfAlgebra.Convolution
import Mathlib.RingTheory.HopfAlgebra.GroupLike
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Perfection
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.Truncated
import Mathlib.SetTheory.Descriptive.Tree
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
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Category.FinTopCat
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib.Topology.Category.Profinite.Nobeling.Span
import Mathlib.Topology.Category.UniformSpace
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.Convenient.ContinuousMapGeneratedBy
import Mathlib.Topology.Hom.Open
import Mathlib.Topology.Homotopy.HomotopyGroup
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.MetricSpace.BundledFun
import Mathlib.Topology.Order.Hom.Esakia
import Mathlib.Topology.Sets.Order
import Mathlib.Topology.WithTopology
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.Date.Unit.Month
import Batteries.Control.Nondet.Basic
import Lean.Meta.Tactic.Rewrite
import Mathlib.Algebra.AddConstMap.Basic
import Mathlib.Algebra.BigOperators.Ring.Nat
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Topology.Basic
import Mathlib.Algebra.CharP.Pi
import Mathlib.Algebra.CharP.Subring
import Mathlib.Algebra.FreeNonUnitalNonAssocAlgebra
import Mathlib.Algebra.Group.Action.Pointwise.Set.Finite
import Mathlib.Algebra.Group.Submonoid.Finsupp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Jordan.Basic
import Mathlib.Algebra.Lie.Engel
import Mathlib.Algebra.Lie.NonUnitalNonAssocAlgebra
import Mathlib.Algebra.Lie.UniversalEnveloping
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Archimedean.Class
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Divisibility.Lemmas
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.Algebra.Star.LinearMap
import Mathlib.Algebra.Star.NonUnitalSubsemiring
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.EllipticCurve.Jacobian.Formula
import Mathlib.AlgebraicGeometry.EllipticCurve.Projective.Formula
import Mathlib.AlgebraicGeometry.Morphisms.QuasiCompact
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.FDeriv.Star
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Complex.UpperHalfPlane.Manifold
import Mathlib.Analysis.Convex.Cone.Closure
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.Distribution.TemperateGrowth
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Group.ZeroAtInfty
import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.Normed.Module.Bases
import Mathlib.Analysis.Normed.Unbundled.RingSeminorm
import Mathlib.Analysis.RCLike.Inner
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.CategoryTheory.Galois.Decomposition
import Mathlib.CategoryTheory.Groupoid.Basic
import Mathlib.CategoryTheory.Groupoid.VertexGroup
import Mathlib.CategoryTheory.Limits.IndYoneda
import Mathlib.CategoryTheory.Limits.Shapes.Countable
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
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
import Mathlib.Computability.NFA
import Mathlib.Computability.TuringMachine.Config
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Finsupp.MonomialOrder
import Mathlib.Data.List.AList
import Mathlib.Data.List.ReduceOption
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Ordering.Lemmas
import Mathlib.Data.Ordmap.Invariants
import Mathlib.Data.Vector3
import Mathlib.FieldTheory.Minpoly.IsConjRoot
import Mathlib.Geometry.Convex.ConvexSpace.Defs
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.BumpFunction
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.IsManifold.InteriorBoundary
import Mathlib.Geometry.Manifold.Sheaf.Basic
import Mathlib.Geometry.Manifold.VectorBundle.ContMDiffSection
import Mathlib.GroupTheory.Abelianization.Finite
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.CoprodI
import Mathlib.GroupTheory.Coxeter.Matrix
import Mathlib.GroupTheory.DoubleCoset
import Mathlib.GroupTheory.EckmannHilton
import Mathlib.GroupTheory.Nilpotent
import Mathlib.GroupTheory.NoncommCoprod
import Mathlib.GroupTheory.Perm.Cycle.PossibleTypes
import Mathlib.GroupTheory.Perm.DomMulAct
import Mathlib.GroupTheory.PresentedGroup
import Mathlib.GroupTheory.SchurZassenhaus
import Mathlib.GroupTheory.SemidirectProduct
import Mathlib.GroupTheory.SpecificGroups.Dihedral
import Mathlib.LinearAlgebra.CliffordAlgebra.Even
import Mathlib.LinearAlgebra.CliffordAlgebra.Inversion
import Mathlib.LinearAlgebra.CliffordAlgebra.Star
import Mathlib.LinearAlgebra.Eigenspace.Pi
import Mathlib.LinearAlgebra.ExteriorPower.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Constructions
import Mathlib.LinearAlgebra.RootSystem.Basic
import Mathlib.LinearAlgebra.TensorAlgebra.ToTensorPower
import Mathlib.LinearAlgebra.TensorProduct.Decomposition
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.MeasureTheory.SetSemiring
import Mathlib.MeasureTheory.VectorMeasure.Decomposition.Hahn
import Mathlib.ModelTheory.Satisfiability
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.ClassNumber.AdmissibleAbs
import Mathlib.NumberTheory.ClassNumber.AdmissibleCardPowDegree
import Mathlib.NumberTheory.ClassNumber.Finite
import Mathlib.NumberTheory.DiophantineApproximation.Basic
import Mathlib.NumberTheory.DirichletCharacter.Basic
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.FunctionField
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.BoundedAtCusp
import Mathlib.NumberTheory.ModularForms.SlashInvariantForms
import Mathlib.NumberTheory.MulChar.Duality
import Mathlib.NumberTheory.NumberField.Discriminant.Basic
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNorm
import Mathlib.NumberTheory.PellMatiyasevic
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.RamificationInertia.Galois
import Mathlib.NumberTheory.Real.GoldenRatio
import Mathlib.Order.Category.BoolAlg
import Mathlib.Order.Category.FinBddDistLat
import Mathlib.Order.CompleteLattice.SetLike
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Nucleus
import Mathlib.Order.SemiconjSup
import Mathlib.Order.Types.Defs
import Mathlib.Order.UpperLower.Relative
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Convolution
import Mathlib.RingTheory.Bialgebra.GroupLike
import Mathlib.RingTheory.DividedPowers.DPMorphism
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.FreeCommRing
import Mathlib.RingTheory.GradedAlgebra.AlgHom
import Mathlib.RingTheory.GradedAlgebra.FiniteType
import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Nilpotent.Exp
import Mathlib.RingTheory.PowerSeries.Substitution
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.TensorProduct.DirectLimitFG
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.InitTail
import Mathlib.SetTheory.Ordinal.Principal
import Mathlib.SetTheory.ZFC.Ordinal
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Basis
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.Polynomial.Core
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Group.CompactOpen
import Mathlib.Topology.Algebra.Group.TopologicalAbelianization
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.Order.Module
import Mathlib.Topology.Algebra.Order.Support
import Mathlib.Topology.Algebra.RestrictedProduct.TopologicalSpace
import Mathlib.Topology.Algebra.RestrictedProduct.Units
import Mathlib.Topology.Category.Profinite.AsLimit
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.Category.Profinite.Nobeling.Basic
import Mathlib.Topology.ClopenBox
import Mathlib.Topology.Convenient.GeneratedBy
import Mathlib.Topology.MetricSpace.Cover
import Mathlib.Topology.MetricSpace.PartitionOfUnity
import Mathlib.Topology.Order.Hom.Basic
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.UniformSpace.ProdApproximation
import Mathlib.Util.AliasIn
import Std.Data.ExtHashMap.Basic
import Std.Data.ExtTreeMap.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Http.Data.Headers.Basic
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Std.Time.Date.Unit.Day
public import Definitions.Def_CohCarrier_Level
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
namespace P2MW.S_CohCarrier_jDeg_heckeT_comm_of_dvd

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

attribute [local instance] Subgroup.fintypeQuotientOfFiniteIndex

namespace JDegHeckeUSol

section SectionFormula

variable {G : Type*} [Group G] {A : Type*} [CommGroup A]

theorem section_term_mem (K : Subgroup G) (s : G ⧸ K → G) (hs : ∀ q, (s q : G ⧸ K) = q)
    (g : G) (q : G ⧸ K) : (s q)⁻¹ * g * s (g⁻¹ • q) ∈ K := by
  have h1 : ((g * s (g⁻¹ • q) : G) : G ⧸ K) = q := by
    rw [← smul_eq_mul, ← MulAction.Quotient.smul_coe, hs, smul_inv_smul]
  rw [mul_assoc, ← QuotientGroup.eq, hs, h1]

theorem transfer_eq_prod_section (K : Subgroup G) [K.FiniteIndex] (ϕ : K →* A)
    (s : G ⧸ K → G) (hs : ∀ q, (s q : G ⧸ K) = q) (g : G) :
    MonoidHom.transfer ϕ g =
      ∏ q : G ⧸ K, ϕ ⟨(s q)⁻¹ * g * s (g⁻¹ • q), section_term_mem K s hs g q⟩ := by
  let T : K.LeftTransversal := ⟨Set.range s, Subgroup.isComplement_range_left hs⟩
  rw [MonoidHom.transfer_def ϕ T g]
  simp only [Subgroup.leftTransversals.diff]
  refine Finset.prod_congr rfl fun q _ => ?_
  congr 1
  apply Subtype.ext
  show ((T.2.leftQuotientEquiv q : G))⁻¹ * ((g • T).2.leftQuotientEquiv q : G) =
    (s q)⁻¹ * g * s (g⁻¹ • q)
  rw [Subgroup.smul_apply_eq_smul_apply_inv_smul,
    Subgroup.IsComplement.leftQuotientEquiv_apply hs,
    Subgroup.IsComplement.leftQuotientEquiv_apply hs, smul_eq_mul, mul_assoc]

end SectionFormula

section Naturality

variable {G : Type*} [Group G] {K : Type*} [Group K] {A : Type*} [CommGroup A]
  (f : K →* G) (L : Subgroup G)

def quotMapHom : K ⧸ L.comap f → G ⧸ L :=
  Quotient.map' (fun k : K => f k) fun a b hab => by
    rw [QuotientGroup.leftRel_apply] at hab ⊢
    rw [Subgroup.mem_comap, map_mul, map_inv] at hab
    exact hab

theorem quotMapHom_mk (k : K) : quotMapHom f L (QuotientGroup.mk k) = QuotientGroup.mk (f k) :=
  rfl

theorem quotMapHom_injective : Function.Injective (quotMapHom f L) := by
  intro a b
  induction a using QuotientGroup.induction_on with
  | H x =>
    induction b using QuotientGroup.induction_on with
    | H y =>
      intro hxy
      rw [quotMapHom_mk, quotMapHom_mk, QuotientGroup.eq] at hxy
      rw [QuotientGroup.eq, Subgroup.mem_comap, map_mul, map_inv]
      exact hxy

theorem quotMapHom_surjective (hf : ∀ g : G, ∃ k : K, (f k)⁻¹ * g ∈ L) :
    Function.Surjective (quotMapHom f L) := by
  intro q
  induction q using QuotientGroup.induction_on with
  | H g =>
    obtain ⟨k, hk⟩ := hf g
    exact ⟨QuotientGroup.mk k, by rw [quotMapHom_mk, QuotientGroup.eq]; exact hk⟩

theorem quotMapHom_smul (k : K) (q : K ⧸ L.comap f) :
    quotMapHom f L (k • q) = f k • quotMapHom f L q := by
  induction q using QuotientGroup.induction_on with
  | H x =>
    rw [MulAction.Quotient.smul_mk, quotMapHom_mk, quotMapHom_mk, MulAction.Quotient.smul_mk,
      smul_eq_mul, smul_eq_mul, map_mul]

theorem finiteIndex_comap_of_forall_exists [L.FiniteIndex]
    (hf : ∀ g : G, ∃ k : K, (f k)⁻¹ * g ∈ L) : (L.comap f).FiniteIndex := by
  haveI : Finite (K ⧸ L.comap f) := Finite.of_injective _ (quotMapHom_injective f L)
  exact Subgroup.finiteIndex_of_finite_quotient

theorem transfer_apply_eq_transfer_comap [L.FiniteIndex] [(L.comap f).FiniteIndex]
    (hf : ∀ g : G, ∃ k : K, (f k)⁻¹ * g ∈ L) (ϕ : L →* A) (k : K) :
    MonoidHom.transfer ϕ (f k) = MonoidHom.transfer (ϕ.comp (f.subgroupComap L)) k := by
  classical
  set Θ : K ⧸ L.comap f ≃ G ⧸ L :=
    Equiv.ofBijective (quotMapHom f L) ⟨quotMapHom_injective f L, quotMapHom_surjective f L hf⟩
    with hΘ
  have hΘmk : ∀ x : K, Θ (QuotientGroup.mk x) = QuotientGroup.mk (f x) := fun x => rfl
  have hΘsmul : ∀ (x : K) (q : K ⧸ L.comap f), Θ (x • q) = f x • Θ q :=
    fun x q => quotMapHom_smul f L x q

  set sK : K ⧸ L.comap f → K := Quotient.out with hsK
  have hsK' : ∀ y, (sK y : K ⧸ L.comap f) = y := fun y => Quotient.out_eq y
  set sG : G ⧸ L → G := fun p => f (sK (Θ.symm p)) with hsG
  have hsG' : ∀ p, (sG p : G ⧸ L) = p := by
    intro p
    show QuotientGroup.mk (f (sK (Θ.symm p))) = p
    rw [← hΘmk, hsK', Equiv.apply_symm_apply]
  rw [transfer_eq_prod_section L ϕ sG hsG' (f k),
    transfer_eq_prod_section (L.comap f) _ sK hsK' k]
  refine (Fintype.prod_equiv Θ _ _ fun y => ?_).symm
  rw [MonoidHom.comp_apply]
  congr 1
  apply Subtype.ext
  show f ((sK y)⁻¹ * k * sK (k⁻¹ • y)) = (sG (Θ y))⁻¹ * f k * sG ((f k)⁻¹ • Θ y)
  have e1 : (f k)⁻¹ • Θ y = Θ (k⁻¹ • y) := by rw [hΘsmul, map_inv]
  rw [e1, hsG]
  simp only [Equiv.symm_apply_apply, map_mul, map_inv]

end Naturality

section Transitivity

variable {G : Type*} [Group G] {A : Type*} [CommGroup A]
  (L : Subgroup G) (K : Subgroup L)

theorem finiteIndex_map_subtype [L.FiniteIndex] [K.FiniteIndex] :
    (K.map L.subtype).FiniteIndex := by
  rw [Subgroup.finiteIndex_iff, Subgroup.index_map_subtype]
  exact mul_ne_zero Subgroup.FiniteIndex.index_ne_zero Subgroup.FiniteIndex.index_ne_zero

noncomputable def pushSubtype (ϕ : K →* A) : K.map L.subtype →* A :=
  ϕ.comp (Subgroup.equivMapOfInjective K L.subtype L.subtype_injective).symm.toMonoidHom

theorem pushSubtype_apply (ϕ : K →* A) (x : K) (hx : ((x : L) : G) ∈ K.map L.subtype) :
    pushSubtype L K ϕ ⟨((x : L) : G), hx⟩ = ϕ x := by
  have : (⟨((x : L) : G), hx⟩ : K.map L.subtype) =
      Subgroup.equivMapOfInjective K L.subtype L.subtype_injective x := Subtype.ext rfl
  rw [this, pushSubtype, MonoidHom.comp_apply, MulEquiv.coe_toMonoidHom, MulEquiv.symm_apply_apply]

theorem transfer_transfer_apply [L.FiniteIndex] [K.FiniteIndex] [(K.map L.subtype).FiniteIndex]
    (ϕ : K →* A) (g : G) :
    MonoidHom.transfer (MonoidHom.transfer ϕ : L →* A) g =
      MonoidHom.transfer (pushSubtype L K ϕ) g := by
  classical
  set KG : Subgroup G := K.map L.subtype with hKG

  set sL : G ⧸ L → G := Quotient.out with hsL
  have hsL' : ∀ p, (sL p : G ⧸ L) = p := fun p => Quotient.out_eq p
  set sK : L ⧸ K → L := Quotient.out with hsK
  have hsK' : ∀ x, (sK x : L ⧸ K) = x := fun x => Quotient.out_eq x
  have hmemL : ∀ (p : G ⧸ L) (g' : G), (p : G ⧸ L) = QuotientGroup.mk g' → (sL p)⁻¹ * g' ∈ L := by
    intro p g' hp
    rw [← QuotientGroup.eq, hsL', hp]

  set θ : (G ⧸ L) × (L ⧸ K) → G ⧸ KG := fun px => QuotientGroup.mk (sL px.1 * (sK px.2 : G))
    with hθ
  have hθ_apply : ∀ px : (G ⧸ L) × (L ⧸ K), θ px = QuotientGroup.mk (sL px.1 * (sK px.2 : G)) :=
    fun _ => rfl

  have hmemKG : ∀ y : L, (y : G) ∈ KG ↔ y ∈ K := by
    intro y
    constructor
    · rintro ⟨z, hz, hzy⟩
      have : z = y := Subtype.ext hzy
      rw [← this]; exact hz
    · intro hy; exact ⟨y, hy, rfl⟩
  have hproj : ∀ (p : G ⧸ L) (x : L ⧸ K),
      (QuotientGroup.mk (sL p * (sK x : G)) : G ⧸ L) = p := by
    intro p x
    rw [← smul_eq_mul, ← MulAction.Quotient.smul_coe]
    have : ((sK x : G) : G ⧸ L) = QuotientGroup.mk (1 : G) := by
      rw [QuotientGroup.eq, mul_one]; exact L.inv_mem (sK x).2
    rw [this, MulAction.Quotient.smul_mk, smul_eq_mul, mul_one, hsL']
  have hθinj : Function.Injective θ := by
    rintro ⟨p, x⟩ ⟨p', x'⟩ hpp
    rw [hθ_apply, hθ_apply] at hpp
    simp only at hpp

    have hp : p = p' := by
      have h1 := congrArg (Quotient.map' id fun (a b : G) (hab : QuotientGroup.leftRel KG a b) =>
        show QuotientGroup.leftRel L (id a) (id b) from by
          rw [QuotientGroup.leftRel_apply] at hab ⊢
          exact Subgroup.map_subtype_le K hab) hpp
      change (QuotientGroup.mk (sL p * (sK x : G)) : G ⧸ L) =
        QuotientGroup.mk (sL p' * (sK x' : G)) at h1
      rwa [hproj, hproj] at h1
    subst hp
    rw [QuotientGroup.eq] at hpp
    have h2 : (((sK x)⁻¹ * sK x' : L) : G) ∈ KG := by
      have : (((sK x)⁻¹ * sK x' : L) : G) = (sL p * (sK x : G))⁻¹ * (sL p * (sK x' : G)) := by
        simp only [Subgroup.coe_mul, InvMemClass.coe_inv]; group
      rw [this]; exact hpp
    rw [hmemKG, ← QuotientGroup.eq, hsK', hsK'] at h2
    rw [h2]
  have hθsurj : Function.Surjective θ := by
    intro q
    induction q using QuotientGroup.induction_on with
    | H g =>
      set p : G ⧸ L := QuotientGroup.mk g
      set y : L := ⟨(sL p)⁻¹ * g, hmemL p g rfl⟩
      refine ⟨(p, QuotientGroup.mk y), ?_⟩
      rw [hθ_apply, QuotientGroup.eq]
      obtain hk := (QuotientGroup.eq (s := K)).mp (hsK' (QuotientGroup.mk y))

      have : (sL p * (sK (QuotientGroup.mk y) : G))⁻¹ * g =
          (((sK (QuotientGroup.mk y))⁻¹ * y : L) : G) := by
        simp only [Subgroup.coe_mul, InvMemClass.coe_inv, y]; group
      rw [this, hmemKG]
      exact hk
  set Θ : (G ⧸ L) × (L ⧸ K) ≃ G ⧸ KG := Equiv.ofBijective θ ⟨hθinj, hθsurj⟩ with hΘ
  have hΘapply : ∀ px, Θ px = θ px := fun _ => rfl

  set s : G ⧸ KG → G := fun q => sL (Θ.symm q).1 * (sK (Θ.symm q).2 : G) with hs
  have hs' : ∀ q, (s q : G ⧸ KG) = q := by
    intro q
    show QuotientGroup.mk (sL (Θ.symm q).1 * (sK (Θ.symm q).2 : G)) = q
    rw [← hθ_apply, ← hΘapply, Equiv.apply_symm_apply]
  have hsΘ : ∀ px, s (Θ px) = sL px.1 * (sK px.2 : G) := by
    intro px; rw [hs]; simp only [Equiv.symm_apply_apply]

  have houtmem : ∀ p : G ⧸ L, (sL p)⁻¹ * g * sL (g⁻¹ • p) ∈ L := section_term_mem L sL hsL' g
  set lp : G ⧸ L → L := fun p => ⟨(sL p)⁻¹ * g * sL (g⁻¹ • p), houtmem p⟩ with hlp

  have hΘsmul : ∀ (p : G ⧸ L) (x : L ⧸ K), g⁻¹ • Θ (p, x) = Θ (g⁻¹ • p, (lp p)⁻¹ • x) := by
    intro p x
    rw [hΘapply, hΘapply, hθ_apply, hθ_apply]
    simp only
    rw [MulAction.Quotient.smul_mk, smul_eq_mul, QuotientGroup.eq]
    obtain hk := (QuotientGroup.eq (s := K)).mp
      ((hsK' ((lp p)⁻¹ • x)).trans (by rw [← hsK' x, MulAction.Quotient.smul_mk, hsK' x] :
        (lp p)⁻¹ • x = QuotientGroup.mk ((lp p)⁻¹ • sK x)))

    have : (g⁻¹ * (sL p * (sK x : G)))⁻¹ * (sL (g⁻¹ • p) * (sK ((lp p)⁻¹ • x) : G)) =
        ((((sK ((lp p)⁻¹ • x))⁻¹ * ((lp p)⁻¹ • sK x) : L) : G))⁻¹ := by
      simp only [Subgroup.coe_mul, InvMemClass.coe_inv, smul_eq_mul, hlp]; group
    rw [this]
    exact KG.inv_mem ((hmemKG _).mpr hk)

  rw [transfer_eq_prod_section KG _ s hs' g, transfer_eq_prod_section L _ sL hsL' g]
  rw [← Fintype.prod_equiv Θ (fun px => pushSubtype L K ϕ
      ⟨(s (Θ px))⁻¹ * g * s (g⁻¹ • Θ px), section_term_mem KG s hs' g (Θ px)⟩) _ (fun _ => rfl),
    Fintype.prod_prod_type]
  refine Finset.prod_congr rfl fun p _ => ?_
  rw [transfer_eq_prod_section K ϕ sK hsK' (lp p)]
  refine Finset.prod_congr rfl fun x _ => ?_
  have hmem : (((sK x)⁻¹ * lp p * sK ((lp p)⁻¹ • x) : L) : G) ∈ KG :=
    (hmemKG _).mpr (section_term_mem K sK hsK' (lp p) x)
  rw [← pushSubtype_apply L K ϕ _ hmem]
  congr 1
  apply Subtype.ext
  show (((sK x)⁻¹ * lp p * sK ((lp p)⁻¹ • x) : L) : G) = (s (Θ (p, x)))⁻¹ * g * s (g⁻¹ • Θ (p, x))
  rw [hΘsmul, hsΘ, hsΘ]
  simp only [Subgroup.coe_mul, InvMemClass.coe_inv, hlp]
  group

end Transitivity

theorem transfer_congr_of_eq {G : Type*} [Group G] {A : Type*} [CommGroup A]
    {K₁ K₂ : Subgroup G} [K₁.FiniteIndex] [K₂.FiniteIndex] (hK : K₁ = K₂)
    (ψ₁ : K₁ →* A) (ψ₂ : K₂ →* A)
    (hψ : ∀ (x : G) (h₁ : x ∈ K₁) (h₂ : x ∈ K₂), ψ₁ ⟨x, h₁⟩ = ψ₂ ⟨x, h₂⟩) (g : G) :
    MonoidHom.transfer ψ₁ g = MonoidHom.transfer ψ₂ g := by
  subst hK
  have : ψ₁ = ψ₂ := MonoidHom.ext fun x => hψ x x.2 x.2
  subst this
  rfl

section Level

open CohCarrier CongruenceSubgroup
open scoped MatrixGroups

variable {M : ℕ} {H H' : Subgroup (ZMod M)ˣ} [NeZero M]

theorem conjLowerMat_one (A : SL(2, ℤ)) (hA : ((1 : ℕ) : ℤ) ∣ A 1 0) :
    conjLowerMat 1 A hA = A := by
  apply Matrix.SpecialLinearGroup.ext
  intro i j
  fin_cases i <;> fin_cases j <;> simp [conjLowerMat]

theorem gamma0Units_eq_of_entry_eq (x y : ↥(Gamma0 M))
    (hxy : (x : SL(2, ℤ)) 1 1 = (y : SL(2, ℤ)) 1 1) : gamma0Units M x = gamma0Units M y := by
  ext
  simp only [val_gamma0Units]
  show (((x : SL(2, ℤ)) 1 1 : ℤ) : ZMod M) = (((y : SL(2, ℤ)) 1 1 : ℤ) : ZMod M)
  rw [hxy]

theorem gamma0Units_mem_of_mem {K : Subgroup (ZMod M)ˣ} {x : SL(2, ℤ)} (hx : x ∈ GammaH M K)
    (hx0 : x ∈ Gamma0 M) : gamma0Units M ⟨x, hx0⟩ ∈ K := by
  obtain ⟨_, hu⟩ := mem_GammaH_iff.mp hx
  exact hu

variable (h : LevelLE M M H H' 1)

theorem coe_iotaDeg_one (γ : ↥(GammaH M H')) :
    ((iotaDeg M M H H' 1 h γ : ↥(GammaH M H)) : SL(2, ℤ)) = γ :=
  conjLowerMat_one _ (h.dvd_entry γ)

theorem mem_range_iotaDeg_one_iff (x : ↥(GammaH M H)) :
    x ∈ (iotaDeg M M H H' 1 h).range ↔ (x : SL(2, ℤ)) ∈ GammaH M H' := by
  constructor
  · rintro ⟨γ, rfl⟩
    rw [coe_iotaDeg_one]
    exact γ.2
  · intro hx
    exact ⟨⟨x, hx⟩, Subtype.ext (coe_iotaDeg_one h ⟨x, hx⟩)⟩

noncomputable def iotaInv : ↥((iotaDeg M M H H' 1 h).range) ≃* ↥(GammaH M H') :=
  (MonoidHom.ofInjective (iotaDeg_injective M M H H' 1 h)).symm

theorem iotaInv_apply (γ : ↥(GammaH M H')) (hγ : iotaDeg M M H H' 1 h γ ∈ (iotaDeg M M H H' 1 h).range) :
    iotaInv h ⟨iotaDeg M M H H' 1 h γ, hγ⟩ = γ := by
  have : (⟨iotaDeg M M H H' 1 h γ, hγ⟩ : ↥((iotaDeg M M H H' 1 h).range)) =
      MonoidHom.ofInjective (iotaDeg_injective M M H H' 1 h) γ := Subtype.ext rfl
  rw [this, iotaInv, MulEquiv.symm_apply_apply]

theorem coe_iotaInv (n : ↥((iotaDeg M M H H' 1 h).range)) :
    ((iotaInv h n : ↥(GammaH M H')) : SL(2, ℤ)) = ((n : ↥(GammaH M H)) : SL(2, ℤ)) := by
  have e := MonoidHom.apply_ofInjective_symm (iotaDeg_injective M M H H' 1 h) n
  rw [← coe_iotaDeg_one h (iotaInv h n)]
  exact congrArg Subtype.val e

theorem toMul_pushChar {A : Type} [AddCommGroup A] (ψ : H1 M H' A) :
    AddMonoidHom.toMultiplicativeRight (pushChar M M H H' 1 A h ψ) =
      (AddMonoidHom.toMultiplicativeRight ψ).comp (iotaInv h).toMonoidHom :=
  MonoidHom.ext fun _ => rfl

theorem toMul_jDeg {A : Type} [AddCommGroup A] (ψ : H1 M H' A) :
    AddMonoidHom.toMultiplicativeRight (jDeg M M H H' 1 A h ψ) =
      MonoidHom.transfer ((AddMonoidHom.toMultiplicativeRight ψ).comp (iotaInv h).toMonoidHom) := by
  rw [← toMul_pushChar]
  exact AddMonoidHom.toMultiplicativeRight.apply_symm_apply _

theorem toMul_heckeT {A : Type} [AddCommGroup A] (K : Subgroup (ZMod M)ˣ) (ℓ : ℕ) [NeZero ℓ]
    (ψ : H1 M K A) :
    AddMonoidHom.toMultiplicativeRight (heckeT M K ℓ A ψ) =
      MonoidHom.transfer ((AddMonoidHom.toMultiplicativeRight ψ).comp (conjL M K ℓ)) :=
  AddMonoidHom.toMultiplicativeRight.apply_symm_apply _

variable (ℓ : ℕ) [NeZero ℓ]

theorem conjL_mem_range_iff (u : ↥(GammaHUpper M H ℓ)) :
    conjL M H ℓ u ∈ (iotaDeg M M H H' 1 h).range ↔
      (((u : ↥(GammaH M H)) : SL(2, ℤ)) ∈ GammaH M H') := by
  rw [mem_range_iotaDeg_one_iff]
  have hc0 : ((conjL M H ℓ u : ↥(GammaH M H)) : SL(2, ℤ)) ∈ Gamma0 M :=
    GammaH_le_Gamma0 H (conjL M H ℓ u).2
  have hu0 : (((u : ↥(GammaH M H)) : SL(2, ℤ))) ∈ Gamma0 M :=
    GammaH_le_Gamma0 H (u : ↥(GammaH M H)).2
  have hunits : gamma0Units M ⟨_, hc0⟩ = gamma0Units M ⟨_, hu0⟩ :=
    gamma0Units_eq_of_entry_eq _ _ (conjUpperMat_apply_11 ℓ _ (dvd_of_mem_GammaHUpper M H ℓ u))
  constructor
  · intro hmem
    exact mem_GammaH_iff.mpr ⟨hu0, hunits ▸ gamma0Units_mem_of_mem hmem hc0⟩
  · intro hmem
    exact mem_GammaH_iff.mpr ⟨hc0, hunits.symm ▸ gamma0Units_mem_of_mem hmem hu0⟩

theorem exists_conjL_inv_mul_mem (hℓM : ℓ ∣ M) (g : ↥(GammaH M H)) :
    ∃ u : ↥(GammaHUpper M H ℓ), (conjL M H ℓ u)⁻¹ * g ∈ (iotaDeg M M H H' 1 h).range := by
  obtain ⟨hg0, hgu⟩ := mem_GammaH_iff.mp g.2
  have hdet := Matrix.SpecialLinearGroup.det_coe (g : SL(2, ℤ))
  rw [Matrix.det_fin_two] at hdet
  have hc : (M : ℤ) ∣ (g : SL(2, ℤ)) 1 0 :=
    (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp (Gamma0_mem.mp hg0)
  obtain ⟨c₁, hc₁⟩ := hc
  obtain ⟨m, hm⟩ := hℓM
  set d : ℤ := (g : SL(2, ℤ)) 1 1 with hd
  have hcop : IsCoprime d ((ℓ : ℤ) * M) := by
    have h1 : IsCoprime d (M : ℤ) := by
      refine ⟨(g : SL(2, ℤ)) 0 0, -((g : SL(2, ℤ)) 0 1 * c₁), ?_⟩
      rw [hc₁] at hdet
      linear_combination hdet
    have h2 : IsCoprime d ((ℓ : ℤ) * M * m) := by
      have hMM : (ℓ : ℤ) * M * m = (M : ℤ) * M := by rw [hm]; push_cast; ring
      rw [hMM]
      exact h1.mul_right h1
    exact h2.of_mul_right_left
  obtain ⟨a, k, hak⟩ := hcop
  let u₀ : SL(2, ℤ) := ⟨!![a, -k * ℓ; (M : ℤ), d], by
    rw [Matrix.det_fin_two_of]
    linear_combination hak⟩
  have hu0 : u₀ ∈ Gamma0 M := by
    rw [Gamma0_mem]
    simp [u₀]
  have hu11 : (u₀ : SL(2, ℤ)) 1 1 = (g : SL(2, ℤ)) 1 1 := by simp [u₀, hd]
  have huH : u₀ ∈ GammaH M H := by
    rw [mem_GammaH_iff]
    refine ⟨hu0, ?_⟩
    rw [gamma0Units_eq_of_entry_eq ⟨u₀, hu0⟩ ⟨g, hg0⟩ hu11]
    exact hgu
  have huUp : (⟨u₀, huH⟩ : ↥(GammaH M H)) ∈ GammaHUpper M H ℓ := by
    rw [Subgroup.mem_subgroupOf, mem_Gamma0Upper]
    show (((!![a, -k * ℓ; (M : ℤ), d] : Matrix (Fin 2) (Fin 2) ℤ) 0 1 : ℤ) : ZMod ℓ) = 0
    simp
  refine ⟨⟨⟨u₀, huH⟩, huUp⟩, ?_⟩
  rw [mem_range_iotaDeg_one_iff]
  set c := conjL M H ℓ ⟨⟨u₀, huH⟩, huUp⟩ with hcdef
  have hc0 : ((c : ↥(GammaH M H)) : SL(2, ℤ)) ∈ Gamma0 M := GammaH_le_Gamma0 H c.2
  have hx0 : (((c⁻¹ * g : ↥(GammaH M H))) : SL(2, ℤ)) ∈ Gamma0 M := GammaH_le_Gamma0 H (c⁻¹ * g).2
  refine mem_GammaH_iff.mpr ⟨hx0, ?_⟩
  have hprod : (⟨((c⁻¹ * g : ↥(GammaH M H)) : SL(2, ℤ)), hx0⟩ : ↥(Gamma0 M)) =
      (⟨(c : SL(2, ℤ)), hc0⟩ : ↥(Gamma0 M))⁻¹ * ⟨g, hg0⟩ := Subtype.ext rfl
  have hcu : gamma0Units M ⟨(c : SL(2, ℤ)), hc0⟩ = gamma0Units M ⟨g, hg0⟩ :=
    gamma0Units_eq_of_entry_eq _ _
      ((conjUpperMat_apply_11 ℓ u₀ (dvd_of_mem_GammaHUpper M H ℓ ⟨⟨u₀, huH⟩, huUp⟩)).trans hu11)
  rw [hprod, map_mul, map_inv, hcu, inv_mul_cancel]
  exact one_mem H'

theorem subgroups_eq :
    (((iotaDeg M M H H' 1 h).range.comap (conjL M H ℓ)).map (GammaHUpper M H ℓ).subtype) =
      (((GammaHUpper M H' ℓ).comap (iotaInv h).toMonoidHom).map
        (iotaDeg M M H H' 1 h).range.subtype) := by
  ext x
  simp only [Subgroup.mem_map, Subgroup.mem_comap]
  constructor
  · rintro ⟨u, hu, rfl⟩
    have hx' : ((u : ↥(GammaH M H)) : SL(2, ℤ)) ∈ GammaH M H' := (conjL_mem_range_iff h ℓ u).mp hu
    have hxN : (u : ↥(GammaH M H)) ∈ (iotaDeg M M H H' 1 h).range :=
      (mem_range_iotaDeg_one_iff h _).mpr hx'
    refine ⟨⟨u, hxN⟩, ?_, rfl⟩
    show (iotaInv h ⟨u, hxN⟩ : ↥(GammaH M H')) ∈ GammaHUpper M H' ℓ
    rw [Subgroup.mem_subgroupOf, coe_iotaInv]
    exact Subgroup.mem_subgroupOf.mp u.2
  · rintro ⟨n, hn, rfl⟩
    have hnUp : (n : ↥(GammaH M H)) ∈ GammaHUpper M H ℓ := by
      rw [Subgroup.mem_subgroupOf]
      have := Subgroup.mem_subgroupOf.mp hn
      rwa [MulEquiv.coe_toMonoidHom, coe_iotaInv] at this
    refine ⟨⟨n, hnUp⟩, ?_, rfl⟩
    rw [conjL_mem_range_iff]
    exact (mem_range_iotaDeg_one_iff h _).mp n.2

theorem conjUpperMat_congr {A B : SL(2, ℤ)} (hAB : A = B) (hA : (ℓ : ℤ) ∣ A 0 1) (hB : (ℓ : ℤ) ∣ B 0 1) :
    conjUpperMat ℓ A hA = conjUpperMat ℓ B hB := by
  subst hAB
  rfl

theorem chars_agree {A : Type} [AddCommGroup A] (φ : H1 M H' A)
    (u : ↥(GammaHUpper M H ℓ)) (hu : conjL M H ℓ u ∈ (iotaDeg M M H H' 1 h).range)
    (n : ↥((iotaDeg M M H H' 1 h).range)) (hn : (iotaInv h n : ↥(GammaH M H')) ∈ GammaHUpper M H' ℓ)
    (hun : ((u : ↥(GammaH M H)) : SL(2, ℤ)) = ((n : ↥(GammaH M H)) : SL(2, ℤ))) :
    iotaInv h ⟨conjL M H ℓ u, hu⟩ = conjL M H' ℓ ⟨iotaInv h n, hn⟩ := by
  apply Subtype.ext
  rw [coe_iotaInv]
  exact conjUpperMat_congr ℓ (hun.trans (coe_iotaInv h n).symm) (dvd_of_mem_GammaHUpper M H ℓ u)
    (dvd_of_mem_GammaHUpper M H' ℓ ⟨iotaInv h n, hn⟩)

end Level

section Assembly

open CohCarrier CongruenceSubgroup
open scoped MatrixGroups

variable {M : ℕ} {H H' : Subgroup (ZMod M)ˣ} {ℓ : ℕ} {A : Type} [AddCommGroup A]
  [NeZero M] [NeZero ℓ]

theorem main (h : LevelLE M M H H' 1) (hℓM : ℓ ∣ M) (φ : H1 M H' A) :
    heckeT M H ℓ A (jDeg M M H H' 1 A h φ) = jDeg M M H H' 1 A h (heckeT M H' ℓ A φ) := by
  apply AddMonoidHom.toMultiplicativeRight.injective
  rw [toMul_heckeT, toMul_jDeg, toMul_jDeg, toMul_heckeT]

  set N : Subgroup ↥(GammaH M H) := (iotaDeg M M H H' 1 h).range with hN
  set ιinv : ↥N →* ↥(GammaH M H') := (iotaInv h).toMonoidHom with hιinv
  set cb : ↥(GammaHUpper M H ℓ) →* ↥(GammaH M H) := conjL M H ℓ with hcb
  set cs : ↥(GammaHUpper M H' ℓ) →* ↥(GammaH M H') := conjL M H' ℓ with hcs
  set χ : ↥(GammaH M H') →* Multiplicative A := AddMonoidHom.toMultiplicativeRight φ with hχ

  have hsupp : ∀ g : ↥(GammaH M H), ∃ u : ↥(GammaHUpper M H ℓ), (cb u)⁻¹ * g ∈ N :=
    exists_conjL_inv_mul_mem h ℓ hℓM
  have hsupp' : ∀ y : ↥(GammaH M H'), ∃ n : ↥N, (ιinv n)⁻¹ * y ∈ GammaHUpper M H' ℓ := by
    intro y
    refine ⟨⟨iotaDeg M M H H' 1 h y, ⟨y, rfl⟩⟩, ?_⟩
    rw [hιinv, MulEquiv.coe_toMonoidHom, iotaInv_apply, inv_mul_cancel]
    exact one_mem _
  haveI hfi1 : (N.comap cb).FiniteIndex := finiteIndex_comap_of_forall_exists cb N hsupp
  haveI hfi2 : ((GammaHUpper M H' ℓ).comap ιinv).FiniteIndex :=
    finiteIndex_comap_of_forall_exists ιinv _ hsupp'
  haveI hfi3 : ((N.comap cb).map (GammaHUpper M H ℓ).subtype).FiniteIndex :=
    finiteIndex_map_subtype _ _
  haveI hfi4 : (((GammaHUpper M H' ℓ).comap ιinv).map N.subtype).FiniteIndex :=
    finiteIndex_map_subtype _ _
  refine MonoidHom.ext fun g => ?_

  have hL1 : (MonoidHom.transfer (χ.comp ιinv)).comp cb =
      MonoidHom.transfer ((χ.comp ιinv).comp (cb.subgroupComap N)) :=
    MonoidHom.ext fun u => transfer_apply_eq_transfer_comap cb N hsupp _ u
  have hR1 : (MonoidHom.transfer (χ.comp cs)).comp ιinv =
      MonoidHom.transfer ((χ.comp cs).comp (ιinv.subgroupComap (GammaHUpper M H' ℓ))) :=
    MonoidHom.ext fun n => transfer_apply_eq_transfer_comap ιinv _ hsupp' _ n
  rw [hL1, hR1, transfer_transfer_apply, transfer_transfer_apply]
  refine transfer_congr_of_eq (subgroups_eq h ℓ) _ _ (fun x h₁ h₂ => ?_) g

  obtain ⟨u, hu, hux⟩ := Subgroup.mem_map.mp h₁
  obtain ⟨n, hn, hnx⟩ := Subgroup.mem_map.mp h₂
  rw [Subgroup.mem_comap] at hu hn
  subst hux
  have huN : ((u : ↥(GammaH M H))) ∈ N := by
    have hn2 := n.2
    rw [show ((n : ↥(GammaH M H))) = u from hnx] at hn2
    exact hn2
  have hnu : n = ⟨u, huN⟩ := Subtype.ext hnx
  subst hnu
  have E1 : pushSubtype (GammaHUpper M H ℓ) (N.comap cb) ((χ.comp ιinv).comp (cb.subgroupComap N))
      ⟨(GammaHUpper M H ℓ).subtype u, h₁⟩ = ((χ.comp ιinv).comp (cb.subgroupComap N)) ⟨u, hu⟩ :=
    pushSubtype_apply _ _ _ ⟨u, hu⟩ h₁
  have E2 : pushSubtype N ((GammaHUpper M H' ℓ).comap ιinv)
      ((χ.comp cs).comp (ιinv.subgroupComap (GammaHUpper M H' ℓ)))
      ⟨(GammaHUpper M H ℓ).subtype u, h₂⟩ =
      ((χ.comp cs).comp (ιinv.subgroupComap (GammaHUpper M H' ℓ))) ⟨⟨u, huN⟩, hn⟩ :=
    pushSubtype_apply N ((GammaHUpper M H' ℓ).comap ιinv) _
      ⟨⟨(u : ↥(GammaH M H)), huN⟩, hn⟩ h₂
  refine E1.trans (Eq.trans ?_ E2.symm)
  show χ (iotaInv h ⟨conjL M H ℓ u, hu⟩) = χ (conjL M H' ℓ ⟨iotaInv h ⟨u, huN⟩, hn⟩)
  rw [chars_agree h ℓ φ u hu ⟨u, huN⟩ hn rfl]

end Assembly

end JDegHeckeUSol

theorem solution {M : ℕ} {H H' : Subgroup (ZMod M)ˣ} {ℓ : ℕ}
    {A : Type} [AddCommGroup A] [NeZero M] [NeZero ℓ]
    (h : CohCarrier.LevelLE M M H H' 1) (hℓM : ℓ ∣ M) (φ : CohCarrier.H1 M H' A) :
    CohCarrier.heckeT M H ℓ A (CohCarrier.jDeg M M H H' 1 A h φ) =
      CohCarrier.jDeg M M H H' 1 A h (CohCarrier.heckeT M H' ℓ A φ) :=
  JDegHeckeUSol.main h hℓM φ
