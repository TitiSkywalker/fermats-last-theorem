module
import Mathlib.Algebra.Category.BoolRing
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.FGModuleCat.EssentiallySmall
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.HopfAlgCat.Basic
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Homology.DerivedCategory.Basic
import Mathlib.Algebra.Homology.LocalCohomology
import Mathlib.Algebra.Homology.SpectralObject.Basic
import Mathlib.Algebra.Homology.SpectralSequence.Basic
import Mathlib.Algebra.Lie.Weights.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.RingQuot
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.RelativeGluing
import Mathlib.AlgebraicGeometry.Sites.AffineEtale
import Mathlib.AlgebraicGeometry.Sites.Proetale
import Mathlib.AlgebraicGeometry.ValuativeCriterion
public import Mathlib.AlgebraicTopology.EilenbergSteenrod
import Mathlib.AlgebraicTopology.Quasicategory.TwoTruncated
import Mathlib.AlgebraicTopology.SimplexCategory.GeneratorsRelations.Basic
import Mathlib.AlgebraicTopology.SimplexCategory.SemiSimplexCategory
import Mathlib.AlgebraicTopology.SimplicialNerve
import Mathlib.AlgebraicTopology.SimplicialObject.Split
import Mathlib.AlgebraicTopology.SimplicialSet.HomotopyCat
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.Fourier.FiniteAbelian.Orthogonality
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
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
import Mathlib.CategoryTheory.Groupoid.Grpd.Basic
import Mathlib.CategoryTheory.Idempotents.Karoubi
import Mathlib.CategoryTheory.Join.Basic
import Mathlib.CategoryTheory.Limits.FormalCoproducts.Basic
import Mathlib.CategoryTheory.Limits.Indization.Category
import Mathlib.CategoryTheory.Limits.Shapes.FiniteMultiequalizer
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
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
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
import Mathlib.CategoryTheory.Sites.Point.Category
import Mathlib.CategoryTheory.SmallRepresentatives
import Mathlib.CategoryTheory.Square
import Mathlib.CategoryTheory.Subterminal
import Mathlib.CategoryTheory.Sums.Basic
import Mathlib.CategoryTheory.Triangulated.SpectralObject
import Mathlib.CategoryTheory.Widesubcategory
import Mathlib.CategoryTheory.WithTerminal.FinCategory
import Mathlib.Combinatorics.Additive.VerySmallDoubling
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Derangements.Finite
import Mathlib.Combinatorics.Digraph.Basic
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.Schreier
import Mathlib.Combinatorics.SimpleGraph.Coloring.EdgeLabeling
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Finite
import Mathlib.Combinatorics.SimpleGraph.Prod
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.Encoding
import Mathlib.Computability.Language
import Mathlib.Computability.TuringMachine.ToPartrec
import Mathlib.Data.BitVec
import Mathlib.Data.DFinsupp.FiniteInfinite
import Mathlib.Data.DFinsupp.Multiset
import Mathlib.Data.FinEnum
import Mathlib.Data.Fintype.WithTopBot
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.Set.Finite.Monad
import Mathlib.Data.Set.PowersetCard
import Mathlib.FieldTheory.Minpoly.ConjRootClass
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Circumcenter
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.Abelianization.Finite
import Mathlib.GroupTheory.Coprod.Basic
import Mathlib.GroupTheory.FreeGroup.NielsenSchreier
import Mathlib.GroupTheory.FreeGroup.Reduce
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.SpecificGroups.Alternating
import Mathlib.GroupTheory.SpecificGroups.Quaternion
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.Matrix.FixedDetMatrices
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.QuadraticForm.QuadraticModuleCat
import Mathlib.LinearAlgebra.RootSystem.RootPairingCat
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.MeasureTheory.Category.MeasCat
import Mathlib.ModelTheory.Algebra.Ring.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.ClassNumber.FunctionField
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.DirichletCharacter.Orthogonality
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.NumberField.ClassNumber
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Category.CompleteLat
import Mathlib.Order.Category.FinBoolAlg
import Mathlib.Order.Category.OmegaCompletePartialOrder
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Category.SFinKer
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Rep.Basic
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPowerSeries.Basic
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.Perfectoid.BDeRham
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.SetTheory.Ordinal.Notation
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.PontryaginDual
import Mathlib.Topology.Category.Born
import Mathlib.Topology.Category.CompactlyGenerated
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Category.FinTopCat
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib.Topology.Category.Locale
import Mathlib.Topology.Category.Profinite.Nobeling.Span
import Mathlib.Topology.Category.Sequential
import Mathlib.Topology.Category.UniformSpace
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.Convenient.Category
import Mathlib.Topology.Order.Category.AlexDisc
import Mathlib.Topology.UniformSpace.CompareReals
import Mathlib.Topology.WithTopology
import Std.Time.DateTime.Timestamp
import Batteries.Control.Nondet.Basic
import Lean.Meta.Tactic.Rewrite
import Mathlib.Algebra.BigOperators.Ring.Nat
import Mathlib.Algebra.Category.BialgCat.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.FGModuleCat.Basic
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.AB
import Mathlib.Algebra.Category.ModuleCat.FilteredColimits
import Mathlib.Algebra.Category.ModuleCat.Projective
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.DualNumber
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.HomotopyCategory.Acyclic
import Mathlib.Algebra.Homology.HomotopyCategory.MappingCocone
import Mathlib.Algebra.Homology.HomotopyCategory.SingleFunctors
import Mathlib.Algebra.Homology.HomotopyCategory.Triangulated
import Mathlib.Algebra.Homology.SpectralSequence.ComplexShape
import Mathlib.Algebra.Lie.Engel
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Pointwise.Stabilizer
import Mathlib.Algebra.QuaternionBasis
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.Divisibility.Lemmas
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.Algebra.Star.LinearMap
import Mathlib.AlgebraicGeometry.Cover.Directed
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Formula
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.AlgebraicGeometry.Morphisms.UniversallyInjective
import Mathlib.AlgebraicGeometry.Morphisms.WeaklyEtale
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.Topology
import Mathlib.AlgebraicGeometry.Sites.Affine
import Mathlib.AlgebraicGeometry.Sites.Etale
import Mathlib.AlgebraicGeometry.Sites.Fpqc
import Mathlib.AlgebraicTopology.SimplicialCategory.Basic
import Mathlib.AlgebraicTopology.SimplicialSet.Coskeletal
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.RCLike.Inner
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.CategoryTheory.Abelian.Ext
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
import Mathlib.CategoryTheory.FiberedCategory.Fiber
import Mathlib.CategoryTheory.FiberedCategory.Fibered
import Mathlib.CategoryTheory.Galois.Decomposition
import Mathlib.CategoryTheory.Idempotents.Basic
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
import Mathlib.CategoryTheory.Presentable.Finite
import Mathlib.CategoryTheory.Shift.Adjunction
import Mathlib.CategoryTheory.Sites.Descent.DescentData
import Mathlib.CategoryTheory.Sites.Subcanonical
import Mathlib.CategoryTheory.Sites.SubcanonicalOver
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
import Mathlib.Computability.Halting
import Mathlib.Computability.TuringMachine.Config
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Finset.MulAntidiagonal
import Mathlib.Data.Finset.SMulAntidiagonal
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Num.Lemmas
import Mathlib.Data.Ordering.Lemmas
import Mathlib.Data.TwoPointing
import Mathlib.Data.Vector3
import Mathlib.FieldTheory.Minpoly.IsConjRoot
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.Algebra.SmoothFunctions
import Mathlib.Geometry.Manifold.Sheaf.Basic
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.FreeGroup.IsFreeGroup
import Mathlib.GroupTheory.IndexNormal
import Mathlib.GroupTheory.Nilpotent
import Mathlib.GroupTheory.Perm.ConjAct
import Mathlib.GroupTheory.SpecificGroups.Dihedral
import Mathlib.LinearAlgebra.CliffordAlgebra.Star
import Mathlib.LinearAlgebra.Eigenspace.Pi
import Mathlib.LinearAlgebra.FreeModule.Norm
import Mathlib.LinearAlgebra.PiTensorProduct.Basic
import Mathlib.LinearAlgebra.Projectivization.Constructions
import Mathlib.LinearAlgebra.QuadraticForm.Prod
import Mathlib.LinearAlgebra.RootSystem.Hom
import Mathlib.LinearAlgebra.TensorProduct.Decomposition
import Mathlib.ModelTheory.Semantics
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
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.PellMatiyasevic
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.RamificationInertia.Galois
import Mathlib.NumberTheory.Real.GoldenRatio
import Mathlib.Order.Category.BoolAlg
import Mathlib.Order.Category.FinBddDistLat
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.Order.Quotient
import Mathlib.Order.Types.Defs
import Mathlib.Probability.Kernel.Composition.KernelLemmas
import Mathlib.Probability.Kernel.Deterministic
import Mathlib.RepresentationTheory.Action
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Equiv
import Mathlib.RingTheory.DedekindDomain.FiniteAdeleRing
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.FreeCommRing
import Mathlib.RingTheory.GradedAlgebra.AlgHom
import Mathlib.RingTheory.GradedAlgebra.HomogeneousLocalization
import Mathlib.RingTheory.HahnSeries.Addition
import Mathlib.RingTheory.HopfAlgebra.Convolution
import Mathlib.RingTheory.HopfAlgebra.TensorProduct
import Mathlib.RingTheory.Perfectoid.FontaineTheta
import Mathlib.RingTheory.Polynomial.IsIntegral
import Mathlib.RingTheory.Polynomial.Resultant.Basic
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RingHom.Injective
import Mathlib.RingTheory.Valuation.LocalSubring
import Mathlib.SetTheory.Ordinal.Principal
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Group.CompactOpen
import Mathlib.Topology.Algebra.Order.Support
import Mathlib.Topology.Category.CompHaus.Frm
import Mathlib.Topology.Category.Profinite.AsLimit
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.Category.Profinite.Nobeling.Basic
import Mathlib.Topology.Category.TopPair
import Mathlib.Topology.ClopenBox
import Mathlib.Topology.Compactness.CompactlyGeneratedSpace
import Mathlib.Topology.Convenient.ContinuousMapGeneratedBy
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.Sheaves.Module
import Mathlib.Topology.Specialization
import Mathlib.Topology.UniformSpace.AbsoluteValue
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Std.Time.DateTime.WallTime
import Definitions.Def_AlgebraicGeometry_OrderedAffineCoverCech
public import Definitions.Def_AlgebraicGeometry_OrderedAffineCoverCechCup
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
namespace P2MW.S_AlgebraicGeometry_OModulePresheaf_d_cup

