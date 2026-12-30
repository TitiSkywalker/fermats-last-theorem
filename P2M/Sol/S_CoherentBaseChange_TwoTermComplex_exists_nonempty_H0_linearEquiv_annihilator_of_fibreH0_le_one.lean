module
import Batteries.Data.ByteArray
import Batteries.Recycling.RBTree.Basic
import Batteries.Tactic.OpenPrivate
import Mathlib.Algebra.AddConstMap.Basic
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.FGModuleCat.EssentiallySmall
import Mathlib.Algebra.Category.HopfAlgCat.Basic
import Mathlib.Algebra.Category.ModuleCat.FilteredColimits
import Mathlib.Algebra.Category.ModuleCat.Presheaf.ColimitFunctor
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Category.MonCat.Colimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Group.Equiv.Finite
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.Homology.DerivedCategory.Ext.Linear
import Mathlib.Algebra.Homology.HomotopyCategory.HomComplexCohomology
import Mathlib.Algebra.Homology.ShortComplex.Linear
import Mathlib.Algebra.Lie.Free
import Mathlib.Algebra.Lie.SemiDirect
import Mathlib.Algebra.Lie.Weights.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Subalgebra
import Mathlib.Algebra.Module.GradedModule
import Mathlib.Algebra.Module.Presentation.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Order.UpperLower
import Mathlib.Algebra.PresentedMonoid.Basic
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewPolynomial.Basic
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.Jacobian.Point
import Mathlib.AlgebraicGeometry.EllipticCurve.Projective.Point
import Mathlib.AlgebraicGeometry.Group.Affine
import Mathlib.AlgebraicGeometry.Modules.Tilde
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.Sites.ElladicCohomology
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.AlgebraicTopology.SimplicialObject.Split
import Mathlib.AlgebraicTopology.SimplicialSet.NerveCodiscrete
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.Fourier.FiniteAbelian.Orthogonality
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Normed.Module.MStructure
import Mathlib.Analysis.Normed.Unbundled.RingSeminorm
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.FreydMitchell
import Mathlib.CategoryTheory.Abelian.Pseudoelements
import Mathlib.CategoryTheory.DifferentialObject
import Mathlib.CategoryTheory.Groupoid.Subgroupoid
import Mathlib.CategoryTheory.Idempotents.Karoubi
import Mathlib.CategoryTheory.Limits.FintypeCat
import Mathlib.CategoryTheory.Limits.Shapes.FiniteMultiequalizer
import Mathlib.CategoryTheory.Limits.Shapes.Reflexive
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.Comma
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
import Mathlib.Combinatorics.SimpleGraph.Finsubgraph
import Mathlib.Combinatorics.SimpleGraph.Prod
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Computability.ContextFreeGrammar
import Mathlib.Computability.EpsilonNFA
import Mathlib.Computability.RegularExpressions
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Computability.TuringMachine.ToPartrec
import Mathlib.Data.BitVec
import Mathlib.Data.DFinsupp.FiniteInfinite
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.Finsupp.Pointwise
import Mathlib.Data.Fintype.WithTopBot
import Mathlib.Data.Holor
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.PNat.Factors
import Mathlib.Data.Semiquot
import Mathlib.Data.Set.Finite.Monad
import Mathlib.Data.TwoPointing
import Mathlib.Data.WSeq.Basic
import Mathlib.Dynamics.Circle.RotationNumber.TranslationNumber
import Mathlib.FieldTheory.Finite.Extension
import Mathlib.FieldTheory.IntermediateField.ExtendRight
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.Minpoly.ConjRootClass
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.FieldTheory.PurelyInseparable.AdjoinPthRoots
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Circumcenter
import Mathlib.Geometry.Manifold.Algebra.LeftInvariantDerivation
import Mathlib.Geometry.Manifold.Instances.Real
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.Geometry.Manifold.VectorBundle.ContMDiffSection
import Mathlib.GroupTheory.Abelianization.Finite
import Mathlib.GroupTheory.DivisibleHull
import Mathlib.GroupTheory.FreeGroup.Reduce
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.MonoidLocalization.GrothendieckGroup
import Mathlib.GroupTheory.PushoutI
import Mathlib.GroupTheory.SemidirectProduct
import Mathlib.GroupTheory.SpecificGroups.Quaternion
import Mathlib.InformationTheory.Hamming
import Mathlib.Lean.Thunk
import Mathlib.LinearAlgebra.BilinearForm.Isometry
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.ExteriorAlgebra.OfAlternating
import Mathlib.LinearAlgebra.FreeModule.ModN
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.RootSystem.RootPairingCat
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.LinearAlgebra.TensorPower.Symmetric
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.ModelTheory.Algebra.Ring.Basic
import Mathlib.ModelTheory.Arithmetic.Presburger.Basic
import Mathlib.ModelTheory.Graph
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.ClassNumber.FunctionField
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.DirichletCharacter.Orthogonality
import Mathlib.NumberTheory.HeckeRing.Defs
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.LevelOne.DimensionFormula
import Mathlib.NumberTheory.NumberField.AdeleRing
public import Mathlib.NumberTheory.NumberField.ClassNumber
import Mathlib.NumberTheory.Padics.Measure.Basic
import Mathlib.NumberTheory.RamificationInertia.Basic
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Booleanisation
import Mathlib.Order.Category.FinBoolAlg
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.CompleteSublattice
import Mathlib.Order.Heyting.Regular
import Mathlib.Order.Nucleus
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Composition.Comp
import Mathlib.Probability.Process.Filtration
import Mathlib.RepresentationTheory.Coinvariants
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.GroupLike
import Mathlib.RingTheory.DedekindDomain.Instances
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.IdealFilter.Topology
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPolynomial
import Mathlib.RingTheory.MvPolynomial.IrreducibleQuadratic
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.Perfectoid.BDeRham
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.Unramified.LocalStructure
import Mathlib.RingTheory.Valuation.AlgebraInstances
import Mathlib.RingTheory.Valuation.Extension
import Mathlib.RingTheory.WittVector.Isocrystal
import Mathlib.SetTheory.Lists
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.SetTheory.ZFC.Class
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Basic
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
import Mathlib.Topology.Category.FinTopCat
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib.Topology.Category.Profinite.Nobeling.Span
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.LocallyFinsupp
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
import Batteries.Control.Nondet.Basic
import Lean.Meta.Tactic.Rewrite
import Mathlib.Algebra.BigOperators.Ring.Nat
import Mathlib.Algebra.Category.BialgCat.Basic
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.FGModuleCat.Basic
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
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Module.Archimedean
import Mathlib.Algebra.Order.Monoid.PNat
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.QuaternionBasis
import Mathlib.Algebra.Ring.Divisibility.Lemmas
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.Algebra.SkewMonoidAlgebra.Single
import Mathlib.Algebra.SkewMonoidAlgebra.Support
import Mathlib.Algebra.Star.LinearMap
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.EllipticCurve.Jacobian.Formula
import Mathlib.AlgebraicGeometry.EllipticCurve.Projective.Formula
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.Topology
import Mathlib.AlgebraicGeometry.Sites.ConstantSheaf
import Mathlib.AlgebraicGeometry.Sites.Proetale
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.RCLike.Inner
import Mathlib.CategoryTheory.Abelian.GrothendieckAxioms.Indization
import Mathlib.CategoryTheory.Abelian.GrothendieckAxioms.Sheaf
import Mathlib.CategoryTheory.Abelian.GrothendieckCategory.HasExt
import Mathlib.CategoryTheory.Abelian.GrothendieckCategory.ModuleEmbedding.Opposite
import Mathlib.CategoryTheory.CodiscreteCategory
import Mathlib.CategoryTheory.Groupoid.Basic
import Mathlib.CategoryTheory.Groupoid.VertexGroup
import Mathlib.CategoryTheory.Idempotents.Basic
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Limits.Colimits
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.CategoryTheory.Sites.SheafCohomology.Basic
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
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.IsManifold.InteriorBoundary
import Mathlib.Geometry.Manifold.Sheaf.Basic
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Coprod.Basic
import Mathlib.GroupTheory.CoprodI
import Mathlib.GroupTheory.DoubleCoset
import Mathlib.GroupTheory.Nilpotent
import Mathlib.GroupTheory.SpecificGroups.Dihedral
import Mathlib.LinearAlgebra.CliffordAlgebra.Fold
import Mathlib.LinearAlgebra.CliffordAlgebra.Star
import Mathlib.LinearAlgebra.Eigenspace.Pi
import Mathlib.LinearAlgebra.ExteriorAlgebra.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Constructions
import Mathlib.LinearAlgebra.QuadraticForm.Prod
import Mathlib.LinearAlgebra.RootSystem.Hom
import Mathlib.LinearAlgebra.TensorAlgebra.ToTensorPower
import Mathlib.LinearAlgebra.TensorProduct.Decomposition
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.MeasureTheory.Constructions.Cylinders
import Mathlib.MeasureTheory.Function.ConditionalExpectation.Real
import Mathlib.MeasureTheory.MeasurableSpace.PreorderRestrict
import Mathlib.MeasureTheory.Measure.HasOuterApproxClosed
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ClassNumber.AdmissibleAbs
import Mathlib.NumberTheory.ClassNumber.AdmissibleCardPowDegree
import Mathlib.NumberTheory.ClassNumber.Finite
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.FunctionField
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.CuspFormSubmodule
import Mathlib.NumberTheory.ModularForms.Discriminant
import Mathlib.NumberTheory.MulChar.Duality
import Mathlib.NumberTheory.NumberField.Discriminant.Basic
import Mathlib.NumberTheory.NumberField.InfiniteAdeleRing
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.PellMatiyasevic
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.RamificationInertia.Galois
import Mathlib.NumberTheory.Real.GoldenRatio
import Mathlib.Order.Category.BoolAlg
import Mathlib.Order.Category.FinBddDistLat
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Quotient
import Mathlib.Order.SemiconjSup
import Mathlib.Order.Types.Defs
import Mathlib.Order.UpperLower.Relative
import Mathlib.Probability.Kernel.MeasurableLIntegral
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Rep.Res
import Mathlib.RingTheory.Binomial
import Mathlib.RingTheory.Coalgebra.GroupLike
import Mathlib.RingTheory.DedekindDomain.FiniteAdeleRing
import Mathlib.RingTheory.DedekindDomain.PID
import Mathlib.RingTheory.DividedPowers.DPMorphism
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.FreeCommRing
import Mathlib.RingTheory.GradedAlgebra.AlgHom
import Mathlib.RingTheory.GradedAlgebra.HomogeneousLocalization
import Mathlib.RingTheory.HahnSeries.PowerSeries
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.IdealFilter.Basic
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Perfectoid.FontaineTheta
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RingHom.Injective
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.TensorProduct.DirectLimitFG
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.Valuation.LocalSubring
import Mathlib.RingTheory.WittVector.FrobeniusFractionField
import Mathlib.RingTheory.ZariskisMainTheorem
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
import Mathlib.Topology.Category.Profinite.AsLimit
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.Category.Profinite.Nobeling.Basic
import Mathlib.Topology.ClopenBox
import Mathlib.Topology.MetricSpace.Cover
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.TietzeExtension
import Mathlib.Topology.UniformSpace.AbsoluteValue
import Mathlib.Topology.UniformSpace.ProdApproximation
import Std.Async.IO
import Std.Data
import Std.Http.Data.Headers
import Std.Internal.Do
import Std.Internal.UV.Signal
import Std.Internal.UV.System
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Std.Time
public import Definitions.Def_AlgebraicGeometry_CoherentBaseChange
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
namespace P2MW.S_CoherentBaseChange_TwoTermComplex_exists_nonempty_H0_linearEquiv_annihilator_of_fibreH0_le_one

