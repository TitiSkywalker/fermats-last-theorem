module
import Batteries.Data.NameSet
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.AddConstMap.Equiv
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.BoolRing
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.FGModuleCat.EssentiallySmall
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.HopfAlgCat.Basic
import Mathlib.Algebra.Category.ModuleCat.ExteriorPower
import Mathlib.Algebra.Category.ModuleCat.Presheaf.ColimitFunctor
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Field.Shrink
import Mathlib.Algebra.Field.ULift
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.Homology.DerivedCategory.Ext.Linear
import Mathlib.Algebra.Homology.LocalCohomology
import Mathlib.Algebra.Homology.ShortComplex.Linear
import Mathlib.Algebra.Homology.SpectralObject.Basic
import Mathlib.Algebra.Homology.SpectralSequence.Basic
import Mathlib.Algebra.Lie.Free
import Mathlib.Algebra.Lie.SemiDirect
import Mathlib.Algebra.Lie.Weights.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Subalgebra
import Mathlib.Algebra.Module.GradedModule
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.Order.UpperLower
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Quaternion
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
import Mathlib.AlgebraicGeometry.RelativeGluing
import Mathlib.AlgebraicGeometry.Sites.AffineEtale
import Mathlib.AlgebraicGeometry.Sites.Proetale
import Mathlib.AlgebraicTopology.EilenbergSteenrod
import Mathlib.AlgebraicTopology.Quasicategory.TwoTruncated
import Mathlib.AlgebraicTopology.SimplexCategory.GeneratorsRelations.Basic
import Mathlib.AlgebraicTopology.SimplexCategory.SemiSimplexCategory
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.AlgebraicTopology.SimplicialNerve
import Mathlib.AlgebraicTopology.SimplicialObject.Split
import Mathlib.AlgebraicTopology.SimplicialSet.HomotopyCat
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.CStarAlgebra.lpSpace
import Mathlib.Analysis.Convex.Body
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.l2Space
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Affine.ContinuousAffineMap
import Mathlib.Analysis.Normed.Algebra.TrivSqZeroExt
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Normed.Module.MStructure
import Mathlib.Analysis.Normed.Module.PiTensorProduct.ProjectiveSeminorm
import Mathlib.Analysis.Normed.Module.Shrink
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Pseudoelements
import Mathlib.CategoryTheory.Action
import Mathlib.CategoryTheory.Action.Continuous
import Mathlib.CategoryTheory.Bicategory.CatEnriched
import Mathlib.CategoryTheory.Bicategory.End
import Mathlib.CategoryTheory.Bicategory.Free
import Mathlib.CategoryTheory.Bicategory.Grothendieck
import Mathlib.CategoryTheory.Bicategory.InducedBicategory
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
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.FiberedCategory.HasFibers
import Mathlib.CategoryTheory.Galois.Prorepresentability
import Mathlib.CategoryTheory.Groupoid.FreeGroupoid
import Mathlib.CategoryTheory.Groupoid.Subgroupoid
import Mathlib.CategoryTheory.Join.Basic
import Mathlib.CategoryTheory.Limits.FormalCoproducts.Basic
import Mathlib.CategoryTheory.Limits.Indization.Category
import Mathlib.CategoryTheory.Limits.Shapes.Pullback.Categorical.Basic
import Mathlib.CategoryTheory.Limits.Shapes.Reflexive
import Mathlib.CategoryTheory.Localization.Monoidal.Basic
import Mathlib.CategoryTheory.Localization.Resolution
import Mathlib.CategoryTheory.Monoidal.Bimod
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.CommComon_
import Mathlib.CategoryTheory.Monoidal.DayConvolution.DayFunctor
import Mathlib.CategoryTheory.Monoidal.Free.Basic
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Mod
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.FreydCategory.RightFreyd
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.CategoryTheory.Presentable.ColimitPresentation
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
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.Quiver.Subquiver
import Mathlib.Combinatorics.SimpleGraph.Finsubgraph
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Combinatorics.Young.SemistandardTableau
import Mathlib.Computability.EpsilonNFA
import Mathlib.Computability.Reduce
import Mathlib.Computability.RegularExpressions
import Mathlib.Data.BitVec
import Mathlib.Data.DFinsupp.Multiset
import Mathlib.Data.FP.Basic
import Mathlib.Data.Finmap
import Mathlib.Data.Finsupp.Pointwise
import Mathlib.Data.Holor
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.PEquiv
import Mathlib.Data.PNat.Factors
import Mathlib.Data.Set.FiniteExhaustion
import Mathlib.Data.WSeq.Basic
import Mathlib.Dynamics.Circle.RotationNumber.TranslationNumber
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.Minpoly.ConjRootClass
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Convex.ConvexSpace.AffineMap
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.Algebra.LeftInvariantDerivation
import Mathlib.Geometry.Manifold.Instances.Real
import Mathlib.Geometry.Manifold.PartitionOfUnity
import Mathlib.GroupTheory.DivisibleHull
import Mathlib.GroupTheory.GroupExtension.Defs
import Mathlib.GroupTheory.Perm.Centralizer
import Mathlib.GroupTheory.PushoutI
import Mathlib.GroupTheory.RegularWreathProduct
import Mathlib.InformationTheory.Hamming
import Mathlib.Lean.Thunk
import Mathlib.LinearAlgebra.BilinearForm.Isometry
import Mathlib.LinearAlgebra.FreeModule.ModN
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.QuadraticForm.QuadraticModuleCat
import Mathlib.LinearAlgebra.RootSystem.RootPairingCat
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
public import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.Basic
import Mathlib.NumberTheory.NumberField.Completion.InfinitePlace
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.Padics.Measure.Basic
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Booleanisation
import Mathlib.Order.Category.CompleteLat
import Mathlib.Order.Category.FinBoolAlg
import Mathlib.Order.Category.OmegaCompletePartialOrder
import Mathlib.Order.Category.PartOrdEmb
public import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.CompleteSublattice
import Mathlib.Order.Filter.FilterProduct
import Mathlib.Order.Heyting.Regular
import Mathlib.Order.Nucleus
import Mathlib.Order.Shrink
import Mathlib.Order.SuccPred.Tree
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Category.SFinKer
import Mathlib.Probability.ProbabilityMassFunction.Basic
import Mathlib.Probability.Process.Filtration
import Mathlib.RepresentationTheory.Coinvariants
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.GroupLike
import Mathlib.RingTheory.DedekindDomain.FiniteAdeleRing
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.HomogeneousLocalization
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPolynomial
import Mathlib.RingTheory.MvPolynomial.IrreducibleQuadratic
import Mathlib.RingTheory.Perfection
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.Isocrystal
import Mathlib.SetTheory.Lists
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.SetTheory.ZFC.Class
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Basic
import Mathlib.Tactic.Linarith.NNRealPreprocessor
public import Mathlib.Tactic.Monotonicity.Lemmas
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
import Mathlib.Topology.Algebra.PontryaginDual
import Mathlib.Topology.Category.Born
import Mathlib.Topology.Category.CompactlyGenerated
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Category.FinTopCat
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib.Topology.Category.Locale
import Mathlib.Topology.Category.Sequential
import Mathlib.Topology.Category.UniformSpace
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.Convenient.Category
import Mathlib.Topology.Hom.Open
import Mathlib.Topology.Homotopy.HomotopyGroup
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.MetricSpace.BundledFun
import Mathlib.Topology.Order.Category.AlexDisc
import Mathlib.Topology.Order.Hom.Esakia
import Mathlib.Topology.Sets.Order
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.Date.Unit.Week
import Std.Time.Date.Unit.Year
import Batteries.Control.Nondet.Basic
import Lean.Meta.Tactic.Rewrite
import Mathlib.Algebra.AddConstMap.Basic
import Mathlib.Algebra.Category.BialgCat.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.AB
import Mathlib.Algebra.Category.ModuleCat.FilteredColimits
import Mathlib.Algebra.Category.ModuleCat.Localization
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Quasicoherent
import Mathlib.Algebra.CharP.Pi
import Mathlib.Algebra.CharP.Subring
import Mathlib.Algebra.FreeNonUnitalNonAssocAlgebra
import Mathlib.Algebra.Group.Action.Pointwise.Set.Finite
import Mathlib.Algebra.Group.Submonoid.Finsupp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.DerivedCategory.Ext.Basic
import Mathlib.Algebra.Homology.DerivedCategory.Linear
import Mathlib.Algebra.Homology.SpectralSequence.ComplexShape
import Mathlib.Algebra.Jordan.Basic
import Mathlib.Algebra.Lie.Derivation.Basic
import Mathlib.Algebra.Lie.Engel
import Mathlib.Algebra.Lie.Extension
import Mathlib.Algebra.Lie.UniversalEnveloping
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.Module.LocalizedModule.Away
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Module.Archimedean
import Mathlib.Algebra.Order.Monoid.PNat
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.Divisibility.Lemmas
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Star.LinearMap
import Mathlib.Algebra.Star.NonUnitalSubsemiring
import Mathlib.AlgebraicGeometry.Cover.Directed
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.EllipticCurve.Jacobian.Formula
import Mathlib.AlgebraicGeometry.EllipticCurve.Projective.Formula
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicGeometry.Morphisms.FlatRank
import Mathlib.AlgebraicGeometry.Morphisms.UniversallyInjective
import Mathlib.AlgebraicGeometry.Morphisms.WeaklyEtale
import Mathlib.AlgebraicGeometry.Sites.Affine
import Mathlib.AlgebraicGeometry.Sites.Etale
import Mathlib.AlgebraicGeometry.Sites.Fpqc
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup
import Mathlib.AlgebraicTopology.SimplicialCategory.Basic
import Mathlib.AlgebraicTopology.SimplicialSet.Coskeletal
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
import Mathlib.Analysis.Normed.Module.TransferInstance
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.GrothendieckAxioms.Sheaf
import Mathlib.CategoryTheory.Bicategory.NaturalTransformation.Pseudo
import Mathlib.CategoryTheory.Category.Cat.Terminal
import Mathlib.CategoryTheory.Category.ReflQuiv
import Mathlib.CategoryTheory.Comma.CatCommSq
import Mathlib.CategoryTheory.Comma.Over.StrictInitial
import Mathlib.CategoryTheory.ComposableArrows.One
import Mathlib.CategoryTheory.ComposableArrows.Two
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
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
import Mathlib.CategoryTheory.Monoidal.Limits.Colimits
import Mathlib.CategoryTheory.MorphismProperty.CommaSites
import Mathlib.CategoryTheory.Preadditive.FreydCategory.Homotopy
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.CategoryTheory.Presentable.Finite
import Mathlib.CategoryTheory.Shift.Adjunction
import Mathlib.CategoryTheory.Sites.Descent.DescentData
import Mathlib.CategoryTheory.Sites.Subcanonical
import Mathlib.CategoryTheory.Sites.SubcanonicalOver
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.Hall.Basic
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.Young.YoungDiagram
import Mathlib.Computability.Halting
import Mathlib.Computability.NFA
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.List.AList
import Mathlib.Data.List.ReduceOption
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Ordering.Lemmas
import Mathlib.Data.Ordmap.Invariants
import Mathlib.Data.Semiquot
import Mathlib.Data.TwoPointing
import Mathlib.Data.Vector3
import Mathlib.Geometry.Convex.ConvexSpace.Defs
import Mathlib.Geometry.Euclidean.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.BumpFunction
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.IsManifold.InteriorBoundary
import Mathlib.Geometry.Manifold.VectorBundle.ContMDiffSection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Coprod.Basic
import Mathlib.GroupTheory.CoprodI
import Mathlib.GroupTheory.DoubleCoset
import Mathlib.GroupTheory.EckmannHilton
import Mathlib.GroupTheory.NoncommCoprod
import Mathlib.GroupTheory.Perm.Cycle.PossibleTypes
import Mathlib.GroupTheory.Perm.DomMulAct
import Mathlib.GroupTheory.SemidirectProduct
import Mathlib.LinearAlgebra.Eigenspace.Pi
import Mathlib.LinearAlgebra.ExteriorPower.Basic
import Mathlib.LinearAlgebra.Projectivization.Constructions
import Mathlib.LinearAlgebra.RootSystem.Hom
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
import Mathlib.NumberTheory.NumberField.InfinitePlace.Ramification
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.PellMatiyasevic
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Category.BoolAlg
import Mathlib.Order.Category.FinBddDistLat
import Mathlib.Order.Interval.Basic
import Mathlib.Order.SemiconjSup
import Mathlib.Order.Types.Defs
import Mathlib.Order.UpperLower.Relative
import Mathlib.Probability.Kernel.Composition.KernelLemmas
import Mathlib.Probability.Kernel.Deterministic
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Coalgebra.GroupLike
import Mathlib.RingTheory.DividedPowers.DPMorphism
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.FreeCommRing
import Mathlib.RingTheory.GradedAlgebra.AlgHom
import Mathlib.RingTheory.GradedAlgebra.FiniteType
import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.RingTheory.HopfAlgebra.Convolution
import Mathlib.RingTheory.HopfAlgebra.TensorProduct
import Mathlib.RingTheory.PowerSeries.Substitution
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.TensorProduct.DirectLimitFG
import Mathlib.RingTheory.WittVector.FrobeniusFractionField
import Mathlib.SetTheory.Ordinal.Principal
import Mathlib.SetTheory.ZFC.Ordinal
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Basis
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.Polynomial.Core
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Group.CompactOpen
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.Order.Support
import Mathlib.Topology.Algebra.RestrictedProduct.TopologicalSpace
import Mathlib.Topology.Algebra.RestrictedProduct.Units
import Mathlib.Topology.Category.CompHaus.Frm
import Mathlib.Topology.Category.Profinite.AsLimit
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.Category.TopPair
import Mathlib.Topology.ClopenBox
import Mathlib.Topology.Compactness.CompactlyGeneratedSpace
import Mathlib.Topology.Convenient.ContinuousMapGeneratedBy
import Mathlib.Topology.Instances.TrivSqZeroExt
import Mathlib.Topology.MetricSpace.Cover
import Mathlib.Topology.MetricSpace.PartitionOfUnity
import Mathlib.Topology.Order.Hom.Basic
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.Specialization
import Mathlib.Topology.UniformSpace.ProdApproximation
import Std.Data.ExtHashMap.Basic
import Std.Data.ExtTreeMap.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Http.Data.Headers.Basic
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Std.Time.Date.Unit.Month
public import Definitions.Def_AlgebraicCurve_RelCartier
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
import Lean.Elab.Tactic.Do.LetElim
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
import Lean.Util.Profiler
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
import Definitions.Def_AlgebraicGeometry_IdealSheafHom
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_Scheme_IdealSheafData_exists_isInvertible_ideal_eq_span_of_locallyPrincipalDatum

