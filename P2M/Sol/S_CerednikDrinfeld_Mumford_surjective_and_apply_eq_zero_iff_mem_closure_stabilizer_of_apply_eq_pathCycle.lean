module
import Batteries.Data.ByteArray
import Batteries.Data.NameSet
import Batteries.Recycling.RBTree.Basic
import Batteries.Tactic.OpenPrivate
import Mathlib.Algebra.AddConstMap.Equiv
import Mathlib.Algebra.Category.ModuleCat.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Group.Action.Option
import Mathlib.Algebra.Group.Action.Sigma
import Mathlib.Algebra.Group.Action.Sum
import Mathlib.Algebra.Group.Equiv.Finite
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.GroupWithZero.Action.ConjAct
import Mathlib.Algebra.Lie.Derivation.Basic
import Mathlib.Algebra.Lie.Free
import Mathlib.Algebra.Lie.Weights.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Subalgebra
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Action.Flag
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Positive.Field
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Order.Ring.Ordering.Defs
import Mathlib.Algebra.Order.UpperLower
import Mathlib.Algebra.PresentedMonoid.Basic
import Mathlib.Algebra.QuadraticAlgebra.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Star.Subsemiring
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.Cover.Open
import Mathlib.AlgebraicGeometry.EllipticCurve.Jacobian.Point
import Mathlib.AlgebraicGeometry.EllipticCurve.Projective.Point
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.AlgebraicTopology.SimplicialObject.Split
import Mathlib.AlgebraicTopology.SimplicialSet.NerveCodiscrete
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Complex.UnitDisc.Basic
import Mathlib.Analysis.Convex.Cone.Basic
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.Fourier.FiniteAbelian.Orthogonality
import Mathlib.Analysis.InnerProductSpace.ExteriorPower
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.Normed.Affine.ContinuousAffineMap
import Mathlib.Analysis.Normed.Algebra.TrivSqZeroExt
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.Normed.Module.PiTensorProduct.ProjectiveSeminorm
import Mathlib.Analysis.Quaternion
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Analysis.VonNeumannAlgebra.Basic
import Mathlib.CategoryTheory.Action.Continuous
import Mathlib.CategoryTheory.Bicategory.LocallyDiscrete
import Mathlib.CategoryTheory.Galois.Action
import Mathlib.CategoryTheory.Groupoid.Subgroupoid
import Mathlib.CategoryTheory.Limits.Shapes.FiniteMultiequalizer
import Mathlib.CategoryTheory.Limits.Shapes.Reflexive
import Mathlib.CategoryTheory.Limits.Shapes.WideEqualizers
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Mod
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
import Mathlib.Combinatorics.Quiver.Schreier
import Mathlib.Combinatorics.SimpleGraph.Coloring.EdgeLabeling
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Finite
import Mathlib.Combinatorics.SimpleGraph.Ends.Defs
import Mathlib.Combinatorics.SimpleGraph.Extremal.Turan
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Combinatorics.Young.YoungDiagram
import Mathlib.Computability.ContextFreeGrammar
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Computability.TuringMachine.ToPartrec
import Mathlib.Data.DFinsupp.FiniteInfinite
import Mathlib.Data.FP.Basic
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.Finsupp.MonomialOrder.DegLex
import Mathlib.Data.Fintype.Shrink
import Mathlib.Data.Fintype.WithTopBot
import Mathlib.Data.Holor
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.PNat.Factors
import Mathlib.Data.Set.Finite.Monad
import Mathlib.Data.TwoPointing
import Mathlib.Data.WSeq.Basic
import Mathlib.FieldTheory.AbsoluteGaloisGroup
import Mathlib.FieldTheory.Minpoly.ConjRootClass
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Circumcenter
import Mathlib.Geometry.Manifold.Algebra.LeftInvariantDerivation
import Mathlib.Geometry.Manifold.Immersion
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.Geometry.Manifold.Submersion
import Mathlib.Geometry.Manifold.VectorBundle.ContMDiffSection
import Mathlib.GroupTheory.Coxeter.Basic
import Mathlib.GroupTheory.FiniteIndexNormalSubgroup
import Mathlib.GroupTheory.FreeGroup.Reduce
import Mathlib.GroupTheory.GroupAction.DomAct.ActionHom
import Mathlib.GroupTheory.GroupAction.OfQuotient
import Mathlib.GroupTheory.GroupAction.SubMulAction.Combination
import Mathlib.GroupTheory.HNNExtension
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.MonoidLocalization.GrothendieckGroup
import Mathlib.GroupTheory.PushoutI
import Mathlib.GroupTheory.RegularWreathProduct
import Mathlib.GroupTheory.SpecificGroups.Quaternion
import Mathlib.GroupTheory.SpecificGroups.ZGroup
import Mathlib.InformationTheory.Hamming
import Mathlib.Lean.Thunk
import Mathlib.LinearAlgebra.CliffordAlgebra.SpinGroup
import Mathlib.LinearAlgebra.Projectivization.Subspace
import Mathlib.LinearAlgebra.RootSystem.Hom
import Mathlib.LinearAlgebra.SymplecticGroup
import Mathlib.LinearAlgebra.TensorPower.Symmetric
import Mathlib.MeasureTheory.Function.LpSpace.DomAct.Basic
import Mathlib.MeasureTheory.Measure.MeasuredSets
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.MeasureTheory.VectorMeasure.Basic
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
import Mathlib.NumberTheory.ModularForms.NormTrace
import Mathlib.NumberTheory.NumberField.CanonicalEmbedding.FundamentalCone
public import Mathlib.NumberTheory.NumberField.ClassNumber
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Booleanisation
import Mathlib.Order.Category.FinBoolAlg
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.PFilter
import Mathlib.Order.Partition.Basic
import Mathlib.Order.Sublocale
import Mathlib.Order.SuccPred.Tree
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Defs
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.Homogeneous.Subsemiring
import Mathlib.RingTheory.GradedAlgebra.HomogeneousLocalization
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Convolution
import Mathlib.RingTheory.HopfAlgebra.GroupLike
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPowerSeries.Inverse
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.Spectrum.Prime.ConstructibleSet
import Mathlib.RingTheory.WittVector.Truncated
import Mathlib.SetTheory.Descriptive.Tree
import Mathlib.SetTheory.Lists
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.SetTheory.ZFC.Class
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Defs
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
import Mathlib.Topology.Algebra.RestrictedProduct.Basic
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.CWComplex.Classical.Basic
import Mathlib.Topology.Category.FinTopCat
import Mathlib.Topology.Category.Profinite.Nobeling.Span
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.Homotopy.HomotopyGroup
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.Sets.Order
import Mathlib.Topology.Sheaves.CommRingCat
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
import Mathlib.Algebra.AddConstMap.Basic
import Mathlib.Algebra.BigOperators.Ring.Nat
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Topology.Basic
import Mathlib.Algebra.Exact
import Mathlib.Algebra.FreeNonUnitalNonAssocAlgebra
import Mathlib.Algebra.Group.Action.Pointwise.Set.Finite
import Mathlib.Algebra.Group.NatPowAssoc
import Mathlib.Algebra.Group.PNatPowAssoc
import Mathlib.Algebra.Group.Submonoid.Finsupp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Jordan.Basic
import Mathlib.Algebra.Lie.Engel
import Mathlib.Algebra.Lie.NonUnitalNonAssocAlgebra
import Mathlib.Algebra.Lie.UniversalEnveloping
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Archimedean.Class
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Action.End
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.Divisibility.Lemmas
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.Algebra.Star.NonUnitalSubsemiring
import Mathlib.AlgebraicGeometry.Cover.MorphismProperty
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.EllipticCurve.Jacobian.Formula
import Mathlib.AlgebraicGeometry.EllipticCurve.Projective.Formula
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Convex.Cone.Closure
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.Distribution.TemperateGrowth
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.Normed.Group.ZeroAtInfty
import Mathlib.Analysis.Normed.Module.Ball.Action
import Mathlib.Analysis.Normed.Module.Shrink
import Mathlib.Analysis.RCLike.Inner
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.CategoryTheory.CodiscreteCategory
import Mathlib.CategoryTheory.Galois.Examples
import Mathlib.CategoryTheory.Galois.Prorepresentability
import Mathlib.CategoryTheory.Groupoid.Basic
import Mathlib.CategoryTheory.Groupoid.VertexGroup
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.Closed.Types
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.ExternalProduct.Basic
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Limits.Preserves
import Mathlib.CategoryTheory.Monoidal.Mod
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.CategoryTheory.Products.Associator
import Mathlib.Combinatorics.Additive.Convolution
import Mathlib.Combinatorics.Derangements.Basic
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.Hall.Basic
import Mathlib.Combinatorics.Quiver.Covering
import Mathlib.Combinatorics.SimpleGraph.Acyclic
import Mathlib.Combinatorics.SimpleGraph.Extremal.Basic
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Computability.Halting
import Mathlib.Computability.Language
import Mathlib.Computability.TuringMachine.Config
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Finsupp.MonomialOrder
import Mathlib.Data.List.AList
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Ordering.Lemmas
import Mathlib.Data.Ordmap.Invariants
import Mathlib.Data.Semiquot
import Mathlib.Data.Seq.Basic
import Mathlib.Data.Vector3
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.LocalSourceTargetProperty
import Mathlib.Geometry.Manifold.Sheaf.Basic
import Mathlib.GroupTheory.Abelianization.Finite
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.CoprodI
import Mathlib.GroupTheory.Coxeter.Matrix
import Mathlib.GroupTheory.DoubleCoset
import Mathlib.GroupTheory.EckmannHilton
import Mathlib.GroupTheory.Nilpotent
import Mathlib.GroupTheory.PresentedGroup
import Mathlib.GroupTheory.SchurZassenhaus
import Mathlib.GroupTheory.SemidirectProduct
import Mathlib.GroupTheory.SpecificGroups.Alternating.MaximalSubgroups
import Mathlib.GroupTheory.SpecificGroups.Dihedral
import Mathlib.LinearAlgebra.CliffordAlgebra.Even
import Mathlib.LinearAlgebra.CliffordAlgebra.Inversion
import Mathlib.LinearAlgebra.CliffordAlgebra.Star
import Mathlib.LinearAlgebra.Eigenspace.Pi
import Mathlib.LinearAlgebra.ExteriorPower.Basis
import Mathlib.LinearAlgebra.Projectivization.Constructions
import Mathlib.LinearAlgebra.RootSystem.Basic
import Mathlib.MeasureTheory.Function.AEEqFun.DomAct
import Mathlib.MeasureTheory.Function.L2Space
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
import Mathlib.NumberTheory.ModularForms.LevelOne.Basic
import Mathlib.NumberTheory.MulChar.Duality
import Mathlib.NumberTheory.NumberField.Discriminant.Basic
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.NumberField.Units.DirichletTheorem
import Mathlib.NumberTheory.Padics.PadicNumbers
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
import Mathlib.Order.Types.Defs
import Mathlib.Order.UpperLower.Relative
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Convolution
import Mathlib.RingTheory.Bialgebra.GroupLike
import Mathlib.RingTheory.DividedPowers.DPMorphism
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.FreeCommRing
import Mathlib.RingTheory.GradedAlgebra.FiniteType
import Mathlib.RingTheory.GradedAlgebra.RingHom
import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Nilpotent.Exp
import Mathlib.RingTheory.PowerSeries.Substitution
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.TensorProduct.DirectLimitFG
import Mathlib.RingTheory.WittVector.InitTail
import Mathlib.SetTheory.Ordinal.Principal
import Mathlib.SetTheory.ZFC.Ordinal
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Corecursion
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Majorized
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.Polynomial.Core
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Group.CompactOpen
import Mathlib.Topology.Algebra.Group.TopologicalAbelianization
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.Module.TransferInstance
import Mathlib.Topology.Algebra.Order.Module
import Mathlib.Topology.Algebra.Order.Support
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.Category.Profinite.Nobeling.Basic
import Mathlib.Topology.Category.TopCommRingCat
import Mathlib.Topology.Instances.TrivSqZeroExt
import Mathlib.Topology.MetricSpace.Cover
import Mathlib.Topology.Separation.Connected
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
public import Definitions.Def_CerednikDrinfeld_SchottkyTreeAction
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
namespace P2MW.S_CerednikDrinfeld_Mumford_surjective_and_apply_eq_zero_iff_mem_closure_stabilizer_of_apply_eq_pathCycle

