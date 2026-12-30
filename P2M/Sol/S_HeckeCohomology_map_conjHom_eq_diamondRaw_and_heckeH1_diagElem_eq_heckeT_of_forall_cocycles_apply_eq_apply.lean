module
import Batteries.Data.ByteArray
import Batteries.Recycling.RBTree.Basic
import Batteries.Tactic.OpenPrivate
import Mathlib.Algebra.AddConstMap.Equiv
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.FGModuleCat.EssentiallySmall
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.ModuleCat.ExteriorPower
import Mathlib.Algebra.Category.ModuleCat.FilteredColimits
import Mathlib.Algebra.Category.ModuleCat.Presheaf.ColimitFunctor
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Category.MonCat.Colimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Group.Equiv.Finite
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.Group.WithOne.Basic
import Mathlib.Algebra.GroupWithZero.Action.ConjAct
import Mathlib.Algebra.Homology.DerivedCategory.Ext.Linear
import Mathlib.Algebra.Homology.HomotopyCategory.HomComplexCohomology
import Mathlib.Algebra.Homology.ShortComplex.Linear
import Mathlib.Algebra.Lie.Free
import Mathlib.Algebra.Lie.SemiDirect
import Mathlib.Algebra.Lie.Weights.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Subalgebra
import Mathlib.Algebra.Module.GradedModule
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Positive.Field
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Order.Ring.Ordering.Defs
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Order.UpperLower
import Mathlib.Algebra.PresentedMonoid.Basic
import Mathlib.Algebra.QuadraticAlgebra.Basic
import Mathlib.Algebra.Quandle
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
import Mathlib.AlgebraicGeometry.Modules.Tilde
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.Sites.ElladicCohomology
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplexCategory.GeneratorsRelations.Basic
import Mathlib.AlgebraicTopology.SimplicialObject.Split
import Mathlib.AlgebraicTopology.SimplicialSet.NerveCodiscrete
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Convex.Cone.Basic
import Mathlib.Analysis.Convex.SimplicialComplex.Basic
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
import Mathlib.CategoryTheory.Bicategory.CatEnriched
import Mathlib.CategoryTheory.Bicategory.Free
import Mathlib.CategoryTheory.Category.Factorisation
import Mathlib.CategoryTheory.DifferentialObject
import Mathlib.CategoryTheory.Galois.Prorepresentability
import Mathlib.CategoryTheory.Groupoid.Subgroupoid
import Mathlib.CategoryTheory.Limits.Shapes.FiniteMultiequalizer
import Mathlib.CategoryTheory.Limits.Shapes.Reflexive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Comma
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.CategoryTheory.Sites.Descent.DescentDataPrime
import Mathlib.CategoryTheory.Sites.NonabelianCohomology.H1
import Mathlib.CategoryTheory.WithTerminal.FinCategory
import Mathlib.Combinatorics.Additive.VerySmallDoubling
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Derangements.Finite
import Mathlib.Combinatorics.Digraph.Basic
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.Hypergraph.Basic
public import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.Quiver.Schreier
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Coloring.EdgeLabeling
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Finite
import Mathlib.Combinatorics.SimpleGraph.Ends.Defs
import Mathlib.Combinatorics.SimpleGraph.Finsubgraph
import Mathlib.Combinatorics.SimpleGraph.Prod
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Combinatorics.Young.SemistandardTableau
import Mathlib.Computability.ContextFreeGrammar
import Mathlib.Computability.EpsilonNFA
import Mathlib.Computability.RegularExpressions
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Computability.TuringMachine.ToPartrec
import Mathlib.Data.BitVec
import Mathlib.Data.DFinsupp.FiniteInfinite
import Mathlib.Data.DFinsupp.Multiset
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.Finsupp.Pointwise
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
import Mathlib.Data.TwoPointing
import Mathlib.Data.WSeq.Basic
import Mathlib.Dynamics.Circle.RotationNumber.TranslationNumber
import Mathlib.FieldTheory.AbsoluteGaloisGroup
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.Minpoly.ConjRootClass
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Convex.ConvexSpace.AffineMap
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Circumcenter
import Mathlib.Geometry.Manifold.Algebra.LeftInvariantDerivation
import Mathlib.Geometry.Manifold.Instances.Real
import Mathlib.Geometry.Manifold.PartitionOfUnity
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.Abelianization.Finite
import Mathlib.GroupTheory.Coxeter.Basic
import Mathlib.GroupTheory.DivisibleHull
import Mathlib.GroupTheory.FiniteIndexNormalSubgroup
import Mathlib.GroupTheory.FreeGroup.NielsenSchreier
import Mathlib.GroupTheory.FreeGroup.Reduce
import Mathlib.GroupTheory.GroupExtension.Defs
import Mathlib.GroupTheory.HNNExtension
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.MonoidLocalization.GrothendieckGroup
import Mathlib.GroupTheory.Perm.Centralizer
import Mathlib.GroupTheory.PushoutI
import Mathlib.GroupTheory.RegularWreathProduct
import Mathlib.GroupTheory.SpecificGroups.Quaternion
import Mathlib.InformationTheory.Hamming
import Mathlib.Lean.Thunk
import Mathlib.LinearAlgebra.BilinearForm.Isometry
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.CliffordAlgebra.SpinGroup
import Mathlib.LinearAlgebra.FreeModule.ModN
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.FixedDetMatrices
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.Projectivization.Subspace
import Mathlib.LinearAlgebra.RootSystem.RootPairingCat
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.LinearAlgebra.SymplecticGroup
import Mathlib.LinearAlgebra.TensorPower.Symmetric
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.MeasureTheory.Category.MeasCat
import Mathlib.MeasureTheory.Measure.AddContent
import Mathlib.MeasureTheory.Measure.MeasuredSets
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Algebra.Ring.Basic
import Mathlib.ModelTheory.Arithmetic.Presburger.Basic
import Mathlib.ModelTheory.Graph
import Mathlib.ModelTheory.Order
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
import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.NumberField.ClassNumber
import Mathlib.NumberTheory.Padics.Measure.Basic
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Booleanisation
import Mathlib.Order.Category.FinBoolAlg
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Filter.FilterProduct
import Mathlib.Order.Heyting.Regular
import Mathlib.Order.PFilter
import Mathlib.Order.Partition.Basic
import Mathlib.Order.Sublocale
import Mathlib.Order.SuccPred.Tree
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Composition.Comp
import Mathlib.Probability.ProbabilityMassFunction.Basic
import Mathlib.Probability.Process.Filtration
public import Mathlib.RepresentationTheory.Coinduced
import Mathlib.RepresentationTheory.Coinvariants
import Mathlib.RepresentationTheory.Continuous.TopRep
public import Mathlib.RepresentationTheory.Homological.GroupCohomology.Functoriality
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.Homogeneous.Subsemiring
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.HopfAlgebra.GroupLike
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPolynomial
import Mathlib.RingTheory.MvPolynomial.IrreducibleQuadratic
import Mathlib.RingTheory.MvPowerSeries.Inverse
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.Perfectoid.BDeRham
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.Isocrystal
import Mathlib.SetTheory.Descriptive.Tree
import Mathlib.SetTheory.Lists
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.SetTheory.ZFC.Class
public import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Basic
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
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.CWComplex.Classical.Basic
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Category.FinTopCat
import Mathlib.Topology.Category.Profinite.Nobeling.Span
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.Category.UniformSpace
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.Convenient.ContinuousMapGeneratedBy
import Mathlib.Topology.Hom.Open
import Mathlib.Topology.Homotopy.HomotopyGroup
import Mathlib.Topology.Instances.ZMod
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.MetricSpace.BundledFun
import Mathlib.Topology.Order.Hom.Esakia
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
public import Std.Tactic.BVDecide.Normalize.Prop
import Batteries.Control.Nondet.Basic
import Lean.Meta.Tactic.Rewrite
import Mathlib.Algebra.AddConstMap.Basic
import Mathlib.Algebra.BigOperators.Ring.Nat
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Grp.AB
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.Grp.Ulift
import Mathlib.Algebra.Category.ModuleCat.Localization
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Quasicoherent
import Mathlib.Algebra.DualNumber
import Mathlib.Algebra.FreeNonUnitalNonAssocAlgebra
import Mathlib.Algebra.Group.Action.Pointwise.Set.Finite
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.DerivedCategory.Linear
import Mathlib.Algebra.Jordan.Basic
import Mathlib.Algebra.Lie.Derivation.Basic
import Mathlib.Algebra.Lie.Engel
import Mathlib.Algebra.Lie.Extension
import Mathlib.Algebra.Lie.UniversalEnveloping
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.Module.LocalizedModule.Away
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Module.Archimedean
import Mathlib.Algebra.Order.Monoid.PNat
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.QuaternionBasis
import Mathlib.Algebra.Ring.Divisibility.Lemmas
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.Algebra.Star.LinearMap
import Mathlib.Algebra.Star.NonUnitalSubsemiring
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.EllipticCurve.Jacobian.Formula
import Mathlib.AlgebraicGeometry.EllipticCurve.Projective.Formula
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.Topology
import Mathlib.AlgebraicGeometry.Sites.ConstantSheaf
import Mathlib.AlgebraicGeometry.Sites.Proetale
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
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
import Mathlib.CategoryTheory.Abelian.GrothendieckAxioms.Sheaf
import Mathlib.CategoryTheory.Abelian.GrothendieckCategory.HasExt
import Mathlib.CategoryTheory.Action
import Mathlib.CategoryTheory.CodiscreteCategory
import Mathlib.CategoryTheory.Enriched.Ordinary.Basic
import Mathlib.CategoryTheory.Galois.Decomposition
import Mathlib.CategoryTheory.Groupoid.Basic
import Mathlib.CategoryTheory.Groupoid.VertexGroup
import Mathlib.CategoryTheory.Limits.IndYoneda
import Mathlib.CategoryTheory.Limits.Shapes.Pullback.ChosenPullback
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Cat
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Limits.Colimits
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.CategoryTheory.Sites.Descent.DescentData
import Mathlib.CategoryTheory.Sites.SheafCohomology.Basic
import Mathlib.Combinatorics.Additive.Convolution
import Mathlib.Combinatorics.Derangements.Basic
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.Hall.Basic
import Mathlib.Combinatorics.Quiver.Arborescence
import Mathlib.Combinatorics.Quiver.ConnectedComponent
import Mathlib.Combinatorics.Quiver.Covering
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
import Mathlib.GroupTheory.SpecificGroups.Dihedral
import Mathlib.GroupTheory.Transfer
import Mathlib.LinearAlgebra.CliffordAlgebra.Even
import Mathlib.LinearAlgebra.CliffordAlgebra.Inversion
import Mathlib.LinearAlgebra.CliffordAlgebra.Star
import Mathlib.LinearAlgebra.Eigenspace.Pi
import Mathlib.LinearAlgebra.ExteriorPower.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Cardinality
import Mathlib.LinearAlgebra.Projectivization.Constructions
import Mathlib.LinearAlgebra.QuadraticForm.Prod
import Mathlib.LinearAlgebra.RootSystem.Hom
import Mathlib.LinearAlgebra.TensorAlgebra.ToTensorPower
import Mathlib.LinearAlgebra.TensorProduct.Decomposition
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.MeasureTheory.Constructions.Cylinders
import Mathlib.MeasureTheory.Function.ConditionalExpectation.Real
import Mathlib.MeasureTheory.MeasurableSpace.PreorderRestrict
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.MeasureTheory.SetSemiring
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
import Mathlib.NumberTheory.ModularForms.BoundedAtCusp
import Mathlib.NumberTheory.ModularForms.SlashInvariantForms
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
import Mathlib.Order.CompleteLattice.SetLike
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Nucleus
import Mathlib.Order.Quotient
import Mathlib.Order.SemiconjSup
import Mathlib.Order.Types.Defs
import Mathlib.Probability.Kernel.MeasurableLIntegral
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.GroupLike
import Mathlib.RingTheory.DedekindDomain.FiniteAdeleRing
import Mathlib.RingTheory.DividedPowers.DPMorphism
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.FreeCommRing
import Mathlib.RingTheory.GradedAlgebra.AlgHom
import Mathlib.RingTheory.GradedAlgebra.HomogeneousLocalization
import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.RingTheory.HopfAlgebra.Convolution
import Mathlib.RingTheory.HopfAlgebra.TensorProduct
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.MvPowerSeries.NoZeroDivisors
import Mathlib.RingTheory.Perfectoid.FontaineTheta
import Mathlib.RingTheory.Polynomial.IsIntegral
import Mathlib.RingTheory.PowerSeries.Substitution
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RingHom.Injective
import Mathlib.RingTheory.TensorProduct.DirectLimitFG
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.Valuation.LocalSubring
import Mathlib.RingTheory.WittVector.FrobeniusFractionField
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
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.Category.Profinite.Nobeling.Basic
import Mathlib.Topology.Convenient.GeneratedBy
import Mathlib.Topology.MetricSpace.Cover
import Mathlib.Topology.MetricSpace.PartitionOfUnity
import Mathlib.Topology.Order.Hom.Basic
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.UniformSpace.AbsoluteValue
import Mathlib.Topology.UniformSpace.ProdApproximation
import Mathlib.Util.AliasIn
import Std.Async.IO
import Std.Data
import Std.Http.Data.Headers
import Std.Internal.Do
import Std.Internal.UV.Signal
import Std.Internal.UV.System
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Std.Time
import Definitions.Def_CohCarrier_Level
public import Definitions.Def_GroupCohomology_DClassCoeff
public import Definitions.Def_CuspidalType_IsCuspidalOfType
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
namespace P2MW.S_HeckeCohomology_map_conjHom_eq_diamondRaw_and_heckeH1_diagElem_eq_heckeT_of_forall_cocycles_apply_eq_apply