set_option autoImplicit false

noncomputable section

universe u

open CategoryTheory AlgebraicGeometry Opposite

namespace CechCupLeibnizEngine

variable {R : Type u} [CommRing R] {V : Scheme.{u}} {π : V ⟶ Spec (.of R)}
variable (F : OModulePresheaf π) (K : V.OrderedAffineCover)

abbrev rO {U W : V.Opens} (hle : W ≤ U) (x : Γ(V, U)) : Γ(V, W) := (V.presheaf.map (homOfLE hle).op).hom x

omit [CommRing R] in
theorem val_succAbove {m : ℕ} (p : Fin (m + 1)) (i : Fin m) :
    (p.succAbove i).1 = if i.1 < p.1 then i.1 else i.1 + 1 := by
  by_cases hi : Fin.castSucc i < p
  · rw [Fin.succAbove_of_castSucc_lt _ _ hi, if_pos (by simpa [Fin.lt_def] using hi)]; rfl
  · rw [Fin.succAbove_of_le_castSucc _ _ (not_lt.1 hi), if_neg (by simpa [Fin.lt_def] using hi)]; rfl

section Idx

variable {a b n : ℕ} (h : a + b = n) (s : K.Idx (n + 1))

omit [CommRing R]

theorem front_face_of_le (j : Fin (n + 2)) (hj : j.1 ≤ a) :
    K.frontFace a b n h (K.face s j) =
      K.face (K.frontFace (a + 1) b (n + 1) (by omega) s) ⟨j.1, by omega⟩ := by
  apply Subtype.ext; funext i
  show s.1 (j.succAbove ⟨i.1, _⟩) = s.1 ⟨((⟨j.1, _⟩ : Fin (a + 2)).succAbove i).1, _⟩
  apply congrArg s.1; apply Fin.ext
  rw [val_succAbove, val_succAbove]