set_option autoImplicit false
set_option linter.unusedSectionVars false

open CerednikDrinfeld CerednikDrinfeld.Mumford MulAction

namespace P2mKcBassSerreH1

section Ribbon
variable {E V : Type} [Fintype E] [DecidableEq V]

theorem pushforward_apply (f : E → V) (x : E → ℤ) (v : V) :
    pushforward f x v = ∑ e : E, (if f e = v then x e else 0) := by
  simp only [pushforward, Matrix.mulVecLin_apply, Matrix.mulVec, dotProduct, degeneracyMatrix, Matrix.of_apply,
    ite_mul, one_mul, zero_mul]

theorem mem_ribbonKernel_iff (D : DegeneracyData E V) (x : E → ℤ) :
    x ∈ ribbonKernel D ↔ pushforward D.a x = 0 ∧ pushforward D.b x = 0 := by
  rw [mem_ribbonKernel]
  constructor
  · intro h; exact ⟨h 0, h 1⟩
  · rintro ⟨h0, h1⟩ i
    fin_cases i
    · exact h0
    · exact h1

private theorem pushforward_single [DecidableEq E] (f : E → V) (e₀ : E) (c : ℤ) :
    pushforward f (fun e => if e = e₀ then c else 0) = fun v => if f e₀ = v then c else 0 := by
  funext v
  rw [pushforward_apply]
  rw [Finset.sum_eq_single e₀ (fun e _ hne => by rw [if_neg hne, ite_self]) (fun h => absurd (Finset.mem_univ e₀) h)]
  rw [if_pos rfl]

