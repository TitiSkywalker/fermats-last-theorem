module
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.AddConstMap.Equiv
import Mathlib.Algebra.Category.BoolRing
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.FGModuleCat.EssentiallySmall
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.HopfAlgCat.Basic
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.Homology.DerivedCategory.Basic
import Mathlib.Algebra.Homology.LocalCohomology
import Mathlib.Algebra.Homology.SpectralObject.Basic
import Mathlib.Algebra.Homology.SpectralSequence.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Positive.Field
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.QuadraticAlgebra.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.VariableChange
import Mathlib.AlgebraicGeometry.Geometrically.Connected
import Mathlib.AlgebraicGeometry.Geometrically.Integral
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.RelativeGluing
import Mathlib.AlgebraicGeometry.Sites.AffineEtale
import Mathlib.AlgebraicGeometry.Sites.Proetale
import Mathlib.AlgebraicGeometry.ValuativeCriterion
public import Mathlib.AlgebraicTopology.EilenbergSteenrod
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.AlgebraicTopology.Quasicategory.TwoTruncated
import Mathlib.AlgebraicTopology.SimplexCategory.GeneratorsRelations.Basic
import Mathlib.AlgebraicTopology.SimplexCategory.SemiSimplexCategory
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.AlgebraicTopology.SimplicialNerve
import Mathlib.AlgebraicTopology.SimplicialObject.Split
import Mathlib.AlgebraicTopology.SimplicialSet.HomotopyCat
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.Normed.Field.UnitBall
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Action.Continuous
import Mathlib.CategoryTheory.Bicategory.CatEnriched
import Mathlib.CategoryTheory.Bicategory.End
import Mathlib.CategoryTheory.Bicategory.Free
import Mathlib.CategoryTheory.Bicategory.Grothendieck
import Mathlib.CategoryTheory.Bicategory.InducedBicategory
import Mathlib.CategoryTheory.Bicategory.LocallyGroupoid
import Mathlib.CategoryTheory.Bicategory.Opposites
import Mathlib.CategoryTheory.Bicategory.Span.Basic
import Mathlib.CategoryTheory.Category.Cat.Limit
import Mathlib.CategoryTheory.Category.Factorisation
import Mathlib.CategoryTheory.Category.PartialFun
import Mathlib.CategoryTheory.Category.RelCat
import Mathlib.CategoryTheory.Category.TwoP
import Mathlib.CategoryTheory.CodiscreteCategory
import Mathlib.CategoryTheory.Dialectica.Basic
import Mathlib.CategoryTheory.DifferentialObject
import Mathlib.CategoryTheory.Endofunctor.Algebra
import Mathlib.CategoryTheory.Enriched.Limits.HasConicalLimits
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.FiberedCategory.HasFibers
import Mathlib.CategoryTheory.Galois.Prorepresentability
import Mathlib.CategoryTheory.Groupoid.Discrete
import Mathlib.CategoryTheory.Groupoid.FreeGroupoid
import Mathlib.CategoryTheory.Groupoid.Subgroupoid
import Mathlib.CategoryTheory.Join.Basic
import Mathlib.CategoryTheory.Limits.FormalCoproducts.Basic
import Mathlib.CategoryTheory.Limits.Indization.Category
import Mathlib.CategoryTheory.Limits.Shapes.Pullback.Categorical.Basic
import Mathlib.CategoryTheory.Limits.Shapes.Pullback.IsPullback.BicartesianSq
import Mathlib.CategoryTheory.Limits.Shapes.Reflexive
import Mathlib.CategoryTheory.Localization.Monoidal.Basic
import Mathlib.CategoryTheory.Localization.Resolution
import Mathlib.CategoryTheory.Monoidal.Bimod
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.CommComon_
import Mathlib.CategoryTheory.Monoidal.DayConvolution.DayFunctor
import Mathlib.CategoryTheory.Monoidal.Free.Basic
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Mod
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.FreydCategory.RightFreyd
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.CategoryTheory.Presentable.ColimitPresentation
import Mathlib.CategoryTheory.Presentable.LocallyPresentable
import Mathlib.CategoryTheory.Shift.Opposite
import Mathlib.CategoryTheory.Shift.Pullback
import Mathlib.CategoryTheory.Shift.Twist
import Mathlib.CategoryTheory.Sigma.Basic
import Mathlib.CategoryTheory.Sites.Descent.DescentDataAsCoalgebra
import Mathlib.CategoryTheory.Sites.Descent.DescentDataPrime
import Mathlib.CategoryTheory.Sites.NonabelianCohomology.H1
import Mathlib.CategoryTheory.Sites.Point.Category
import Mathlib.CategoryTheory.SmallRepresentatives
import Mathlib.CategoryTheory.Square
import Mathlib.CategoryTheory.Subterminal
import Mathlib.CategoryTheory.Sums.Basic
import Mathlib.CategoryTheory.Triangulated.SpectralObject
import Mathlib.CategoryTheory.Widesubcategory
import Mathlib.Combinatorics.Colex
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Digraph.Basic
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.Schreier
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Finsubgraph
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Computability.Language
import Mathlib.Computability.Reduce
import Mathlib.Data.BitVec
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.PSigma.Order
import Mathlib.Data.Semiquot
import Mathlib.Data.Sigma.Order
import Mathlib.Data.WSeq.Basic
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.Coprod.Basic
import Mathlib.GroupTheory.CoprodI
import Mathlib.GroupTheory.DivisibleHull
import Mathlib.GroupTheory.FreeGroup.NielsenSchreier
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.MonoidLocalization.GrothendieckGroup
import Mathlib.GroupTheory.MonoidLocalization.Order
import Mathlib.GroupTheory.RegularWreathProduct
import Mathlib.GroupTheory.SpecificGroups.ZGroup
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.QuadraticForm.QuadraticModuleCat
import Mathlib.LinearAlgebra.RootSystem.RootPairingCat
import Mathlib.LinearAlgebra.SpecialLinearGroup
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.LinearAlgebra.SymplecticGroup
import Mathlib.MeasureTheory.Category.MeasCat
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Graph
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.NumberField.Cyclotomic.Ideal
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Booleanisation
import Mathlib.Order.Category.CompleteLat
import Mathlib.Order.Category.FinBoolAlg
import Mathlib.Order.Category.OmegaCompletePartialOrder
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.CompleteSublattice
import Mathlib.Order.Heyting.Regular
import Mathlib.Order.Interval.Lex
import Mathlib.Order.PFilter
import Mathlib.Order.Partition.Basic
import Mathlib.Order.Shrink
import Mathlib.Order.Sublocale
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Category.SFinKer
import Mathlib.Probability.Process.Filtration
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Multiplication
public import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.GroupLike
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPowerSeries.Inverse
import Mathlib.RingTheory.Perfectoid.BDeRham
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Order.ArchimedeanDiscrete
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Born
import Mathlib.Topology.Category.CompHausLike.Limits
import Mathlib.Topology.Category.CompactlyGenerated
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Category.FinTopCat
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib.Topology.Category.Locale
import Mathlib.Topology.Category.Sequential
import Mathlib.Topology.Category.UniformSpace
import Mathlib.Topology.Convenient.Category
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.MetricSpace.BundledFun
import Mathlib.Topology.Order.Category.AlexDisc
import Mathlib.Topology.Sets.Order
import Mathlib.Topology.UniformSpace.CompareReals
import Mathlib.Topology.WithTopology
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime.Timestamp
import Batteries.Control.Nondet.Basic
import Lean.Meta.Tactic.Rewrite
import Mathlib.Algebra.AddConstMap.Basic
import Mathlib.Algebra.Category.BialgCat.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.AB
import Mathlib.Algebra.Category.ModuleCat.FilteredColimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.DualNumber
import Mathlib.Algebra.Group.Action.Pointwise.Set.Finite
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.HomotopyCategory.Acyclic
import Mathlib.Algebra.Homology.HomotopyCategory.MappingCocone
import Mathlib.Algebra.Homology.HomotopyCategory.SingleFunctors
import Mathlib.Algebra.Homology.HomotopyCategory.Triangulated
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Homology.SpectralSequence.ComplexShape
import Mathlib.Algebra.Jordan.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Module.Archimedean
import Mathlib.Algebra.Order.Monoid.PNat
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.QuaternionBasis
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.Algebra.Star.LinearMap
import Mathlib.AlgebraicGeometry.AlgClosed.Basic
import Mathlib.AlgebraicGeometry.Cover.Directed
import Mathlib.AlgebraicGeometry.EllipticCurve.Weierstrass
import Mathlib.AlgebraicGeometry.Geometrically.Irreducible
import Mathlib.AlgebraicGeometry.Geometrically.Reduced
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.AlgebraicGeometry.Morphisms.UniversallyInjective
import Mathlib.AlgebraicGeometry.Morphisms.WeaklyEtale
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.Topology
import Mathlib.AlgebraicGeometry.Sites.Affine
import Mathlib.AlgebraicGeometry.Sites.Etale
import Mathlib.AlgebraicGeometry.Sites.Fpqc
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup
import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps
import Mathlib.AlgebraicTopology.FundamentalGroupoid.PUnit
import Mathlib.AlgebraicTopology.SimplicialCategory.Basic
import Mathlib.AlgebraicTopology.SimplicialSet.Coskeletal
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Convex.StrictConvexBetween
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Affine.Convex
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.Normed.Group.BallSphere
import Mathlib.CategoryTheory.Abelian.GrothendieckAxioms.Sheaf
import Mathlib.CategoryTheory.Action
import Mathlib.CategoryTheory.Bicategory.Adjunction.Cat
import Mathlib.CategoryTheory.Bicategory.Functor.LocallyDiscrete
import Mathlib.CategoryTheory.Bicategory.NaturalTransformation.Pseudo
import Mathlib.CategoryTheory.Category.Cat.Terminal
import Mathlib.CategoryTheory.Category.ReflQuiv
import Mathlib.CategoryTheory.Center.Basic
import Mathlib.CategoryTheory.Comma.CatCommSq
import Mathlib.CategoryTheory.Comma.Over.StrictInitial
import Mathlib.CategoryTheory.ComposableArrows.One
import Mathlib.CategoryTheory.ComposableArrows.Two
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.Core
import Mathlib.CategoryTheory.FiberedCategory.Fiber
import Mathlib.CategoryTheory.FiberedCategory.Fibered
import Mathlib.CategoryTheory.Galois.Decomposition
import Mathlib.CategoryTheory.Groupoid.Basic
import Mathlib.CategoryTheory.Groupoid.VertexGroup
import Mathlib.CategoryTheory.Limits.Indization.Equalizers
import Mathlib.CategoryTheory.Limits.Indization.LocallySmall
import Mathlib.CategoryTheory.Limits.Indization.Products
import Mathlib.CategoryTheory.Limits.Shapes.Pullback.Categorical.CatCospanTransform
import Mathlib.CategoryTheory.Limits.Shapes.Pullback.ChosenPullback
import Mathlib.CategoryTheory.Localization.Trifunctor
import Mathlib.CategoryTheory.LocallyCartesianClosed.ChosenPullbacksAlong
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Action.Basic
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Cat
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.DayConvolution
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.MorphismProperty.CommaSites
import Mathlib.CategoryTheory.Preadditive.FreydCategory.Homotopy
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.CategoryTheory.Presentable.CardinalFilteredPresentation
import Mathlib.CategoryTheory.Presentable.Finite
import Mathlib.CategoryTheory.Shift.Adjunction
import Mathlib.CategoryTheory.Sites.Descent.DescentData
import Mathlib.CategoryTheory.Sites.Subcanonical
import Mathlib.CategoryTheory.Sites.SubcanonicalOver
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.Hall.Basic
import Mathlib.Combinatorics.Quiver.Arborescence
import Mathlib.Combinatorics.Quiver.ConnectedComponent
import Mathlib.Combinatorics.Quiver.Covering
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Computability.Halting
import Mathlib.Data.Finite.Perm
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Finset.MulAntidiagonal
import Mathlib.Data.Finset.SMulAntidiagonal
import Mathlib.Data.Finset.Slice
import Mathlib.Data.List.AList
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.BitIndices
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Ordering.Lemmas
import Mathlib.Data.Ordmap.Invariants
import Mathlib.Data.Seq.Basic
import Mathlib.Data.TwoPointing
import Mathlib.Data.Vector3
import Mathlib.Geometry.Euclidean.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.Abelianization.Finite
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.FreeGroup.IsFreeGroup
import Mathlib.GroupTheory.Nilpotent
import Mathlib.GroupTheory.SchurZassenhaus
import Mathlib.LinearAlgebra.CliffordAlgebra.Star
import Mathlib.LinearAlgebra.PiTensorProduct.Basic
import Mathlib.LinearAlgebra.Projectivization.Constructions
import Mathlib.LinearAlgebra.QuadraticForm.Prod
import Mathlib.LinearAlgebra.RootSystem.Hom
import Mathlib.LinearAlgebra.TensorProduct.Decomposition
import Mathlib.MeasureTheory.Constructions.Cylinders
import Mathlib.MeasureTheory.Function.ConditionalExpectation.Real
import Mathlib.MeasureTheory.MeasurableSpace.PreorderRestrict
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.Cyclotomic.Basic
import Mathlib.NumberTheory.NumberField.Ideal.KummerDedekind
import Mathlib.NumberTheory.NumberField.InfiniteAdeleRing
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.PellMatiyasevic
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Category.BoolAlg
import Mathlib.Order.Category.FinBddDistLat
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Nucleus
import Mathlib.Order.Quotient
import Mathlib.Order.Types.Defs
import Mathlib.Order.UpperLower.Relative
import Mathlib.Probability.Kernel.Composition.KernelLemmas
import Mathlib.Probability.Kernel.Deterministic
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.GroupLike
import Mathlib.RingTheory.DedekindDomain.FiniteAdeleRing
import Mathlib.RingTheory.DividedPowers.DPMorphism
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.FreeCommRing
import Mathlib.RingTheory.GradedAlgebra.AlgHom
import Mathlib.RingTheory.GradedAlgebra.HomogeneousLocalization
import Mathlib.RingTheory.HahnSeries.Addition
import Mathlib.RingTheory.HopfAlgebra.Convolution
import Mathlib.RingTheory.HopfAlgebra.TensorProduct
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.MvPowerSeries.NoZeroDivisors
import Mathlib.RingTheory.Perfectoid.FontaineTheta
import Mathlib.RingTheory.Polynomial.Cyclotomic.Factorization
import Mathlib.RingTheory.Polynomial.IsIntegral
import Mathlib.RingTheory.Polynomial.Resultant.Basic
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RingHom.Injective
import Mathlib.RingTheory.RootsOfUnity.CyclotomicUnits
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Valuation.Discrete.IsDiscreteValuationRing
import Mathlib.RingTheory.Valuation.LocalSubring
import Mathlib.SetTheory.Ordinal.Principal
import Mathlib.SetTheory.ZFC.Ordinal
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Corecursion
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Majorized
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.Polynomial.Core
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.CompHaus.Frm
import Mathlib.Topology.Category.Profinite.AsLimit
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.Category.TopPair
import Mathlib.Topology.ClopenBox
import Mathlib.Topology.Compactness.CompactlyGeneratedSpace
import Mathlib.Topology.Convenient.ContinuousMapGeneratedBy
import Mathlib.Topology.Homotopy.Contractible
import Mathlib.Topology.MetricSpace.Cover
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.Sheaves.Module
import Mathlib.Topology.Specialization
import Mathlib.Topology.UniformSpace.AbsoluteValue
import Std.Data.ExtHashMap.Basic
import Std.Data.ExtTreeMap.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Http.Data.Headers.Basic
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Std.Time.DateTime.WallTime
public import Definitions.Def_AlgebraicCurve_CurveModel
import Lean.Compiler.LCNF.Main
import Lean.Compiler.LCNF.PassManager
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
import Aesop.Tree.Data
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicCurve_CurveModel_eq_pointEquivPlace_of_forall_ffEquiv_symm_germToFunctionField_sub_algebraMap_mem_nonunits_of_isClosedImmersion

