module
import Mathlib.Algebra.Category.AlgCat.Limits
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
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
public import Mathlib.AlgebraicGeometry.Modules.Sheaf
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
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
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
import Mathlib.CategoryTheory.Groupoid.FreeGroupoid
import Mathlib.CategoryTheory.Groupoid.Grpd.Basic
import Mathlib.CategoryTheory.Idempotents.Karoubi
import Mathlib.CategoryTheory.Join.Basic
import Mathlib.CategoryTheory.Limits.FormalCoproducts.Basic
import Mathlib.CategoryTheory.Limits.Indization.Category
import Mathlib.CategoryTheory.Limits.Shapes.Pullback.Categorical.Basic
import Mathlib.CategoryTheory.Limits.Shapes.Pullback.IsPullback.BicartesianSq
import Mathlib.CategoryTheory.Limits.Shapes.Reflexive
import Mathlib.CategoryTheory.Localization.Monoidal.Basic
import Mathlib.CategoryTheory.Localization.Resolution
import Mathlib.CategoryTheory.Monoidal.Bimod
import Mathlib.CategoryTheory.Monoidal.CommComon_
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.DayConvolution.DayFunctor
import Mathlib.CategoryTheory.Monoidal.Free.Basic
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Mod
import Mathlib.CategoryTheory.Monoidal.Ring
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
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.Quiver.Schreier
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.Language
import Mathlib.Data.BitVec
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.FreeGroup.NielsenSchreier
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.QuadraticForm.QuadraticModuleCat
import Mathlib.LinearAlgebra.RootSystem.RootPairingCat
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.MeasureTheory.Category.MeasCat
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Category.CompleteLat
import Mathlib.Order.Category.FinBoolAlg
import Mathlib.Order.Category.OmegaCompletePartialOrder
import Mathlib.Order.Category.PartOrdEmb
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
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
import Mathlib.Topology.Order.Category.AlexDisc
import Mathlib.Topology.UniformSpace.CompareReals
import Std.Time.DateTime.Timestamp
import Batteries.Control.Nondet.Basic
import Lean.Meta.Tactic.Rewrite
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
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.QuaternionBasis
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.Algebra.Star.LinearMap
import Mathlib.AlgebraicGeometry.Cover.Directed
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.AlgebraicGeometry.Morphisms.UniversallyInjective
import Mathlib.AlgebraicGeometry.Morphisms.WeaklyEtale
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.Topology
import Mathlib.AlgebraicGeometry.Sites.Affine
import Mathlib.AlgebraicGeometry.Sites.Etale
import Mathlib.AlgebraicGeometry.Sites.Fpqc
import Mathlib.AlgebraicTopology.SimplicialCategory.Basic
import Mathlib.AlgebraicTopology.SimplicialSet.Coskeletal
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.Ext
import Mathlib.CategoryTheory.Abelian.GrothendieckAxioms.Sheaf
import Mathlib.CategoryTheory.Action
import Mathlib.CategoryTheory.Bicategory.Adjunction.Cat
import Mathlib.CategoryTheory.Bicategory.Functor.LocallyDiscrete
import Mathlib.CategoryTheory.Bicategory.NaturalTransformation.Pseudo
import Mathlib.CategoryTheory.Category.Cat.Terminal
import Mathlib.CategoryTheory.Category.ReflQuiv
import Mathlib.CategoryTheory.Center.Basic
import Mathlib.CategoryTheory.CofilteredSystem
import Mathlib.CategoryTheory.Comma.CatCommSq
import Mathlib.CategoryTheory.Comma.Over.StrictInitial
import Mathlib.CategoryTheory.ComposableArrows.One
import Mathlib.CategoryTheory.ComposableArrows.Two
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.Core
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
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.DayConvolution
import Mathlib.CategoryTheory.MorphismProperty.CommaSites
import Mathlib.CategoryTheory.Preadditive.FreydCategory.Homotopy
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.CategoryTheory.Presentable.Finite
import Mathlib.CategoryTheory.Shift.Adjunction
import Mathlib.CategoryTheory.Sites.Descent.DescentData
import Mathlib.CategoryTheory.Sites.Subcanonical
import Mathlib.CategoryTheory.Sites.SubcanonicalOver
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.Quiver.Arborescence
import Mathlib.Combinatorics.Quiver.ConnectedComponent
import Mathlib.Combinatorics.Quiver.Covering
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Finset.MulAntidiagonal
import Mathlib.Data.Finset.SMulAntidiagonal
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Num.Lemmas
import Mathlib.Data.Ordering.Lemmas
import Mathlib.Data.PFun
import Mathlib.Data.TwoPointing
import Mathlib.Data.Vector3
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Algebra.SmoothFunctions
import Mathlib.Geometry.Manifold.Sheaf.Basic
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.FreeGroup.IsFreeGroup
import Mathlib.LinearAlgebra.CliffordAlgebra.Star
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.LinearAlgebra.QuadraticForm.Prod
import Mathlib.LinearAlgebra.RootSystem.Hom
import Mathlib.LinearAlgebra.TensorAlgebra.ToTensorPower
import Mathlib.LinearAlgebra.TensorProduct.Decomposition
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.InfiniteAdeleRing
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.PellMatiyasevic
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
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
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Category.CompHaus.Frm
import Mathlib.Topology.Category.Profinite.AsLimit
import Mathlib.Topology.Category.Profinite.CofilteredLimit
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
public import Definitions.Def_AlgebraicGeometry_TwoAffineOpenCover
import Definitions.Def_AlgebraicGeometry_TwoChartCech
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
namespace P2MW.S_AlgebraicGeometry_Scheme_exists_iso_pullback_snd_specMap_quotient_comp_fst_fst_eq_id

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