theorem back_face_of_le (j : Fin (n + 2)) (hj : j.1 ≤ a) :
    K.backFace a b n h (K.face s j) = K.backFace (a + 1) b (n + 1) (by omega) s := by
  apply Subtype.ext; funext i
  show s.1 (j.succAbove ⟨a + i.1, _⟩) = s.1 ⟨a + 1 + i.1, _⟩
  apply congrArg s.1; apply Fin.ext
  rw [val_succAbove]
  simp only
  rw [if_neg (by omega)]
  omega

theorem front_face_of_lt (j : Fin (n + 2)) (hj : a + 1 ≤ j.1) :
    K.frontFace a b n h (K.face s j) = K.frontFace a (b + 1) (n + 1) (by omega) s := by
  apply Subtype.ext; funext i
  show s.1 (j.succAbove ⟨i.1, _⟩) = s.1 ⟨i.1, _⟩
  apply congrArg s.1; apply Fin.ext
  rw [val_succAbove]
  simp only
  rw [if_pos (by omega)]

theorem back_face_of_lt (j : Fin (n + 2)) (y : Fin (b + 1)) (hj : j.1 = a + 1 + y.1) :
    K.backFace a b n h (K.face s j) = K.face (K.backFace a (b + 1) (n + 1) (by omega) s) y.succ := by
  apply Subtype.ext; funext i
  show s.1 (j.succAbove ⟨a + i.1, _⟩) = s.1 ⟨a + (y.succ.succAbove i).1, _⟩
  apply congrArg s.1; apply Fin.ext
  show (j.succAbove ⟨a + i.1, _⟩).1 = a + (y.succ.succAbove i).1
  rw [val_succAbove, val_succAbove]
  simp only [Fin.val_succ]
  by_cases hi : i.1 < y.1 + 1
  · rw [if_pos (by omega), if_pos hi]
  · rw [if_neg (by omega), if_neg hi]; omega