set_option autoImplicit false

universe u

open TensorProduct

noncomputable section

namespace P2mTwoTermH0Ann

variable {R : Type u} [CommRing R]

section Nakayama

variable {V : Type u} [AddCommGroup V] [Module R V]

theorem span_one_tmul_eq_top (K : Type u) [CommRing K] [Algebra R K] (Q : Type u) [AddCommGroup Q]
    [Module R Q] : Submodule.span K (Set.range (TensorProduct.mk R K Q 1)) = ⊤ := by
  have h := (Submodule.baseChange_eq_span (p := (⊤ : Submodule R Q)) (A := K)).symm.trans
    (Submodule.baseChange_top (R := R) (M := Q) (A := K))
  rwa [Submodule.map_coe, Submodule.top_coe, Set.image_univ] at h

theorem exists_span_singleton (W : Submodule R V) (𝔭 : PrimeSpectrum R)
    (hle : Module.finrank 𝔭.asIdeal.ResidueField (𝔭.asIdeal.ResidueField ⊗[R] (V ⧸ W)) ≤ 1)
    [Module.Finite R V] :
    ∃ q : V, ∀ w : 𝔭.asIdeal.ResidueField ⊗[R] (V ⧸ W), ∃ c : 𝔭.asIdeal.ResidueField,
      c • ((1 : 𝔭.asIdeal.ResidueField) ⊗ₜ[R] Submodule.Quotient.mk q) = w := by
  set K := 𝔭.asIdeal.ResidueField
  set Q := V ⧸ W
  by_cases hall : ∀ v : V, ((1 : K) ⊗ₜ[R] Submodule.Quotient.mk v : K ⊗[R] Q) = 0
  · refine ⟨0, fun w => ⟨0, ?_⟩⟩
    have htop : (⊤ : Submodule K (K ⊗[R] Q)) = ⊥ := by
      rw [← span_one_tmul_eq_top K Q, Submodule.span_eq_bot]
      rintro _ ⟨x, rfl⟩
      induction x using Submodule.Quotient.induction_on with
      | _ v => exact hall v
    have hw : w = 0 := by
      have : w ∈ (⊤ : Submodule K (K ⊗[R] Q)) := Submodule.mem_top
      rwa [htop, Submodule.mem_bot] at this
    rw [hw, zero_smul]
  · push Not at hall
    obtain ⟨q, hq⟩ := hall
    refine ⟨q, fun w => ?_⟩
    have hspan : Submodule.span K {((1 : K) ⊗ₜ[R] Submodule.Quotient.mk q : K ⊗[R] Q)} = ⊤ := by
      apply Submodule.eq_top_of_finrank_eq
      refine le_antisymm (Submodule.finrank_le _) ?_
      rw [finrank_span_singleton hq]
      calc Module.finrank K (K ⊗[R] Q) ≤ 1 := hle
        _ = 1 := rfl
    have hw : w ∈ Submodule.span K {((1 : K) ⊗ₜ[R] Submodule.Quotient.mk q : K ⊗[R] Q)} := by
      rw [hspan]; exact Submodule.mem_top
    obtain ⟨c, hc⟩ := Submodule.mem_span_singleton.mp hw
    exact ⟨c, hc⟩