set_option autoImplicit false

namespace ShapiroCompat

open scoped CuspidalType MatrixGroups
open Matrix

section ProjLine

variable (q : ℕ) [Fact q.Prime]

theorem mulVec_ne_zero (g : CuspidalType.GL2 q) {v : Fin 2 → ZMod q} (hv : v ≠ 0) :
    (g : Matrix (Fin 2) (Fin 2) (ZMod q)) *ᵥ v ≠ 0 := by
  intro h
  apply hv
  have : ((g⁻¹ : CuspidalType.GL2 q) : Matrix (Fin 2) (Fin 2) (ZMod q)) *ᵥ
      ((g : Matrix (Fin 2) (Fin 2) (ZMod q)) *ᵥ v) = v := by
    rw [Matrix.mulVec_mulVec, ← Units.val_mul, inv_mul_cancel, Units.val_one, Matrix.one_mulVec]
  rw [← this, h, Matrix.mulVec_zero]

theorem gl_smul_mk (g : CuspidalType.GL2 q) (v : Fin 2 → ZMod q) (hv : v ≠ 0) :
    g • Projectivization.mk (ZMod q) v hv =
      Projectivization.mk (ZMod q) ((g : Matrix (Fin 2) (Fin 2) (ZMod q)) *ᵥ v)
        (mulVec_ne_zero q g hv) := by
  rw [MulAction.compHom_smul_def]
  change (Matrix.GeneralLinearGroup.toLin g) • Projectivization.mk (ZMod q) v hv = _
  rw [Projectivization.smul_mk]
  congr 1

def infty : CuspidalType.ProjLine q :=
  Projectivization.mk (ZMod q) ![1, 0] (by simp)

