module
import Mathlib.Algebra.AddConstMap.Basic
import Mathlib.Algebra.Category.BoolRing
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.FGModuleCat.EssentiallySmall
import Mathlib.Algebra.Category.Grp.Zero
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.HopfAlgCat.Basic
import Mathlib.Algebra.Category.ModuleCat.ExteriorPower
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.Homology.DerivedCategory.Basic
import Mathlib.Algebra.Homology.LocalCohomology
import Mathlib.Algebra.Homology.SpectralObject.Basic
import Mathlib.Algebra.Homology.SpectralSequence.Basic
import Mathlib.Algebra.Lie.Cochain
import Mathlib.Algebra.Lie.Derivation.Basic
import Mathlib.Algebra.Lie.Weights.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.Sites.AffineEtale
import Mathlib.AlgebraicGeometry.Sites.Proetale
import Mathlib.AlgebraicGeometry.Sites.SmallAffineZariski
public import Mathlib.AlgebraicTopology.EilenbergSteenrod
import Mathlib.AlgebraicTopology.Quasicategory.TwoTruncated
import Mathlib.AlgebraicTopology.SimplexCategory.GeneratorsRelations.Basic
import Mathlib.AlgebraicTopology.SimplexCategory.SemiSimplexCategory
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.AlgebraicTopology.SimplicialNerve
import Mathlib.AlgebraicTopology.SimplicialObject.Split
import Mathlib.AlgebraicTopology.SimplicialSet.HomotopyCat
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.l2Space
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Normed.Unbundled.AlgebraNorm
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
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
import Mathlib.CategoryTheory.Groupoid.Subgroupoid
import Mathlib.CategoryTheory.Join.Basic
import Mathlib.CategoryTheory.Limits.FormalCoproducts.Basic
import Mathlib.CategoryTheory.Limits.Indization.Category
import Mathlib.CategoryTheory.Limits.Shapes.Pullback.Categorical.Basic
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
import Mathlib.Combinatorics.Colex
import Mathlib.Combinatorics.Digraph.Basic
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.Quiver.Schreier
import Mathlib.Combinatorics.SimpleGraph.Finsubgraph
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Young.SemistandardTableau
import Mathlib.Computability.Reduce
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.PEquiv
import Mathlib.Data.PSigma.Order
import Mathlib.Data.Semiquot
import Mathlib.Data.Set.FiniteExhaustion
import Mathlib.Data.Sigma.Order
import Mathlib.Dynamics.Circle.RotationNumber.TranslationNumber
import Mathlib.Geometry.Convex.ConvexSpace.AffineMap
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Algebra.LeftInvariantDerivation
import Mathlib.Geometry.Manifold.PartitionOfUnity
import Mathlib.GroupTheory.DivisibleHull
import Mathlib.GroupTheory.FreeGroup.NielsenSchreier
import Mathlib.GroupTheory.GroupExtension.Defs
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.MonoidLocalization.Order
import Mathlib.GroupTheory.Perm.Centralizer
import Mathlib.LinearAlgebra.BilinearForm.Isometry
import Mathlib.LinearAlgebra.QuadraticForm.QuadraticModuleCat
import Mathlib.LinearAlgebra.RootSystem.RootPairingCat
import Mathlib.MeasureTheory.Category.MeasCat
import Mathlib.MeasureTheory.Measure.AddContent
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Graph
import Mathlib.ModelTheory.PartialEquiv
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.HeckeRing.Defs
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.Basic
import Mathlib.NumberTheory.Padics.Measure.Basic
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Booleanisation
import Mathlib.Order.Category.CompleteLat
import Mathlib.Order.Category.FinBoolAlg
import Mathlib.Order.Category.OmegaCompletePartialOrder
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.CompleteSublattice
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Heyting.Regular
import Mathlib.Order.Interval.Lex
import Mathlib.Order.PFilter
import Mathlib.Order.Partition.Basic
import Mathlib.Order.Quotient
import Mathlib.Order.Shrink
import Mathlib.Order.Sublocale
import Mathlib.Order.SuccPred.Tree
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Category.SFinKer
import Mathlib.Probability.ProbabilityMassFunction.Basic
import Mathlib.Probability.Process.Filtration
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.DedekindDomain.FiniteAdeleRing
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.GradedAlgebra.AlgHom
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.SetTheory.ZFC.Class
public import Mathlib.Tactic.ENatToNat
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
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.MetricSpace.BundledFun
import Mathlib.Topology.Order.Category.AlexDisc
import Mathlib.Topology.Order.Hom.Esakia
import Mathlib.Topology.Order.LawsonTopology
import Mathlib.Topology.Sets.Order
import Mathlib.Topology.WithTopology
import Std.Time.DateTime.Timestamp
import Batteries.Control.Nondet.Basic
import Lean.Meta.Tactic.Rewrite
import Mathlib.Algebra.Category.BialgCat.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.AB
import Mathlib.Algebra.Category.ModuleCat.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.HomotopyCategory.Acyclic
import Mathlib.Algebra.Homology.HomotopyCategory.MappingCocone
import Mathlib.Algebra.Homology.HomotopyCategory.SingleFunctors
import Mathlib.Algebra.Homology.HomotopyCategory.Triangulated
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Homology.SpectralSequence.ComplexShape
import Mathlib.Algebra.Lie.Engel
import Mathlib.Algebra.Lie.NonUnitalNonAssocAlgebra
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Module.Archimedean
import Mathlib.Algebra.Order.Monoid.PNat
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.Divisibility.Lemmas
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicGeometry.Morphisms.WeaklyEtale
import Mathlib.AlgebraicGeometry.RelativeGluing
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
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.Distribution.TemperateGrowth
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Group.ZeroAtInfty
import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.Normed.Module.Bases
import Mathlib.Analysis.Normed.Unbundled.RingSeminorm
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.GrothendieckAxioms.Sheaf
import Mathlib.CategoryTheory.Action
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
import Mathlib.Combinatorics.Young.YoungDiagram
import Mathlib.Computability.Halting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Finset.Slice
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.BitIndices
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Ordering.Lemmas
import Mathlib.Data.TwoPointing
import Mathlib.Data.Vector3
import Mathlib.Geometry.Convex.ConvexSpace.Defs
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.BumpFunction
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.VectorBundle.ContMDiffSection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.DoubleCoset
import Mathlib.GroupTheory.EckmannHilton
import Mathlib.GroupTheory.FreeGroup.IsFreeGroup
import Mathlib.GroupTheory.Nilpotent
import Mathlib.GroupTheory.NoncommCoprod
import Mathlib.GroupTheory.Perm.Cycle.PossibleTypes
import Mathlib.GroupTheory.Perm.DomMulAct
import Mathlib.LinearAlgebra.Eigenspace.Pi
import Mathlib.LinearAlgebra.ExteriorPower.Basic
import Mathlib.LinearAlgebra.RootSystem.Hom
import Mathlib.MeasureTheory.Constructions.Cylinders
import Mathlib.MeasureTheory.Function.ConditionalExpectation.Real
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.MeasurableSpace.PreorderRestrict
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.MeasureTheory.SetSemiring
import Mathlib.ModelTheory.DirectLimit
import Mathlib.ModelTheory.Satisfiability
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.BoundedAtCusp
import Mathlib.NumberTheory.ModularForms.SlashInvariantForms
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.PellMatiyasevic
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Category.BoolAlg
import Mathlib.Order.Category.FinBddDistLat
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Nucleus
import Mathlib.Order.SemiconjSup
import Mathlib.Order.Types.Defs
import Mathlib.Order.UpperLower.Relative
import Mathlib.Probability.Kernel.Composition.KernelLemmas
import Mathlib.Probability.Kernel.Deterministic
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.DividedPowers.DPMorphism
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.GradedAlgebra.RingHom
import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.RingTheory.HopfAlgebra.Convolution
import Mathlib.RingTheory.HopfAlgebra.TensorProduct
import Mathlib.RingTheory.Nilpotent.Exp
import Mathlib.RingTheory.Radical.Basic
import Mathlib.SetTheory.Ordinal.Principal
import Mathlib.SetTheory.ZFC.Ordinal
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Group.CompactOpen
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
import Mathlib.Topology.MetricSpace.PartitionOfUnity
import Mathlib.Topology.Order.Hom.Basic
import Mathlib.Topology.Order.ScottTopology
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.Specialization
import Mathlib.Topology.UniformSpace.ProdApproximation
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Std.Time.DateTime.WallTime
import Definitions.Def_AlgebraicGeometry_OrderedAffineCoverCech
public import Definitions.Def_AlgebraicGeometry_OModulePresheafOfModules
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
namespace P2MW.S_AlgebraicGeometry_OModulePresheaf_d_zero_ofModules_eq_zero_iff_existsUnique