theorem exists_generator (W : Submodule R V) (𝔭 : PrimeSpectrum R) [Module.Finite R V]
    (hle : Module.finrank 𝔭.asIdeal.ResidueField (𝔭.asIdeal.ResidueField ⊗[R] (V ⧸ W)) ≤ 1) :
    ∃ (q : V) (h : R), h ∉ 𝔭.asIdeal ∧ ∀ v : V, ∃ r : R, h • v - r • q ∈ W := by
  set K := 𝔭.asIdeal.ResidueField
  obtain ⟨q, hq⟩ := exists_span_singleton W 𝔭 hle
  let W' : Submodule R V := W ⊔ R ∙ q
  let Q' := V ⧸ W'

  have hsub : Subsingleton (K ⊗[R] Q') := by
    let π : (V ⧸ W) →ₗ[R] Q' := Submodule.mapQ W W' LinearMap.id (le_sup_left.trans_eq (Submodule.comap_id W').symm)
    have hπ : ∀ v : V, π (Submodule.Quotient.mk v) = Submodule.Quotient.mk v := fun v => rfl
    have hzero : ∀ v : V, ((1 : K) ⊗ₜ[R] Submodule.Quotient.mk v : K ⊗[R] Q') = 0 := by
      intro v
      obtain ⟨c, hc⟩ := hq ((1 : K) ⊗ₜ[R] Submodule.Quotient.mk v)
      have h1 := congrArg (π.baseChange K) hc
      rw [map_smul, LinearMap.baseChange_tmul, LinearMap.baseChange_tmul, hπ, hπ] at h1
      rw [← h1]
      have hq0 : (Submodule.Quotient.mk q : Q') = 0 :=
        (Submodule.Quotient.mk_eq_zero W').mpr (Submodule.mem_sup_right (Submodule.mem_span_singleton_self q))
      rw [hq0, TensorProduct.tmul_zero, smul_zero]
    have htop : (⊤ : Submodule K (K ⊗[R] Q')) = ⊥ := by
      rw [← span_one_tmul_eq_top K Q', Submodule.span_eq_bot]
      rintro _ ⟨x, rfl⟩
      induction x using Submodule.Quotient.induction_on with
      | _ v => exact hzero v
    exact subsingleton_of_forall_eq 0 fun w => by
      have : w ∈ (⊤ : Submodule K (K ⊗[R] Q')) := Submodule.mem_top
      rwa [htop, Submodule.mem_bot] at this

  have hsupp : 𝔭 ∉ Module.support R Q' := by
    rw [Module.mem_support_iff_nontrivial_residueField_tensorProduct, not_nontrivial_iff_subsingleton]
    exact hsub
  rw [Module.support_eq_zeroLocus, PrimeSpectrum.mem_zeroLocus, Set.not_subset] at hsupp
  obtain ⟨h, hann, hnot⟩ := hsupp
  refine ⟨q, h, hnot, fun v => ?_⟩
  have h1 : h • (Submodule.Quotient.mk v : Q') = 0 :=
    Module.mem_annihilator.mp hann _
  rw [← Submodule.Quotient.mk_smul, Submodule.Quotient.mk_eq_zero, Submodule.mem_sup] at h1
  obtain ⟨y, hy, z, hz, hyz⟩ := h1
  obtain ⟨r, rfl⟩ := Submodule.mem_span_singleton.mp hz
  refine ⟨r, ?_⟩
  rw [← hyz, add_sub_cancel_right]
  exact hy

end Nakayama

section Coordinates

open scoped Classical
open Matrix

variable (G : CoherentBaseChange.TwoTermComplex.{u, u} R)

abbrev ι0 : Type u := Module.Free.ChooseBasisIndex R G.C0

abbrev ι1 : Type u := Module.Free.ChooseBasisIndex R G.C1

abbrev b0 : Module.Basis (ι0 G) R G.C0 := Module.Free.chooseBasis R G.C0

abbrev b1 : Module.Basis (ι1 G) R G.C1 := Module.Free.chooseBasis R G.C1

def Dm : Matrix (ι1 G) (ι0 G) R := LinearMap.toMatrix (b0 G) (b1 G) G.d

def W : Submodule R (ι0 G → R) := LinearMap.range (Matrix.mulVecLin (Dm G)ᵀ)

theorem row_mem_W (j : ι1 G) : (fun i => Dm G j i) ∈ W G := by
  refine LinearMap.mem_range.mpr ⟨Pi.single j 1, ?_⟩
  funext i
  rw [Matrix.mulVecLin_apply, Matrix.mulVec_single_one]
  rfl

theorem mem_W_iff (y : ι0 G → R) : y ∈ W G ↔ ∃ w : ι1 G → R, ∀ i, y i = ∑ j, Dm G j i * w j := by
  rw [W, LinearMap.mem_range]
  constructor
  · rintro ⟨w, rfl⟩
    exact ⟨w, fun i => by simp [Matrix.vecMul, dotProduct, mul_comm]⟩
  · rintro ⟨w, hw⟩
    refine ⟨w, funext fun i => ?_⟩
    rw [hw i]
    simp [Matrix.vecMul, dotProduct, mul_comm]

variable (B : Type u) [CommRing B] [Algebra R B]

def Kmat : Submodule B (ι0 G → B) := LinearMap.ker ((Dm G).map (algebraMap R B)).mulVecLin

theorem mem_Kmat_iff (x : ι0 G → B) :
    x ∈ Kmat G B ↔ ∀ j, ∑ i, algebraMap R B (Dm G j i) * x i = 0 := by
  rw [Kmat, LinearMap.mem_ker, Matrix.mulVecLin_apply]
  constructor
  · intro h j
    have := congrFun h j
    simpa [Matrix.mulVec, dotProduct] using this
  · intro h
    funext j
    simpa [Matrix.mulVec, dotProduct] using h j

abbrev β0 : Module.Basis (ι0 G) B (B ⊗[R] G.C0) := Algebra.TensorProduct.basis B (b0 G)

abbrev β1 : Module.Basis (ι1 G) B (B ⊗[R] G.C1) := Algebra.TensorProduct.basis B (b1 G)

theorem Dm_map_eq : (Dm G).map (algebraMap R B) = LinearMap.toMatrix (β0 G B) (β1 G B) (G.d.baseChange B) := by
  rw [Dm, LinearMap.toMatrix_baseChange]

theorem repr_baseChange (y : B ⊗[R] G.C0) :
    ((β1 G B).repr (G.d.baseChange B y) : ι1 G → B) = ((Dm G).map (algebraMap R B)) *ᵥ ((β0 G B).repr y) := by
  rw [Dm_map_eq, LinearMap.toMatrix_mulVec_repr]

theorem mem_H0_iff (y : B ⊗[R] G.C0) : y ∈ G.H0 B ↔ ((β0 G B).repr y : ι0 G → B) ∈ Kmat G B := by
  change y ∈ LinearMap.ker (G.d.baseChange B) ↔ _ ∈ LinearMap.ker _
  rw [LinearMap.mem_ker, LinearMap.mem_ker, Matrix.mulVecLin_apply, ← repr_baseChange]
  constructor
  · intro h; rw [h]; simp
  · intro h
    apply (β1 G B).repr.injective
    ext j
    have := congrFun h j
    exact this

def H0Equiv : G.H0 B ≃ₗ[B] Kmat G B :=
  (LinearEquiv.ofEq _ _ (by
    ext y
    rw [mem_H0_iff, Submodule.mem_comap]
    rfl)).trans ((β0 G B).equivFun.ofSubmodule' (Kmat G B))

def baseChangeCokerEquiv {P Q : Type u} [AddCommGroup P] [Module R P] [AddCommGroup Q] [Module R Q]
    (φ : P →ₗ[R] Q) (A : Type u) [CommRing A] [Algebra R A] :
    ((A ⊗[R] Q) ⧸ LinearMap.range (φ.baseChange A)) ≃ₗ[A] A ⊗[R] (Q ⧸ LinearMap.range φ) := by
  have hex : Function.Exact φ (LinearMap.range φ).mkQ := LinearMap.exact_map_mkQ_range φ
  have hsurj : Function.Surjective (LinearMap.range φ).mkQ := Submodule.mkQ_surjective _
  have hexA : Function.Exact (φ.baseChange A) ((LinearMap.range φ).mkQ.baseChange A) := by
    have h := lTensor_exact A hex hsurj
    rwa [← LinearMap.baseChange_eq_ltensor, ← LinearMap.baseChange_eq_ltensor] at h
  exact hexA.linearEquivOfSurjective (LinearMap.baseChange_surjective A hsurj)

theorem finrank_fibre_eq (𝔭 : PrimeSpectrum R) :
    Module.finrank 𝔭.asIdeal.ResidueField (𝔭.asIdeal.ResidueField ⊗[R] ((ι0 G → R) ⧸ W G)) = G.fibreH0 𝔭 := by
  haveI : Nontrivial R := ⟨⟨0, 1, fun h => 𝔭.isPrime.ne_top
    ((Ideal.eq_top_iff_one _).mpr (h ▸ 𝔭.asIdeal.zero_mem))⟩⟩
  set K := 𝔭.asIdeal.ResidueField
  set DK : Matrix (ι1 G) (ι0 G) K := (Dm G).map (algebraMap R K) with hDK

  have h1 : Module.finrank K (LinearMap.range (G.d.baseChange K)) + G.fibreH0 𝔭 = Fintype.card (ι0 G) := by
    have := LinearMap.finrank_range_add_finrank_ker (G.d.baseChange K)
    rw [Module.finrank_baseChange, Module.finrank_eq_card_basis (b0 G)] at this
    exact this
  have h2 : Module.finrank K (LinearMap.range (G.d.baseChange K)) = DK.rank := by
    rw [Matrix.rank_eq_finrank_range_toLin DK (β1 G K) (β0 G K), hDK, Dm_map_eq, Matrix.toLin_toMatrix]

  set δ : (ι1 G → R) →ₗ[R] (ι0 G → R) := (Dm G)ᵀ.mulVecLin with hδ
  have h3 : Module.finrank K (K ⊗[R] ((ι0 G → R) ⧸ W G)) =
      Module.finrank K ((K ⊗[R] (ι0 G → R)) ⧸ LinearMap.range (δ.baseChange K)) :=
    (baseChangeCokerEquiv δ K).symm.finrank_eq
  have h4 : Module.finrank K ((K ⊗[R] (ι0 G → R)) ⧸ LinearMap.range (δ.baseChange K)) +
      Module.finrank K (LinearMap.range (δ.baseChange K)) = Fintype.card (ι0 G) := by
    rw [Submodule.finrank_quotient_add_finrank, Module.finrank_baseChange, Module.finrank_fintype_fun_eq_card]
  have h5 : Module.finrank K (LinearMap.range (δ.baseChange K)) = DKᵀ.rank := by
    have hδ' : δ = Matrix.toLin (Pi.basisFun R (ι1 G)) (Pi.basisFun R (ι0 G)) (Dm G)ᵀ := by
      rw [hδ, Matrix.toLin_eq_toLin', Matrix.toLin'_apply']
    have hmat : LinearMap.toMatrix (Algebra.TensorProduct.basis K (Pi.basisFun R (ι1 G)))
        (Algebra.TensorProduct.basis K (Pi.basisFun R (ι0 G))) (δ.baseChange K) = DKᵀ := by
      rw [LinearMap.toMatrix_baseChange, hδ', LinearMap.toMatrix_toLin, hDK, Matrix.transpose_map]
    rw [Matrix.rank_eq_finrank_range_toLin DKᵀ (Algebra.TensorProduct.basis K (Pi.basisFun R (ι0 G)))
      (Algebra.TensorProduct.basis K (Pi.basisFun R (ι1 G))), ← hmat, Matrix.toLin_toMatrix]
  rw [Matrix.rank_transpose] at h5
  refine h3.trans ?_
  omega

end Coordinates

section Pairing

open scoped Classical
open Matrix

variable (G : CoherentBaseChange.TwoTermComplex.{u, u} R)
variable (B : Type u) [CommRing B] [Algebra R B]

def pair (v : ι0 G → R) (x : ι0 G → B) : B := ∑ i, algebraMap R B (v i) * x i

theorem pair_smul_left (r : R) (v : ι0 G → R) (x : ι0 G → B) :
    pair G B (r • v) x = algebraMap R B r * pair G B v x := by
  simp [pair, Finset.mul_sum, mul_assoc]

theorem pair_sub_left (v v' : ι0 G → R) (x : ι0 G → B) : pair G B (v - v') x = pair G B v x - pair G B v' x := by
  simp [pair, sub_mul, Finset.sum_sub_distrib]

theorem pair_single (i : ι0 G) (x : ι0 G → B) : pair G B (Pi.single i 1) x = x i := by
  rw [pair, Finset.sum_eq_single i]
  · simp
  · intro j _ hj; simp [hj]
  · intro h; exact absurd (Finset.mem_univ i) h

theorem pair_add_right (v : ι0 G → R) (x x' : ι0 G → B) : pair G B v (x + x') = pair G B v x + pair G B v x' := by
  simp [pair, mul_add, Finset.sum_add_distrib]

theorem pair_smul_right (b : B) (v : ι0 G → R) (x : ι0 G → B) : pair G B v (b • x) = b * pair G B v x := by
  simp [pair, Finset.mul_sum, mul_left_comm]

theorem pair_eq_zero_of_mem_W {y : ι0 G → R} (hy : y ∈ W G) {x : ι0 G → B} (hx : x ∈ Kmat G B) :
    pair G B y x = 0 := by
  obtain ⟨w, hw⟩ := (mem_W_iff G y).mp hy
  rw [mem_Kmat_iff] at hx
  have : pair G B y x = ∑ j, algebraMap R B (w j) * ∑ i, algebraMap R B (Dm G j i) * x i := by
    simp only [pair, hw, map_sum, map_mul, Finset.sum_mul, Finset.mul_sum]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun i _ => by ring
  rw [this]
  exact Finset.sum_eq_zero fun j _ => by rw [hx j, mul_zero]

variable (q : ι0 G → R) (h : R)

def J : Ideal R := (W G).comap (LinearMap.toSpanSingleton R (ι0 G → R) q)

theorem mem_J_iff (r : R) : r ∈ J G q ↔ r • q ∈ W G := Iff.rfl

def Φ : Kmat G B →ₗ[B] B where
  toFun x := pair G B q x
  map_add' x x' := pair_add_right G B q x x'
  map_smul' b x := pair_smul_right G B b q x

theorem Φ_apply (x : Kmat G B) : Φ G B q x = pair G B q x := rfl

variable {q h}
variable (hE : ∀ v : ι0 G → R, ∃ r : R, h • v - r • q ∈ W G) (hu : IsUnit (algebraMap R B h))
include hE hu

omit hE hu in

theorem pair_eq (v : ι0 G → R) (r : R) (hr : h • v - r • q ∈ W G) (x : Kmat G B) :
    algebraMap R B h * pair G B v x = algebraMap R B r * Φ G B q x := by
  have h0 := pair_eq_zero_of_mem_W G B hr x.2
  rw [pair_sub_left, pair_smul_left, pair_smul_left, sub_eq_zero] at h0
  rw [h0, Φ_apply]

theorem Φ_injective : Function.Injective (Φ G B q) := by
  intro x x' hxx'
  rw [← sub_eq_zero] at hxx' ⊢
  rw [← map_sub] at hxx'
  set y := x - x'
  apply Subtype.ext
  funext i
  obtain ⟨r, hr⟩ := hE (Pi.single i 1)
  have h1 := pair_eq G B (q := q) (h := h) (Pi.single i 1) r hr y
  rw [hxx', mul_zero, pair_single] at h1
  exact (hu.mul_right_eq_zero.mp h1).trans rfl

omit hE in
theorem Φ_mem (x : Kmat G B) : Φ G B q x ∈ ((J G q).map (algebraMap R B)).annihilator := by
  rw [Submodule.mem_annihilator]
  intro b hb
  refine Submodule.span_induction ?_ ?_ ?_ ?_ hb
  · rintro _ ⟨r, hr, rfl⟩
    have h1 := pair_eq G B (q := q) (h := h) (r • q) (h * r) (by
      rw [smul_smul, sub_self]; exact zero_mem _) x
    have h2 : pair G B (r • q) x = 0 := pair_eq_zero_of_mem_W G B hr x.2
    rw [h2, mul_zero, map_mul, mul_assoc] at h1
    rw [smul_eq_mul, mul_comm]
    exact (hu.mul_right_eq_zero.mp h1.symm)
  · simp
  · intro a b _ _ ha hb; rw [smul_add, ha, hb, add_zero]
  · intro a b _ hb; rw [smul_comm, hb, smul_zero]

theorem Φ_surjective (b : B) (hb : b ∈ ((J G q).map (algebraMap R B)).annihilator) :
    ∃ x : Kmat G B, Φ G B q x = b := by
  rw [Submodule.mem_annihilator] at hb
  have hkill : ∀ r ∈ J G q, algebraMap R B r * b = 0 := fun r hr => by
    rw [mul_comm]; exact hb _ (Ideal.mem_map_of_mem _ hr)
  choose rr hrr using hE
  obtain ⟨u, hu'⟩ := hu.exists_left_inv

  let x : ι0 G → B := fun i => u * algebraMap R B (rr (Pi.single i 1)) * b

  have hs : ∀ j, (∑ i, Dm G j i * rr (Pi.single i 1)) ∈ J G q := by
    intro j
    rw [mem_J_iff]
    have h1 : (∑ i, Dm G j i * rr (Pi.single i 1)) • q =
        h • (fun i => Dm G j i) - ∑ i, Dm G j i • (h • Pi.single i 1 - rr (Pi.single i 1) • q) := by
      have hrow : (fun i => Dm G j i) = ∑ i, Dm G j i • (Pi.single i 1 : ι0 G → R) := by
        funext k
        rw [Finset.sum_apply, Finset.sum_eq_single k]
        · simp
        · intro i _ hik; simp [Ne.symm hik]
        · intro hk; exact absurd (Finset.mem_univ k) hk
      conv_rhs => rw [hrow]
      rw [Finset.smul_sum, ← Finset.sum_sub_distrib, Finset.sum_smul]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [smul_sub, smul_smul, smul_smul, mul_comm h (Dm G j i), sub_sub_cancel, smul_smul, mul_comm]
    rw [h1]
    refine Submodule.sub_mem _ (Submodule.smul_mem _ _ (row_mem_W G j)) (Submodule.sum_mem _ fun i _ => ?_)
    exact Submodule.smul_mem _ _ (hrr _)
  have hx : x ∈ Kmat G B := by
    rw [mem_Kmat_iff]
    intro j
    have h1 : ∑ i, algebraMap R B (Dm G j i) * x i =
        u * b * algebraMap R B (∑ i, Dm G j i * rr (Pi.single i 1)) := by
      simp only [map_sum, map_mul, Finset.mul_sum]
      refine Finset.sum_congr rfl fun i _ => by ring
    rw [h1, mul_assoc, mul_comm b, hkill _ (hs j), mul_zero]
  refine ⟨⟨x, hx⟩, ?_⟩

  have ht : (h - ∑ i, q i * rr (Pi.single i 1)) ∈ J G q := by
    rw [mem_J_iff]
    have hq : q = ∑ i, q i • (Pi.single i 1 : ι0 G → R) := by
      funext k
      rw [Finset.sum_apply, Finset.sum_eq_single k]
      · simp
      · intro i _ hik; simp [Ne.symm hik]
      · intro hk; exact absurd (Finset.mem_univ k) hk
    have h1 : (h - ∑ i, q i * rr (Pi.single i 1)) • q =
        ∑ i, q i • (h • Pi.single i 1 - rr (Pi.single i 1) • q) := by
      rw [sub_smul, Finset.sum_smul]
      conv_lhs => rw [hq, Finset.smul_sum]
      rw [← Finset.sum_sub_distrib]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [smul_sub, smul_smul, smul_smul, mul_comm h, ← hq, smul_smul]
    rw [h1]
    exact Submodule.sum_mem _ fun i _ => Submodule.smul_mem _ _ (hrr _)
  have h2 := hkill _ ht
  rw [map_sub, sub_mul, sub_eq_zero] at h2
  rw [Φ_apply]
  change pair G B q x = b
  have h3 : pair G B q x = u * b * algebraMap R B (∑ i, q i * rr (Pi.single i 1)) := by
    simp only [x, map_sum, map_mul, Finset.mul_sum]
    refine Finset.sum_congr rfl fun i _ => by ring
  rw [h3, mul_assoc, mul_comm b, ← h2, ← mul_assoc, hu', one_mul]

def KmatEquivAnn : Kmat G B ≃ₗ[B] ((J G q).map (algebraMap R B)).annihilator :=
  LinearEquiv.ofBijective ((Φ G B q).codRestrict _ (Φ_mem G B hu))
    ⟨fun x x' hxx' => Φ_injective G B hE hu (congrArg Subtype.val hxx'),
     fun ⟨b, hb⟩ => by
      obtain ⟨x, hx⟩ := Φ_surjective G B hE hu b hb
      exact ⟨x, Subtype.ext hx⟩⟩

end Pairing

section Main

theorem main (G : CoherentBaseChange.TwoTermComplex.{u, u} R) (𝔭 : PrimeSpectrum R) (h𝔭 : G.fibreH0 𝔭 ≤ 1) :
    ∃ (h : R) (J : Ideal R), h ∉ 𝔭.asIdeal ∧
      ∀ (B : Type u) [CommRing B] [Algebra R B], IsUnit (algebraMap R B h) →
        Nonempty (G.H0 B ≃ₗ[B] (J.map (algebraMap R B)).annihilator) := by
  have hle : Module.finrank 𝔭.asIdeal.ResidueField
      (𝔭.asIdeal.ResidueField ⊗[R] ((ι0 G → R) ⧸ W G)) ≤ 1 := by
    rw [finrank_fibre_eq]; exact h𝔭
  obtain ⟨q, h, hnot, hE⟩ := exists_generator (W G) 𝔭 hle
  refine ⟨h, J G q, hnot, fun B _ _ hu => ⟨(H0Equiv G B).trans (KmatEquivAnn G B hE hu)⟩⟩

end Main

end P2mTwoTermH0Ann

end

theorem solution
    {R : Type u} [CommRing R] (G : CoherentBaseChange.TwoTermComplex.{u, u} R)
    (𝔭 : PrimeSpectrum R) (h𝔭 : G.fibreH0 𝔭 ≤ 1) :
    ∃ (h : R) (J : Ideal R), h ∉ 𝔭.asIdeal ∧
      ∀ (B : Type u) [CommRing B] [Algebra R B], IsUnit (algebraMap R B h) →
        Nonempty (G.H0 B ≃ₗ[B] (J.map (algebraMap R B)).annihilator) :=
  P2mTwoTermH0Ann.main G 𝔭 h𝔭