set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry

namespace LocPrinc

open TopologicalSpace

variable {X : Scheme.{u}} {ι : Type u} (U : ι → X.affineOpens) (g : ∀ i, Γ(X, U i))

noncomputable abbrev res {V W : X.Opens} (h : V ≤ W) : Γ(X, W) →+* Γ(X, V) := (X.presheaf.map (homOfLE h).op).hom

omit U g in
theorem res_res {V W Y : X.Opens} (h : V ≤ W) (h' : W ≤ Y) (s : Γ(X, Y)) : res h (res h' s) = res (h.trans h') s := by
  change (X.presheaf.map (homOfLE h').op ≫ X.presheaf.map (homOfLE h).op) s = _
  rw [← X.presheaf.map_comp]
  rfl

omit U g in
theorem res_self {V : X.Opens} (s : Γ(X, V)) : res (le_refl V) s = s := by
  change (X.presheaf.map (homOfLE (le_refl V)).op) s = s
  have : (homOfLE (le_refl V)).op = 𝟙 _ := rfl
  rw [this, X.presheaf.map_id]
  rfl

theorem res_mem_span {V W : X.Opens} (h : V ≤ W) {Y : X.Opens} (hW : W ≤ Y) (t : Γ(X, Y)) (s : Γ(X, W))
    (hs : s ∈ Ideal.span {res hW t}) : res h s ∈ Ideal.span {res (h.trans hW) t} := by
  rw [Ideal.mem_span_singleton'] at hs ⊢
  obtain ⟨a, rfl⟩ := hs
  exact ⟨res h a, by rw [map_mul, res_res]⟩

def LocMem (W : X.Opens) (s : Γ(X, W)) (x : X) : Prop :=
  ∃ (V : X.affineOpens) (i : ι) (_ : x ∈ (V : X.Opens)) (hVW : (V : X.Opens) ≤ W) (hVU : (V : X.Opens) ≤ U i),
    res hVW s ∈ Ideal.span {res hVU (g i)}

variable (hU : ⨆ i, (U i : X.Opens) = ⊤)
  (hg : ∀ (i : ι) (W : X.affineOpens) (h : (W : X.Opens) ≤ U i), res h (g i) ∈ nonZeroDivisors Γ(X, W))
  (hcomp : ∀ (i j : ι) (W : X.affineOpens) (hi : (W : X.Opens) ≤ U i) (hj : (W : X.Opens) ≤ U j),
    Ideal.span {res hi (g i)} = Ideal.span {res hj (g j)})

include hU in
omit g in

theorem exists_affine_nhd (W : X.Opens) (x : X) (hx : x ∈ W) :
    ∃ (V : X.affineOpens) (i : ι), x ∈ (V : X.Opens) ∧ (V : X.Opens) ≤ W ∧ (V : X.Opens) ≤ U i := by
  have hx' : x ∈ (⨆ i, (U i : X.Opens)) := by rw [hU]; trivial
  obtain ⟨i, hi⟩ := Opens.mem_iSup.mp hx'
  obtain ⟨_, ⟨V, hV, rfl⟩, hxV, hVle⟩ := X.isBasis_affineOpens.exists_subset_of_mem_open (show x ∈ W ⊓ (U i : X.Opens) from ⟨hx, hi⟩) (W ⊓ U i).2
  exact ⟨⟨V, hV⟩, i, hxV, fun y hy => (hVle hy).1, fun y hy => (hVle hy).2⟩

include hcomp in

theorem LocMem.restrict {W : X.Opens} {s : Γ(X, W)} {x : X} (h : LocMem U g W s x)
    (V' : X.affineOpens) (j : ι) (hxV' : x ∈ (V' : X.Opens)) (hV'W : (V' : X.Opens) ≤ W) (hV'U : (V' : X.Opens) ≤ U j)
    (hsmall : ∀ (V : X.affineOpens), x ∈ (V : X.Opens) → ∃ (V'' : X.affineOpens), x ∈ (V'' : X.Opens) ∧ (V'' : X.Opens) ≤ V ∧ (V'' : X.Opens) ≤ V') :
    ∃ (V'' : X.affineOpens) (_ : x ∈ (V'' : X.Opens)) (hle : (V'' : X.Opens) ≤ V'),
      res (hle.trans hV'W) s ∈ Ideal.span {res (hle.trans hV'U) (g j)} := by
  obtain ⟨V, i, hxV, hVW, hVU, hmem⟩ := h
  obtain ⟨V'', hxV'', h1, h2⟩ := hsmall V hxV
  refine ⟨V'', hxV'', h2, ?_⟩
  have hmem' := res_mem_span h1 hVU (g i) _ hmem
  rw [res_res] at hmem'
  rw [← hcomp i j V'' (h1.trans hVU) (h2.trans hV'U)]
  exact hmem'

include hg in

theorem mul_res_g_injective (i : ι) (O : X.Opens) (hO : O ≤ U i) (c₁ c₂ : Γ(X, O))
    (h : c₁ * res hO (g i) = c₂ * res hO (g i)) : c₁ = c₂ := by

  let J := {V : X.affineOpens // (V : X.Opens) ≤ O}
  have hcov : O ≤ ⨆ j : J, (j.1 : X.Opens) := by
    intro x hx
    obtain ⟨_, ⟨V, hV, rfl⟩, hxV, hVO⟩ := X.isBasis_affineOpens.exists_subset_of_mem_open hx O.2
    exact Opens.mem_iSup.mpr ⟨⟨⟨V, hV⟩, hVO⟩, hxV⟩
  apply X.sheaf.eq_of_locally_eq' (fun j : J => (j.1 : X.Opens)) O (fun j => homOfLE j.2) hcov
  intro j
  change res j.2 c₁ = res j.2 c₂
  have hj := congrArg (res j.2) h
  rw [map_mul, map_mul, res_res] at hj
  have hnzd := hg i j.1 (j.2.trans hO)
  exact (mul_cancel_right_mem_nonZeroDivisors hnzd).mp hj

include hg hcomp in

theorem mem_span_of_locMem (W₀ : X.Opens) (s : Γ(X, W₀)) (i : ι) (V : X.affineOpens)
    (hVW : (V : X.Opens) ≤ W₀) (hVU : (V : X.Opens) ≤ U i)
    (hloc : ∀ x ∈ (V : X.Opens), LocMem U g W₀ s x) :
    res hVW s ∈ Ideal.span {res hVU (g i)} := by
  classical

  let J := {V' : X.affineOpens // ∃ (h : (V' : X.Opens) ≤ V), res (h.trans hVW) s ∈ Ideal.span {res (h.trans hVU) (g i)}}
  have hJle : ∀ j : J, (j.1 : X.Opens) ≤ V := fun j => j.2.1
  have hcov : (V : X.Opens) ≤ ⨆ j : J, (j.1 : X.Opens) := by
    intro x hx
    obtain ⟨V'', hxV'', hle, hmem⟩ := (hloc x hx).restrict U g hcomp V i hx hVW hVU (fun V₁ hx₁ => by
      obtain ⟨_, ⟨V₂, hV₂, rfl⟩, hxV₂, hle⟩ := X.isBasis_affineOpens.exists_subset_of_mem_open (show x ∈ (V₁ : X.Opens) ⊓ V from ⟨hx₁, hx⟩) ((V₁ : X.Opens) ⊓ V).2
      exact ⟨⟨V₂, hV₂⟩, hxV₂, fun y hy => (hle hy).1, fun y hy => (hle hy).2⟩)
    exact Opens.mem_iSup.mpr ⟨⟨V'', hle, hmem⟩, hxV''⟩

  have hq : ∀ j : J, ∃ c : Γ(X, j.1), c * res ((hJle j).trans hVU) (g i) = res ((hJle j).trans hVW) s := by
    intro j
    obtain ⟨h, hmem⟩ := j.2
    rw [Ideal.mem_span_singleton'] at hmem
    exact hmem
  choose c hc using hq
  have hcompat : TopCat.Presheaf.IsCompatible X.presheaf (fun j : J => (j.1 : X.Opens)) c := by
    intro j k
    apply mul_res_g_injective U g hg i ((j.1 : X.Opens) ⊓ k.1) (inf_le_left.trans ((hJle j).trans hVU))
    have ej := congrArg (res (inf_le_left : (j.1 : X.Opens) ⊓ k.1 ≤ j.1)) (hc j)
    have ek := congrArg (res (inf_le_right : (j.1 : X.Opens) ⊓ k.1 ≤ k.1)) (hc k)
    rw [map_mul, res_res, res_res] at ej ek
    exact ej.trans ek.symm
  obtain ⟨cV', hcV', -⟩ := X.sheaf.existsUnique_gluing' (fun j : J => (j.1 : X.Opens)) V (fun j => homOfLE (hJle j)) hcov c hcompat
  let cV : Γ(X, (V : X.Opens)) := cV'
  have hcV : ∀ j, res (hJle j) cV = c j := hcV'
  rw [Ideal.mem_span_singleton']
  refine ⟨cV, ?_⟩
  apply X.sheaf.eq_of_locally_eq' (fun j : J => (j.1 : X.Opens)) V (fun j => homOfLE (hJle j)) hcov
  intro j
  change res (hJle j) (cV * res hVU (g i)) = res (hJle j) (res hVW s)
  rw [map_mul, res_res, res_res]
  rw [hcV j]
  exact hc j

omit g in

theorem exists_affine_le_inf (V₁ V₂ : X.affineOpens) (x : X) (h₁ : x ∈ (V₁ : X.Opens)) (h₂ : x ∈ (V₂ : X.Opens)) :
    ∃ (V : X.affineOpens), x ∈ (V : X.Opens) ∧ (V : X.Opens) ≤ V₁ ∧ (V : X.Opens) ≤ V₂ := by
  obtain ⟨_, ⟨V, hV, rfl⟩, hxV, hle⟩ := X.isBasis_affineOpens.exists_subset_of_mem_open
    (show x ∈ (V₁ : X.Opens) ⊓ V₂ from ⟨h₁, h₂⟩) ((V₁ : X.Opens) ⊓ V₂).2
  exact ⟨⟨V, hV⟩, hxV, fun y hy => (hle hy).1, fun y hy => (hle hy).2⟩

def glueIdeal (W : X.Opens) : Ideal Γ(X, W) where
  carrier := {s | ∀ x ∈ W, LocMem U g W s x}
  zero_mem' := by
    intro x hx
    obtain ⟨V, i, hxV, hVW, hVU⟩ := exists_affine_nhd U hU W x hx
    exact ⟨V, i, hxV, hVW, hVU, by rw [map_zero]; exact zero_mem _⟩
  add_mem' := by
    intro a b ha hb x hx
    obtain ⟨V, i, hxV, hVW, hVU, hmem⟩ := ha x hx
    obtain ⟨V'', hxV'', hle, hmemb⟩ := (hb x hx).restrict U g hcomp V i hxV hVW hVU
      (fun V₁ hx₁ => exists_affine_le_inf V₁ V x hx₁ hxV)
    refine ⟨V'', i, hxV'', hle.trans hVW, hle.trans hVU, ?_⟩
    rw [map_add]
    refine add_mem ?_ hmemb
    have := res_mem_span hle hVU (g i) _ hmem
    rwa [res_res] at this
  smul_mem' := by
    intro c s hs x hx
    obtain ⟨V, i, hxV, hVW, hVU, hmem⟩ := hs x hx
    exact ⟨V, i, hxV, hVW, hVU, by rw [smul_eq_mul, map_mul]; exact Ideal.mul_mem_left _ _ hmem⟩

include hg in

theorem glueIdeal_eq_span (i : ι) (W : X.affineOpens) (h : (W : X.Opens) ≤ U i) :
    glueIdeal U g hU hcomp W = Ideal.span {res h (g i)} := by
  apply le_antisymm
  · intro s hs
    have := mem_span_of_locMem U g hg hcomp (W : X.Opens) s i W le_rfl h hs
    rwa [res_self] at this
  · rw [Ideal.span_le, Set.singleton_subset_iff]
    intro x hx
    exact ⟨W, i, hx, le_rfl, h, by rw [res_self]; exact Ideal.subset_span rfl⟩

theorem res_mem_glueIdeal {W W' : X.Opens} (hW : W' ≤ W) {s : Γ(X, W)} (hs : s ∈ glueIdeal U g hU hcomp W) :
    res hW s ∈ glueIdeal U g hU hcomp W' := by
  intro x hx
  obtain ⟨V, i, hxV, hVW, hVU, hmem⟩ := hs x (hW hx)

  obtain ⟨_, ⟨V', hV', rfl⟩, hxV', hle⟩ := X.isBasis_affineOpens.exists_subset_of_mem_open
    (show x ∈ (V : X.Opens) ⊓ W' from ⟨hxV, hx⟩) ((V : X.Opens) ⊓ W').2
  have h1 : (V' : Set X) ≤ (V : X.Opens) := fun y hy => (hle hy).1
  have h2 : (V' : Set X) ≤ (W' : X.Opens) := fun y hy => (hle hy).2
  refine ⟨⟨V', hV'⟩, i, hxV', h2, fun y hy => hVU (h1 hy), ?_⟩
  have := res_mem_span (V := V') h1 hVU (g i) _ hmem
  rw [res_res] at this
  rw [res_res]
  exact this

include hg in

theorem map_glueIdeal_basicOpen (W : X.affineOpens) (f : Γ(X, (W : X.Opens))) :
    Ideal.map (res (X.basicOpen_le f)) (glueIdeal U g hU hcomp W) = glueIdeal U g hU hcomp (X.affineBasicOpen f) := by
  classical
  apply le_antisymm
  · rw [Ideal.map_le_iff_le_comap]
    intro s hs
    exact res_mem_glueIdeal U g hU hcomp (X.basicOpen_le f) hs
  · intro s hs
    letI := W.2.isLocalization_basicOpen f
    obtain ⟨⟨a₀, ⟨_, m, rfl⟩⟩, ha₀⟩ := IsLocalization.surj (Submonoid.powers f) s
    simp only at ha₀

    have key : ∀ x ∈ (W : X.Opens), ∃ (V : X.affineOpens) (i : ι) (_ : x ∈ (V : X.Opens)) (hVW : (V : X.Opens) ≤ W)
        (hVU : (V : X.Opens) ≤ U i), ∃ N : ℕ, res hVW (f ^ N * a₀) ∈ Ideal.span {res hVU (g i)} := by
      intro x hx
      obtain ⟨V, i, hxV, hVW, hVU⟩ := exists_affine_nhd U hU W x hx
      refine ⟨V, i, hxV, hVW, hVU, ?_⟩
      let fV : Γ(X, (V : X.Opens)) := res hVW f
      have hV'V : (X.affineBasicOpen fV : X.Opens) ≤ V := X.basicOpen_le fV
      have hV'D : (X.affineBasicOpen fV : X.Opens) ≤ X.affineBasicOpen f := by
        change X.basicOpen fV ≤ X.basicOpen f
        rw [Scheme.basicOpen_res]
        exact inf_le_right

      have hsV' := mem_span_of_locMem U g hg hcomp (X.affineBasicOpen f) s i (X.affineBasicOpen fV) hV'D (hV'V.trans hVU)
        (fun y hy => hs y (hV'D hy))

      have ha₀V' : res hV'V (res hVW a₀) ∈ Ideal.span {res (hV'V.trans hVU) (g i)} := by
        have e : res hV'D s * res hV'D (res (X.basicOpen_le f) (f ^ m)) = res hV'D (res (X.basicOpen_le f) a₀) := by
          rw [← map_mul]; exact congrArg (res hV'D) ha₀
        erw [res_res, res_res] at e
        rw [res_res, show res (hV'V.trans hVW) a₀ = res (hV'D.trans (X.basicOpen_le f)) a₀ from rfl, ← e]
        exact Ideal.mul_mem_right _ _ hsV'

      letI := V.2.isLocalization_basicOpen fV
      have hmap : res hV'V (res hVW a₀) ∈ Ideal.map (algebraMap Γ(X, (V : X.Opens)) Γ(X, X.basicOpen fV)) (Ideal.span {res hVU (g i)}) := by
        rw [Ideal.map_span, Set.image_singleton,
          show (algebraMap Γ(X, (V : X.Opens)) Γ(X, X.basicOpen fV)) (res hVU (g i)) = res (hV'V.trans hVU) (g i) from res_res _ _ _]
        exact ha₀V'
      obtain ⟨⟨⟨b, hb⟩, ⟨_, k, rfl⟩⟩, hbk0⟩ := (IsLocalization.mem_map_algebraMap_iff (Submonoid.powers fV) Γ(X, X.basicOpen fV)).mp hmap
      have hbk : algebraMap Γ(X, (V : X.Opens)) Γ(X, X.basicOpen fV) (res hVW a₀ * fV ^ k) =
          algebraMap Γ(X, (V : X.Opens)) Γ(X, X.basicOpen fV) b := by
        rw [map_mul]; exact hbk0
      obtain ⟨⟨_, k', rfl⟩, hk'⟩ := (IsLocalization.eq_iff_exists (Submonoid.powers fV) Γ(X, X.basicOpen fV)).mp hbk
      change fV ^ k' * (res hVW a₀ * fV ^ k) = fV ^ k' * b at hk'
      refine ⟨k' + k, ?_⟩
      have : res hVW (f ^ (k' + k) * a₀) = fV ^ k' * (res hVW a₀ * fV ^ k) := by
        rw [map_mul, map_pow]; ring
      rw [this, hk']
      exact Ideal.mul_mem_left _ _ hb
    choose V i hxV hVW hVU N hN using key

    obtain ⟨t, ht⟩ := W.2.isCompact.elim_finite_subcover (fun x : (W : X.Opens) => ((V x.1 x.2 : X.Opens) : Set X))
      (fun x => (V x.1 x.2 : X.Opens).2) (fun x hx => Set.mem_iUnion.mpr ⟨⟨x, hx⟩, hxV x hx⟩)
    let Nmax : ℕ := t.sup (fun x => N x.1 x.2)
    have hmemW : f ^ Nmax * a₀ ∈ glueIdeal U g hU hcomp W := by
      intro y hy
      obtain ⟨x, hxt, hyx⟩ : ∃ x ∈ t, y ∈ ((V x.1 x.2 : X.Opens) : Set X) := by
        simpa only [Set.mem_iUnion, exists_prop] using ht hy
      refine ⟨V x.1 x.2, i x.1 x.2, hyx, hVW x.1 x.2, hVU x.1 x.2, ?_⟩
      have hle : N x.1 x.2 ≤ Nmax := Finset.le_sup (f := fun x => N x.1 x.2) hxt
      obtain ⟨d, hd⟩ := Nat.exists_eq_add_of_le hle
      have : f ^ Nmax * a₀ = f ^ d * (f ^ N x.1 x.2 * a₀) := by rw [hd]; ring
      rw [this, map_mul]
      exact Ideal.mul_mem_left _ _ (hN x.1 x.2)

    have hs' : s * algebraMap Γ(X, (W : X.Opens)) Γ(X, X.basicOpen f) (f ^ (m + Nmax)) =
        algebraMap Γ(X, (W : X.Opens)) Γ(X, X.basicOpen f) (f ^ Nmax * a₀) := by
      rw [pow_add, map_mul, ← mul_assoc, ha₀, map_mul]; ring
    obtain ⟨u, hu⟩ := IsLocalization.map_units Γ(X, X.basicOpen f) (⟨f ^ (m + Nmax), _, rfl⟩ : Submonoid.powers f)
    have hu' : (↑u : Γ(X, X.basicOpen f)) = algebraMap Γ(X, (W : X.Opens)) Γ(X, X.basicOpen f) (f ^ (m + Nmax)) := hu
    have : s = algebraMap Γ(X, (W : X.Opens)) Γ(X, X.basicOpen f) (f ^ Nmax * a₀) * ↑u⁻¹ := by
      rw [← hs', ← hu', mul_assoc, Units.mul_inv, mul_one]
    rw [this]
    exact Ideal.mul_mem_right _ _ (Ideal.mem_map_of_mem _ hmemW)

noncomputable def glueIdealSheafData : X.IdealSheafData :=
  Scheme.IdealSheafData.mk (fun W => glueIdeal U g hU hcomp W) (fun W f => map_glueIdeal_basicOpen U g hU hg hcomp W f) _ rfl

end LocPrinc

theorem solution
    {X : Scheme.{u}} {ι : Type u} (U : ι → X.affineOpens) (hU : ⨆ i, (U i : X.Opens) = ⊤)
    (g : ∀ i, Γ(X, U i))
    (hg : ∀ (i : ι) (W : X.affineOpens) (h : (W : X.Opens) ≤ U i),
      (X.presheaf.map (homOfLE h).op).hom (g i) ∈ nonZeroDivisors Γ(X, W))
    (hcomp : ∀ (i j : ι) (W : X.affineOpens) (hi : (W : X.Opens) ≤ U i) (hj : (W : X.Opens) ≤ U j),
      Ideal.span {(X.presheaf.map (homOfLE hi).op).hom (g i)} = Ideal.span {(X.presheaf.map (homOfLE hj).op).hom (g j)}) :
    ∃ I : X.IdealSheafData, I.IsInvertible ∧
      ∀ (i : ι) (W : X.affineOpens) (h : (W : X.Opens) ≤ U i),
        I.ideal W = Ideal.span {(X.presheaf.map (homOfLE h).op).hom (g i)} := by
  let I := LocPrinc.glueIdealSheafData U g hU hg hcomp
  refine ⟨I, ?_, fun i W h => LocPrinc.glueIdeal_eq_span U g hU hg hcomp i W h⟩
  intro x
  have hx' : x ∈ (⨆ i, (U i : X.Opens)) := by rw [hU]; trivial
  obtain ⟨i, hi⟩ := TopologicalSpace.Opens.mem_iSup.mp hx'
  refine ⟨U i, 1, ?_, LocPrinc.res (X.basicOpen_le (1 : Γ(X, U i))) (g i), hg i _ _, ?_⟩
  · rw [X.basicOpen_of_isUnit isUnit_one]; exact hi
  · exact LocPrinc.glueIdeal_eq_span U g hU hg hcomp i _ _