universe u

set_option autoImplicit false
section cechH0
open CategoryTheory CategoryTheory.Limits AlgebraicGeometry TopologicalSpace Opposite

namespace CechH0Sol

variable {R : Type u} [CommRing R] {V : Scheme.{u}} (π : V ⟶ Spec (.of R)) (M : V.Modules)
  (K : V.OrderedAffineCover)

theorem map_map {U U' U'' : V.Opens} (f : U' ⟶ U) (g : U'' ⟶ U') (k : U'' ⟶ U) (x : Γ(M, U)) :
    M.presheaf.map g.op (M.presheaf.map f.op x) = M.presheaf.map k.op x := by
  rw [← ConcreteCategory.comp_apply, ← Functor.map_comp, ← op_comp]
  rfl

theorem map_id' {U : V.Opens} (k : U ⟶ U) (x : Γ(M, U)) : M.presheaf.map k.op x = x := by
  have : k = 𝟙 U := Subsingleton.elim _ _
  subst this
  simp

def idx0 (i : K.ι) : K.Idx 0 :=
  ⟨fun _ => i, fun a b h => absurd h (by rw [Subsingleton.elim (α := Fin 1) a b]; exact lt_irrefl _)⟩

theorem exists_eq_idx0 (s : K.Idx 0) : ∃ i, s = idx0 K i :=
  ⟨s.1 0, Subtype.ext (funext fun j => by rw [Subsingleton.elim (α := Fin 1) j 0]; rfl)⟩

theorem le_inter_idx0 (i : K.ι) : K.U i ≤ K.inter (idx0 K i) := le_iInf fun _ => le_rfl

theorem inter_idx0_le (i : K.ι) : K.inter (idx0 K i) ≤ K.U i := K.inter_le _ 0

def idx1 {i j : K.ι} (h : i < j) : K.Idx 1 :=
  ⟨![i, j], Fin.strictMono_iff_lt_succ.2 fun k => by
    fin_cases k
    simpa using h⟩

theorem face_idx1_zero {i j : K.ι} (h : i < j) : K.face (idx1 K h) 0 = idx0 K j :=
  Subtype.ext (funext fun k => by
    rw [Subsingleton.elim (α := Fin 1) k 0, K.face_val]
    rfl)

theorem face_idx1_one {i j : K.ι} (h : i < j) : K.face (idx1 K h) 1 = idx0 K i :=
  Subtype.ext (funext fun k => by
    rw [Subsingleton.elim (α := Fin 1) k 0, K.face_val]
    rfl)

theorem inf_le_inter_idx1 {i j : K.ι} (h : i < j) : K.U i ⊓ K.U j ≤ K.inter (idx1 K h) :=
  le_iInf fun k => by
    fin_cases k
    · exact inf_le_left
    · exact inf_le_right

theorem map_congr_idx (c : (OModulePresheaf.ofModules π M).cochain K 0) {s s' : K.Idx 0} (h : s = s')
    {W : V.Opens} (f : W ⟶ K.inter s) (f' : W ⟶ K.inter s') :
    M.presheaf.map f.op (show Γ(M, K.inter s) from c s) = M.presheaf.map f'.op (show Γ(M, K.inter s') from c s') := by
  subst h
  rw [Subsingleton.elim f f']

theorem d_zero_apply (c : (OModulePresheaf.ofModules π M).cochain K 0) (t : K.Idx 1) :
    (OModulePresheaf.ofModules π M).d K 0 c t =
      M.presheaf.map (homOfLE (K.inter_le_inter_face t 0)).op (show Γ(M, K.inter (K.face t 0)) from c (K.face t 0)) -
      M.presheaf.map (homOfLE (K.inter_le_inter_face t 1)).op (show Γ(M, K.inter (K.face t 1)) from c (K.face t 1)) := by
  rw [OModulePresheaf.d_apply, Fin.sum_univ_two]
  simp only [Fin.val_zero, pow_zero, one_smul, Fin.val_one, pow_one, neg_smul, ← sub_eq_add_neg]
  rfl

noncomputable abbrev abSheaf : TopCat.Sheaf Ab V.carrier := ⟨M.presheaf, M.isSheaf⟩

noncomputable def sfam (c : (OModulePresheaf.ofModules π M).cochain K 0) (i : K.ι) : Γ(M, K.U i) :=
  M.presheaf.map (homOfLE (le_inter_idx0 K i)).op (show Γ(M, K.inter (idx0 K i)) from c (idx0 K i))

theorem sfam_def (c : (OModulePresheaf.ofModules π M).cochain K 0) (i : K.ι) : sfam π M K c i =
    M.presheaf.map (homOfLE (le_inter_idx0 K i)).op (show Γ(M, K.inter (idx0 K i)) from c (idx0 K i)) := rfl

theorem glue (c : (OModulePresheaf.ofModules π M).cochain K 0)
    (hcompat : TopCat.Presheaf.IsCompatible M.presheaf K.U (sfam π M K c)) :
    ∃! x : Γ(M, ⊤), ∀ i, M.presheaf.map (homOfLE (le_top : K.U i ≤ ⊤)).op x = sfam π M K c i :=
  TopCat.Sheaf.existsUnique_gluing' (abSheaf M) K.U ⊤ (fun i => homOfLE le_top) K.iSup_eq_top.ge _ hcompat

theorem main (c : (OModulePresheaf.ofModules π M).cochain K 0) :
    (OModulePresheaf.ofModules π M).d K 0 c = 0 ↔
      ∃! x : Γ(M, ⊤), ∀ s : K.Idx 0, c s = M.presheaf.map (homOfLE (le_top : K.inter s ≤ ⊤)).op x := by
  classical
  constructor
  · intro hd

    let sf : ∀ i, Γ(M, K.U i) := sfam π M K c
    have sf_def : ∀ i, sf i =
      M.presheaf.map (homOfLE (le_inter_idx0 K i)).op (show Γ(M, K.inter (idx0 K i)) from c (idx0 K i)) :=
      fun _ => rfl
    have hlt : ∀ {i j : K.ι} (h : i < j),
        M.presheaf.map (homOfLE (inf_le_left : K.U i ⊓ K.U j ≤ K.U i)).op (sf i) =
          M.presheaf.map (homOfLE (inf_le_right : K.U i ⊓ K.U j ≤ K.U j)).op (sf j) := by
      intro i j h
      have h0 := congrFun hd (idx1 K h)
      rw [d_zero_apply] at h0
      change _ - _ = (0 : Γ(M, K.inter (idx1 K h))) at h0
      rw [sub_eq_zero] at h0

      have h1 := congrArg (M.presheaf.map (homOfLE (inf_le_inter_idx1 K h)).op) h0
      have eL : M.presheaf.map (homOfLE (inf_le_left : K.U i ⊓ K.U j ≤ K.U i)).op (sf i) =
          M.presheaf.map (homOfLE (inf_le_inter_idx1 K h)).op
            (M.presheaf.map (homOfLE (K.inter_le_inter_face (idx1 K h) 1)).op
              (show Γ(M, K.inter (K.face (idx1 K h) 1)) from c (K.face (idx1 K h) 1))) := by
        rw [sf_def, map_map M _ _ (homOfLE (inf_le_left.trans (le_inter_idx0 K i))),
          map_congr_idx π M K c (face_idx1_one K h).symm (homOfLE (inf_le_left.trans (le_inter_idx0 K i)))
            (homOfLE ((inf_le_inter_idx1 K h).trans (K.inter_le_inter_face (idx1 K h) 1))),
          ← map_map M (homOfLE (K.inter_le_inter_face (idx1 K h) 1)) (homOfLE (inf_le_inter_idx1 K h))
            (homOfLE ((inf_le_inter_idx1 K h).trans (K.inter_le_inter_face (idx1 K h) 1)))]
      have eR : M.presheaf.map (homOfLE (inf_le_right : K.U i ⊓ K.U j ≤ K.U j)).op (sf j) =
          M.presheaf.map (homOfLE (inf_le_inter_idx1 K h)).op
            (M.presheaf.map (homOfLE (K.inter_le_inter_face (idx1 K h) 0)).op
              (show Γ(M, K.inter (K.face (idx1 K h) 0)) from c (K.face (idx1 K h) 0))) := by
        rw [sf_def, map_map M _ _ (homOfLE (inf_le_right.trans (le_inter_idx0 K j))),
          map_congr_idx π M K c (face_idx1_zero K h).symm (homOfLE (inf_le_right.trans (le_inter_idx0 K j)))
            (homOfLE ((inf_le_inter_idx1 K h).trans (K.inter_le_inter_face (idx1 K h) 0))),
          ← map_map M (homOfLE (K.inter_le_inter_face (idx1 K h) 0)) (homOfLE (inf_le_inter_idx1 K h))
            (homOfLE ((inf_le_inter_idx1 K h).trans (K.inter_le_inter_face (idx1 K h) 0)))]
      rw [eL, eR]
      exact h1.symm
    have hcompat : TopCat.Presheaf.IsCompatible M.presheaf K.U (sfam π M K c) := by
      intro i j
      show M.presheaf.map (Opens.infLELeft (K.U i) (K.U j)).op (sf i) =
        M.presheaf.map (Opens.infLERight (K.U i) (K.U j)).op (sf j)
      rcases lt_trichotomy i j with h | rfl | h
      · exact hlt h
      · rw [sf_def, map_map M _ _ (homOfLE (inf_le_left.trans (le_inter_idx0 K i))),
          map_map M _ _ (homOfLE (inf_le_left.trans (le_inter_idx0 K i)))]
      · have h' := congrArg (M.presheaf.map (homOfLE (le_of_eq (inf_comm (K.U i) (K.U j)))).op) (hlt h)
        simp only at h'
        rw [map_map M _ _ (Opens.infLERight (K.U i) (K.U j)),
          map_map M _ _ (Opens.infLELeft (K.U i) (K.U j))] at h'
        exact h'.symm
    obtain ⟨x, hx, huniq⟩ := glue π M K c hcompat
    refine ⟨x, fun s => ?_, fun y hy => huniq y fun i => ?_⟩
    · obtain ⟨i, rfl⟩ := exists_eq_idx0 K s
      have h2 := congrArg (M.presheaf.map (homOfLE (inter_idx0_le K i)).op) (hx i)
      rw [sfam_def, map_map M _ _ (homOfLE ((inter_idx0_le K i).trans le_top)),
        map_map M _ _ (homOfLE le_rfl), map_id'] at h2
      exact h2.symm
    · rw [sfam_def, hy (idx0 K i), map_map M _ _ (homOfLE le_top)]
  · rintro ⟨x, hx, -⟩
    funext t
    rw [d_zero_apply, hx, hx, map_map M _ _ (homOfLE le_top), map_map M _ _ (homOfLE le_top), sub_self]
    rfl

end CechH0Sol

theorem solution
    {R : Type u} [CommRing R] {V : Scheme.{u}} (π : V ⟶ Spec (.of R)) (M : V.Modules)
    (K : V.OrderedAffineCover) (c : (OModulePresheaf.ofModules π M).cochain K 0) :
    (OModulePresheaf.ofModules π M).d K 0 c = 0 ↔
      ∃! x : Γ(M, ⊤), ∀ s : K.Idx 0, c s = M.presheaf.map (homOfLE (le_top : K.inter s ≤ ⊤)).op x :=
  CechH0Sol.main π M K c

end cechH0