theorem sum_zsmul_comp_eq {M : Type} [AddCommGroup M] (f : E → V) (z : E → ℤ) (P : V → M) :
    ∑ e, z e • P (f e) = ∑ v ∈ Finset.univ.image f, (pushforward f z v) • P v := by
  classical
  rw [← Finset.sum_fiberwise_of_maps_to (s := Finset.univ) (t := Finset.univ.image f) (g := f)
    (fun e he => Finset.mem_image_of_mem f he)]
  refine Finset.sum_congr rfl fun v _ => ?_
  rw [pushforward_apply, Finset.sum_smul, Finset.sum_filter]
  refine Finset.sum_congr rfl fun e _ => ?_
  by_cases h : f e = v
  · rw [if_pos h, if_pos h, h]
  · rw [if_neg h, if_neg h, zero_smul]

theorem sum_zsmul_comp_eq_zero {M : Type} [AddCommGroup M] (f : E → V) (z : E → ℤ) (P : V → M)
    (hz : pushforward f z = 0) : ∑ e, z e • P (f e) = 0 := by
  rw [sum_zsmul_comp_eq f z P]
  exact Finset.sum_eq_zero fun v _ => by rw [hz, Pi.zero_apply, zero_smul]

theorem sum_zsmul_single [DecidableEq E] (z : E → ℤ) :
    ∑ e, z e • (fun e' => if e' = e then (1 : ℤ) else 0) = z := by
  funext e'
  rw [Finset.sum_apply]
  simp only [Pi.smul_apply, smul_eq_mul, mul_ite, mul_one, mul_zero]
  rw [Finset.sum_ite_eq Finset.univ e' z, if_pos (Finset.mem_univ _)]

end Ribbon

section Crossing
variable {W : Type} (𝒯 : SimpleGraph W)

open Classical in

noncomputable def dartSign (d₀ d : 𝒯.Dart) : ℤ :=
  (if d = d₀ then 1 else 0) - (if d = d₀.symm then 1 else 0)

noncomputable def cross (d₀ : 𝒯.Dart) {x y : W} (p : 𝒯.Walk x y) : ℤ :=
  (p.darts.map (dartSign 𝒯 d₀)).sum

open Classical in

noncomputable def side (d₀ : 𝒯.Dart) (x : W) : ℤ :=
  if (𝒯.deleteEdges {d₀.edge}).Reachable d₀.fst x then 1 else 0

theorem side_fst (d₀ : 𝒯.Dart) : side 𝒯 d₀ d₀.fst = 1 := by
  rw [side, if_pos (SimpleGraph.Reachable.refl _)]

theorem side_snd (hac : 𝒯.IsAcyclic) (d₀ : 𝒯.Dart) : side 𝒯 d₀ d₀.snd = 0 := by
  have hb := SimpleGraph.isAcyclic_iff_forall_adj_isBridge.mp hac d₀.adj
  rw [SimpleGraph.isBridge_iff] at hb
  rw [side, if_neg]
  exact hb

theorem side_eq_of_adj (d₀ : 𝒯.Dart) {x x' : W} (h : 𝒯.Adj x x') (hne : s(x, x') ≠ d₀.edge) :
    side 𝒯 d₀ x = side 𝒯 d₀ x' := by
  have hadj' : (𝒯.deleteEdges {d₀.edge}).Adj x x' := by
    rw [SimpleGraph.deleteEdges_adj]
    exact ⟨h, by rwa [Set.mem_singleton_iff]⟩
  simp only [side]
  by_cases hx : (𝒯.deleteEdges {d₀.edge}).Reachable d₀.fst x
  · rw [if_pos hx, if_pos (hx.trans hadj'.reachable)]
  · rw [if_neg hx, if_neg (fun hx' => hx (hx'.trans hadj'.symm.reachable))]

theorem dartSign_eq (hac : 𝒯.IsAcyclic) (d₀ d : 𝒯.Dart) :
    dartSign 𝒯 d₀ d = side 𝒯 d₀ d.fst - side 𝒯 d₀ d.snd := by
  unfold dartSign
  by_cases h1 : d = d₀
  · subst h1
    rw [if_pos rfl, if_neg (fun h => d.symm_ne h.symm), side_fst, side_snd 𝒯 hac]
  · rw [if_neg h1]
    by_cases h2 : d = d₀.symm
    · subst h2
      rw [if_pos rfl]
      change (0 : ℤ) - 1 = side 𝒯 d₀ d₀.snd - side 𝒯 d₀ d₀.fst
      rw [side_fst, side_snd 𝒯 hac]
    · rw [if_neg h2, sub_zero]
      have hne : d.edge ≠ d₀.edge := fun h => ((SimpleGraph.dart_edge_eq_iff d d₀).mp h).elim h1 h2
      rw [side_eq_of_adj 𝒯 d₀ d.adj hne, sub_self]

theorem cross_eq (hac : 𝒯.IsAcyclic) (d₀ : 𝒯.Dart) {x y : W} (p : 𝒯.Walk x y) :
    cross 𝒯 d₀ p = side 𝒯 d₀ x - side 𝒯 d₀ y := by
  induction p with
  | nil => simp [cross]
  | cons h p ih =>
    simp only [cross, SimpleGraph.Walk.darts_cons, List.map_cons, List.sum_cons] at ih ⊢
    rw [ih, dartSign_eq 𝒯 hac]
    abel

theorem cross_eq_zero_of_closed (hac : 𝒯.IsAcyclic) (d₀ : 𝒯.Dart) {x : W} (c : 𝒯.Walk x x) :
    cross 𝒯 d₀ c = 0 := by
  rw [cross_eq 𝒯 hac, sub_self]

end Crossing

section ChainInv
variable {G : Type} [Group G] {W : Type} [MulAction G W] (𝒯 : SimpleGraph W) [GraphAction G 𝒯]
  [DecidableEq (QuotEdge G 𝒯)]

theorem dartIndex_eq_sum (q : QuotEdge G 𝒯) (F : Finset 𝒯.Dart) (d : 𝒯.Dart) (hd : d ∈ F)
    (hds : d.symm ∈ F) :
    dartIndex 𝒯 q d
      = ∑ d₀ ∈ F, (if Quotient.mk (orbitRel G 𝒯.Dart) d₀ = q then (1 : ℤ) else 0) * dartSign 𝒯 d₀ d := by
  classical
  simp only [dartSign, mul_sub, Finset.sum_sub_distrib, mul_ite, mul_one, mul_zero]
  have h1 : ∑ d₀ ∈ F, (if d = d₀ then (if Quotient.mk (orbitRel G 𝒯.Dart) d₀ = q then (1 : ℤ) else 0) else 0)
      = if Quotient.mk (orbitRel G 𝒯.Dart) d = q then 1 else 0 := by
    rw [Finset.sum_ite_eq F d, if_pos hd]
  have h2 : ∑ d₀ ∈ F,
      (if d = d₀.symm then (if Quotient.mk (orbitRel G 𝒯.Dart) d₀ = q then (1 : ℤ) else 0) else 0)
      = if Quotient.mk (orbitRel G 𝒯.Dart) d.symm = q then 1 else 0 := by
    have : ∀ d₀ : 𝒯.Dart, (d = d₀.symm) = (d.symm = d₀) := fun d₀ =>
      propext ⟨fun h => by rw [h, SimpleGraph.Dart.symm_symm], fun h => by rw [← h, SimpleGraph.Dart.symm_symm]⟩
    simp_rw [this]
    rw [Finset.sum_ite_eq F d.symm, if_pos hds]
  rw [h1, h2]
  rfl

theorem list_sum_dartIndex (q : QuotEdge G 𝒯) (L : List 𝒯.Dart) (F : Finset 𝒯.Dart)
    (hF : ∀ d ∈ L, d ∈ F ∧ d.symm ∈ F) :
    (L.map (dartIndex 𝒯 q)).sum
      = ∑ d₀ ∈ F, (if Quotient.mk (orbitRel G 𝒯.Dart) d₀ = q then (1 : ℤ) else 0) * (L.map (dartSign 𝒯 d₀)).sum := by
  induction L with
  | nil => simp
  | cons d L ih =>
    rw [List.map_cons, List.sum_cons, ih (fun d' hd' => hF d' (List.mem_cons_of_mem d hd'))]
    simp only [List.map_cons, List.sum_cons, mul_add, Finset.sum_add_distrib]
    rw [dartIndex_eq_sum 𝒯 q F d (hF d List.mem_cons_self).1 (hF d List.mem_cons_self).2]

theorem walkCycle_eq_zero_of_closed (hac : 𝒯.IsAcyclic) {E : Type} (orb : E → QuotEdge G 𝒯) {x : W}
    (c : 𝒯.Walk x x) : walkCycle 𝒯 orb c = 0 := by
  classical
  funext e
  let F : Finset 𝒯.Dart := (c.darts ++ c.darts.map SimpleGraph.Dart.symm).toFinset
  have hF : ∀ d ∈ c.darts, d ∈ F ∧ d.symm ∈ F := fun d hd =>
    ⟨List.mem_toFinset.mpr (List.mem_append_left _ hd),
     List.mem_toFinset.mpr (List.mem_append_right _ (List.mem_map.mpr ⟨d, hd, rfl⟩))⟩
  change (c.darts.map (dartIndex 𝒯 (orb e))).sum = 0
  rw [list_sum_dartIndex 𝒯 (orb e) c.darts F hF]
  refine Finset.sum_eq_zero fun d₀ _ => ?_
  rw [show (c.darts.map (dartSign 𝒯 d₀)).sum = cross 𝒯 d₀ c from rfl, cross_eq_zero_of_closed 𝒯 hac,
    mul_zero]

theorem walkCycle_eq_of_isAcyclic (hac : 𝒯.IsAcyclic) {E : Type} (orb : E → QuotEdge G 𝒯) {x y : W}
    (p q : 𝒯.Walk x y) : walkCycle 𝒯 orb p = walkCycle 𝒯 orb q := by
  have h := walkCycle_eq_zero_of_closed 𝒯 hac orb (p.append q.reverse)
  rw [walkCycle_append, walkCycle_reverse, ← sub_eq_add_neg, sub_eq_zero] at h
  exact h

theorem walkCycle_copy {E : Type} (orb : E → QuotEdge G 𝒯) {u v u' v' : W} (p : 𝒯.Walk u v)
    (hu : u = u') (hv : v = v') : walkCycle 𝒯 orb (p.copy hu hv) = walkCycle 𝒯 orb p := by
  subst hu hv
  rfl

theorem pathCycle_eq_walkCycle' (hT : 𝒯.IsTree) {E : Type} (orb : E → QuotEdge G 𝒯) (v₀ : W) (g : G)
    (p : 𝒯.Walk v₀ (g • v₀)) : pathCycle 𝒯 orb v₀ g = walkCycle 𝒯 orb p := by
  rw [pathCycle, dif_pos p.reachable]
  exact walkCycle_eq_of_isAcyclic 𝒯 hT.isAcyclic orb _ _

end ChainInv

section Coord
variable (G : Type) [Group G] {W : Type} [MulAction G W]

theorem exists_smul_out_mk (w : W) : ∃ x : G, x • (Quotient.mk (orbitRel G W) w).out = w := by
  have h : (Quotient.mk (orbitRel G W) w).out ∈ orbit G w := orbitRel_apply.mp (Quotient.mk_out w)
  obtain ⟨k, hk⟩ := mem_orbit_iff.mp h
  exact ⟨k⁻¹, by rw [← hk, inv_smul_smul]⟩

noncomputable def coord (w : W) : G := (exists_smul_out_mk G w).choose

theorem coord_spec (w : W) : coord G w • (Quotient.mk (orbitRel G W) w).out = w :=
  (exists_smul_out_mk G w).choose_spec

variable {G}

theorem quotVert_mk_smul (k : G) (w : W) :
    Quotient.mk (orbitRel G W) (k • w) = Quotient.mk (orbitRel G W) w :=
  Quotient.sound (mem_orbit w k)

variable (G) (𝒯 : SimpleGraph W) [GraphAction G 𝒯]

noncomputable def lab (d : 𝒯.Dart) : G := (coord G d.fst)⁻¹ * coord G d.snd

variable {G}

theorem lab_symm (d : 𝒯.Dart) : lab G 𝒯 d.symm = (lab G 𝒯 d)⁻¹ := by
  change (coord G d.snd)⁻¹ * coord G d.fst = ((coord G d.fst)⁻¹ * coord G d.snd)⁻¹
  rw [mul_inv_rev, inv_inv]

end Coord

section Datum
variable {G : Type} [Group G] {W : Type} [MulAction G W] (𝒯 : SimpleGraph W) [GraphAction G 𝒯]
  (τ : W → ZMod 2) (hτ : ∀ (g : G) (w : W), τ (g • w) = τ w) (hadj : ∀ u v : W, 𝒯.Adj u v → τ u ≠ τ v)
  [DecidableEq (QuotEdge G 𝒯)]
  {E V : Type} [Fintype E] [DecidableEq V] (D : DegeneracyData E V)
  (eE : E ≃ {e : QuotEdge G 𝒯 // τ e.out.fst = 0})
  (eV : V ≃ QuotVert G W)

theorem zmod2_eq_zero_of_ne_of_ne_zero : ∀ a b : ZMod 2, a ≠ b → a ≠ 0 → b = 0 := by decide

include hτ in
theorem τ_out_fst_mk (d : 𝒯.Dart) : τ (Quotient.mk (orbitRel G 𝒯.Dart) d).out.fst = τ d.fst := by
  have h : (Quotient.mk (orbitRel G 𝒯.Dart) d).out ∈ orbit G d := orbitRel_apply.mp (Quotient.mk_out d)
  obtain ⟨g, hg⟩ := MulAction.mem_orbit_iff.mp h
  rw [← hg, smul_dart_fst, hτ]

include hadj in
theorem τ_snd_eq_zero (d : 𝒯.Dart) (h : τ d.fst ≠ 0) : τ d.snd = 0 :=
  zmod2_eq_zero_of_ne_of_ne_zero _ _ (hadj _ _ d.adj) h

include hadj in
theorem τ_snd_ne_zero (d : 𝒯.Dart) (h : τ d.fst = 0) : τ d.snd ≠ 0 :=
  fun h' => hadj _ _ d.adj (h.trans h'.symm)

noncomputable def eOf (d : 𝒯.Dart) (h : τ d.fst = 0) : E :=
  eE.symm ⟨Quotient.mk (orbitRel G 𝒯.Dart) d, by rw [τ_out_fst_mk 𝒯 τ hτ]; exact h⟩

theorem eE_eOf (d : 𝒯.Dart) (h : τ d.fst = 0) :
    (eE (eOf 𝒯 τ hτ eE d h)).1 = Quotient.mk (orbitRel G 𝒯.Dart) d := by
  simp [eOf]

theorem eOf_eq_iff (d : 𝒯.Dart) (h : τ d.fst = 0) (e : E) :
    eOf 𝒯 τ hτ eE d h = e ↔ Quotient.mk (orbitRel G 𝒯.Dart) d = (eE e).1 := by
  constructor
  · rintro rfl; exact (eE_eOf 𝒯 τ hτ eE d h).symm
  · intro hq
    apply eE.injective
    exact Subtype.ext ((eE_eOf 𝒯 τ hτ eE d h).trans hq)

theorem eOf_out (e : E) : eOf 𝒯 τ hτ eE (eE e).1.out (eE e).2 = e := by
  apply eE.injective
  apply Subtype.ext
  rw [eE_eOf, Quotient.out_eq]

noncomputable def dartChain (d : 𝒯.Dart) : E → ℤ := fun e => dartIndex 𝒯 (eE e).1 d

theorem walkCycle_cons' {u v w : W} (h : 𝒯.Adj u v) (p : 𝒯.Walk v w) :
    walkCycle 𝒯 (fun e => (eE e).1) (SimpleGraph.Walk.cons h p)
      = dartChain 𝒯 τ eE ⟨(u, v), h⟩ + walkCycle 𝒯 (fun e => (eE e).1) p :=
  funext fun e => walkCycle_cons 𝒯 (fun e => (eE e).1) h p e

theorem dartChain_smul (k : G) (d : 𝒯.Dart) : dartChain 𝒯 τ eE (k • d) = dartChain 𝒯 τ eE d :=
  funext fun e => dartIndex_smul 𝒯 (eE e).1 k d

include hadj in

theorem dartChain_of_eq_zero [DecidableEq E] (d : 𝒯.Dart) (h0 : τ d.fst = 0) :
    dartChain 𝒯 τ eE d = fun e => if e = eOf 𝒯 τ hτ eE d h0 then 1 else 0 := by
  funext e
  unfold dartChain dartIndex
  have hne : ¬ Quotient.mk (orbitRel G 𝒯.Dart) d.symm = (eE e).1 := by
    intro hq
    have h2 := (eE e).2
    rw [← hq, τ_out_fst_mk 𝒯 τ hτ] at h2
    exact τ_snd_ne_zero 𝒯 τ hadj d h0 h2
  rw [if_neg hne, sub_zero]
  by_cases he : e = eOf 𝒯 τ hτ eE d h0
  · rw [if_pos he, if_pos (((eOf_eq_iff 𝒯 τ hτ eE d h0 e).mp he.symm))]
  · rw [if_neg he, if_neg (fun hq => he ((eOf_eq_iff 𝒯 τ hτ eE d h0 e).mpr hq).symm)]

include hadj in

theorem dartChain_of_ne_zero [DecidableEq E] (d : 𝒯.Dart) (h1 : τ d.fst ≠ 0) :
    dartChain 𝒯 τ eE d
      = fun e => if e = eOf 𝒯 τ hτ eE d.symm (τ_snd_eq_zero 𝒯 τ hadj d h1) then -1 else 0 := by
  funext e
  unfold dartChain dartIndex
  have hne : ¬ Quotient.mk (orbitRel G 𝒯.Dart) d = (eE e).1 := by
    intro hq
    have h2 := (eE e).2
    rw [← hq, τ_out_fst_mk 𝒯 τ hτ] at h2
    exact h1 h2
  rw [if_neg hne, zero_sub]
  by_cases he : e = eOf 𝒯 τ hτ eE d.symm (τ_snd_eq_zero 𝒯 τ hadj d h1)
  · rw [if_pos he, if_pos (((eOf_eq_iff 𝒯 τ hτ eE d.symm _ e).mp he.symm))]
  · rw [if_neg he, if_neg (fun hq => he ((eOf_eq_iff 𝒯 τ hτ eE d.symm _ e).mpr hq).symm), neg_zero]

variable (ha : ∀ e : E, eV (D.a e) = Quotient.mk (orbitRel G W) (eE e).1.out.fst)
  (hb : ∀ e : E, eV (D.b e) = Quotient.mk (orbitRel G W) (eE e).1.out.snd)

open Classical in

noncomputable def Ba (w : W) : V → ℤ :=
  fun v => if τ w = 0 ∧ eV v = Quotient.mk (orbitRel G W) w then 1 else 0

end Datum

section Theta
variable {G : Type} [Group G] {W : Type} [MulAction G W] (𝒯 : SimpleGraph W) [GraphAction G 𝒯]
  (τ : W → ZMod 2) (hτ : ∀ (g : G) (w : W), τ (g • w) = τ w) (hadj : ∀ u v : W, 𝒯.Adj u v → τ u ≠ τ v)
  [DecidableEq (QuotEdge G 𝒯)]
  {E V : Type} [Fintype E] [DecidableEq V] (D : DegeneracyData E V)
  (eE : E ≃ {e : QuotEdge G 𝒯 // τ e.out.fst = 0})
  (eV : V ≃ QuotVert G W)

noncomputable def gen (e : E) : G := lab G 𝒯 (eE e).1.out

noncomputable def γ (e : E) : Additive (Abelianization G) := Additive.ofMul (Abelianization.of (gen 𝒯 τ eE e))

noncomputable def Theta : (E → ℤ) →+ Additive (Abelianization G) where
  toFun x := ∑ e, x e • γ 𝒯 τ eE e
  map_zero' := by simp
  map_add' x y := by
    simp only [Pi.add_apply, add_zsmul]
    exact Finset.sum_add_distrib

theorem Theta_apply (x : E → ℤ) : Theta 𝒯 τ eE x = ∑ e, x e • γ 𝒯 τ eE e := rfl

theorem Theta_single [DecidableEq E] (e₀ : E) (c : ℤ) :
    Theta 𝒯 τ eE (fun e => if e = e₀ then c else 0) = c • γ 𝒯 τ eE e₀ := by
  rw [Theta_apply]
  simp only [ite_smul, zero_smul, Finset.sum_ite_eq', Finset.mem_univ, if_true]

variable (ha : ∀ e : E, eV (D.a e) = Quotient.mk (orbitRel G W) (eE e).1.out.fst)
  (hb : ∀ e : E, eV (D.b e) = Quotient.mk (orbitRel G W) (eE e).1.out.snd)

include hτ hadj ha hb in

theorem pathCycle_gen_aux [DecidableEq E] (hT : 𝒯.IsTree) (v₀ : W) (e : E)
    (P₁ : 𝒯.Walk v₀ (eV (D.a e)).out) (P₂ : 𝒯.Walk v₀ (eV (D.b e)).out) :
    pathCycle 𝒯 (fun e => (eE e).1) v₀ (gen 𝒯 τ eE e)
      = (fun e' => if e' = e then 1 else 0) + walkCycle 𝒯 (fun e => (eE e).1) P₁
          - walkCycle 𝒯 (fun e => (eE e).1) P₂ := by

  set d : 𝒯.Dart := (eE e).1.out with hd
  set x : G := coord G d.fst with hxdef
  set y : G := coord G d.snd with hydef
  have hgen : gen 𝒯 τ eE e = x⁻¹ * y := rfl
  set g : G := gen 𝒯 τ eE e with hgdef
  set so : W := (Quotient.mk (orbitRel G W) d.fst).out with hso_def
  set st : W := (Quotient.mk (orbitRel G W) d.snd).out with hst_def
  have hx : x • so = d.fst := coord_spec G d.fst
  have hy : y • st = d.snd := coord_spec G d.snd
  have hso : so = x⁻¹ • d.fst := by rw [← hx, inv_smul_smul]
  have hst : g • st = x⁻¹ • d.snd := by rw [hgen, mul_smul, hy]

  have hadj' : 𝒯.Adj so (g • st) := by rw [hso, hst]; exact GraphAction.smul_adj x⁻¹ d.adj
  have hd' : (⟨(so, g • st), hadj'⟩ : 𝒯.Dart) = x⁻¹ • d :=
    SimpleGraph.Dart.ext _ _ (Prod.ext hso hst)

  have ho : (eV (D.a e)).out = so := by rw [hso_def, ha e]
  have ht : (eV (D.b e)).out = st := by rw [hst_def, hb e]
  rw [pathCycle_eq_walkCycle' 𝒯 hT _ v₀ g
      ((P₁.copy rfl ho).append (SimpleGraph.Walk.cons hadj'
        (((P₂.copy rfl ht).reverse.map (smulHom g)).copy (smulHom_apply 𝒯 g st) (smulHom_apply 𝒯 g v₀)))),
    walkCycle_append, walkCycle_cons' 𝒯 τ eE, hd', dartChain_smul, walkCycle_copy, walkCycle_copy,
    walkCycle_map_smulHom, walkCycle_reverse, walkCycle_copy, dartChain_of_eq_zero 𝒯 τ hτ hadj eE d (eE e).2,
    eOf_out]
  abel

noncomputable def Pv (hT : 𝒯.IsTree) (v₀ : W) (v : V) : E → ℤ :=
  walkCycle 𝒯 (fun e => (eE e).1) ((hT.connected.preconnected v₀ (eV v).out).some)

include hτ hadj ha hb in

theorem pathCycle_gen [DecidableEq E] (hT : 𝒯.IsTree) (v₀ : W) (e : E) :
    pathCycle 𝒯 (fun e => (eE e).1) v₀ (gen 𝒯 τ eE e)
      = (fun e' => if e' = e then 1 else 0) + Pv 𝒯 τ eE eV hT v₀ (D.a e) - Pv 𝒯 τ eE eV hT v₀ (D.b e) :=
  pathCycle_gen_aux 𝒯 τ hτ hadj D eE eV ha hb hT v₀ e _ _

include hτ hadj ha hb in

theorem sum_zsmul_pathCycle_gen (hT : 𝒯.IsTree) (v₀ : W) (z : E → ℤ) (hz : z ∈ ribbonKernel D) :
    ∑ e, z e • pathCycle 𝒯 (fun e => (eE e).1) v₀ (gen 𝒯 τ eE e) = z := by
  classical
  obtain ⟨hza, hzb⟩ := (mem_ribbonKernel_iff D z).mp hz
  simp_rw [pathCycle_gen 𝒯 τ hτ hadj D eE eV ha hb hT v₀]
  simp only [smul_add, smul_sub, Finset.sum_add_distrib, Finset.sum_sub_distrib]
  rw [sum_zsmul_comp_eq_zero D.a z (Pv 𝒯 τ eE eV hT v₀) hza, sum_zsmul_comp_eq_zero D.b z (Pv 𝒯 τ eE eV hT v₀) hzb,
    add_zero, sub_zero]
  exact sum_zsmul_single z

end Theta

section ModS
variable {G : Type} [Group G] {W : Type} [MulAction G W]
  {A : Type} [AddCommGroup A] (π : Additive (Abelianization G) →+ A)
  (hπ : ∀ (w : W) (g : G), g ∈ stabilizer G w → π (Additive.ofMul (Abelianization.of g)) = 0)

theorem cl_mul (g k : G) :
    π (Additive.ofMul (Abelianization.of (g * k)))
      = π (Additive.ofMul (Abelianization.of g)) + π (Additive.ofMul (Abelianization.of k)) := by
  rw [map_mul, ofMul_mul, map_add]

theorem cl_inv (g : G) :
    π (Additive.ofMul (Abelianization.of g⁻¹)) = -π (Additive.ofMul (Abelianization.of g)) := by
  rw [map_inv, ofMul_inv, map_neg]

include hπ in

theorem cl_coord_smul (k : G) (w : W) :
    π (Additive.ofMul (Abelianization.of (coord G (k • w))))
      = π (Additive.ofMul (Abelianization.of k)) + π (Additive.ofMul (Abelianization.of (coord G w))) := by
  have h1 := coord_spec G (k • w)
  have h2 := coord_spec G w
  rw [quotVert_mk_smul] at h1
  set o := (Quotient.mk (orbitRel G W) w).out with ho
  set s : G := (coord G w)⁻¹ * k⁻¹ * coord G (k • w) with hs
  have hsmem : s ∈ stabilizer G o := by
    rw [mem_stabilizer_iff, hs, mul_smul, mul_smul, h1, inv_smul_smul, inv_smul_eq_iff, h2]
  have hcoord : coord G (k • w) = k * coord G w * s := by
    rw [hs]; group
  rw [hcoord, cl_mul, cl_mul, hπ o s hsmem, add_zero]

variable (𝒯 : SimpleGraph W) [GraphAction G 𝒯]

include hπ in
theorem cl_lab_smul (k : G) (d : 𝒯.Dart) :
    π (Additive.ofMul (Abelianization.of (lab G 𝒯 (k • d))))
      = π (Additive.ofMul (Abelianization.of (lab G 𝒯 d))) := by
  simp only [lab, smul_dart_fst, smul_dart_snd, cl_mul, cl_inv, cl_coord_smul π hπ]
  abel

include hπ in
theorem cl_lab_out_mk (d : 𝒯.Dart) :
    π (Additive.ofMul (Abelianization.of (lab G 𝒯 (Quotient.mk (orbitRel G 𝒯.Dart) d).out)))
      = π (Additive.ofMul (Abelianization.of (lab G 𝒯 d))) := by
  obtain ⟨k, hk⟩ := mem_orbit_iff.mp (orbitRel_apply.mp (Quotient.mk_out (s := orbitRel G 𝒯.Dart) d))
  rw [← hk, cl_lab_smul π hπ]

variable (τ : W → ZMod 2) (hτ : ∀ (g : G) (w : W), τ (g • w) = τ w) (hadj : ∀ u v : W, 𝒯.Adj u v → τ u ≠ τ v)
  [DecidableEq (QuotEdge G 𝒯)]
  {E : Type} [Fintype E]
  (eE : E ≃ {e : QuotEdge G 𝒯 // τ e.out.fst = 0})

include hτ hadj hπ in

theorem cl_Theta_dartChain (d : 𝒯.Dart) :
    π (Theta 𝒯 τ eE (dartChain 𝒯 τ eE d)) = π (Additive.ofMul (Abelianization.of (lab G 𝒯 d))) := by
  classical
  by_cases h0 : τ d.fst = 0
  · rw [dartChain_of_eq_zero 𝒯 τ hτ hadj eE d h0, Theta_single, one_zsmul]
    unfold γ gen
    rw [eE_eOf, cl_lab_out_mk π hπ]
  · rw [dartChain_of_ne_zero 𝒯 τ hτ hadj eE d h0, Theta_single, neg_one_zsmul, map_neg]
    unfold γ gen
    rw [eE_eOf, cl_lab_out_mk π hπ, lab_symm, cl_inv, neg_neg]

include hτ hadj hπ in

theorem cl_Theta_walkCycle {x y : W} (p : 𝒯.Walk x y) :
    π (Theta 𝒯 τ eE (walkCycle 𝒯 (fun e => (eE e).1) p))
      = -π (Additive.ofMul (Abelianization.of (coord G x)))
        + π (Additive.ofMul (Abelianization.of (coord G y))) := by
  induction p with
  | nil => rw [walkCycle_nil, map_zero, map_zero, neg_add_cancel]
  | cons h p ih =>
    rw [walkCycle_cons' 𝒯 τ eE, map_add, map_add, ih, cl_Theta_dartChain π hπ 𝒯 τ hτ hadj eE]
    unfold lab
    rw [cl_mul, cl_inv]
    abel

include hτ hadj hπ in

theorem cl_Theta_pathCycle (hT : 𝒯.IsTree) (v₀ : W) (g : G) :
    π (Theta 𝒯 τ eE (pathCycle 𝒯 (fun e => (eE e).1) v₀ g)) = π (Additive.ofMul (Abelianization.of g)) := by
  let p : 𝒯.Walk v₀ (g • v₀) := (hT.connected.preconnected v₀ (g • v₀)).some
  rw [pathCycle_eq_walkCycle' 𝒯 hT _ v₀ g p, cl_Theta_walkCycle π hπ 𝒯 τ hτ hadj eE, cl_coord_smul π hπ]
  abel

end ModS

section FixZero
variable {G : Type} [Group G] {W : Type} [MulAction G W] (𝒯 : SimpleGraph W) [GraphAction G 𝒯]
  [DecidableEq (QuotEdge G 𝒯)]

theorem pathCycle_eq_zero_of_smul_eq (hT : 𝒯.IsTree) {E : Type} (orb : E → QuotEdge G 𝒯) (v₀ : W)
    (g : G) (w : W) (hw : g • w = w) : pathCycle 𝒯 orb v₀ g = 0 := by
  let q : 𝒯.Walk v₀ w := (hT.connected.preconnected v₀ w).some
  let r : 𝒯.Walk w (g • v₀) :=
    (q.reverse.map (smulHom g)).copy ((smulHom_apply 𝒯 g w).trans hw) (smulHom_apply 𝒯 g v₀)
  rw [pathCycle_eq_walkCycle' 𝒯 hT orb v₀ g (q.append r), walkCycle_append, walkCycle_copy,
    walkCycle_map_smulHom, walkCycle_reverse, add_neg_cancel]

end FixZero

end P2mKcBassSerreH1

open P2mKcBassSerreH1 in

theorem solution
    {G : Type} [Group G] {W : Type} [MulAction G W] (𝒯 : SimpleGraph W) [GraphAction G 𝒯]
    (hT : 𝒯.IsTree)
    (τ : W → ZMod 2) (hτ : ∀ (g : G) (w : W), τ (g • w) = τ w) (hadj : ∀ u v : W, 𝒯.Adj u v → τ u ≠ τ v)
    [DecidableEq (QuotEdge G 𝒯)]
    {E V : Type} [Fintype E] [DecidableEq V] (D : DegeneracyData E V)
    (eE : E ≃ {e : QuotEdge G 𝒯 // τ e.out.fst = 0})
    (eV : V ≃ QuotVert G W)
    (ha : ∀ e : E, eV (D.a e) = Quotient.mk (orbitRel G W) (eE e).1.out.fst)
    (hb : ∀ e : E, eV (D.b e) = Quotient.mk (orbitRel G W) (eE e).1.out.snd)
    (v₀ : W)
    (Φ : Additive (Abelianization G) →+ ↥(ribbonKernel D))
    (hΦ : ∀ g : G, (Φ (Additive.ofMul (Abelianization.of g)) : E → ℤ) = pathCycle 𝒯 (fun e => (eE e).1) v₀ g) :
    Function.Surjective Φ ∧
      ∀ x : Additive (Abelianization G), Φ x = 0 ↔
        x ∈ AddSubgroup.closure
          ((fun g : G => Additive.ofMul (Abelianization.of g)) '' (⋃ w : W, (stabilizer G w : Set G))) := by
  classical

  set Sset : Set (Additive (Abelianization G)) :=
    (fun g : G => Additive.ofMul (Abelianization.of g)) '' (⋃ w : W, (stabilizer G w : Set G)) with hSset

  have hkill : ∀ y ∈ Sset, Φ y = 0 := by
    rintro y ⟨g, hg, rfl⟩
    obtain ⟨w, hw⟩ := Set.mem_iUnion.mp hg
    apply Subtype.ext
    rw [hΦ g, Submodule.coe_zero]
    exact pathCycle_eq_zero_of_smul_eq 𝒯 hT _ v₀ g w (mem_stabilizer_iff.mp hw)
  refine ⟨?_, fun x => ⟨fun hx => ?_, fun hx => ?_⟩⟩
  ·
    intro z
    refine ⟨Theta 𝒯 τ eE (z : E → ℤ), ?_⟩
    apply Subtype.ext
    rw [Theta_apply, map_sum, Submodule.coe_sum]
    simp only [map_zsmul, Submodule.coe_smul]
    have hγ : ∀ e, (Φ (γ 𝒯 τ eE e) : E → ℤ) = pathCycle 𝒯 (fun e => (eE e).1) v₀ (gen 𝒯 τ eE e) :=
      fun e => hΦ _
    simp only [hγ]
    exact sum_zsmul_pathCycle_gen 𝒯 τ hτ hadj D eE eV ha hb hT v₀ z z.2
  ·
    let π : Additive (Abelianization G) →+ Additive (Abelianization G) ⧸ AddSubgroup.closure Sset :=
      QuotientAddGroup.mk' _
    have hπ : ∀ (w : W) (g : G), g ∈ stabilizer G w → π (Additive.ofMul (Abelianization.of g)) = 0 := by
      intro w g hg
      apply (QuotientAddGroup.eq_zero_iff _).mpr
      exact AddSubgroup.subset_closure ⟨g, Set.mem_iUnion.mpr ⟨w, hg⟩, rfl⟩
    apply (QuotientAddGroup.eq_zero_iff _).mp
    change π x = 0
    induction x using QuotientGroup.induction_on with
    | H g =>
      have h0 : pathCycle 𝒯 (fun e => (eE e).1) v₀ g = 0 := by
        rw [← hΦ g]
        have hx' : Φ (Additive.ofMul (Abelianization.of g)) = 0 := hx
        change ((Φ (Additive.ofMul (Abelianization.of g)) : ↥(ribbonKernel D)) : E → ℤ) = 0
        rw [hx', Submodule.coe_zero]
      have := cl_Theta_pathCycle π hπ 𝒯 τ hτ hadj eE hT v₀ g
      rw [h0, map_zero, map_zero] at this
      exact this.symm
  ·
    exact (AddSubgroup.closure_le (AddMonoidHom.ker Φ)).mpr (fun y hy => (AddMonoidHom.mem_ker).mpr (hkill y hy)) hx