theorem solution
    {k : Type u} [Field k] {A : Scheme.{u}} (f : A ⟶ Spec (CommRingCat.of k))
    (B : Type u) [CommRing B] [Algebra k B] (i : Spec (CommRingCat.of B) ⟶ A)
    (hi : i ≫ f = Spec.map (CommRingCat.ofHom (algebraMap k B)))
    (𝔪 : Ideal B) [𝔪.IsMaximal] (χ : B →ₐ[k] k) (hχ : ∀ b : B, b ∈ 𝔪 ↔ χ b = 0) :
    ∃ (Φ : A ⟶ pullback (pullback.snd f (i ≫ f)) (Scheme.TwoAffineOpenCover.specMap B (B ⧸ 𝔪))),
      IsIso Φ ∧
      Φ ≫ pullback.fst (pullback.snd f (i ≫ f)) (Scheme.TwoAffineOpenCover.specMap B (B ⧸ 𝔪)) ≫ pullback.fst f (i ≫ f) = 𝟙 A ∧
      Φ ≫ pullback.fst (pullback.snd f (i ≫ f)) (Scheme.TwoAffineOpenCover.specMap B (B ⧸ 𝔪)) ≫ pullback.snd f (i ≫ f) =
        f ≫ Spec.map (CommRingCat.ofHom χ.toRingHom) ∧
      Φ ≫ pullback.snd (pullback.snd f (i ≫ f)) (Scheme.TwoAffineOpenCover.specMap B (B ⧸ 𝔪)) =
        f ≫ Spec.map (CommRingCat.ofHom (Ideal.Quotient.lift 𝔪 χ.toRingHom (fun b hb => (hχ b).mp hb))) ∧
      ∀ N : (pullback f f).Modules,
        Nonempty ((Scheme.Modules.pullback Φ).obj
          ((Scheme.Modules.pullback (pullback.fst (pullback.snd f (i ≫ f)) (Scheme.TwoAffineOpenCover.specMap B (B ⧸ 𝔪)))).obj
            ((Scheme.Modules.pullback
              (pullback.lift (pullback.fst f (i ≫ f)) (pullback.snd f (i ≫ f) ≫ i)
                (by rw [Category.assoc]; exact pullback.condition))).obj N)) ≅
          (Scheme.Modules.pullback
            (pullback.lift (𝟙 A) (f ≫ Spec.map (CommRingCat.ofHom χ.toRingHom) ≫ i)
              (by rw [Category.id_comp, Category.assoc, Category.assoc, hi, ← Spec.map_comp, ← CommRingCat.ofHom_comp,
                    show χ.toRingHom.comp (algebraMap k B) = RingHom.id k from RingHom.ext fun x => χ.commutes x,
                    CommRingCat.ofHom_id, Spec.map_id, Category.comp_id]))).obj N) := by
  classical

  let P := pullback f (i ≫ f)
  let ϖ := pullback.snd f (i ≫ f)
  let σ := Scheme.TwoAffineOpenCover.specMap B (B ⧸ 𝔪)
  let χ' : B ⧸ 𝔪 →+* k := Ideal.Quotient.lift 𝔪 χ.toRingHom (fun b hb => (hχ b).mp hb)

  have key : (algebraMap k (B ⧸ 𝔪)).comp χ.toRingHom = Ideal.Quotient.mk 𝔪 := by
    ext b
    change algebraMap k (B ⧸ 𝔪) (χ b) = Ideal.Quotient.mk 𝔪 b
    rw [IsScalarTower.algebraMap_apply k B (B ⧸ 𝔪), Ideal.Quotient.algebraMap_eq, Ideal.Quotient.eq, hχ,
      map_sub, AlgHom.commutes, Algebra.algebraMap_self, RingHom.id_apply, sub_self]
  have hχ'mk : χ'.comp (Ideal.Quotient.mk 𝔪) = χ.toRingHom :=
    RingHom.ext fun b => Ideal.Quotient.lift_mk 𝔪 χ.toRingHom (fun b hb => (hχ b).mp hb)
  have hχ'alg : χ'.comp (algebraMap k (B ⧸ 𝔪)) = RingHom.id k := by
    ext x
    change χ' (algebraMap k (B ⧸ 𝔪) x) = x
    rw [IsScalarTower.algebraMap_apply k B (B ⧸ 𝔪), Ideal.Quotient.algebraMap_eq, Ideal.Quotient.lift_mk]
    exact χ.commutes x
  have halgχ' : (algebraMap k (B ⧸ 𝔪)).comp χ' = RingHom.id (B ⧸ 𝔪) := by
    apply Ideal.Quotient.ringHom_ext
    rw [RingHom.comp_assoc, hχ'mk, key, RingHom.id_comp]

  have hσk : σ ≫ Spec.map (CommRingCat.ofHom (algebraMap k B)) =
      Spec.map (CommRingCat.ofHom (algebraMap k (B ⧸ 𝔪))) := by
    show Spec.map (CommRingCat.ofHom (algebraMap B (B ⧸ 𝔪))) ≫ _ = _
    rw [← Spec.map_comp, ← CommRingCat.ofHom_comp, ← IsScalarTower.algebraMap_eq k B (B ⧸ 𝔪)]
  have hstr : pullback.fst ϖ σ ≫ pullback.fst f (i ≫ f) ≫ f =
      pullback.snd ϖ σ ≫ Spec.map (CommRingCat.ofHom (algebraMap k (B ⧸ 𝔪))) := by
    calc pullback.fst ϖ σ ≫ pullback.fst f (i ≫ f) ≫ f
        = pullback.fst ϖ σ ≫ pullback.snd f (i ≫ f) ≫ (i ≫ f) := by rw [pullback.condition]
      _ = pullback.fst ϖ σ ≫ pullback.snd f (i ≫ f) ≫ Spec.map (CommRingCat.ofHom (algebraMap k B)) :=
          congrArg (fun t => pullback.fst ϖ σ ≫ (pullback.snd f (i ≫ f) ≫ t)) hi
      _ = (pullback.fst ϖ σ ≫ ϖ) ≫ Spec.map (CommRingCat.ofHom (algebraMap k B)) := (Category.assoc _ _ _).symm
      _ = (pullback.snd ϖ σ ≫ σ) ≫ Spec.map (CommRingCat.ofHom (algebraMap k B)) := by rw [pullback.condition]
      _ = pullback.snd ϖ σ ≫ Spec.map (CommRingCat.ofHom (algebraMap k (B ⧸ 𝔪))) := by rw [Category.assoc, hσk]

  have h1 : 𝟙 A ≫ f = (f ≫ Spec.map (CommRingCat.ofHom χ.toRingHom)) ≫ (i ≫ f) := by
    rw [Category.id_comp, Category.assoc, hi, ← Spec.map_comp, ← CommRingCat.ofHom_comp,
      show χ.toRingHom.comp (algebraMap k B) = RingHom.id k from RingHom.ext fun x => χ.commutes x,
      CommRingCat.ofHom_id, Spec.map_id, Category.comp_id]
  let Φ₁ : A ⟶ P := pullback.lift (𝟙 A) (f ≫ Spec.map (CommRingCat.ofHom χ.toRingHom)) h1
  have h2 : Φ₁ ≫ ϖ = (f ≫ Spec.map (CommRingCat.ofHom χ')) ≫ σ := by
    rw [pullback.lift_snd, Category.assoc]
    congr 1
    change Spec.map _ = Spec.map _ ≫ Spec.map (CommRingCat.ofHom (algebraMap B (B ⧸ 𝔪)))
    rw [← Spec.map_comp, ← CommRingCat.ofHom_comp, Ideal.Quotient.algebraMap_eq 𝔪, hχ'mk]
  let Φ : A ⟶ pullback ϖ σ := pullback.lift Φ₁ (f ≫ Spec.map (CommRingCat.ofHom χ')) h2
  have e1 : Φ ≫ pullback.fst ϖ σ ≫ pullback.fst f (i ≫ f) = 𝟙 A := by
    rw [← Category.assoc, pullback.lift_fst, pullback.lift_fst]
  have e2 : Φ ≫ pullback.fst ϖ σ ≫ pullback.snd f (i ≫ f) = f ≫ Spec.map (CommRingCat.ofHom χ.toRingHom) := by
    rw [← Category.assoc, pullback.lift_fst, pullback.lift_snd]
  have e3 : Φ ≫ pullback.snd ϖ σ = f ≫ Spec.map (CommRingCat.ofHom χ') := pullback.lift_snd _ _ _

  let Ψ : pullback ϖ σ ⟶ A := pullback.fst ϖ σ ≫ pullback.fst f (i ≫ f)
  have hΨΦ : Ψ ≫ Φ = 𝟙 _ := by
    apply pullback.hom_ext
    · apply pullback.hom_ext
      · rw [Category.assoc, Category.assoc, Category.id_comp]
        show Ψ ≫ Φ ≫ pullback.fst ϖ σ ≫ pullback.fst f (i ≫ f) = _
        rw [e1, Category.comp_id]
      · rw [Category.assoc, Category.assoc, Category.id_comp]
        show Ψ ≫ Φ ≫ pullback.fst ϖ σ ≫ pullback.snd f (i ≫ f) = _
        rw [e2]
        show (pullback.fst ϖ σ ≫ pullback.fst f (i ≫ f)) ≫ f ≫ Spec.map _ = _
        rw [Category.assoc, ← Category.assoc (pullback.fst f (i ≫ f)), ← Category.assoc, hstr, Category.assoc,
          ← Spec.map_comp, ← CommRingCat.ofHom_comp, key]
        exact pullback.condition.symm
    · rw [Category.assoc, Category.id_comp, e3]
      show (pullback.fst ϖ σ ≫ pullback.fst f (i ≫ f)) ≫ f ≫ Spec.map _ = _
      rw [Category.assoc, ← Category.assoc (pullback.fst f (i ≫ f)), ← Category.assoc, hstr, Category.assoc,
        ← Spec.map_comp, ← CommRingCat.ofHom_comp, halgχ', CommRingCat.ofHom_id, Spec.map_id, Category.comp_id]
  haveI : IsIso Φ := ⟨⟨Ψ, by rw [show Φ ≫ Ψ = Φ ≫ pullback.fst ϖ σ ≫ pullback.fst f (i ≫ f) from rfl, e1], hΨΦ⟩⟩
  refine ⟨Φ, inferInstance, e1, e2, e3, fun N => ?_⟩

  have hs : (Φ ≫ pullback.fst ϖ σ) ≫ pullback.lift (pullback.fst f (i ≫ f)) (pullback.snd f (i ≫ f) ≫ i)
        (by rw [Category.assoc]; exact pullback.condition) =
      pullback.lift (𝟙 A) (f ≫ Spec.map (CommRingCat.ofHom χ.toRingHom) ≫ i)
        (by rw [Category.id_comp, Category.assoc, Category.assoc, hi, ← Spec.map_comp, ← CommRingCat.ofHom_comp,
              show χ.toRingHom.comp (algebraMap k B) = RingHom.id k from RingHom.ext fun x => χ.commutes x,
              CommRingCat.ofHom_id, Spec.map_id, Category.comp_id]) := by
    apply pullback.hom_ext
    · simp only [Φ, Φ₁, Category.assoc, pullback.lift_fst, Category.comp_id]
    · simp only [Φ, Φ₁, Category.assoc, pullback.lift_fst, pullback.lift_snd, pullback.lift_snd_assoc]
  exact ⟨(Scheme.Modules.pullbackComp Φ (pullback.fst ϖ σ)).app _ ≪≫
    (Scheme.Modules.pullbackComp (Φ ≫ pullback.fst ϖ σ) _).app N ≪≫ (Scheme.Modules.pullbackCongr hs).app N⟩