set_option autoImplicit false

universe u v

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry AlgebraicCurve

open Opposite TensorProduct

namespace ChartValueUnique

theorem place_eq_of_le {K : Type u} [Field K] {L : Type v} [Field L] [Algebra K L] (v w : Place K L)
    (h : v.toValuationSubring ≤ w.toValuationSubring) : v = w := by
  apply Place.ext
  have hw := ValuationSubring.ofPrime_idealOfLE _ _ h
  set P := v.toValuationSubring.idealOfLE w.toValuationSubring h with hP
  by_cases hbot : P = ⊥
  · exfalso
    apply w.ne_top'
    rw [← hw]
    have : ∀ (Q : Ideal v.toValuationSubring) [Q.IsPrime], Q = ⊥ → v.toValuationSubring.ofPrime Q = ⊤ := by
      intro Q _ hQ
      subst hQ
      exact ValuationSubring.ofPrime_bot _
    exact this P hbot
  · have hmax : P.IsMaximal := IsPrime.to_maximal_ideal hbot
    have hPm : P = IsLocalRing.maximalIdeal _ := IsLocalRing.eq_maximalIdeal hmax
    have : ∀ (Q : Ideal v.toValuationSubring) [Q.IsPrime], Q = IsLocalRing.maximalIdeal _ →
        v.toValuationSubring.ofPrime Q = v.toValuationSubring := by
      intro Q _ hQ
      subst hQ
      exact ValuationSubring.ofPrime_top _
    rw [← hw, this P hPm]