theorem face_front_last :
    K.face (K.frontFace (a + 1) b (n + 1) (by omega) s) (Fin.last (a + 1)) =
      K.frontFace a (b + 1) (n + 1) (by omega) s := by
  apply Subtype.ext; funext i
  show s.1 ⟨((Fin.last (a + 1)).succAbove i).1, _⟩ = s.1 ⟨i.1, _⟩
  apply congrArg s.1; apply Fin.ext
  simp [Fin.succAbove_last]

theorem face_back_zero :
    K.face (K.backFace a (b + 1) (n + 1) (by omega) s) 0 = K.backFace (a + 1) b (n + 1) (by omega) s := by
  apply Subtype.ext; funext i
  show s.1 ⟨a + ((0 : Fin (b + 2)).succAbove i).1, _⟩ = s.1 ⟨a + 1 + i.1, _⟩
  apply congrArg s.1; apply Fin.ext
  simp
  omega

end Idx

section Vals

variable {m : ℕ} (s : K.Idx m)

def Aval {c : ℕ} (u : K.Idx c) (hu : K.inter s ≤ K.inter u) (γ : (OModulePresheaf.unit π).cochain K c) :
    Γ(V, K.inter s) :=
  rO hu (γ u)

def Bval {c : ℕ} (w : K.Idx c) (hw : K.inter s ≤ K.inter w) (γ : F.cochain K c) : F.obj (K.inter s) :=
  F.res hw (γ w)

theorem Aval_congr {c : ℕ} {u u' : K.Idx c} (e : u = u') (hu : K.inter s ≤ K.inter u)
    (hu' : K.inter s ≤ K.inter u') (γ : (OModulePresheaf.unit π).cochain K c) :
    Aval (π := π) K s u hu γ = Aval K s u' hu' γ := by
  subst e; rfl