theorem mk_eq_mk_of_cross {v w : Fin 2 → ZMod q} (hv : v ≠ 0) (hw : w ≠ 0)
    (h : v 0 * w 1 = v 1 * w 0) :
    Projectivization.mk (ZMod q) v hv = Projectivization.mk (ZMod q) w hw := by
  rw [Projectivization.mk_eq_mk_iff']
  by_cases hw0 : w 0 = 0
  · have hw1 : w 1 ≠ 0 := by
      intro hw1
      apply hw
      funext i
      fin_cases i
      · exact hw0
      · exact hw1
    have hv0 : v 0 = 0 := by
      have : v 0 * w 1 = 0 := by rw [h, hw0, mul_zero]
      exact (mul_eq_zero.mp this).resolve_right hw1
    refine ⟨v 1 / w 1, ?_⟩
    funext i
    fin_cases i
    · simp [hw0, hv0]
    · simp [div_mul_cancel₀ _ hw1]
  · refine ⟨v 0 / w 0, ?_⟩
    funext i
    fin_cases i
    · simp [div_mul_cancel₀ _ hw0]
    · simp only [Fin.mk_one, Pi.smul_apply, smul_eq_mul]
      rw [div_mul_eq_mul_div, h, mul_div_assoc, div_self hw0, mul_one]

theorem smul_infty_eq_smul_infty (g g' : CuspidalType.GL2 q)
    (h : (g : Matrix (Fin 2) (Fin 2) (ZMod q)) 0 0 * (g' : Matrix (Fin 2) (Fin 2) (ZMod q)) 1 0 =
      (g : Matrix (Fin 2) (Fin 2) (ZMod q)) 1 0 * (g' : Matrix (Fin 2) (Fin 2) (ZMod q)) 0 0) :
    g • infty q = g' • infty q := by
  unfold infty
  rw [gl_smul_mk, gl_smul_mk]
  apply mk_eq_mk_of_cross
  simpa [dotProduct, Fin.sum_univ_two] using h

theorem smul_infty_of_lowerLeft_eq_zero (g : CuspidalType.GL2 q)
    (h : (g : Matrix (Fin 2) (Fin 2) (ZMod q)) 1 0 = 0) : g • infty q = infty q := by
  conv_rhs => rw [← one_smul (CuspidalType.GL2 q) (infty q)]
  apply smul_infty_eq_smul_infty
  simp [h]

theorem eq_infty_of_unipotent_smul_eq (x : CuspidalType.ProjLine q) (T : CuspidalType.GL2 q)
    (hT : (T : Matrix (Fin 2) (Fin 2) (ZMod q)) = !![1, 1; 0, 1]) (hx : T • x = x) :
    x = infty q := by
  induction x using Projectivization.ind with
  | h v hv =>
    rw [gl_smul_mk, Projectivization.mk_eq_mk_iff'] at hx
    obtain ⟨a, ha⟩ := hx
    have h0 := congrFun ha 0
    have h1 := congrFun ha 1
    simp only [hT, Pi.smul_apply, smul_eq_mul, Matrix.mulVec, dotProduct, Fin.sum_univ_two,
      Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.cons_val_fin_one, one_mul, zero_mul, zero_add] at h0 h1

    have hv1 : v 1 = 0 := by
      by_contra hne
      have ha1 : a = 1 := by
        have := h1
        rw [mul_left_eq_self₀] at this
        exact this.resolve_right hne
      rw [ha1, one_mul] at h0
      exact hne (by linear_combination -h0)
    unfold infty
    apply mk_eq_mk_of_cross
    simp [hv1]

end ProjLine

section Eval

variable (q : ℕ) [Fact q.Prime] (κ : Type) [Field κ]

theorem ind_apply_apply (g : CuspidalType.GL2 q) (w : CuspidalType.ProjLine q →₀ κ)
    (x : CuspidalType.ProjLine q) : CuspidalType.ind q κ g w x = w (g⁻¹ • x) :=
  Representation.ofMulActionFinsupp_apply g w x

end Eval

section Groups

open CongruenceSubgroup Matrix.SpecialLinearGroup

variable (N : ℕ) (q : ℕ)

abbrev Kq : Subgroup (ZMod (N * q))ˣ := (ZMod.unitsMap (dvd_mul_right N q)).ker

theorem gammaH_mul_ker_le : CohCarrier.GammaH (N * q) (Kq N q) ≤ CohCarrier.GammaH N ⊥ := by
  intro A hA
  obtain ⟨hA0, hK⟩ := CohCarrier.mem_GammaH_iff.mp hA
  have hA0' : A ∈ Gamma0 N := by
    rw [Gamma0_mem] at hA0 ⊢
    have := congrArg (ZMod.castHom (dvd_mul_right N q) (ZMod N)) hA0
    rwa [map_intCast, map_zero] at this
  rw [CohCarrier.mem_GammaH_iff]
  refine ⟨hA0', ?_⟩
  rw [Subgroup.mem_bot]
  rw [MonoidHom.mem_ker] at hK
  apply Units.ext
  have hv := congrArg (fun u : (ZMod N)ˣ => (u : ZMod N)) hK
  simp only [ZMod.unitsMap_val, Units.val_one, CohCarrier.val_gamma0Units] at hv
  rw [CohCarrier.val_gamma0Units, Units.val_one]

  change (((A 1 1 : ℤ) : ZMod N)) = 1
  change ZMod.cast (((A 1 1 : ℤ) : ZMod (N * q))) = (1 : ZMod N) at hv
  rwa [ZMod.cast_intCast (dvd_mul_right N q)] at hv

abbrev inc : ↥(CohCarrier.GammaH (N * q) (Kq N q)) →* ↥(CohCarrier.GammaH N ⊥) :=
  Subgroup.inclusion (gammaH_mul_ker_le N q)

variable [Fact q.Prime]

abbrev red : ↥(CohCarrier.GammaH N ⊥) →* CuspidalType.GL2 q :=
  Matrix.SpecialLinearGroup.toGL.comp
    ((Matrix.SpecialLinearGroup.map (Int.castRingHom (ZMod q))).comp (CohCarrier.GammaH N ⊥).subtype)

theorem red_val (γ : ↥(CohCarrier.GammaH N ⊥)) (i j : Fin 2) :
    (red N q γ : Matrix (Fin 2) (Fin 2) (ZMod q)) i j = (((γ : SL(2, ℤ)) i j : ℤ) : ZMod q) := rfl

omit [Fact q.Prime] in

theorem T_mem : ModularGroup.T ∈ CohCarrier.GammaH (N * q) (Kq N q) := by
  rw [CohCarrier.mem_GammaH_iff]
  have h0 : ModularGroup.T ∈ Gamma0 (N * q) := by
    rw [Gamma0_mem, ModularGroup.T]
    simp
  refine ⟨h0, ?_⟩
  have : CohCarrier.gamma0Units (N * q) ⟨ModularGroup.T, h0⟩ = 1 := by
    apply Units.ext
    rw [CohCarrier.val_gamma0Units, Units.val_one]
    change (((ModularGroup.T : SL(2, ℤ)) 1 1 : ℤ) : ZMod (N * q)) = 1
    rw [ModularGroup.T]
    simp
  rw [this]
  exact one_mem _

variable {N q}

theorem eq_infty_of_stab (x₀ : CuspidalType.ProjLine q)
    (hstab : ∀ γ : ↥(CohCarrier.GammaH (N * q) (Kq N q)),
      Matrix.SpecialLinearGroup.toGL (Matrix.SpecialLinearGroup.map (Int.castRingHom (ZMod q))
        (γ : SL(2, ℤ))) • x₀ = x₀) :
    x₀ = infty q := by
  refine eq_infty_of_unipotent_smul_eq q x₀ _ ?_ (hstab ⟨ModularGroup.T, T_mem N q⟩)
  ext i j
  change ((((ModularGroup.T : SL(2, ℤ)) i j : ℤ) : ZMod q)) = _
  rw [ModularGroup.T]
  fin_cases i <;> fin_cases j <;> simp

theorem toGL_map_smul_infty_of_mem_Gamma0 (σ : SL(2, ℤ)) (hσ : σ ∈ Gamma0 (N * q)) :
    Matrix.SpecialLinearGroup.toGL (Matrix.SpecialLinearGroup.map (Int.castRingHom (ZMod q)) σ) •
      infty q = infty q := by
  apply smul_infty_of_lowerLeft_eq_zero
  change (((σ 1 0 : ℤ) : ZMod q)) = 0
  rw [Gamma0_mem] at hσ
  have := congrArg (ZMod.castHom (dvd_mul_left q N) (ZMod q)) hσ
  rwa [map_intCast, map_zero] at this

theorem red_inc_smul_infty (γ : ↥(CohCarrier.GammaH (N * q) (Kq N q))) :
    red N q (inc N q γ) • infty q = infty q :=
  toGL_map_smul_infty_of_mem_Gamma0 _ (CohCarrier.GammaH_le_Gamma0 _ γ.2)

variable (N q)

theorem red_cTop_smul_infty (ℓ : ℕ) (u : (ZMod q)ˣ) (hu : (u : ZMod q) = ℓ)
    (m : ↥(CohCarrier.GammaHUpper N ⊥ ℓ)) :
    red N q ((HeckeCohomology.cTop N ⊥ ℓ m : (⊤ : Subgroup ↥(CohCarrier.GammaH N ⊥))) :
        ↥(CohCarrier.GammaH N ⊥)) • infty q =
      (CuspidalType.diagElem q u)⁻¹ • red N q (m : ↥(CohCarrier.GammaH N ⊥)) • infty q := by
  rw [eq_inv_smul_iff, ← mul_smul]
  apply smul_infty_eq_smul_infty
  have hdvd := CohCarrier.dvd_of_mem_GammaHUpper N ⊥ ℓ m
  simp only [Units.val_mul, Matrix.mul_apply, Fin.sum_univ_two, red_val, CuspidalType.diagElem_val,
    Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val_fin_one]
  change ((u : ZMod q) * _ + 0 * _) * _ =
    (0 * _ + 1 * ((((CohCarrier.conjUpperMat ℓ ((m : ↥(CohCarrier.GammaH N ⊥)) : SL(2, ℤ)) hdvd) 1 0 :
      ℤ) : ZMod q))) * _
  rw [CohCarrier.conjUpperMat_apply_10]
  change ((u : ZMod q) * ((((CohCarrier.conjUpperMat ℓ ((m : ↥(CohCarrier.GammaH N ⊥)) : SL(2, ℤ))
      hdvd) 0 0 : ℤ) : ZMod q)) + 0 * _) * _ = _
  simp only [CohCarrier.conjUpperMat, Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero,
    zero_mul, add_zero, zero_add, one_mul, Int.cast_mul, Int.cast_natCast]
  rw [← hu]
  ring

end Groups

section Cosets

open CongruenceSubgroup Matrix.SpecialLinearGroup

variable (N : ℕ) (q : ℕ) (ℓ : ℕ)

theorem inc_mem_upper_iff (γ : ↥(CohCarrier.GammaH (N * q) (Kq N q))) :
    inc N q γ ∈ CohCarrier.GammaHUpper N ⊥ ℓ ↔ γ ∈ CohCarrier.GammaHUpper (N * q) (Kq N q) ℓ := by
  rw [Subgroup.mem_subgroupOf, Subgroup.mem_subgroupOf]
  rfl

theorem exists_mul_inc_mem_upper (hℓ : ℓ.Prime) (hℓNq : ¬ ℓ ∣ N * q)
    (t : ↥(CohCarrier.GammaH N ⊥)) :
    ∃ γ : ↥(CohCarrier.GammaH (N * q) (Kq N q)), t * inc N q γ ∈ CohCarrier.GammaHUpper N ⊥ ℓ := by
  haveI := Fact.mk hℓ
  have hdet := Matrix.SpecialLinearGroup.det_coe (t : SL(2, ℤ))
  rw [Matrix.det_fin_two] at hdet

  obtain ⟨m, hmNq, hm⟩ : ∃ m : ℤ, ((N * q : ℕ) : ℤ) ∣ m ∧
      ((((t : SL(2, ℤ)) 0 0 + (t : SL(2, ℤ)) 0 1 * m : ℤ) : ZMod ℓ)) ≠ 0 := by
    by_cases ha : ((((t : SL(2, ℤ)) 0 0 : ℤ) : ZMod ℓ)) = 0
    · refine ⟨(N * q : ℕ), dvd_rfl, ?_⟩
      have hb : ((((t : SL(2, ℤ)) 0 1 : ℤ) : ZMod ℓ)) ≠ 0 := by
        intro hb
        have := congrArg (fun z : ℤ => (z : ZMod ℓ)) hdet
        simp only [Int.cast_sub, Int.cast_mul, Int.cast_one, ha, hb, zero_mul, sub_zero] at this
        exact zero_ne_one this
      have hNq : ((N * q : ℕ) : ZMod ℓ) ≠ 0 := by
        rw [Ne, ZMod.natCast_eq_zero_iff]
        exact hℓNq
      push_cast
      rw [ha, zero_add]
      exact mul_ne_zero hb (by exact_mod_cast hNq)
    · exact ⟨0, dvd_zero _, by simpa using ha⟩
  set A : ℤ := (t : SL(2, ℤ)) 0 0 + (t : SL(2, ℤ)) 0 1 * m with hA

  set n : ℤ := (((-((((t : SL(2, ℤ)) 0 1 : ℤ) : ZMod ℓ)) * ((A : ℤ) : ZMod ℓ)⁻¹ : ZMod ℓ)).val : ℤ)
    with hn
  have hkey : ((A : ℤ) : ZMod ℓ) * (n : ZMod ℓ) + (((t : SL(2, ℤ)) 0 1 : ℤ) : ZMod ℓ) = 0 := by
    rw [hn, ZMod.natCast_val, ZMod.intCast_cast, ZMod.cast_id', id, mul_comm, mul_assoc,
      inv_mul_cancel₀ hm, mul_one, neg_add_cancel]

  let γ : SL(2, ℤ) := ⟨!![1, n; m, m * n + 1], by rw [Matrix.det_fin_two_of]; ring⟩
  have hγ10 : γ 1 0 = m := rfl
  have hγ11 : γ 1 1 = m * n + 1 := rfl
  have hγ01 : γ 0 1 = n := rfl
  have hγ00 : γ 0 0 = 1 := rfl
  have hγ0 : γ ∈ Gamma0 (N * q) := by
    rw [Gamma0_mem, hγ10, ZMod.intCast_zmod_eq_zero_iff_dvd]
    exact hmNq
  have hγK : CohCarrier.gamma0Units (N * q) ⟨γ, hγ0⟩ ∈ Kq N q := by
    rw [MonoidHom.mem_ker]
    apply Units.ext
    rw [ZMod.unitsMap_val, CohCarrier.val_gamma0Units, Units.val_one]
    change ZMod.cast (((γ 1 1 : ℤ) : ZMod (N * q))) = (1 : ZMod N)
    rw [ZMod.cast_intCast (dvd_mul_right N q), hγ11, Int.cast_add, Int.cast_mul, Int.cast_one,
      (ZMod.intCast_zmod_eq_zero_iff_dvd m N).mpr (dvd_trans (by simp) hmNq), zero_mul, zero_add]
  refine ⟨⟨γ, CohCarrier.mem_GammaH_iff.mpr ⟨hγ0, hγK⟩⟩, ?_⟩
  rw [Subgroup.mem_subgroupOf, CohCarrier.mem_Gamma0Upper]
  change ((((t : SL(2, ℤ)) * γ) 0 1 : ℤ) : ZMod ℓ) = 0
  rw [Matrix.SpecialLinearGroup.coe_mul]
  simp only [Matrix.mul_apply, Fin.sum_univ_two, hγ01, hγ11]
  have hre : ((t : SL(2, ℤ)) 0 0 * n + (t : SL(2, ℤ)) 0 1 * (m * n + 1) : ℤ) =
      A * n + (t : SL(2, ℤ)) 0 1 := by
    rw [hA]; ring
  rw [hre]
  push_cast
  exact hkey

def eMap : ↥(CohCarrier.GammaH (N * q) (Kq N q)) ⧸ CohCarrier.GammaHUpper (N * q) (Kq N q) ℓ →
    Quotient (QuotientGroup.rightRel (CohCarrier.GammaHUpper N ⊥ ℓ)) :=
  Quotient.map' (fun γ => (inc N q γ)⁻¹) fun a b h => by
    rw [QuotientGroup.leftRel_apply] at h
    rw [QuotientGroup.rightRel_apply]
    change (inc N q b)⁻¹ * ((inc N q a)⁻¹)⁻¹ ∈ _
    rw [inv_inv, ← map_inv, ← map_mul, inc_mem_upper_iff]
    simpa using Subgroup.inv_mem _ h

theorem eMap_mk (γ : ↥(CohCarrier.GammaH (N * q) (Kq N q))) :
    eMap N q ℓ (QuotientGroup.mk γ) = Quotient.mk'' (inc N q γ)⁻¹ := rfl

theorem eMap_injective : Function.Injective (eMap N q ℓ) := by
  intro x y h
  induction x using QuotientGroup.induction_on with
  | H a =>
  induction y using QuotientGroup.induction_on with
  | H b =>
  rw [eMap_mk, eMap_mk] at h
  have h' := Quotient.exact' h
  rw [QuotientGroup.rightRel_apply, inv_inv, ← map_inv, ← map_mul, inc_mem_upper_iff] at h'
  apply QuotientGroup.eq.mpr
  simpa using Subgroup.inv_mem _ h'

theorem eMap_surjective (hℓ : ℓ.Prime) (hℓNq : ¬ ℓ ∣ N * q) : Function.Surjective (eMap N q ℓ) := by
  intro p
  induction p using Quotient.inductionOn' with
  | h t =>
  obtain ⟨γ, hγ⟩ := exists_mul_inc_mem_upper N q ℓ hℓ hℓNq t
  refine ⟨QuotientGroup.mk γ, ?_⟩
  rw [eMap_mk]
  apply Quotient.sound'
  rw [QuotientGroup.rightRel_apply, inv_inv]
  exact hγ

noncomputable def eEquiv (hℓ : ℓ.Prime) (hℓNq : ¬ ℓ ∣ N * q) :
    ↥(CohCarrier.GammaH (N * q) (Kq N q)) ⧸ CohCarrier.GammaHUpper (N * q) (Kq N q) ℓ ≃
    Quotient (QuotientGroup.rightRel (CohCarrier.GammaHUpper N ⊥ ℓ)) :=
  Equiv.ofBijective (eMap N q ℓ) ⟨eMap_injective N q ℓ, eMap_surjective N q ℓ hℓ hℓNq⟩

theorem rep_eMap_mul_inc_out_mem
    (x : ↥(CohCarrier.GammaH (N * q) (Kq N q)) ⧸ CohCarrier.GammaHUpper (N * q) (Kq N q) ℓ) :
    HeckeCohomology.rep (CohCarrier.GammaHUpper N ⊥ ℓ) (eMap N q ℓ x) * inc N q x.out ∈
      CohCarrier.GammaHUpper N ⊥ ℓ := by
  have hx : eMap N q ℓ x = Quotient.mk'' (inc N q x.out)⁻¹ := by
    conv_lhs => rw [← QuotientGroup.out_eq' x]
    rfl
  have h := Quotient.exact' (((eMap N q ℓ x).out_eq').trans hx)
  rw [QuotientGroup.rightRel_apply, ← _root_.mul_inv_rev, inv_mem_iff] at h
  exact h

theorem eMap_inv_smul (γ : ↥(CohCarrier.GammaH (N * q) (Kq N q)))
    (x : ↥(CohCarrier.GammaH (N * q) (Kq N q)) ⧸ CohCarrier.GammaHUpper (N * q) (Kq N q) ℓ) :
    eMap N q ℓ (γ⁻¹ • x) =
      HeckeCohomology.cls (CohCarrier.GammaHUpper N ⊥ ℓ)
        (HeckeCohomology.rep (CohCarrier.GammaHUpper N ⊥ ℓ) (eMap N q ℓ x) * inc N q γ) := by
  induction x using QuotientGroup.induction_on with
  | H g =>
  rw [MulAction.Quotient.smul_mk, smul_eq_mul, eMap_mk, eMap_mk, map_mul, map_inv, _root_.mul_inv_rev,
    inv_inv]
  exact (HeckeCohomology.cls_rep_mul (CohCarrier.GammaHUpper N ⊥ ℓ) (inc N q g)⁻¹ (inc N q γ)).symm

end Cosets

section Transfer

variable {G : Type*} [Group G] (S : Subgroup G)

theorem out_inv_mul_mul_out_mem (g : G) (x : G ⧸ S) : x.out⁻¹ * g * (g⁻¹ • x).out ∈ S := by
  have h1 : g⁻¹ • x = QuotientGroup.mk (g⁻¹ * x.out) := by
    conv_lhs => rw [← QuotientGroup.out_eq' x]
    rfl
  have h2 := QuotientGroup.eq.mp (((g⁻¹ • x).out_eq').trans h1)

  have := Subgroup.inv_mem _ h2
  simpa using this

noncomputable def τ (g : G) (x : G ⧸ S) : S := ⟨x.out⁻¹ * g * (g⁻¹ • x).out, out_inv_mul_mul_out_mem S g x⟩

variable {C : Type*} [CommGroup C] [S.FiniteIndex]

theorem transfer_eq_prod (ϕ : S →* C) (g : G) :
    letI := S.fintypeQuotientOfFiniteIndex
    MonoidHom.transfer ϕ g = ∏ x : G ⧸ S, ϕ (τ S g x) := by
  rw [MonoidHom.transfer_def ϕ default g]
  unfold Subgroup.leftTransversals.diff
  refine Finset.prod_congr rfl fun x _ => ?_
  congr 1
  apply Subtype.ext
  change ((Subgroup.IsComplement.leftQuotientEquiv _ x : G))⁻¹ *
      (Subgroup.IsComplement.leftQuotientEquiv _ x : G) = x.out⁻¹ * g * (g⁻¹ • x).out
  rw [Subgroup.smul_apply_eq_smul_apply_inv_smul,
    Subgroup.IsComplement.leftQuotientEquiv_apply Quotient.out_eq',
    Subgroup.IsComplement.leftQuotientEquiv_apply Quotient.out_eq', smul_eq_mul, mul_assoc]

end Transfer

section Cocycle

open groupCohomology

theorem cocycle_inv_mul_mul {k G : Type} [CommRing k] [Group G] (A : Rep k G) (f : cocycles₁ A)
    (a b e : G) :
    f (a⁻¹ * b * e) = A.ρ a⁻¹ (A.ρ b (f e)) + A.ρ a⁻¹ (f b) - A.ρ a⁻¹ (f a) := by
  have hc := (mem_cocycles₁_iff f).1 f.2
  have hinv : f a⁻¹ = -A.ρ a⁻¹ (f a) := by
    have h := congrArg (A.ρ a⁻¹) (cocycles₁_map_inv f a)
    rwa [← Module.End.mul_apply, ← map_mul, inv_mul_cancel, map_one, Module.End.one_apply,
      map_neg] at h
  rw [mul_assoc, hc, hc, map_add, hinv]
  abel

end Cocycle

section Main

open CongruenceSubgroup Matrix.SpecialLinearGroup groupCohomology HeckeCohomology

attribute [local instance] Subgroup.fintypeQuotientOfFiniteIndex

variable (N : ℕ) (q : ℕ) [Fact q.Prime] (κ : Type) [Field κ]

noncomputable abbrev Arep : Rep κ ↥(CohCarrier.GammaH N ⊥) :=
  Rep.of ((CuspidalType.ind q κ).comp (red N q))

theorem ρ_apply_apply (g : ↥(CohCarrier.GammaH N ⊥)) (w : CuspidalType.ProjLine q →₀ κ)
    (x : CuspidalType.ProjLine q) :
    ((Arep N q κ).ρ g w : CuspidalType.ProjLine q →₀ κ) x = w ((red N q g)⁻¹ • x) := by
  rw [Rep.of_ρ, MonoidHom.comp_apply]
  exact ind_apply_apply q κ _ w x

variable (ℓ : ℕ) [NeZero ℓ]

theorem heckeZ1_apply_infty (u : (ZMod q)ˣ)
    (hφ : IsTwist ⊤ (CohCarrier.GammaHUpper N ⊥ ℓ) (cTop N ⊥ ℓ) (Arep N q κ)
      (CuspidalType.ind q κ (CuspidalType.diagElem q u)))
    (f : cocycles₁ (Arep N q κ)) (γ : ↥(CohCarrier.GammaH N ⊥)) :
    (heckeZ1 ⊤ (CohCarrier.GammaHUpper N ⊥ ℓ) (cTop N ⊥ ℓ) (Arep N q κ) _ hφ f γ :
        CuspidalType.ProjLine q →₀ κ) (infty q) =
      ∑ p : Quotient (QuotientGroup.rightRel (CohCarrier.GammaHUpper N ⊥ ℓ)),
        (f (CohCarrier.conjL N ⊥ ℓ (slip (CohCarrier.GammaHUpper N ⊥ ℓ) p γ)) :
            CuspidalType.ProjLine q →₀ κ)
          ((CuspidalType.diagElem q u)⁻¹ • red N q (rep (CohCarrier.GammaHUpper N ⊥ ℓ) p) • infty q) := by
  rw [heckeZ1_apply, Finsupp.finsetSum_apply]
  refine Finset.sum_congr rfl fun p _ => ?_
  rw [ρ_apply_apply, map_inv, inv_inv, ind_apply_apply]
  rfl

omit [Fact q.Prime] in

theorem heckeT_apply (ψ : CohCarrier.H1 (N * q) (Kq N q) κ)
    (γ' : ↥(CohCarrier.GammaH (N * q) (Kq N q))) :
    CohCarrier.heckeT (N * q) (Kq N q) ℓ κ ψ (Additive.ofMul γ') =
      ∑ x : ↥(CohCarrier.GammaH (N * q) (Kq N q)) ⧸ CohCarrier.GammaHUpper (N * q) (Kq N q) ℓ,
        ψ (Additive.ofMul (CohCarrier.conjL (N * q) (Kq N q) ℓ
          (τ (CohCarrier.GammaHUpper (N * q) (Kq N q) ℓ) γ' x))) := by
  change MonoidHom.toAdditiveLeft (MonoidHom.transfer
    ((AddMonoidHom.toMultiplicativeRight ψ).comp (CohCarrier.conjL (N * q) (Kq N q) ℓ)))
      (Additive.ofMul γ') = _
  rw [MonoidHom.toAdditiveLeft_apply_apply, toMul_ofMul, transfer_eq_prod, toAdd_prod]
  refine Finset.sum_congr rfl fun x _ => ?_
  simp

omit [NeZero ℓ] in
theorem red_conjL_smul_infty (u : (ZMod q)ˣ) (hu : (u : ZMod q) = ℓ)
    (m : ↥(CohCarrier.GammaHUpper N ⊥ ℓ)) :
    red N q (CohCarrier.conjL N ⊥ ℓ m) • infty q =
      (CuspidalType.diagElem q u)⁻¹ • red N q (m : ↥(CohCarrier.GammaH N ⊥)) • infty q :=
  red_cTop_smul_infty N q ℓ u hu m

omit [Fact q.Prime] [NeZero ℓ] in
theorem inc_conjL (m : ↥(CohCarrier.GammaHUpper (N * q) (Kq N q) ℓ)) :
    inc N q (CohCarrier.conjL (N * q) (Kq N q) ℓ m) =
      CohCarrier.conjL N ⊥ ℓ ⟨inc N q (m : ↥(CohCarrier.GammaH (N * q) (Kq N q))),
        (inc_mem_upper_iff N q ℓ _).mpr m.2⟩ :=
  Subtype.ext rfl

theorem hecke_compat (hℓ : ℓ.Prime) (hℓNq : ¬ ℓ ∣ N * q) (u : (ZMod q)ˣ) (hu : (u : ZMod q) = ℓ)
    (hφ : IsTwist ⊤ (CohCarrier.GammaHUpper N ⊥ ℓ) (cTop N ⊥ ℓ) (Arep N q κ)
      (CuspidalType.ind q κ (CuspidalType.diagElem q u)))
    (f : cocycles₁ (Arep N q κ)) (γ' : ↥(CohCarrier.GammaH (N * q) (Kq N q))) :
    (heckeZ1 ⊤ (CohCarrier.GammaHUpper N ⊥ ℓ) (cTop N ⊥ ℓ) (Arep N q κ) _ hφ f (inc N q γ') :
        CuspidalType.ProjLine q →₀ κ) (infty q) =
      ∑ x : ↥(CohCarrier.GammaH (N * q) (Kq N q)) ⧸ CohCarrier.GammaHUpper (N * q) (Kq N q) ℓ,
        (f (inc N q (CohCarrier.conjL (N * q) (Kq N q) ℓ
          (τ (CohCarrier.GammaHUpper (N * q) (Kq N q) ℓ) γ' x))) : CuspidalType.ProjLine q →₀ κ)
          (infty q) := by

  set S₂ := CohCarrier.GammaHUpper N ⊥ ℓ with hS₂
  set S' := CohCarrier.GammaHUpper (N * q) (Kq N q) ℓ with hS'
  set D := CuspidalType.diagElem q u with hD
  set e := eMap N q ℓ with he
  set t : (↥(CohCarrier.GammaH (N * q) (Kq N q)) ⧸ S') → ↥(CohCarrier.GammaH N ⊥) :=
    fun x => rep S₂ (e x) with ht
  have hkap : ∀ x, t x * inc N q x.out ∈ S₂ := rep_eMap_mul_inc_out_mem N q ℓ
  set kap : (↥(CohCarrier.GammaH (N * q) (Kq N q)) ⧸ S') → ↥S₂ :=
    fun x => ⟨t x * inc N q x.out, hkap x⟩ with hkapdef
  set y : (↥(CohCarrier.GammaH (N * q) (Kq N q)) ⧸ S') → CuspidalType.ProjLine q :=
    fun x => D⁻¹ • red N q (t x) • infty q with hy
  set g : (↥(CohCarrier.GammaH (N * q) (Kq N q)) ⧸ S') → κ :=
    fun x => (f (CohCarrier.conjL N ⊥ ℓ (kap x)) : CuspidalType.ProjLine q →₀ κ) (y x) with hg
  set L : Quotient (QuotientGroup.rightRel S₂) → κ := fun p =>
    (f (CohCarrier.conjL N ⊥ ℓ (slip S₂ p (inc N q γ'))) : CuspidalType.ProjLine q →₀ κ)
      (D⁻¹ • red N q (rep S₂ p) • infty q) with hL
  rw [heckeZ1_apply_infty]
  change ∑ p, L p = _

  have key : ∀ x : ↥(CohCarrier.GammaH (N * q) (Kq N q)) ⧸ S',
      (f (inc N q (CohCarrier.conjL (N * q) (Kq N q) ℓ (τ S' γ' x))) : CuspidalType.ProjLine q →₀ κ)
        (infty q) = g (γ'⁻¹ • x) + L (e x) - g x := by
    intro x
    set x₁ := γ'⁻¹ • x with hx₁

    have hr : t x₁ = rep S₂ (cls S₂ (t x * inc N q γ')) := by
      rw [ht, hx₁]
      exact congrArg (rep S₂) (eMap_inv_smul N q ℓ γ' x)

    have hel : (⟨inc N q (τ S' γ' x : ↥(CohCarrier.GammaH (N * q) (Kq N q))),
        (inc_mem_upper_iff N q ℓ _).mpr (τ S' γ' x).2⟩ : ↥S₂) =
          (kap x)⁻¹ * slip S₂ (e x) (inc N q γ') * kap x₁ := by
      apply Subtype.ext
      change inc N q ((x.out)⁻¹ * γ' * x₁.out) =
        (t x * inc N q x.out)⁻¹ * (rep S₂ (e x) * inc N q γ' *
          (rep S₂ (cls S₂ (rep S₂ (e x) * inc N q γ')))⁻¹) * (t x₁ * inc N q x₁.out)
      rw [hr, map_mul, map_mul, map_inv]
      change _ = (t x * inc N q x.out)⁻¹ * (t x * inc N q γ' *
          (rep S₂ (cls S₂ (t x * inc N q γ')))⁻¹) * (rep S₂ (cls S₂ (t x * inc N q γ')) * inc N q x₁.out)
      group
    rw [inc_conjL, hel, map_mul (CohCarrier.conjL N ⊥ ℓ), map_mul (CohCarrier.conjL N ⊥ ℓ),
      map_inv (CohCarrier.conjL N ⊥ ℓ), cocycle_inv_mul_mul, Finsupp.sub_apply,
      Finsupp.add_apply, ρ_apply_apply, ρ_apply_apply, ρ_apply_apply, ρ_apply_apply,
      map_inv (red N q), inv_inv]

    have hP1 : red N q (CohCarrier.conjL N ⊥ ℓ (kap x)) • infty q = y x := by
      rw [red_conjL_smul_infty N q ℓ u hu, hy]
      change D⁻¹ • red N q (t x * inc N q x.out) • infty q = D⁻¹ • red N q (t x) • infty q
      rw [map_mul, mul_smul, red_inc_smul_infty]
    have hP2 : (red N q (CohCarrier.conjL N ⊥ ℓ (slip S₂ (e x) (inc N q γ'))))⁻¹ •
        red N q (CohCarrier.conjL N ⊥ ℓ (kap x)) • infty q = y x₁ := by
      rw [← map_inv, ← mul_smul, ← map_mul, ← map_inv, ← map_mul, red_conjL_smul_infty N q ℓ u hu, hy]
      change D⁻¹ • red N q ((rep S₂ (e x) * inc N q γ' *
          (rep S₂ (cls S₂ (rep S₂ (e x) * inc N q γ')))⁻¹)⁻¹ * (t x * inc N q x.out)) • infty q =
        D⁻¹ • red N q (t x₁) • infty q
      congr 1
      rw [hr]
      change red N q ((t x * inc N q γ' * (rep S₂ (cls S₂ (t x * inc N q γ')))⁻¹)⁻¹ *
        (t x * inc N q x.out)) • infty q = _
      have : (t x * inc N q γ' * (rep S₂ (cls S₂ (t x * inc N q γ')))⁻¹)⁻¹ * (t x * inc N q x.out) =
          rep S₂ (cls S₂ (t x * inc N q γ')) * ((inc N q γ')⁻¹ * inc N q x.out) := by group
      have hinv : (red N q (inc N q γ'))⁻¹ • infty q = infty q :=
        inv_smul_eq_iff.mpr (red_inc_smul_infty γ').symm
      rw [this, map_mul, mul_smul, map_mul, mul_smul, red_inc_smul_infty, map_inv, hinv]
    rw [hP2, hP1]
  rw [Finset.sum_congr rfl fun x _ => key x, Finset.sum_sub_distrib, Finset.sum_add_distrib]
  have h1 : ∑ x, g (γ'⁻¹ • x) = ∑ x, g x :=
    Fintype.sum_equiv (MulAction.toPerm (γ'⁻¹ : ↥(CohCarrier.GammaH (N * q) (Kq N q)))) _ _
      (fun _ => rfl)
  have h2 : ∑ x, L (e x) = ∑ p, L p :=
    Fintype.sum_equiv (eEquiv N q ℓ hℓ hℓNq) _ _ (fun _ => rfl)
  rw [h1, h2]
  ring

end Main

end ShapiroCompat

namespace ShapiroCompat

open scoped CuspidalType in

theorem main (N : ℕ) (q : ℕ) [Fact q.Prime] (κ : Type) [Field κ]
    (lift : CongruenceSubgroup.Gamma0 (N * q) → CongruenceSubgroup.Gamma0 N)
    (hlift : ∀ σ, ((lift σ : CongruenceSubgroup.Gamma0 N) : Matrix.SpecialLinearGroup (Fin 2) ℤ) =
      (σ : Matrix.SpecialLinearGroup (Fin 2) ℤ))
    (Φ : groupCohomology.H1 (Arep N q κ) →+ CohCarrier.H1 (N * q) (Kq N q) κ)
    (x₀ : CuspidalType.ProjLine q)
    (hstab : ∀ γ : ↥(CohCarrier.GammaH (N * q) (Kq N q)),
        Matrix.SpecialLinearGroup.toGL (Matrix.SpecialLinearGroup.map (Int.castRingHom (ZMod q))
          (γ : Matrix.SpecialLinearGroup (Fin 2) ℤ)) • x₀ = x₀)
    (hval : ∀ (f : groupCohomology.cocycles₁ (Arep N q κ)) (γ : ↥(CohCarrier.GammaH (N * q) (Kq N q)))
        (h : (γ : Matrix.SpecialLinearGroup (Fin 2) ℤ) ∈ CohCarrier.GammaH N ⊥),
        Φ (groupCohomology.H1π (Arep N q κ) f) (Additive.ofMul γ) =
          (f ⟨(γ : Matrix.SpecialLinearGroup (Fin 2) ℤ), h⟩ : CuspidalType.ProjLine q →₀ κ) x₀) :
    (∀ (σ : CongruenceSubgroup.Gamma0 (N * q))
        (c : Rep.res (CohCarrier.conjHom N ⊥ (lift σ)) (Arep N q κ) ⟶ Arep N q κ),
        (∀ v, c.hom v =
          CuspidalType.ind q κ
            (Matrix.SpecialLinearGroup.toGL (Matrix.SpecialLinearGroup.map (Int.castRingHom (ZMod q))
              (lift σ : Matrix.SpecialLinearGroup (Fin 2) ℤ)))⁻¹ v) →
        ∀ x, Φ (groupCohomology.map (CohCarrier.conjHom N ⊥ (lift σ)) c 1 x) =
          CohCarrier.diamondRaw (N * q) (Kq N q) κ σ (Φ x)) ∧
      ∀ (ℓ : ℕ) [NeZero ℓ], ℓ.Prime → ¬ ℓ ∣ N * q → ∀ (u : (ZMod q)ˣ), (u : ZMod q) = ℓ →
        ∀ (hφ : HeckeCohomology.IsTwist ⊤ (CohCarrier.GammaHUpper N ⊥ ℓ) (HeckeCohomology.cTop N ⊥ ℓ)
            (Arep N q κ) (CuspidalType.ind q κ (CuspidalType.diagElem q u)))
          (x : groupCohomology.H1 (Arep N q κ)),
          Φ (HeckeCohomology.heckeH1 ⊤ (CohCarrier.GammaHUpper N ⊥ ℓ) (HeckeCohomology.cTop N ⊥ ℓ) _ _ hφ x) =
            CohCarrier.heckeT (N * q) (Kq N q) ℓ κ (Φ x) := by
  classical

  have hx0 : x₀ = ShapiroCompat.infty q := ShapiroCompat.eq_infty_of_stab x₀ hstab

  have hval' : ∀ (f : groupCohomology.cocycles₁ (ShapiroCompat.Arep N q κ))
      (γ : ↥(CohCarrier.GammaH (N * q) (ShapiroCompat.Kq N q))),
      Φ (groupCohomology.H1π (ShapiroCompat.Arep N q κ) f) (Additive.ofMul γ) =
        (f (ShapiroCompat.inc N q γ) : CuspidalType.ProjLine q →₀ κ) (ShapiroCompat.infty q) := by
    intro f γ
    rw [← hx0]
    exact hval f γ (ShapiroCompat.gammaH_mul_ker_le N q γ.2)
  refine ⟨?_, ?_⟩
  ·
    intro σ c hc x
    induction x using groupCohomology.H1_induction_on with
    | h f =>
    rw [groupCohomology.H1π_comp_map_apply]
    refine AddMonoidHom.ext fun a => ?_
    refine (hval' _ (Additive.toMul a)).trans ?_
    refine Eq.trans ?_ (hval' f (CohCarrier.conjHom (N * q) (ShapiroCompat.Kq N q) σ (Additive.toMul a))).symm
    set γ := Additive.toMul a
    have hσ : ((lift σ : CongruenceSubgroup.Gamma0 N) : Matrix.SpecialLinearGroup (Fin 2) ℤ) ∈
        CongruenceSubgroup.Gamma0 (N * q) := by
      rw [hlift]; exact σ.2
    have hconj : ShapiroCompat.inc N q (CohCarrier.conjHom (N * q) (ShapiroCompat.Kq N q) σ γ) =
        CohCarrier.conjHom N ⊥ (lift σ) (ShapiroCompat.inc N q γ) := by
      apply Subtype.ext
      change (σ : Matrix.SpecialLinearGroup (Fin 2) ℤ) * _ * (σ : Matrix.SpecialLinearGroup (Fin 2) ℤ)⁻¹ =
        ((lift σ : CongruenceSubgroup.Gamma0 N) : Matrix.SpecialLinearGroup (Fin 2) ℤ) * _ *
          ((lift σ : CongruenceSubgroup.Gamma0 N) : Matrix.SpecialLinearGroup (Fin 2) ℤ)⁻¹
      rw [hlift]
      rfl
    change (c.hom (f (CohCarrier.conjHom N ⊥ (lift σ) (ShapiroCompat.inc N q γ))) :
        CuspidalType.ProjLine q →₀ κ) (ShapiroCompat.infty q) = _
    rw [hc, ShapiroCompat.ind_apply_apply, inv_inv, hconj,
      ShapiroCompat.toGL_map_smul_infty_of_mem_Gamma0 _ hσ]
  ·
    intro ℓ _ hℓ hℓNq u hu hφ x
    induction x using groupCohomology.H1_induction_on with
    | h f =>
    rw [HeckeCohomology.heckeH1_H1π]
    refine AddMonoidHom.ext fun a => ?_
    refine (hval' _ (Additive.toMul a)).trans ?_
    refine Eq.trans ?_ (ShapiroCompat.heckeT_apply N q κ ℓ _ (Additive.toMul a)).symm
    set γ := Additive.toMul a
    have h1 := ShapiroCompat.hecke_compat N q κ ℓ hℓ hℓNq u hu hφ f γ
    exact h1.trans (Finset.sum_congr rfl fun x _ => (hval' f _).symm)

end ShapiroCompat

open scoped CuspidalType in

theorem solution
    (N : ℕ) [NeZero N] (q : ℕ) [Fact q.Prime] (hqN : ¬ q ∣ N) (κ : Type) [Field κ]
    (lift : CongruenceSubgroup.Gamma0 (N * q) → CongruenceSubgroup.Gamma0 N)
    (hlift : ∀ σ, ((lift σ : CongruenceSubgroup.Gamma0 N) : Matrix.SpecialLinearGroup (Fin 2) ℤ) =
      (σ : Matrix.SpecialLinearGroup (Fin 2) ℤ))
    (Φ : groupCohomology.H1
        (Rep.of ((CuspidalType.ind q κ).comp (Matrix.SpecialLinearGroup.toGL.comp
          ((Matrix.SpecialLinearGroup.map (Int.castRingHom (ZMod q))).comp (CohCarrier.GammaH N ⊥).subtype)))) →+
        CohCarrier.H1 (N * q) (ZMod.unitsMap (dvd_mul_right N q)).ker κ)
    (x₀ : CuspidalType.ProjLine q)
    (hstab :
      (∀ γ : ↥(CohCarrier.GammaH (N * q) (ZMod.unitsMap (dvd_mul_right N q)).ker),
        Matrix.SpecialLinearGroup.toGL (Matrix.SpecialLinearGroup.map (Int.castRingHom (ZMod q))
          (γ : Matrix.SpecialLinearGroup (Fin 2) ℤ)) • x₀ = x₀))
    (hval :
      ∀ (f : groupCohomology.cocycles₁
            (Rep.of ((CuspidalType.ind q κ).comp (Matrix.SpecialLinearGroup.toGL.comp
              ((Matrix.SpecialLinearGroup.map (Int.castRingHom (ZMod q))).comp (CohCarrier.GammaH N ⊥).subtype)))))
        (γ : ↥(CohCarrier.GammaH (N * q) (ZMod.unitsMap (dvd_mul_right N q)).ker))
        (h : (γ : Matrix.SpecialLinearGroup (Fin 2) ℤ) ∈ CohCarrier.GammaH N ⊥),
        Φ (groupCohomology.H1π
            (Rep.of ((CuspidalType.ind q κ).comp (Matrix.SpecialLinearGroup.toGL.comp
              ((Matrix.SpecialLinearGroup.map (Int.castRingHom (ZMod q))).comp (CohCarrier.GammaH N ⊥).subtype))))
          f) (Additive.ofMul γ) =
          (f ⟨(γ : Matrix.SpecialLinearGroup (Fin 2) ℤ), h⟩ : CuspidalType.ProjLine q →₀ κ) x₀) :
      (∀ (σ : CongruenceSubgroup.Gamma0 (N * q))
          (c : Rep.res (CohCarrier.conjHom N ⊥ (lift σ))
              (Rep.of ((CuspidalType.ind q κ).comp (Matrix.SpecialLinearGroup.toGL.comp
                ((Matrix.SpecialLinearGroup.map (Int.castRingHom (ZMod q))).comp
                  (CohCarrier.GammaH N ⊥).subtype)))) ⟶
            Rep.of ((CuspidalType.ind q κ).comp (Matrix.SpecialLinearGroup.toGL.comp
              ((Matrix.SpecialLinearGroup.map (Int.castRingHom (ZMod q))).comp (CohCarrier.GammaH N ⊥).subtype)))),
        (∀ v, c.hom v =
          CuspidalType.ind q κ
            (Matrix.SpecialLinearGroup.toGL (Matrix.SpecialLinearGroup.map (Int.castRingHom (ZMod q))
              (lift σ : Matrix.SpecialLinearGroup (Fin 2) ℤ)))⁻¹ v) →
        ∀ x, Φ (groupCohomology.map (CohCarrier.conjHom N ⊥ (lift σ)) c 1 x) =
          CohCarrier.diamondRaw (N * q) (ZMod.unitsMap (dvd_mul_right N q)).ker κ σ (Φ x)) ∧
      ∀ (ℓ : ℕ) [NeZero ℓ], ℓ.Prime → ¬ ℓ ∣ N * q → ∀ (u : (ZMod q)ˣ), (u : ZMod q) = ℓ →
        ∀ (hφ : HeckeCohomology.IsTwist ⊤ (CohCarrier.GammaHUpper N ⊥ ℓ) (HeckeCohomology.cTop N ⊥ ℓ)
            (Rep.of ((CuspidalType.ind q κ).comp (Matrix.SpecialLinearGroup.toGL.comp
              ((Matrix.SpecialLinearGroup.map (Int.castRingHom (ZMod q))).comp (CohCarrier.GammaH N ⊥).subtype))))
            (CuspidalType.ind q κ (CuspidalType.diagElem q u)))
          (x : groupCohomology.H1
            (Rep.of ((CuspidalType.ind q κ).comp (Matrix.SpecialLinearGroup.toGL.comp
              ((Matrix.SpecialLinearGroup.map (Int.castRingHom (ZMod q))).comp (CohCarrier.GammaH N ⊥).subtype))))),
          Φ (HeckeCohomology.heckeH1 ⊤ (CohCarrier.GammaHUpper N ⊥ ℓ) (HeckeCohomology.cTop N ⊥ ℓ) _ _ hφ x) =
            CohCarrier.heckeT (N * q) (ZMod.unitsMap (dvd_mul_right N q)).ker ℓ κ (Φ x) :=
  ShapiroCompat.main N q κ lift hlift Φ x₀ hstab hval