variable {L : Type v} [Field L]

theorem mem_of_mem_nonunits (O : ValuationSubring L) {x : L} (hx : x ∈ O.nonunits) : x ∈ O :=
  (O.valuation_le_one_iff x).mp ((O.mem_nonunits_iff.mp hx).le)

theorem add_mem_nonunits (O : ValuationSubring L) {x y : L} (hx : x ∈ O.nonunits) (hy : y ∈ O.nonunits) :
    x + y ∈ O.nonunits := by
  rw [ValuationSubring.mem_nonunits_iff] at hx hy ⊢
  exact lt_of_le_of_lt (O.valuation.map_add x y) (max_lt hx hy)

theorem mul_mem_nonunits_of_mem (O : ValuationSubring L) {x y : L} (hx : x ∈ O) (hy : y ∈ O.nonunits) :
    x * y ∈ O.nonunits := by
  rw [ValuationSubring.mem_nonunits_iff] at hy ⊢
  rw [map_mul]
  calc O.valuation x * O.valuation y ≤ 1 * O.valuation y := mul_le_mul_left ((O.valuation_le_one_iff x).mpr hx) _
    _ = O.valuation y := one_mul _
    _ < 1 := hy

theorem zero_mem_nonunits (O : ValuationSubring L) : (0 : L) ∈ O.nonunits := by
  rw [ValuationSubring.mem_nonunits_iff, map_zero]
  exact zero_lt_one

theorem valuation_eq_one_of_add {O : ValuationSubring L} {n c : L} (hn : n ∈ O.nonunits) (hc : O.valuation c = 1) :
    O.valuation (n + c) = 1 := by
  rw [ValuationSubring.mem_nonunits_iff] at hn
  rw [add_comm, Valuation.map_add_eq_of_lt_left]
  · exact hc
  · rw [hc]; exact hn

theorem inv_mem_of_valuation_eq_one {O : ValuationSubring L} {x : L} (hx : O.valuation x = 1) : x⁻¹ ∈ O := by
  rw [← O.valuation_le_one_iff, map_inv₀, hx, inv_one]

section Ev

variable {K : Type u} [Field K]

theorem eq_closedPoint (x : Spec (CommRingCat.of K)) : x = IsLocalRing.closedPoint K :=
  Subsingleton.elim _ _

theorem top_le_preimage {X : Scheme.{u}} (z : Spec (CommRingCat.of K) ⟶ X) (U : X.Opens)
    (h : z.base (IsLocalRing.closedPoint K) ∈ U) : (⊤ : (Spec (CommRingCat.of K)).Opens) ≤ z ⁻¹ᵁ U := by
  rintro x -
  show z.base x ∈ U
  rwa [eq_closedPoint x]

noncomputable def ev {X : Scheme.{u}} (z : Spec (CommRingCat.of K) ⟶ X) (U : X.Opens)
    (h : z.base (IsLocalRing.closedPoint K) ∈ U) : Γ(X, U) →+* K :=
  (Scheme.ΓSpecIso (CommRingCat.of K)).hom.hom.comp (z.appLE U ⊤ (top_le_preimage z U h)).hom

theorem ev_eq_stalkClosedPointTo {X : Scheme.{u}} (z : Spec (CommRingCat.of K) ⟶ X) (U : X.Opens)
    (h : z.base (IsLocalRing.closedPoint K) ∈ U) (t : Γ(X, U)) :
    ev z U h t = (Scheme.stalkClosedPointTo z).hom ((X.presheaf.germ U _ h).hom t) := by
  have H := Scheme.germ_stalkClosedPointTo z U h
  have h2 := congrArg (fun φ => φ.hom t) H
  simp only [CommRingCat.hom_comp, RingHom.comp_apply] at h2
  rw [h2]
  simp only [ev, RingHom.comp_apply, Iso.trans_hom, Functor.mapIso_hom, Iso.op_hom, CommRingCat.hom_comp]
  congr 3