theorem Bval_congr {c : ℕ} {w w' : K.Idx c} (e : w = w') (hw : K.inter s ≤ K.inter w)
    (hw' : K.inter s ≤ K.inter w') (γ : F.cochain K c) :
    Bval F K s w hw γ = Bval F K s w' hw' γ := by
  subst e; rfl

theorem res_cup {a b c : ℕ} (h : a + b = c) (α : (OModulePresheaf.unit π).cochain K a) (β : F.cochain K b)
    (t : K.Idx c) (ht : K.inter s ≤ K.inter t) :
    F.res ht (F.cup K a b c h α β t) =
      Aval K s (K.frontFace a b c h t) (ht.trans (K.inter_le_inter_frontFace a b c h t)) α •
        Bval F K s (K.backFace a b c h t) (ht.trans (K.inter_le_inter_backFace a b c h t)) β := by
  rw [OModulePresheaf.cup_apply, F.res_smul, F.res_res]
  simp only [Bval, rO]
  rw [← CommRingCat.comp_apply, ← V.presheaf.map_comp]
  rfl

theorem Aval_d {a : ℕ} (α : (OModulePresheaf.unit π).cochain K a) (t : K.Idx (a + 1))
    (ht : K.inter s ≤ K.inter t) :
    Aval K s t ht ((OModulePresheaf.unit π).d K a α) =
      ∑ i : Fin (a + 2), ((-1 : ℤ) ^ (i : ℕ)) • Aval K s (K.face t i) (ht.trans (K.inter_le_inter_face t i)) α := by
  simp only [Aval]
  rw [OModulePresheaf.d_apply]
  change (V.presheaf.map (homOfLE ht).op).hom
      (∑ i : Fin (a + 2), ((-1 : ℤ) ^ (i : ℕ)) •
        (V.presheaf.map (homOfLE (K.inter_le_inter_face t i)).op).hom
          (show Γ(V, K.inter (K.face t i)) from α (K.face t i))) = _
  rw [map_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [map_zsmul]
  congr 1
  rw [← CommRingCat.comp_apply, ← V.presheaf.map_comp]
  rfl

theorem Bval_d {b : ℕ} (β : F.cochain K b) (t : K.Idx (b + 1)) (ht : K.inter s ≤ K.inter t) :
    Bval F K s t ht (F.d K b β) =
      ∑ i : Fin (b + 2), ((-1 : ℤ) ^ (i : ℕ)) • Bval F K s (K.face t i) (ht.trans (K.inter_le_inter_face t i)) β := by
  simp only [Bval]
  rw [OModulePresheaf.d_apply, map_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [map_zsmul, F.res_res]

end Vals

theorem d_cup (a b n : ℕ) (h : a + b = n) (α : (OModulePresheaf.unit π).cochain K a) (β : F.cochain K b) :
    F.d K n (F.cup K a b n h α β) =
      F.cup K (a + 1) b (n + 1) (by omega) ((OModulePresheaf.unit π).d K a α) β
        + ((-1 : ℤ) ^ a) • F.cup K a (b + 1) (n + 1) (by omega) α (F.d K b β) := by
  have h1 : a + 1 + b = n + 1 := by omega
  have h2 : a + (b + 1) = n + 1 := by omega
  funext s
  rw [Pi.add_apply, Pi.smul_apply]

  set fr' := K.frontFace (a + 1) b (n + 1) h1 s with hfr'
  set bk := K.backFace (a + 1) b (n + 1) h1 s with hbk
  set fr := K.frontFace a (b + 1) (n + 1) h2 s with hfr
  set bk' := K.backFace a (b + 1) (n + 1) h2 s with hbk'
  have le_fr' : K.inter s ≤ K.inter fr' := K.inter_le_inter_frontFace _ _ _ h1 s
  have le_bk : K.inter s ≤ K.inter bk := K.inter_le_inter_backFace _ _ _ h1 s
  have le_fr : K.inter s ≤ K.inter fr := K.inter_le_inter_frontFace _ _ _ h2 s
  have le_bk' : K.inter s ≤ K.inter bk' := K.inter_le_inter_backFace _ _ _ h2 s

  have eL : F.d K n (F.cup K a b n h α β) s =
      ∑ j : Fin (n + 2), ((-1 : ℤ) ^ (j : ℕ)) •
        (Aval K s (K.frontFace a b n h (K.face s j))
            ((K.inter_le_inter_face s j).trans (K.inter_le_inter_frontFace a b n h _)) α •
          Bval F K s (K.backFace a b n h (K.face s j))
            ((K.inter_le_inter_face s j).trans (K.inter_le_inter_backFace a b n h _)) β) := by
    rw [OModulePresheaf.d_apply]
    exact Finset.sum_congr rfl fun j _ => by rw [res_cup]
  have eR1 : F.cup K (a + 1) b (n + 1) h1 ((OModulePresheaf.unit π).d K a α) β s =
      ∑ i : Fin (a + 2), ((-1 : ℤ) ^ (i : ℕ)) •
        (Aval K s (K.face fr' i) (le_fr'.trans (K.inter_le_inter_face fr' i)) α • Bval F K s bk le_bk β) := by
    have := res_cup F K s h1 ((OModulePresheaf.unit π).d K a α) β s (le_refl _)
    rw [F.res_refl_apply] at this
    rw [this, Aval_d, Finset.sum_smul]
    exact Finset.sum_congr rfl fun i _ => by rw [smul_assoc]
  have eR2 : F.cup K a (b + 1) (n + 1) h2 α (F.d K b β) s =
      ∑ i : Fin (b + 2), ((-1 : ℤ) ^ (i : ℕ)) •
        (Aval K s fr le_fr α • Bval F K s (K.face bk' i) (le_bk'.trans (K.inter_le_inter_face bk' i)) β) := by
    have := res_cup F K s h2 α (F.d K b β) s (le_refl _)
    rw [F.res_refl_apply] at this
    rw [this, Bval_d, Finset.smul_sum]
    exact Finset.sum_congr rfl fun i _ => by rw [smul_comm]

  let e : Fin (a + 1) ⊕ Fin (b + 1) ≃ Fin (n + 2) := finSumFinEquiv.trans (finCongr (by omega))
  have he_inl : ∀ x : Fin (a + 1), ((e (Sum.inl x) : Fin (n + 2)) : ℕ) = x := by
    intro x; simp [e]
  have he_inr : ∀ y : Fin (b + 1), ((e (Sum.inr y) : Fin (n + 2)) : ℕ) = a + 1 + y := by
    intro y; simp [e]

  set X := Aval K s fr le_fr α • Bval F K s bk le_bk β with hX
  have hInl : ∀ x : Fin (a + 1),
      ((-1 : ℤ) ^ ((e (Sum.inl x) : Fin (n + 2)) : ℕ)) •
        (Aval K s (K.frontFace a b n h (K.face s (e (Sum.inl x))))
            ((K.inter_le_inter_face s _).trans (K.inter_le_inter_frontFace a b n h _)) α •
          Bval F K s (K.backFace a b n h (K.face s (e (Sum.inl x))))
            ((K.inter_le_inter_face s _).trans (K.inter_le_inter_backFace a b n h _)) β) =
      ((-1 : ℤ) ^ ((Fin.castSucc x : Fin (a + 2)) : ℕ)) •
        (Aval K s (K.face fr' (Fin.castSucc x)) (le_fr'.trans (K.inter_le_inter_face fr' _)) α •
          Bval F K s bk le_bk β) := by
    intro x
    have hx : ((e (Sum.inl x) : Fin (n + 2)) : ℕ) ≤ a := by rw [he_inl]; omega
    have hidxA : K.frontFace a b n h (K.face s (e (Sum.inl x))) = K.face fr' (Fin.castSucc x) :=
      (front_face_of_le K h s _ hx).trans (congrArg (K.face fr') (Fin.ext (he_inl x)))
    have hidxB : K.backFace a b n h (K.face s (e (Sum.inl x))) = bk := back_face_of_le K h s _ hx
    rw [Aval_congr K s hidxA _ (le_fr'.trans (K.inter_le_inter_face fr' _)), Bval_congr F K s hidxB _ le_bk,
      he_inl, Fin.val_castSucc]
  have hInr : ∀ y : Fin (b + 1),
      ((-1 : ℤ) ^ ((e (Sum.inr y) : Fin (n + 2)) : ℕ)) •
        (Aval K s (K.frontFace a b n h (K.face s (e (Sum.inr y))))
            ((K.inter_le_inter_face s _).trans (K.inter_le_inter_frontFace a b n h _)) α •
          Bval F K s (K.backFace a b n h (K.face s (e (Sum.inr y))))
            ((K.inter_le_inter_face s _).trans (K.inter_le_inter_backFace a b n h _)) β) =
      ((-1 : ℤ) ^ a) • (((-1 : ℤ) ^ ((y.succ : Fin (b + 2)) : ℕ)) •
        (Aval K s fr le_fr α •
          Bval F K s (K.face bk' y.succ) (le_bk'.trans (K.inter_le_inter_face bk' _)) β)) := by
    intro y
    have hy : a + 1 ≤ ((e (Sum.inr y) : Fin (n + 2)) : ℕ) := by rw [he_inr]; omega
    have hidxA : K.frontFace a b n h (K.face s (e (Sum.inr y))) = fr := front_face_of_lt K h s _ hy
    have hidxB : K.backFace a b n h (K.face s (e (Sum.inr y))) = K.face bk' y.succ :=
      back_face_of_lt K h s _ y (he_inr y)
    rw [Aval_congr K s hidxA _ le_fr, Bval_congr F K s hidxB _ (le_bk'.trans (K.inter_le_inter_face bk' _)),
      smul_smul, ← pow_add, he_inr, Fin.val_succ]
    congr 1
    rw [show a + 1 + (y : ℕ) = a + ((y : ℕ) + 1) by omega]
  have hLast : ((-1 : ℤ) ^ ((Fin.last (a + 1) : Fin (a + 2)) : ℕ)) •
        (Aval K s (K.face fr' (Fin.last (a + 1))) (le_fr'.trans (K.inter_le_inter_face fr' _)) α •
          Bval F K s bk le_bk β) = -(((-1 : ℤ) ^ a) • X) := by
    rw [Aval_congr K s (face_front_last K h s) _ le_fr, Fin.val_last, pow_succ, mul_neg_one, neg_smul]
  have hZero : ((-1 : ℤ) ^ (((0 : Fin (b + 2)) : Fin (b + 2)) : ℕ)) •
        (Aval K s fr le_fr α • Bval F K s (K.face bk' 0) (le_bk'.trans (K.inter_le_inter_face bk' _)) β) = X := by
    rw [Bval_congr F K s (face_back_zero K h s) _ le_bk, Fin.val_zero, pow_zero, one_smul]

  rw [← e.sum_comp, Fintype.sum_sum_type] at eL
  simp only [hInl, hInr] at eL
  rw [Fin.sum_univ_castSucc, hLast] at eR1
  rw [Fin.sum_univ_succ, hZero] at eR2
  rw [eL, eR1, eR2, smul_add, Finset.smul_sum]
  abel

section Deg11

variable (s : K.Idx 2)
omit [CommRing R]

end Deg11

end CechCupLeibnizEngine

theorem solution
    {R : Type u} [CommRing R] {V : Scheme.{u}} {π : V ⟶ Spec (.of R)}
    (F : OModulePresheaf π) (K : V.OrderedAffineCover)
    (a b n : ℕ) (h : a + b = n) (α : (OModulePresheaf.unit π).cochain K a) (β : F.cochain K b) :
    F.d K n (F.cup K a b n h α β) =
      F.cup K (a + 1) b (n + 1) (by omega) ((OModulePresheaf.unit π).d K a α) β
        + ((-1 : ℤ) ^ a) • F.cup K a (b + 1) (n + 1) (by omega) α (F.d K b β) :=
  CechCupLeibnizEngine.d_cup F K a b n h α β

end