theorem ev_chart {X : Scheme.{u}} {Y : Scheme.{u}} (f : X ⟶ Y) {B : Type u} [CommRing B]
    (ι : Spec (CommRingCat.of B) ⟶ Y) [IsOpenImmersion ι]
    (z : Spec (CommRingCat.of K) ⟶ X) (β : B →+* K) (hz : z ≫ f = Spec.map (CommRingCat.ofHom β) ≫ ι)
    (h : z.base (IsLocalRing.closedPoint K) ∈ f ⁻¹ᵁ (ι ''ᵁ ⊤)) (b : B) :
    ev z (f ⁻¹ᵁ (ι ''ᵁ ⊤)) h ((f.app (ι ''ᵁ ⊤)).hom ((ι.appIso ⊤).inv ((Scheme.ΓSpecIso (CommRingCat.of B)).inv b))) = β b := by
  simp only [ev, RingHom.comp_apply]
  have h1 : (f.app (ι ''ᵁ ⊤) ≫ z.appLE (f ⁻¹ᵁ (ι ''ᵁ ⊤)) ⊤ (top_le_preimage z _ h)) =
      (z ≫ f).appLE (ι ''ᵁ ⊤) ⊤ (top_le_preimage z _ h) := (Scheme.Hom.comp_appLE z f _ _ _).symm
  have key : ∀ {g g' : Spec (CommRingCat.of K) ⟶ Y} (hg : g = g') (e : (⊤ : (Spec (CommRingCat.of K)).Opens) ≤ g ⁻¹ᵁ (ι ''ᵁ ⊤)),
      g.appLE (ι ''ᵁ ⊤) ⊤ e = g'.appLE (ι ''ᵁ ⊤) ⊤ (hg ▸ e) := by
    intro g g' hg e
    subst hg
    rfl
  have h2 : (z ≫ f).appLE (ι ''ᵁ ⊤) ⊤ (top_le_preimage z _ h) =
      ι.appLE (ι ''ᵁ ⊤) ⊤ (by rw [Scheme.Hom.preimage_image_eq]) ≫ (Spec.map (CommRingCat.ofHom β)).appLE ⊤ ⊤ le_top := by
    rw [key hz, Scheme.Hom.appLE_comp_appLE]
  have h3 : (ι.appIso ⊤).inv ≫ ι.appLE (ι ''ᵁ ⊤) ⊤ (by rw [Scheme.Hom.preimage_image_eq]) = 𝟙 _ := by
    rw [Scheme.Hom.appIso_inv_appLE]
    convert (Spec (CommRingCat.of B)).presheaf.map_id _
    rfl
  have h4 : (Spec.map (CommRingCat.ofHom β)).appLE ⊤ ⊤ le_top = (Spec.map (CommRingCat.ofHom β)).appTop :=
    Scheme.Hom.appLE_eq_app _
  have h3' : ∀ {W : CommRingCat} (k : Γ(Spec (CommRingCat.of B), ⊤) ⟶ W),
      (ι.appIso ⊤).inv ≫ ι.appLE (ι ''ᵁ ⊤) ⊤ (by rw [Scheme.Hom.preimage_image_eq]) ≫ k = k := by
    intro W k
    rw [← Category.assoc, h3, Category.id_comp]
  have hcomp : (Scheme.ΓSpecIso (CommRingCat.of B)).inv ≫ ((ι.appIso ⊤).inv ≫
      ((f.app (ι ''ᵁ ⊤) ≫ z.appLE (f ⁻¹ᵁ (ι ''ᵁ ⊤)) ⊤ (top_le_preimage z _ h)) ≫
        (Scheme.ΓSpecIso (CommRingCat.of K)).hom)) = CommRingCat.ofHom β := by
    rw [h1, h2, Category.assoc, h3', h4, ← Category.assoc, ← Scheme.ΓSpecIso_inv_naturality,
      Category.assoc, Iso.inv_hom_id, Category.comp_id]
  have := congrArg (fun φ : CommRingCat.of B ⟶ CommRingCat.of K => φ.hom b) hcomp
  exact this

noncomputable def cst {X : Scheme.{u}} (g : X ⟶ Spec (CommRingCat.of K)) (U : X.Opens) (c : K) : Γ(X, U) :=
  (X.presheaf.map (homOfLE (le_top : U ≤ ⊤)).op).hom
    ((Scheme.Hom.appTop g).hom ((Scheme.ΓSpecIso (CommRingCat.of K)).inv.hom c))

theorem ev_cst {X : Scheme.{u}} (g : X ⟶ Spec (CommRingCat.of K)) (z : Spec (CommRingCat.of K) ⟶ X)
    (hz : z ≫ g = 𝟙 _) (U : X.Opens) (h : z.base (IsLocalRing.closedPoint K) ∈ U) (c : K) :
    ev z U h (cst g U c) = c := by
  have hcomp : (Scheme.ΓSpecIso (CommRingCat.of K)).inv ≫ Scheme.Hom.appTop g ≫
      X.presheaf.map (homOfLE (le_top : U ≤ ⊤)).op ≫ z.appLE U ⊤ (top_le_preimage z U h) ≫
        (Scheme.ΓSpecIso (CommRingCat.of K)).hom = 𝟙 _ := by
    rw [Scheme.Hom.map_appLE_assoc]
    have key : ∀ {g₁ g₂ : Spec (CommRingCat.of K) ⟶ Spec (CommRingCat.of K)} (hg : g₁ = g₂)
        (e : (⊤ : (Spec (CommRingCat.of K)).Opens) ≤ g₁ ⁻¹ᵁ ⊤),
        g₁.appLE ⊤ ⊤ e = g₂.appLE ⊤ ⊤ (hg ▸ e) := by
      intro g₁ g₂ hg e
      subst hg
      rfl
    have : Scheme.Hom.appTop g ≫ z.appLE ⊤ ⊤ ((top_le_preimage z U h).trans
        ((TopologicalSpace.Opens.map z.base).map (homOfLE (le_top : U ≤ ⊤))).le) = 𝟙 _ := by
      rw [Scheme.Hom.appTop]
      change g.app ⊤ ≫ z.appLE (g ⁻¹ᵁ ⊤) ⊤ _ = _
      rw [← Scheme.Hom.comp_appLE, key hz, Scheme.Hom.appLE, Scheme.Hom.id_app]
      erw [Category.id_comp]
      convert (Spec (CommRingCat.of K)).presheaf.map_id _
      rfl
    rw [← Category.assoc (Scheme.Hom.appTop g), this, Category.id_comp, Iso.inv_hom_id]
  have := congrArg (fun φ : CommRingCat.of K ⟶ CommRingCat.of K => φ.hom c) hcomp
  simp only [CommRingCat.hom_comp, CommRingCat.hom_id, RingHom.id_apply] at this
  exact this

theorem ffEquiv_symm_germToFunctionField_cst {L : Type v} [Field L] [Algebra K L] (N : CurveModel K L)
    (U : N.C.Opens) [Nonempty (Scheme.Opens.toScheme U)] (c : K) :
    N.ffEquiv.symm (N.C.germToFunctionField U (cst N.toBase U c)) = algebraMap K L c := by
  rw [RingEquiv.symm_apply_eq, N.ffEquiv_algebraMap]
  simp only [cst]
  rw [← CommRingCat.comp_apply, Scheme.germToFunctionField, TopCat.Presheaf.germ_res]
  rfl

end Ev

theorem appIso_inv_appLE_of_eq {Y : Scheme.{u}} {B B' : Type u} [CommRing B] [CommRing B']
    (ι : Spec (CommRingCat.of B) ⟶ Y) [IsOpenImmersion ι]
    (φ : B →+* B') (κ : Spec (CommRingCat.of B') ⟶ Y)
    (hκ : κ = Spec.map (CommRingCat.ofHom φ) ≫ ι) (e : (⊤ : (Spec (CommRingCat.of B')).Opens) ≤ κ ⁻¹ᵁ (ι ''ᵁ ⊤)) :
    (Scheme.ΓSpecIso (CommRingCat.of B)).inv ≫ (ι.appIso ⊤).inv ≫ κ.appLE (ι ''ᵁ ⊤) ⊤ e =
      CommRingCat.ofHom φ ≫ (Scheme.ΓSpecIso (CommRingCat.of B')).inv := by
  subst hκ
  have h2 : (Spec.map (CommRingCat.ofHom φ) ≫ ι).appLE (ι ''ᵁ ⊤) ⊤ e =
      ι.appLE (ι ''ᵁ ⊤) ⊤ (by rw [Scheme.Hom.preimage_image_eq]) ≫ (Spec.map (CommRingCat.ofHom φ)).appLE ⊤ ⊤ le_top := by
    rw [Scheme.Hom.appLE_comp_appLE]
  have h3 : (ι.appIso ⊤).inv ≫ ι.appLE (ι ''ᵁ ⊤) ⊤ (by rw [Scheme.Hom.preimage_image_eq]) = 𝟙 _ := by
    rw [Scheme.Hom.appIso_inv_appLE]
    convert (Spec (CommRingCat.of B)).presheaf.map_id _
    rfl
  have h4 : (Spec.map (CommRingCat.ofHom φ)).appLE ⊤ ⊤ le_top = (Spec.map (CommRingCat.ofHom φ)).appTop :=
    Scheme.Hom.appLE_eq_app _
  rw [h2, ← Category.assoc (ι.appIso ⊤).inv, h3, Category.id_comp, h4, ← Scheme.ΓSpecIso_inv_naturality]

end ChartValueUnique

open ChartValueUnique in

theorem solution
    {R₀ : Type u} [CommRing R₀] {K : Type u} [Field K] [IsAlgClosed K] (toK : R₀ →+* K)
    {Y : Scheme.{u}} (g : Y ⟶ Spec (CommRingCat.of R₀))
    {B : Type u} [CommRing B] (ι : Spec (CommRingCat.of B) ⟶ Y) [IsOpenImmersion ι]
    {L : Type v} [Field L] [Algebra K L] (N : CurveModel K L)
    (h : N.C ⟶ pullback g (Spec.map (CommRingCat.ofHom toK))) [IsClosedImmersion h]
    (hh : h ≫ pullback.snd _ _ = N.toBase)

    (f : N.C ⟶ Y) (hf : h ≫ pullback.fst _ _ = f)
    [Nonempty (Scheme.Opens.toScheme (f ⁻¹ᵁ (ι ''ᵁ ⊤)))]
    (z : {q : Spec (CommRingCat.of K) ⟶ N.C // q ≫ N.toBase = 𝟙 _}) (β : B →+* K)
    (hz : z.1 ≫ f = Spec.map (CommRingCat.ofHom β) ≫ ι)
    (Q : Place K L)
    (hQ : ∀ b : B, N.ffEquiv.symm (N.C.germToFunctionField (f ⁻¹ᵁ (ι ''ᵁ ⊤))
        ((f.app (ι ''ᵁ ⊤)).hom ((ι.appIso ⊤).inv ((Scheme.ΓSpecIso (CommRingCat.of B)).inv b)))) -
      algebraMap K L (β b) ∈ Q.toValuationSubring.nonunits) :
    Q = N.pointEquivPlace z := by
  classical
  subst hf

  have hzf : z.1 ≫ (h ≫ pullback.fst _ _) = Spec.map (CommRingCat.ofHom β) ≫ ι := by
    simpa only using hz
  have hpt : z.1.base (IsLocalRing.closedPoint K) ∈ (h ≫ pullback.fst _ _) ⁻¹ᵁ (ι ''ᵁ ⊤) := by
    show (z.1 ≫ (h ≫ pullback.fst _ _)).base (IsLocalRing.closedPoint K) ∈ ι ''ᵁ ⊤
    rw [hzf, Scheme.Hom.image_top_eq_opensRange]
    exact ⟨_, rfl⟩
  let x : closedPoints N.C := pointEquivClosedPoint N.toBase z
  let φ : (N.C.presheaf.stalk (z.1.base (IsLocalRing.closedPoint K))) →+* L :=
    N.ffEquiv.symm.toRingHom.comp
      (algebraMap (N.C.presheaf.stalk (z.1.base (IsLocalRing.closedPoint K))) N.C.functionField)
  have hrange : φ.range = (N.placeOfPoint x).toValuationSubring.toSubring := N.range_stalk_eq x
  have hread : ∀ t : Γ(N.C, (h ≫ pullback.fst _ _) ⁻¹ᵁ (ι ''ᵁ ⊤)),
      N.ffEquiv.symm (N.C.germToFunctionField ((h ≫ pullback.fst _ _) ⁻¹ᵁ (ι ''ᵁ ⊤)) t) =
        φ ((N.C.presheaf.germ ((h ≫ pullback.fst _ _) ⁻¹ᵁ (ι ''ᵁ ⊤)) _ hpt).hom t) := by
    intro t
    show N.ffEquiv.symm _ = N.ffEquiv.symm ((N.C.presheaf.stalkSpecializes _).hom
      ((N.C.presheaf.germ ((h ≫ pullback.fst _ _) ⁻¹ᵁ (ι ''ᵁ ⊤)) _ hpt).hom t))
    rw [← CommRingCat.comp_apply, TopCat.Presheaf.germ_stalkSpecializes]

  letI algB : Algebra R₀ B := (Spec.preimage (ι ≫ g)).hom.toAlgebra
  letI algK : Algebra R₀ K := toK.toAlgebra
  have hιg : ι ≫ g = Spec.map (CommRingCat.ofHom (algebraMap R₀ B)) := by
    rw [RingHom.algebraMap_toAlgebra, CommRingCat.ofHom_hom, Spec.map_preimage]
  let κ' : Spec (CommRingCat.of (B ⊗[R₀] K)) ⟶ pullback g (Spec.map (CommRingCat.ofHom toK)) :=
    (pullbackSpecIso R₀ B K).inv ≫
      pullback.map (Spec.map (CommRingCat.ofHom (algebraMap R₀ B))) (Spec.map (CommRingCat.ofHom (algebraMap R₀ K)))
        g (Spec.map (CommRingCat.ofHom toK)) ι (𝟙 _) (𝟙 _)
        (by rw [Category.comp_id, hιg]) (by rw [Category.comp_id, Category.id_comp])
  have hκ'fst : κ' ≫ pullback.fst g (Spec.map (CommRingCat.ofHom toK)) =
      Spec.map (CommRingCat.ofHom (Algebra.TensorProduct.includeLeftRingHom : B →+* B ⊗[R₀] K)) ≫ ι := by
    simp only [κ', Category.assoc, pullback.lift_fst]
    rw [pullbackSpecIso_inv_fst_assoc]
  have hκ'b : κ' ≫ pullback.snd g (Spec.map (CommRingCat.ofHom toK)) = Spec.map (CommRingCat.ofHom
      ((Algebra.TensorProduct.includeRight : K →ₐ[R₀] B ⊗[R₀] K).toRingHom)) := by
    simp only [κ', Category.assoc, pullback.lift_snd, Category.comp_id]
    rw [pullbackSpecIso_inv_snd]
    rfl
  have hκ'range : Set.range κ'.base = (pullback.fst g (Spec.map (CommRingCat.ofHom toK))).base ⁻¹' Set.range ι.base := by
    have hsurj : Function.Surjective (pullbackSpecIso R₀ B K).inv.base := fun t =>
      ⟨(pullbackSpecIso R₀ B K).hom.base t, by
        rw [← Scheme.Hom.comp_apply, Iso.hom_inv_id]; rfl⟩
    simp only [κ', Scheme.Hom.comp_base, TopCat.hom_comp, ContinuousMap.coe_comp]
    rw [hsurj.range_comp, Scheme.Pullback.range_map]
    ext t
    simp
  have hκ'V : κ' ''ᵁ ⊤ = (pullback.fst g (Spec.map (CommRingCat.ofHom toK))) ⁻¹ᵁ (ι ''ᵁ ⊤) := by
    apply TopologicalSpace.Opens.ext
    rw [Scheme.Hom.image_top_eq_opensRange, Scheme.Hom.coe_opensRange, hκ'range]
    ext q
    show (pullback.fst g (Spec.map (CommRingCat.ofHom toK))).base q ∈ Set.range ι.base ↔ (pullback.fst g (Spec.map (CommRingCat.ofHom toK))).base q ∈ (ι ''ᵁ ⊤)
    rw [Scheme.Hom.image_top_eq_opensRange]
    rfl
  have hVaff : IsAffineOpen ((pullback.fst g (Spec.map (CommRingCat.ofHom toK))) ⁻¹ᵁ (ι ''ᵁ ⊤)) := by
    rw [← hκ'V, Scheme.Hom.image_top_eq_opensRange]
    exact isAffineOpen_opensRange κ'

  have hUaff : IsAffineOpen ((h ≫ pullback.fst _ _) ⁻¹ᵁ (ι ''ᵁ ⊤)) := hVaff.preimage h

  have hT : ∀ {U' : (pullback g (Spec.map (CommRingCat.ofHom toK))).Opens} (hU : κ' ''ᵁ ⊤ = U')
      (e' : (⊤ : (Spec (CommRingCat.of (B ⊗[R₀] K))).Opens) ≤ κ' ⁻¹ᵁ U') (s : Γ(pullback g (Spec.map (CommRingCat.ofHom toK)), U')),
      ((pullback g (Spec.map (CommRingCat.ofHom toK))).presheaf.map (eqToHom hU.symm).op).hom ((κ'.appIso ⊤).inv.hom ((κ'.appLE U' ⊤ e').hom s)) = s := by
    intro U' hU e' s
    subst hU
    have h0 : κ'.appLE (κ' ''ᵁ ⊤) ⊤ e' = (κ'.appIso ⊤).hom := (Scheme.Hom.appIso_hom' κ' ⊤).symm
    have h1 := congrArg (fun ψ => ψ.hom s) (κ'.appIso ⊤).hom_inv_id
    simp only [CommRingCat.hom_comp, RingHom.comp_apply, CommRingCat.hom_id] at h1
    rw [h0, h1]
    simp
  have hle : (⊤ : (Spec (CommRingCat.of (B ⊗[R₀] K))).Opens) ≤ κ' ⁻¹ᵁ ((pullback.fst g (Spec.map (CommRingCat.ofHom toK))) ⁻¹ᵁ (ι ''ᵁ ⊤)) := by
    rw [← hκ'V, Scheme.Hom.preimage_image_eq]
  let ΘP : B ⊗[R₀] K →+* Γ(pullback g (Spec.map (CommRingCat.ofHom toK)), (pullback.fst g (Spec.map (CommRingCat.ofHom toK))) ⁻¹ᵁ (ι ''ᵁ ⊤)) :=
    (((pullback g (Spec.map (CommRingCat.ofHom toK))).presheaf.map (eqToHom hκ'V.symm).op).hom.comp (κ'.appIso ⊤).inv.hom).comp
      (Scheme.ΓSpecIso (CommRingCat.of (B ⊗[R₀] K))).inv.hom
  have hΘPsurj : Function.Surjective ΘP := by
    intro s'
    refine ⟨(Scheme.ΓSpecIso (CommRingCat.of (B ⊗[R₀] K))).hom ((κ'.appLE ((pullback.fst g (Spec.map (CommRingCat.ofHom toK))) ⁻¹ᵁ (ι ''ᵁ ⊤)) ⊤ hle).hom s'), ?_⟩
    simp only [ΘP, RingHom.comp_apply]
    have h1 := congrArg (fun ψ => ψ.hom ((κ'.appLE ((pullback.fst g (Spec.map (CommRingCat.ofHom toK))) ⁻¹ᵁ (ι ''ᵁ ⊤)) ⊤ hle).hom s'))
      (Scheme.ΓSpecIso (CommRingCat.of (B ⊗[R₀] K))).hom_inv_id
    simp only [CommRingCat.hom_comp, RingHom.comp_apply, CommRingCat.hom_id, RingHom.id_apply] at h1
    rw [h1]
    exact hT hκ'V hle s'

  let Θ : B ⊗[R₀] K →+* Γ(N.C, (h ≫ pullback.fst _ _) ⁻¹ᵁ (ι ''ᵁ ⊤)) := (h.app ((pullback.fst g (Spec.map (CommRingCat.ofHom toK))) ⁻¹ᵁ (ι ''ᵁ ⊤))).hom.comp ΘP
  have hΘsurj : Function.Surjective Θ := by
    intro s
    obtain ⟨t, rfl⟩ := h.app_surjective ((pullback.fst g (Spec.map (CommRingCat.ofHom toK))) ⁻¹ᵁ (ι ''ᵁ ⊤)) hVaff s
    obtain ⟨w, rfl⟩ := hΘPsurj t
    exact ⟨w, rfl⟩

  have hΘPleft : ∀ b : B, ΘP (Algebra.TensorProduct.includeLeftRingHom b) =
      ((pullback.fst g (Spec.map (CommRingCat.ofHom toK))).app (ι ''ᵁ ⊤)).hom ((ι.appIso ⊤).inv ((Scheme.ΓSpecIso (CommRingCat.of B)).inv b)) := by
    intro b
    have hle' : (⊤ : (Spec (CommRingCat.of (B ⊗[R₀] K))).Opens) ≤ (κ' ≫ pullback.fst g (Spec.map (CommRingCat.ofHom toK))) ⁻¹ᵁ (ι ''ᵁ ⊤) := by
      rw [hκ'fst]
      rintro q -
      show _ ∈ ι ''ᵁ ⊤
      rw [Scheme.Hom.image_top_eq_opensRange]
      exact ⟨_, rfl⟩
    have H := appIso_inv_appLE_of_eq ι (Algebra.TensorProduct.includeLeftRingHom : B →+* B ⊗[R₀] K)
      (κ' ≫ pullback.fst g (Spec.map (CommRingCat.ofHom toK))) hκ'fst hle'
    rw [Scheme.Hom.comp_appLE] at H
    have H' := congrArg (fun ψ => ψ.hom b) H
    simp only [CommRingCat.hom_comp, RingHom.comp_apply, CommRingCat.hom_ofHom] at H'
    simp only [ΘP, RingHom.comp_apply]
    rw [← H']
    exact hT hκ'V _ _
  have hΘleft : ∀ b : B, Θ (Algebra.TensorProduct.includeLeftRingHom b) =
      ((h ≫ pullback.fst _ _).app (ι ''ᵁ ⊤)).hom ((ι.appIso ⊤).inv ((Scheme.ΓSpecIso (CommRingCat.of B)).inv b)) := by
    intro b
    show (h.app ((pullback.fst g (Spec.map (CommRingCat.ofHom toK))) ⁻¹ᵁ (ι ''ᵁ ⊤))).hom (ΘP _) = _
    rw [hΘPleft, Scheme.Hom.comp_app]
    rfl

  have hΘPright : ∀ c : K, ΘP ((Algebra.TensorProduct.includeRight : K →ₐ[R₀] B ⊗[R₀] K) c) =
      cst (pullback.snd g (Spec.map (CommRingCat.ofHom toK))) ((pullback.fst g (Spec.map (CommRingCat.ofHom toK))) ⁻¹ᵁ (ι ''ᵁ ⊤)) c := by
    intro c
    have key : ∀ {g₁ g₂ : Spec (CommRingCat.of (B ⊗[R₀] K)) ⟶ Spec (CommRingCat.of K)} (hg : g₁ = g₂)
        (e₁ : (⊤ : (Spec (CommRingCat.of (B ⊗[R₀] K))).Opens) ≤ g₁ ⁻¹ᵁ ⊤),
        g₁.appLE ⊤ ⊤ e₁ = g₂.appLE ⊤ ⊤ (hg ▸ e₁) := by
      intro g₁ g₂ hg e₁
      subst hg
      rfl
    have H : (κ'.appLE ((pullback.fst g (Spec.map (CommRingCat.ofHom toK))) ⁻¹ᵁ (ι ''ᵁ ⊤)) ⊤ hle).hom (cst (pullback.snd g (Spec.map (CommRingCat.ofHom toK))) ((pullback.fst g (Spec.map (CommRingCat.ofHom toK))) ⁻¹ᵁ (ι ''ᵁ ⊤)) c) =
        (Scheme.ΓSpecIso (CommRingCat.of (B ⊗[R₀] K))).inv
          ((Algebra.TensorProduct.includeRight : K →ₐ[R₀] B ⊗[R₀] K) c) := by
      simp only [cst]
      rw [← CommRingCat.comp_apply, Scheme.Hom.map_appLE]
      change (((pullback.snd g (Spec.map (CommRingCat.ofHom toK))).app ⊤ ≫ κ'.appLE ((pullback.snd g (Spec.map (CommRingCat.ofHom toK))) ⁻¹ᵁ ⊤) ⊤ _).hom _) = _
      rw [← Scheme.Hom.comp_appLE, key hκ'b]
      have h4 : ∀ ee, (Spec.map (CommRingCat.ofHom
          ((Algebra.TensorProduct.includeRight : K →ₐ[R₀] B ⊗[R₀] K).toRingHom))).appLE ⊤ ⊤ ee =
          (Spec.map (CommRingCat.ofHom
            ((Algebra.TensorProduct.includeRight : K →ₐ[R₀] B ⊗[R₀] K).toRingHom))).appTop :=
        fun ee => Scheme.Hom.appLE_eq_app _
      rw [h4]
      have h5 := congrArg (fun χ => χ.hom c) (Scheme.ΓSpecIso_inv_naturality (CommRingCat.ofHom
          ((Algebra.TensorProduct.includeRight : K →ₐ[R₀] B ⊗[R₀] K).toRingHom)))
      simp only [RingHom.comp_apply, CommRingCat.hom_ofHom] at h5
      exact h5.symm
    simp only [ΘP, RingHom.comp_apply]
    show _ = cst (pullback.snd g (Spec.map (CommRingCat.ofHom toK))) ((pullback.fst g (Spec.map (CommRingCat.ofHom toK))) ⁻¹ᵁ (ι ''ᵁ ⊤)) c
    rw [← hT hκ'V hle (cst (pullback.snd g (Spec.map (CommRingCat.ofHom toK))) ((pullback.fst g (Spec.map (CommRingCat.ofHom toK))) ⁻¹ᵁ (ι ''ᵁ ⊤)) c), H]

  have hcst : ∀ c : K, (h.app ((pullback.fst g (Spec.map (CommRingCat.ofHom toK))) ⁻¹ᵁ (ι ''ᵁ ⊤))).hom (cst (pullback.snd g (Spec.map (CommRingCat.ofHom toK))) ((pullback.fst g (Spec.map (CommRingCat.ofHom toK))) ⁻¹ᵁ (ι ''ᵁ ⊤)) c) =
      cst N.toBase ((h ≫ pullback.fst _ _) ⁻¹ᵁ (ι ''ᵁ ⊤)) c := by
    intro c
    rw [← hh]
    simp only [cst]
    have hn := congrArg (fun ψ => ψ.hom ((Scheme.Hom.appTop (pullback.snd g (Spec.map (CommRingCat.ofHom toK)))).hom
        ((Scheme.ΓSpecIso (CommRingCat.of K)).inv.hom c)))
      (h.naturality (homOfLE (le_top : (pullback.fst g (Spec.map (CommRingCat.ofHom toK))) ⁻¹ᵁ (ι ''ᵁ ⊤) ≤ ⊤)).op)
    simp only [CommRingCat.hom_comp, RingHom.comp_apply] at hn
    rw [hn]
    rfl
  have hΘright : ∀ c : K, Θ ((Algebra.TensorProduct.includeRight : K →ₐ[R₀] B ⊗[R₀] K) c) =
      cst N.toBase ((h ≫ pullback.fst _ _) ⁻¹ᵁ (ι ''ᵁ ⊤)) c := by
    intro c
    show (h.app ((pullback.fst g (Spec.map (CommRingCat.ofHom toK))) ⁻¹ᵁ (ι ''ᵁ ⊤))).hom (ΘP _) = _
    rw [hΘPright, hcst]

  let rd : Γ(N.C, ((h ≫ pullback.fst _ _) ⁻¹ᵁ (ι ''ᵁ ⊤))) →+* L :=
    N.ffEquiv.symm.toRingHom.comp (N.C.germToFunctionField ((h ≫ pullback.fst _ _) ⁻¹ᵁ (ι ''ᵁ ⊤))).hom
  have hrd : ∀ t, rd t = N.ffEquiv.symm (N.C.germToFunctionField ((h ≫ pullback.fst _ _) ⁻¹ᵁ (ι ''ᵁ ⊤)) t) := fun t => rfl
  let vl : Γ(N.C, ((h ≫ pullback.fst _ _) ⁻¹ᵁ (ι ''ᵁ ⊤))) →+* K := ev z.1 ((h ≫ pullback.fst _ _) ⁻¹ᵁ (ι ''ᵁ ⊤)) hpt
  have good_mem : ∀ t, rd t - algebraMap K L (vl t) ∈ Q.toValuationSubring.nonunits → rd t ∈ Q.toValuationSubring := by
    intro t ht
    have := add_mem (mem_of_mem_nonunits _ ht) (Q.algebraMap_mem' (vl t))
    simpa using this
  have good_add : ∀ t₁ t₂, rd t₁ - algebraMap K L (vl t₁) ∈ Q.toValuationSubring.nonunits →
      rd t₂ - algebraMap K L (vl t₂) ∈ Q.toValuationSubring.nonunits →
      rd (t₁ + t₂) - algebraMap K L (vl (t₁ + t₂)) ∈ Q.toValuationSubring.nonunits := by
    intro t₁ t₂ h₁ h₂
    have : rd (t₁ + t₂) - algebraMap K L (vl (t₁ + t₂)) =
        (rd t₁ - algebraMap K L (vl t₁)) + (rd t₂ - algebraMap K L (vl t₂)) := by
      simp only [map_add]; ring
    rw [this]
    exact add_mem_nonunits _ h₁ h₂
  have good_mul : ∀ t₁ t₂, rd t₁ - algebraMap K L (vl t₁) ∈ Q.toValuationSubring.nonunits →
      rd t₂ - algebraMap K L (vl t₂) ∈ Q.toValuationSubring.nonunits →
      rd (t₁ * t₂) - algebraMap K L (vl (t₁ * t₂)) ∈ Q.toValuationSubring.nonunits := by
    intro t₁ t₂ h₁ h₂
    have : rd (t₁ * t₂) - algebraMap K L (vl (t₁ * t₂)) =
        rd t₁ * (rd t₂ - algebraMap K L (vl t₂)) + algebraMap K L (vl t₂) * (rd t₁ - algebraMap K L (vl t₁)) := by
      simp only [map_mul]; ring
    rw [this]
    exact add_mem_nonunits _ (mul_mem_nonunits_of_mem _ (good_mem t₁ h₁) h₂)
      (mul_mem_nonunits_of_mem _ (Q.algebraMap_mem' _) h₁)
  have good_left : ∀ b : B, rd (Θ (Algebra.TensorProduct.includeLeftRingHom b)) -
      algebraMap K L (vl (Θ (Algebra.TensorProduct.includeLeftRingHom b))) ∈ Q.toValuationSubring.nonunits := by
    intro b
    rw [hΘleft, hrd]
    show _ - algebraMap K L (ev z.1 ((h ≫ pullback.fst _ _) ⁻¹ᵁ (ι ''ᵁ ⊤)) hpt _) ∈ _
    rw [ev_chart (h ≫ pullback.fst _ _) ι z.1 β hzf hpt b]
    exact hQ b
  have good_right : ∀ c : K, rd (Θ ((Algebra.TensorProduct.includeRight : K →ₐ[R₀] B ⊗[R₀] K) c)) -
      algebraMap K L (vl (Θ ((Algebra.TensorProduct.includeRight : K →ₐ[R₀] B ⊗[R₀] K) c))) ∈
        Q.toValuationSubring.nonunits := by
    intro c
    rw [hΘright, hrd, ffEquiv_symm_germToFunctionField_cst]
    show _ - algebraMap K L (ev z.1 ((h ≫ pullback.fst _ _) ⁻¹ᵁ (ι ''ᵁ ⊤)) hpt _) ∈ _
    rw [ev_cst N.toBase z.1 z.2 _ hpt, sub_self]
    exact zero_mem_nonunits _
  have good_all : ∀ t : Γ(N.C, ((h ≫ pullback.fst _ _) ⁻¹ᵁ (ι ''ᵁ ⊤))), rd t - algebraMap K L (vl t) ∈ Q.toValuationSubring.nonunits := by
    intro t
    obtain ⟨w, rfl⟩ := hΘsurj t
    induction w using TensorProduct.induction_on with
    | zero =>
      rw [map_zero, map_zero, map_zero, map_zero, sub_zero]
      exact zero_mem_nonunits _
    | tmul b c =>
      have : b ⊗ₜ[R₀] c = Algebra.TensorProduct.includeLeftRingHom b *
          (Algebra.TensorProduct.includeRight : K →ₐ[R₀] B ⊗[R₀] K) c := by
        simp [Algebra.TensorProduct.includeRight_apply,
          Algebra.TensorProduct.tmul_mul_tmul]
      rw [this, map_mul]
      exact good_mul _ _ (good_left b) (good_right c)
    | add w₁ w₂ h₁ h₂ =>
      rw [map_add]
      exact good_add _ _ h₁ h₂

  let xU : ↥((h ≫ pullback.fst _ _) ⁻¹ᵁ (ι ''ᵁ ⊤)) := ⟨_, hpt⟩
  letI := TopCat.Presheaf.algebra_section_stalk N.C.presheaf xU
  haveI := hUaff.isLocalization_stalk xU
  have hφmem : ∀ m : N.C.presheaf.stalk (xU : N.C), φ m ∈ Q.toValuationSubring := by
    intro m
    obtain ⟨⟨s', t'⟩, hst⟩ := IsLocalization.surj (hUaff.primeIdealOf xU).asIdeal.primeCompl m
    have hunit : IsUnit ((N.C.presheaf.germ ((h ≫ pullback.fst _ _) ⁻¹ᵁ (ι ''ᵁ ⊤)) _ hpt).hom (t' : Γ(N.C, ((h ≫ pullback.fst _ _) ⁻¹ᵁ (ι ''ᵁ ⊤))))) := by
      have := IsLocalization.map_units (N.C.presheaf.stalk (xU : N.C)) t'
      simp [TopCat.Presheaf.stalk_open_algebraMap] at this
      exact this
    have hvl : vl t' ≠ 0 := by
      have hu := hunit.map (Scheme.stalkClosedPointTo z.1).hom
      rw [← ev_eq_stalkClosedPointTo] at hu
      exact hu.ne_zero

    have hval_c : Q.toValuationSubring.valuation (algebraMap K L (vl t')) = 1 := by
      apply le_antisymm ((Q.toValuationSubring.valuation_le_one_iff _).mpr (Q.algebraMap_mem' _))
      have h' := (Q.toValuationSubring.valuation_le_one_iff _).mpr (Q.algebraMap_mem' (vl t')⁻¹)
      rw [map_inv₀, map_inv₀, inv_le_one₀ (zero_lt_iff.mpr ((map_ne_zero _).mpr
        ((map_ne_zero _).mpr hvl)))] at h'
      exact h'
    have hval_t : Q.toValuationSubring.valuation (rd t') = 1 := by
      have := valuation_eq_one_of_add (good_all t') hval_c
      simpa using this
    have hst' := congrArg φ hst
    simp only [map_mul] at hst'

    have hφgerm : ∀ u : Γ(N.C, ((h ≫ pullback.fst _ _) ⁻¹ᵁ (ι ''ᵁ ⊤))), φ ((N.C.presheaf.germ ((h ≫ pullback.fst _ _) ⁻¹ᵁ (ι ''ᵁ ⊤)) _ hpt).hom u) = rd u := by
      intro u
      rw [hrd, hread]
    erw [hφgerm, hφgerm] at hst'
    have hne : rd t' ≠ 0 := by
      intro h0
      rw [h0, map_zero] at hval_t
      exact zero_ne_one hval_t
    have hm : φ m = rd s' * (rd t')⁻¹ := by
      rw [← hst', mul_assoc, mul_inv_cancel₀ hne, mul_one]
    rw [hm]
    exact mul_mem (good_mem s' (good_all s')) (inv_mem_of_valuation_eq_one hval_t)

  rw [CurveModel.pointEquivPlace_apply]
  refine (place_eq_of_le (N.placeOfPoint x) Q ?_).symm
  intro w hw
  have hw' : w ∈ φ.range := by
    rw [hrange]
    exact hw
  obtain ⟨m, rfl⟩ := hw'
  exact hφmem m
