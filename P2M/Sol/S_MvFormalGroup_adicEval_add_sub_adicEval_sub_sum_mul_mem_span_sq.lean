module
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Homology.Additive
import Mathlib.Algebra.Lie.Derivation.Basic
import Mathlib.Algebra.Lie.Free
import Mathlib.Algebra.Lie.Weights.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Subalgebra
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Order.Sub.Prod
import Mathlib.Algebra.Order.UpperLower
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.Jacobian.Point
import Mathlib.AlgebraicGeometry.EllipticCurve.Projective.Point
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.AlgebraicTopology.SimplicialObject.Split
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.Fourier.FiniteAbelian.Orthogonality
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Normed.Module.MStructure
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Pseudoelements
import Mathlib.CategoryTheory.DifferentialObject
import Mathlib.CategoryTheory.Idempotents.Karoubi
import Mathlib.CategoryTheory.Limits.FintypeCat
import Mathlib.CategoryTheory.Limits.Shapes.FiniteMultiequalizer
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Comma
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.CategoryTheory.Triangulated.Basic
import Mathlib.CategoryTheory.WithTerminal.FinCategory
import Mathlib.Combinatorics.Additive.VerySmallDoubling
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Derangements.Finite
import Mathlib.Combinatorics.Digraph.Basic
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Coloring.EdgeLabeling
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Finite
import Mathlib.Combinatorics.SimpleGraph.Prod
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Computability.EpsilonNFA
import Mathlib.Computability.RegularExpressions
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Computability.TuringMachine.ToPartrec
import Mathlib.Data.BitVec
import Mathlib.Data.DFinsupp.FiniteInfinite
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.Finsupp.Pointwise
import Mathlib.Data.Fintype.Shrink
import Mathlib.Data.Fintype.WithTopBot
import Mathlib.Data.Holor
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.Semiquot
import Mathlib.Data.Set.Finite.Monad
import Mathlib.Data.Set.PowersetCard
import Mathlib.Data.WSeq.Basic
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.Minpoly.ConjRootClass
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Circumcenter
import Mathlib.Geometry.Manifold.Algebra.LeftInvariantDerivation
import Mathlib.Geometry.Manifold.Instances.Real
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.Geometry.Manifold.VectorBundle.ContMDiffSection
import Mathlib.GroupTheory.Abelianization.Finite
import Mathlib.GroupTheory.FreeGroup.Reduce
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.SpecificGroups.Quaternion
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.BilinearForm.Isometry
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.FixedDetMatrices
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.MeasureTheory.VectorMeasure.Decomposition.Jordan
import Mathlib.ModelTheory.Algebra.Ring.Basic
import Mathlib.ModelTheory.Arithmetic.Presburger.Basic
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.ClassNumber.FunctionField
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.DirichletCharacter.Orthogonality
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.Basic
import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.NumberField.ClassNumber
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Category.FinBoolAlg
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Defs
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Rep.Basic
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Extension.Presentation.Core
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPowerSeries.Rename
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
import Mathlib.Topology.Algebra.PontryaginDual
import Mathlib.Topology.Category.FinTopCat
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib.Topology.Category.Profinite.Nobeling.Span
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.UniformSpace.CompareReals
import Mathlib.Topology.WithTopology
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime.Timestamp
import Batteries.Control.Nondet.Basic
import Lean.Meta.Tactic.Rewrite
import Mathlib.Algebra.BigOperators.Ring.Nat
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Closed
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Topology.Basic
import Mathlib.Algebra.DualNumber
import Mathlib.Algebra.FreeNonUnitalNonAssocAlgebra
import Mathlib.Algebra.Group.Action.Pointwise.Set.Finite
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.Single
import Mathlib.Algebra.Jordan.Basic
import Mathlib.Algebra.Lie.Engel
import Mathlib.Algebra.Lie.NonUnitalNonAssocAlgebra
import Mathlib.Algebra.Lie.UniversalEnveloping
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.QuaternionBasis
import Mathlib.Algebra.Ring.Divisibility.Lemmas
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.Algebra.Star.LinearMap
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.EllipticCurve.Jacobian.Formula
import Mathlib.AlgebraicGeometry.EllipticCurve.Projective.Formula
import Mathlib.AlgebraicGeometry.Morphisms.Immersion
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.Topology
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup
import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps
import Mathlib.AlgebraicTopology.FundamentalGroupoid.PUnit
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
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
import Mathlib.Analysis.RCLike.Inner
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.Idempotents.Basic
import Mathlib.CategoryTheory.Limits.Shapes.Countable
import Mathlib.CategoryTheory.MarkovCategory.Basic
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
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
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.IsManifold.InteriorBoundary
import Mathlib.Geometry.Manifold.Sheaf.Basic
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.GroupTheory.SpecificGroups.Dihedral
import Mathlib.LinearAlgebra.CliffordAlgebra.Star
import Mathlib.LinearAlgebra.Eigenspace.Pi
import Mathlib.LinearAlgebra.Projectivization.Constructions
import Mathlib.LinearAlgebra.QuadraticForm.Prod
import Mathlib.LinearAlgebra.TensorAlgebra.ToTensorPower
import Mathlib.LinearAlgebra.TensorProduct.Decomposition
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.MeasureTheory.Measure.HasOuterApproxClosed
import Mathlib.MeasureTheory.VectorMeasure.Decomposition.Hahn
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
import Mathlib.NumberTheory.Padics.PadicNumbers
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
import Mathlib.Order.Types.Defs
import Mathlib.RepresentationTheory.Action
import Mathlib.RepresentationTheory.Equiv
import Mathlib.RingTheory.AdicCompletion.Topology
import Mathlib.RingTheory.DedekindDomain.FiniteAdeleRing
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.FreeCommRing
import Mathlib.RingTheory.GradedAlgebra.AlgHom
import Mathlib.RingTheory.GradedAlgebra.HomogeneousLocalization
import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.RingTheory.HopfAlgebra.Convolution
import Mathlib.RingTheory.HopfAlgebra.TensorProduct
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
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
import Std.Data.ExtHashMap.Basic
import Std.Data.ExtTreeMap.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Http.Data.Headers.Basic
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Std.Time.DateTime.WallTime
import Definitions.Def_MvFormalGroup_BasicV2
public import Definitions.Def_MvFormalGroup_PointsV2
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
namespace P2MW.S_MvFormalGroup_adicEval_add_sub_adicEval_sub_sum_mul_mem_span_sq

set_option autoImplicit false

open MvPowerSeries

universe u v

namespace TaylorEval

variable {R : Type*} [CommRing R] {d : ℕ}

private noncomputable def zfam (d : ℕ) (R : Type*) [CommRing R] :
    Fin d ⊕ Fin d → MvPowerSeries (Fin d) R :=
  Sum.elim (fun j => (X j : MvPowerSeries (Fin d) R)) fun _ => 0

private theorem constantCoeff_zfam (s : Fin d ⊕ Fin d) : (zfam d R s).constantCoeff = 0 := by
  rcases s with l | l
  · exact constantCoeff_X l
  · exact map_zero _

private theorem hasSubst_zfam : HasSubst (zfam d R) :=
  hasSubst_of_constantCoeff_zero constantCoeff_zfam

private noncomputable def P0 (d : ℕ) (R : Type*) [CommRing R] :
    MvPowerSeries (Fin d ⊕ Fin d) R →ₐ[R] MvPowerSeries (Fin d) R :=
  substAlgHom (hasSubst_zfam (d := d) (R := R))

private theorem P0_apply (g : MvPowerSeries (Fin d ⊕ Fin d) R) :
    P0 d R g = subst (zfam d R) g := by
  rw [P0, coe_substAlgHom]

private theorem prod_pow_comp_inl :
    ((fun (s : Fin d ⊕ Fin d) (e : ℕ) => zfam d R s ^ e) ∘ Sum.inl)
      = fun (l : Fin d) (e : ℕ) => (X l : MvPowerSeries (Fin d) R) ^ e := by
  funext l e
  rfl

private theorem prod_pow_comp_inr :
    ((fun (s : Fin d ⊕ Fin d) (e : ℕ) => zfam d R s ^ e) ∘ Sum.inr)
      = fun (_ : Fin d) (e : ℕ) => (0 : MvPowerSeries (Fin d) R) ^ e := by
  funext l e
  rfl

private theorem coeff_P0 (g : MvPowerSeries (Fin d ⊕ Fin d) R) (m : Fin d →₀ ℕ) :
    coeff m (P0 d R g) = coeff (m.sumElim 0) g := by
  classical
  rw [P0_apply, coeff_subst hasSubst_zfam, finsum_eq_single _ (m.sumElim (0 : Fin d →₀ ℕ))]
  · rw [Finsupp.prod_sumElim, prod_pow_comp_inl, Finsupp.prod_zero_index, mul_one,
      ← MvPowerSeries.monomial_one_eq, coeff_monomial_same, smul_eq_mul, mul_one]
  · intro n hn
    obtain ⟨a, b, rfl⟩ : ∃ a b : Fin d →₀ ℕ, n = a.sumElim b :=
      ⟨_, _, (Finsupp.comapDomain_sumElim_comapDomain n).symm⟩
    rw [Finsupp.prod_sumElim, prod_pow_comp_inl, prod_pow_comp_inr]
    by_cases hb : b = 0
    · subst hb
      have hab : m ≠ a := fun h => hn (by rw [h])
      rw [Finsupp.prod_zero_index, mul_one, ← MvPowerSeries.monomial_one_eq,
        coeff_monomial_ne hab, smul_zero]
    · obtain ⟨t, ht⟩ : ∃ t, b t ≠ 0 := by
        by_contra h
        push Not at h
        exact hb (Finsupp.ext h)
      have hz : (b.prod fun (_ : Fin d) (e : ℕ) => (0 : MvPowerSeries (Fin d) R) ^ e) = 0 :=
        Finset.prod_eq_zero (Finsupp.mem_support_iff.mpr ht) (zero_pow ht)
      rw [hz, mul_zero, map_zero, smul_zero]

private noncomputable def linB (j : Fin d) (g : MvPowerSeries (Fin d ⊕ Fin d) R) : MvPowerSeries (Fin d) R :=
  fun m => coeff (m.sumElim (Finsupp.single j 1)) g

private theorem coeff_linB (j : Fin d) (g : MvPowerSeries (Fin d ⊕ Fin d) R) (m : Fin d →₀ ℕ) :
    coeff m (linB j g) = coeff (m.sumElim (Finsupp.single j 1)) g :=
  rfl

private theorem sumElim_quad_injective :
    Function.Injective
      (fun (q : ((Fin d →₀ ℕ) × (Fin d →₀ ℕ)) × (Fin d →₀ ℕ) × (Fin d →₀ ℕ)) =>
        (q.1.1.sumElim q.2.1, q.1.2.sumElim q.2.2)) := by
  rintro ⟨⟨x, y⟩, z, w⟩ ⟨⟨x', y'⟩, z', w'⟩ h
  simp only [Prod.mk.injEq] at h
  obtain ⟨h1, h2⟩ := h
  have e1 : ((x, z) : (Fin d →₀ ℕ) × (Fin d →₀ ℕ)) = (x', z') :=
    Finsupp.sumFinsuppEquivProdFinsupp.symm.injective h1
  have e2 : ((y, w) : (Fin d →₀ ℕ) × (Fin d →₀ ℕ)) = (y', w') :=
    Finsupp.sumFinsuppEquivProdFinsupp.symm.injective h2
  simp only [Prod.mk.injEq] at e1 e2
  obtain ⟨rfl, rfl⟩ := e1
  obtain ⟨rfl, rfl⟩ := e2
  rfl

private theorem antidiagonal_one_eq :
    Finset.HasAntidiagonal.antidiagonal (1 : ℕ) = {((0 : ℕ), (1 : ℕ)), ((1 : ℕ), (0 : ℕ))} := by
  ext ⟨a, b⟩
  simp only [Finset.HasAntidiagonal.mem_antidiagonal, Finset.mem_insert, Finset.mem_singleton, Prod.mk.injEq]
  omega

private theorem sum_antidiagonal_single_one {M : Type*} [AddCommMonoid M] (j : Fin d)
    (G : (Fin d →₀ ℕ) × (Fin d →₀ ℕ) → M) :
    ∑ y ∈ Finset.HasAntidiagonal.antidiagonal (Finsupp.single j 1), G y =
      G (0, Finsupp.single j 1) + G (Finsupp.single j 1, 0) := by
  classical
  rw [Finsupp.antidiagonal_single, Finset.sum_map, antidiagonal_one_eq,
    Finset.sum_pair (by simp)]
  simp

private theorem linB_mul (j : Fin d) (g h : MvPowerSeries (Fin d ⊕ Fin d) R) :
    linB j (g * h) = linB j g * P0 d R h + P0 d R g * linB j h := by
  classical
  ext m
  rw [coeff_linB, coeff_mul, ← Finsupp.image_sumElim_product_antidiagonal,
    Finset.sum_image fun a _ b _ hab => sumElim_quad_injective hab, Finset.sum_product,
    map_add, coeff_mul, coeff_mul, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun x _ => ?_
  rw [sum_antidiagonal_single_one]
  simp only [coeff_linB, coeff_P0]
  ring

private theorem linB_one (j : Fin d) : linB j (1 : MvPowerSeries (Fin d ⊕ Fin d) R) = 0 := by
  classical
  ext m
  rw [coeff_linB, coeff_one, if_neg, map_zero]
  intro h
  have := DFunLike.congr_fun h (Sum.inr j)
  simp at this

private theorem linB_pow_succ (j : Fin d) (g : MvPowerSeries (Fin d ⊕ Fin d) R) (c : ℕ) :
    linB j (g ^ (c + 1)) =
      ((c + 1 : ℕ) : MvPowerSeries (Fin d) R) * ((P0 d R g) ^ c * linB j g) := by
  induction c with
  | zero => simp
  | succ c ih =>
    rw [pow_succ, linB_mul, ih, map_pow]
    push_cast
    ring

private theorem linB_prod {ι : Type*} [DecidableEq ι] (j : Fin d) (s : Finset ι)
    (f : ι → MvPowerSeries (Fin d ⊕ Fin d) R) :
    linB j (∏ k ∈ s, f k) = ∑ k ∈ s, (∏ l ∈ s.erase k, P0 d R (f l)) * linB j (f k) := by
  induction s using Finset.induction_on with
  | empty => simp [linB_one]
  | insert a s ha ih =>
    rw [Finset.prod_insert ha, linB_mul, ih, Finset.sum_insert ha, Finset.erase_insert ha,
      map_prod, Finset.mul_sum]
    congr 1
    · ring
    · refine Finset.sum_congr rfl fun k hk => ?_
      have hka : a ≠ k := fun h => ha (h ▸ hk)
      rw [Finset.erase_insert_of_ne hka,
        Finset.prod_insert fun h => ha (Finset.mem_of_mem_erase h), mul_assoc]

private theorem degree_sumElim (a b : Fin d →₀ ℕ) : (a.sumElim b).degree = a.degree + b.degree := by
  rw [Finsupp.sumElim_eq_add, map_add, Finsupp.degree_mapDomain, Finsupp.degree_mapDomain]

private theorem coeff_Fp {p : ℕ} (hp : (p : R) ∈ nonZeroDivisors R) {F : MvFormalGroup d R}
    {Fp : Fin d → MvPowerSeries (Fin d ⊕ Fin d) R}
    (hFp : ∀ (i : Fin d) (m : (Fin d ⊕ Fin d) →₀ ℕ), m ≠ 0 →
      (Fp i).coeff m * (p : R) = (p : R) ^ m.degree * (F.toPowerSeries i).coeff m)
    (k : Fin d) {E : (Fin d ⊕ Fin d) →₀ ℕ} (hE : E ≠ 0) :
    coeff E (Fp k) = (p : R) ^ (E.degree - 1) * coeff E (F.toPowerSeries k) := by
  have h1 : 1 ≤ E.degree := by
    rcases Nat.eq_zero_or_pos E.degree with h | h
    · exact absurd ((Finsupp.degree_eq_zero_iff E).mp h) hE
    · exact h
  have h := hFp k E hE
  rw [show E.degree = (E.degree - 1) + 1 by omega, pow_succ, mul_assoc, mul_comm (p : R),
    ← mul_assoc] at h
  exact (mul_cancel_right_mem_nonZeroDivisors hp).mp h

private noncomputable abbrev inlX (d : ℕ) (R : Type*) [CommRing R] :
    Fin d → MvPowerSeries (Fin d ⊕ Fin d) R := fun j => X (Sum.inl j)

private noncomputable abbrev inrX (d : ℕ) (R : Type*) [CommRing R] :
    Fin d → MvPowerSeries (Fin d ⊕ Fin d) R := fun j => X (Sum.inr j)

private theorem hasSubst_inlX : HasSubst (inlX d R) :=
  hasSubst_of_constantCoeff_zero fun _ => constantCoeff_X _

private theorem hasSubst_inrX : HasSubst (inrX d R) :=
  hasSubst_of_constantCoeff_zero fun _ => constantCoeff_X _

private theorem coeff_sumElim_subst_inlX (g : MvPowerSeries (Fin d) R) (m n : Fin d →₀ ℕ) :
    coeff (m.sumElim n) (subst (inlX d R) g) = if n = 0 then coeff m g else 0 := by
  have hre : subst (inlX d R) g = rename Sum.inl g := (rename_eq_subst Sum.inl g).symm
  rw [hre]
  split_ifs with hn
  · subst hn
    rw [← Finsupp.embDomain_inl]
    exact coeff_embDomain_rename Function.Embedding.inl g m
  · apply coeff_rename_eq_zero
    rintro ⟨x, hx⟩
    obtain ⟨t, ht⟩ : ∃ t, n t ≠ 0 := by
      by_contra h
      push Not at h
      exact hn (Finsupp.ext h)
    have h := DFunLike.congr_fun hx (Sum.inr t)
    rw [Finsupp.mapDomain_notin_range, Finsupp.sumElim_inr] at h
    · exact ht h.symm
    · rintro ⟨y, hy⟩
      cases hy

private theorem coeff_sumElim_subst_inrX (g : MvPowerSeries (Fin d) R) (m n : Fin d →₀ ℕ) :
    coeff (m.sumElim n) (subst (inrX d R) g) = if m = 0 then coeff n g else 0 := by
  have hre : subst (inrX d R) g = rename Sum.inr g := (rename_eq_subst Sum.inr g).symm
  rw [hre]
  split_ifs with hm
  · subst hm
    rw [← Finsupp.embDomain_inr]
    exact coeff_embDomain_rename Function.Embedding.inr g n
  · apply coeff_rename_eq_zero
    rintro ⟨x, hx⟩
    obtain ⟨t, ht⟩ : ∃ t, m t ≠ 0 := by
      by_contra h
      push Not at h
      exact hm (Finsupp.ext h)
    have h := DFunLike.congr_fun hx (Sum.inl t)
    rw [Finsupp.mapDomain_notin_range, Finsupp.sumElim_inl] at h
    · exact ht h.symm
    · rintro ⟨y, hy⟩
      cases hy

private theorem P0_subst_inlX (g : MvPowerSeries (Fin d) R) : P0 d R (subst (inlX d R) g) = g := by
  ext m
  rw [coeff_P0, coeff_sumElim_subst_inlX, if_pos rfl]

private theorem P0_subst_inrX (g : MvPowerSeries (Fin d) R) (hg : g.constantCoeff = 0) :
    P0 d R (subst (inrX d R) g) = 0 := by
  ext m
  rw [coeff_P0, coeff_sumElim_subst_inrX, map_zero]
  split_ifs with h
  · rw [coeff_zero_eq_constantCoeff_apply, hg]
  · rfl

private theorem linB_subst_inlX (j : Fin d) (g : MvPowerSeries (Fin d) R) :
    linB j (subst (inlX d R) g) = 0 := by
  ext m
  rw [coeff_linB, coeff_sumElim_subst_inlX, if_neg (Finsupp.single_ne_zero.mpr one_ne_zero),
    map_zero]

private theorem linB_subst_inrX (j : Fin d) (g : MvPowerSeries (Fin d) R) :
    linB j (subst (inrX d R) g) = coeff (Finsupp.single j 1) g • (1 : MvPowerSeries (Fin d) R) := by
  ext m
  rw [coeff_linB, coeff_sumElim_subst_inrX, map_smul, coeff_one, smul_eq_mul, mul_ite, mul_one,
    mul_zero]

private theorem X_inl_eq (i : Fin d) :
    (X (Sum.inl i) : MvPowerSeries (Fin d ⊕ Fin d) R) =
      subst (inlX d R) (X i : MvPowerSeries (Fin d) R) := by
  rw [subst_X hasSubst_inlX]

private theorem X_inr_eq (i : Fin d) :
    (X (Sum.inr i) : MvPowerSeries (Fin d ⊕ Fin d) R) =
      subst (inrX d R) (X i : MvPowerSeries (Fin d) R) := by
  rw [subst_X hasSubst_inrX]

private theorem P0_addXY (i : Fin d) :
    P0 d R (X (Sum.inl i) + X (Sum.inr i)) = X i := by
  rw [map_add, X_inl_eq, X_inr_eq, P0_subst_inlX, P0_subst_inrX _ (constantCoeff_X i), add_zero]

private theorem linB_addXY (j i : Fin d) :
    linB j (X (Sum.inl i) + X (Sum.inr i) : MvPowerSeries (Fin d ⊕ Fin d) R) =
      (if j = i then 1 else 0 : R) • (1 : MvPowerSeries (Fin d) R) := by
  have hadd : linB j (X (Sum.inl i) + X (Sum.inr i) : MvPowerSeries (Fin d ⊕ Fin d) R) =
      linB j (X (Sum.inl i)) + linB j (X (Sum.inr i)) := by
    ext m; simp only [coeff_linB, map_add]
  rw [hadd, X_inl_eq, X_inr_eq, linB_subst_inlX, linB_subst_inrX, zero_add, coeff_index_single_X]

private theorem coeff_sumElim_subst_inlX_mul_subst_inrX (f g : MvPowerSeries (Fin d) R)
    (m n : Fin d →₀ ℕ) :
    coeff (m.sumElim n) (subst (inlX d R) f * subst (inrX d R) g) = coeff m f * coeff n g := by
  classical
  rw [coeff_mul, Finset.sum_eq_single (m.sumElim 0, (0 : Fin d →₀ ℕ).sumElim n)]
  · rw [coeff_sumElim_subst_inlX, if_pos rfl, coeff_sumElim_subst_inrX, if_pos rfl]
  · rintro ⟨x, y⟩ hxy hne
    obtain ⟨a, b, rfl⟩ : ∃ a b : Fin d →₀ ℕ, x = a.sumElim b :=
      ⟨_, _, (Finsupp.comapDomain_sumElim_comapDomain x).symm⟩
    obtain ⟨a', b', rfl⟩ : ∃ a' b' : Fin d →₀ ℕ, y = a'.sumElim b' :=
      ⟨_, _, (Finsupp.comapDomain_sumElim_comapDomain y).symm⟩
    rw [coeff_sumElim_subst_inlX, coeff_sumElim_subst_inrX]
    split_ifs with hb ha'
    · exfalso
      subst hb; subst ha'
      apply hne
      simp only [Finset.HasAntidiagonal.mem_antidiagonal] at hxy
      rw [← Finsupp.sumElim_add, add_zero, zero_add] at hxy
      have h1 := congrArg (Finsupp.comapDomain Sum.inl · Sum.inl_injective.injOn) hxy
      have h2 := congrArg (Finsupp.comapDomain Sum.inr · Sum.inr_injective.injOn) hxy
      beta_reduce at h1 h2
      have e1 : ∀ u v : Fin d →₀ ℕ,
          Finsupp.comapDomain Sum.inl (u.sumElim v) Sum.inl_injective.injOn = u := fun u v => by
        ext t; rw [Finsupp.comapDomain_apply, Finsupp.sumElim_inl]
      have e2 : ∀ u v : Fin d →₀ ℕ,
          Finsupp.comapDomain Sum.inr (u.sumElim v) Sum.inr_injective.injOn = v := fun u v => by
        ext t; rw [Finsupp.comapDomain_apply, Finsupp.sumElim_inr]
      rw [e1, e1] at h1
      rw [e2, e2] at h2
      rw [h1, h2]
    · exact mul_zero _
    · exact zero_mul _
    · exact zero_mul _
  · intro h
    exfalso
    apply h
    rw [Finset.HasAntidiagonal.mem_antidiagonal, ← Finsupp.sumElim_add, add_zero, zero_add]

private theorem hasSubst_addXY :
    HasSubst (fun i => (X (Sum.inl i) + X (Sum.inr i) : MvPowerSeries (Fin d ⊕ Fin d) R)) :=
  hasSubst_of_constantCoeff_zero fun i => by rw [map_add, constantCoeff_X, constantCoeff_X, add_zero]

private theorem prod_erase_X_pow_mul (n : Fin d →₀ ℕ) (k : Fin d) {c : ℕ} (hc : n k = c + 1) :
    (∏ l ∈ Finset.univ.erase k, (X l : MvPowerSeries (Fin d) R) ^ n l) * X k ^ c =
      monomial (n - Finsupp.single k 1) 1 := by
  classical
  rw [MvPowerSeries.monomial_one_eq, Finsupp.prod_pow,
    ← Finset.prod_erase_mul _ _ (Finset.mem_univ k)]
  congr 1
  · refine Finset.prod_congr rfl fun l hl => ?_
    have hlk : l ≠ k := Finset.ne_of_mem_erase hl
    rw [Finsupp.tsub_apply, Finsupp.single_apply, if_neg (Ne.symm hlk), Nat.sub_zero]
  · rw [Finsupp.tsub_apply, Finsupp.single_eq_same, hc, Nat.add_sub_cancel]

private theorem coeff_linB_prod_pow (G : Fin d → MvPowerSeries (Fin d ⊕ Fin d) R)
    (hG : ∀ l, P0 d R (G l) = X l) (j : Fin d) (n m : Fin d →₀ ℕ) :
    coeff m (linB j (n.prod fun l e => G l ^ e)) =
      ∑ k : Fin d, (n k : R) * (if n - Finsupp.single k 1 ≤ m then
        coeff (m - (n - Finsupp.single k 1)) (linB j (G k)) else 0) := by
  classical
  rw [Finsupp.prod_pow, linB_prod, map_sum]
  refine Finset.sum_congr rfl fun k _ => ?_
  have hP : ∀ l, P0 d R (G l ^ n l) = (X l : MvPowerSeries (Fin d) R) ^ n l := fun l => by
    rw [map_pow, hG]
  simp only [hP]
  rcases hnk : n k with _ | c
  · rw [pow_zero, linB_one, mul_zero, map_zero, Nat.cast_zero, zero_mul]
  · rw [linB_pow_succ, hG,
      show (∏ l ∈ Finset.univ.erase k, (X l : MvPowerSeries (Fin d) R) ^ n l) *
          (((c + 1 : ℕ) : MvPowerSeries (Fin d) R) * (X k ^ c * linB j (G k)))
        = (c + 1 : ℕ) • (((∏ l ∈ Finset.univ.erase k, (X l : MvPowerSeries (Fin d) R) ^ n l)
            * X k ^ c) * linB j (G k)) by rw [nsmul_eq_mul]; ring,
      prod_erase_X_pow_mul n k hnk, map_nsmul, coeff_monomial_mul, one_mul, nsmul_eq_mul]

private theorem coeff_sumElim_single_subst_addXY (j : Fin d) (g : MvPowerSeries (Fin d) R)
    (m : Fin d →₀ ℕ) :
    coeff (m.sumElim (Finsupp.single j 1))
        (subst (fun i => (X (Sum.inl i) + X (Sum.inr i) : MvPowerSeries (Fin d ⊕ Fin d) R)) g) =
      ((m j + 1 : ℕ) : R) * coeff (m + Finsupp.single j 1) g := by
  classical
  rw [coeff_subst hasSubst_addXY]
  have hterm : ∀ n : Fin d →₀ ℕ,
      coeff n g • coeff (m.sumElim (Finsupp.single j 1))
          (n.prod fun i e => (X (Sum.inl i) + X (Sum.inr i) : MvPowerSeries (Fin d ⊕ Fin d) R) ^ e)
        = coeff n g * ((n j : R) * if n - Finsupp.single j 1 = m then 1 else 0) := by
    intro n
    rw [smul_eq_mul, ← coeff_linB, coeff_linB_prod_pow _ P0_addXY,
      Finset.sum_eq_single j]
    · congr 1
      rw [linB_addXY, if_pos rfl]
      by_cases h1 : n - Finsupp.single j 1 ≤ m
      · rw [if_pos h1, map_smul, coeff_one, smul_eq_mul, one_mul]
        by_cases h2 : n - Finsupp.single j 1 = m
        · rw [if_pos h2, h2, tsub_self, if_pos rfl]
        · rw [if_neg h2, if_neg]
          intro h3
          exact h2 (le_antisymm h1 (tsub_eq_zero_iff_le.mp h3))
      · rw [if_neg h1, if_neg]
        intro h2
        exact h1 (le_of_eq h2)
    · intro k _ hkj
      rw [linB_addXY, if_neg (Ne.symm hkj), zero_smul, map_zero]
      split_ifs <;> simp
    · intro h
      exact absurd (Finset.mem_univ j) h
  simp_rw [hterm]
  rw [finsum_eq_single _ (m + Finsupp.single j 1)]
  · rw [add_tsub_cancel_right, if_pos rfl, mul_one, Finsupp.add_apply, Finsupp.single_eq_same,
      mul_comm]
  · intro n hn
    by_cases hnj : n j = 0
    · rw [hnj, Nat.cast_zero, zero_mul, mul_zero]
    · rw [if_neg, mul_zero, mul_zero]
      intro h
      apply hn
      rw [← h, tsub_add_cancel_of_le]
      rw [Finsupp.single_le_iff]
      omega

private noncomputable abbrev inlPart (E : (Fin d ⊕ Fin d) →₀ ℕ) : Fin d →₀ ℕ :=
  Finsupp.comapDomain Sum.inl E Sum.inl_injective.injOn

private noncomputable abbrev inrPart (E : (Fin d ⊕ Fin d) →₀ ℕ) : Fin d →₀ ℕ :=
  Finsupp.comapDomain Sum.inr E Sum.inr_injective.injOn

private theorem inlPart_sumElim (a b : Fin d →₀ ℕ) : inlPart (a.sumElim b) = a := by
  ext t; rw [Finsupp.comapDomain_apply, Finsupp.sumElim_inl]

private theorem inrPart_sumElim (a b : Fin d →₀ ℕ) : inrPart (a.sumElim b) = b := by
  ext t; rw [Finsupp.comapDomain_apply, Finsupp.sumElim_inr]

private theorem sumElim_inlPart_inrPart (E : (Fin d ⊕ Fin d) →₀ ℕ) :
    (inlPart E).sumElim (inrPart E) = E :=
  Finsupp.comapDomain_sumElim_comapDomain E

private noncomputable def bquot (g : MvPowerSeries (Fin d ⊕ Fin d) R) (j : Fin d) :
    MvPowerSeries (Fin d ⊕ Fin d) R :=
  fun E => if (inrPart E + Finsupp.single j 1).support.min'
      ⟨j, by rw [Finsupp.mem_support_iff, Finsupp.add_apply, Finsupp.single_eq_same]; omega⟩ = j
    then coeff ((inlPart E).sumElim (inrPart E + Finsupp.single j 1)) g else 0

private theorem coeff_bquot (g : MvPowerSeries (Fin d ⊕ Fin d) R) (j : Fin d) (m n : Fin d →₀ ℕ) :
    coeff (m.sumElim n) (bquot g j) = if (n + Finsupp.single j 1).support.min'
      ⟨j, by rw [Finsupp.mem_support_iff, Finsupp.add_apply, Finsupp.single_eq_same]; omega⟩ = j
    then coeff (m.sumElim (n + Finsupp.single j 1)) g else 0 := by
  show (if _ then _ else _) = _
  simp only [inlPart_sumElim, inrPart_sumElim]

private theorem coeff_sumElim_X_inr_mul (j : Fin d) (h : MvPowerSeries (Fin d ⊕ Fin d) R)
    (m n : Fin d →₀ ℕ) :
    coeff (m.sumElim n) (X (Sum.inr j) * h) =
      if n j ≠ 0 then coeff (m.sumElim (n - Finsupp.single j 1)) h else 0 := by
  classical
  rw [X_def, coeff_monomial_mul, one_mul]
  by_cases hj : n j ≠ 0
  · have hle : Finsupp.single (Sum.inr j) 1 ≤ m.sumElim n := by
      rw [Finsupp.single_le_iff, Finsupp.sumElim_inr]; omega
    have hsub : m.sumElim n - Finsupp.single (Sum.inr j) 1 = m.sumElim (n - Finsupp.single j 1) := by
      ext s; rcases s with t | t
      · rw [Finsupp.tsub_apply, Finsupp.sumElim_inl, Finsupp.sumElim_inl, Finsupp.single_apply,
          if_neg (by simp), Nat.sub_zero]
      · rw [Finsupp.tsub_apply, Finsupp.sumElim_inr, Finsupp.sumElim_inr, Finsupp.tsub_apply,
          Finsupp.single_apply, Finsupp.single_apply]
        by_cases ht : j = t
        · subst ht; simp
        · rw [if_neg (by simpa using ht), if_neg ht]
    rw [if_pos hle, if_pos hj, hsub]
  · rw [if_neg, if_neg hj]
    intro hle
    apply hj
    have := hle (Sum.inr j)
    rw [Finsupp.single_eq_same, Finsupp.sumElim_inr] at this
    omega

private theorem eq_sum_X_inr_mul_bquot (g : MvPowerSeries (Fin d ⊕ Fin d) R)
    (hg : ∀ m : Fin d →₀ ℕ, coeff (m.sumElim 0) g = 0) :
    g = ∑ j : Fin d, X (Sum.inr j) * bquot g j := by
  classical
  ext E
  obtain ⟨m, n, rfl⟩ : ∃ m n : Fin d →₀ ℕ, E = m.sumElim n := ⟨_, _, (sumElim_inlPart_inrPart E).symm⟩
  rw [map_sum]
  have hterm : ∀ j : Fin d, coeff (m.sumElim n) (X (Sum.inr j) * bquot g j) =
      if h : n j ≠ 0 then (if n.support.min' ⟨j, Finsupp.mem_support_iff.mpr h⟩ = j
        then coeff (m.sumElim n) g else 0) else 0 := by
    intro j
    rw [coeff_sumElim_X_inr_mul]
    by_cases hj : n j ≠ 0
    · rw [if_pos hj, dif_pos hj, coeff_bquot]
      have heq : n - Finsupp.single j 1 + Finsupp.single j 1 = n :=
        tsub_add_cancel_of_le (by rw [Finsupp.single_le_iff]; omega)
      simp only [heq]
    · rw [if_neg hj, dif_neg hj]
  simp only [hterm]
  by_cases hn : n = 0
  · subst hn
    rw [hg]
    simp
  · have hne : n.support.Nonempty := by rw [Finsupp.support_nonempty_iff]; exact hn
    set j₀ := n.support.min' hne with hj₀
    have hj₀mem : n j₀ ≠ 0 := Finsupp.mem_support_iff.mp (Finset.min'_mem _ _)
    rw [Finset.sum_eq_single j₀]
    · rw [dif_pos hj₀mem, if_pos rfl]
    · intro j _ hj
      by_cases h : n j ≠ 0
      · rw [dif_pos h, if_neg]
        intro h'
        exact hj h'.symm
      · rw [dif_neg h]
    · intro h
      exact absurd (Finset.mem_univ _) h

private theorem coeff_sumElim_zero_bquot (g : MvPowerSeries (Fin d ⊕ Fin d) R)
    (hg1 : ∀ (m : Fin d →₀ ℕ) (j : Fin d), coeff (m.sumElim (Finsupp.single j 1)) g = 0)
    (j : Fin d) (m : Fin d →₀ ℕ) : coeff (m.sumElim 0) (bquot g j) = 0 := by
  rw [coeff_bquot]
  split_ifs
  · rw [zero_add, hg1]
  · rfl

end TaylorEval

open TaylorEval in
theorem solution
    {R : Type u} [CommRing R] {S : Type v} [CommRing S] [Algebra R S]
    (J : Ideal S) [IsAdicComplete J S] {d : ℕ}
    (f : MvPowerSeries (Fin d) R) (Df : Fin d → MvPowerSeries (Fin d) R)
    (hDf : ∀ (j : Fin d) (m : Fin d →₀ ℕ),
      (Df j).coeff m = ((m j + 1 : ℕ) : R) * f.coeff (m + Finsupp.single j 1))
    (x z : Fin d → S) (hx : ∀ s, x s ∈ J.radical) (hz : ∀ s, z s ∈ J.radical) :
    MvFormalGroup.adicEval J (x + z) f - MvFormalGroup.adicEval J x f
        - ∑ j, MvFormalGroup.adicEval J x (Df j) * z j ∈ (Ideal.span (Set.range z)) ^ 2 := by
  classical

  let w : Fin d ⊕ Fin d → S := Sum.elim x z
  have hw : ∀ s, w s ∈ J.radical := by rintro (s | s); exacts [hx s, hz s]
  let φ : MvPowerSeries (Fin d ⊕ Fin d) R →ₐ[R] S := MvFormalGroup.adicEvalAlgHom J hw
  have hφ : ∀ g, φ g = MvFormalGroup.adicEval J w g := fun g =>
    congrFun (MvFormalGroup.coe_adicEvalAlgHom (R := R) J hw) g

  let addXZ : Fin d → MvPowerSeries (Fin d ⊕ Fin d) R := fun i => X (Sum.inl i) + X (Sum.inr i)
  let g₀ : MvPowerSeries (Fin d ⊕ Fin d) R :=
    subst addXZ f - subst (TaylorEval.inlX d R) f -
      ∑ j, subst (TaylorEval.inlX d R) (Df j) * X (Sum.inr j)

  have hP0f : TaylorEval.P0 d R (subst addXZ f) = f := by
    rw [TaylorEval.P0_apply, subst_comp_subst_apply TaylorEval.hasSubst_addXY TaylorEval.hasSubst_zfam]
    have : (fun s => subst (TaylorEval.zfam d R) (addXZ s)) = (X : Fin d → MvPowerSeries (Fin d) R) := by
      funext s
      rw [← TaylorEval.P0_apply, TaylorEval.P0_addXY]
    rw [this, subst_self]
    rfl
  have hdeg0 : ∀ m : Fin d →₀ ℕ, coeff (m.sumElim 0) g₀ = 0 := by
    intro m
    simp only [g₀, map_sub, map_sum]
    rw [← TaylorEval.coeff_P0, hP0f, TaylorEval.coeff_sumElim_subst_inlX, if_pos rfl, sub_self, zero_sub,
      neg_eq_zero]
    refine Finset.sum_eq_zero fun j _ => ?_
    rw [TaylorEval.X_inr_eq, TaylorEval.coeff_sumElim_subst_inlX_mul_subst_inrX,
      coeff_zero_eq_constantCoeff_apply, constantCoeff_X, mul_zero]

  have hdeg1 : ∀ (m : Fin d →₀ ℕ) (j : Fin d), coeff (m.sumElim (Finsupp.single j 1)) g₀ = 0 := by
    intro m j
    simp only [g₀, map_sub, map_sum]
    rw [TaylorEval.coeff_sumElim_single_subst_addXY, TaylorEval.coeff_sumElim_subst_inlX,
      if_neg (Finsupp.single_ne_zero.mpr one_ne_zero), sub_zero]
    have hsum : ∑ j' : Fin d, coeff (m.sumElim (Finsupp.single j 1))
        (subst (TaylorEval.inlX d R) (Df j') * X (Sum.inr j')) = coeff m (Df j) := by
      rw [Finset.sum_eq_single j]
      · rw [TaylorEval.X_inr_eq, TaylorEval.coeff_sumElim_subst_inlX_mul_subst_inrX,
          coeff_index_single_X, if_pos rfl, mul_one]
      · intro j' _ hj'
        rw [TaylorEval.X_inr_eq, TaylorEval.coeff_sumElim_subst_inlX_mul_subst_inrX,
          coeff_index_single_X, if_neg (Ne.symm hj'), mul_zero]
      · intro h; exact absurd (Finset.mem_univ j) h
    rw [hsum, hDf, sub_self]

  have hdec : g₀ = ∑ j : Fin d, X (Sum.inr j) *
      ∑ j' : Fin d, X (Sum.inr j') * TaylorEval.bquot (TaylorEval.bquot g₀ j) j' := by
    conv_lhs => rw [TaylorEval.eq_sum_X_inr_mul_bquot g₀ hdeg0]
    refine Finset.sum_congr rfl fun j _ => ?_
    congr 1
    exact TaylorEval.eq_sum_X_inr_mul_bquot _ (TaylorEval.coeff_sumElim_zero_bquot g₀ hdeg1 j)

  have hmem : φ g₀ ∈ (Ideal.span (Set.range z)) ^ 2 := by
    rw [hdec, map_sum]
    refine Ideal.sum_mem _ fun j _ => ?_
    rw [map_mul, map_sum, Finset.mul_sum]
    refine Ideal.sum_mem _ fun j' _ => ?_
    rw [map_mul, ← mul_assoc, pow_two]
    refine Ideal.mul_mem_right _ _ (Ideal.mul_mem_mul ?_ ?_)
    · rw [hφ, MvFormalGroup.adicEval_X]; exact Ideal.subset_span ⟨j, rfl⟩
    · rw [hφ, MvFormalGroup.adicEval_X]; exact Ideal.subset_span ⟨j', rfl⟩

  have hXl : (fun s => MvFormalGroup.adicEval J w (TaylorEval.inlX d R s)) = x := by
    funext s; exact MvFormalGroup.adicEval_X J w (Sum.inl s)
  have hinl : ∀ h : MvPowerSeries (Fin d) R, φ (subst (TaylorEval.inlX d R) h) =
      MvFormalGroup.adicEval J x h := by
    intro h
    rw [hφ, MvFormalGroup.adicEval_subst J hw TaylorEval.hasSubst_inlX, hXl]
  have hadd : φ (subst addXZ f) = MvFormalGroup.adicEval J (x + z) f := by
    rw [hφ, MvFormalGroup.adicEval_subst J hw TaylorEval.hasSubst_addXY]
    congr 1
    funext s
    show MvFormalGroup.adicEval J w (X (Sum.inl s) + X (Sum.inr s)) = x s + z s
    rw [← hφ, map_add, hφ, hφ, MvFormalGroup.adicEval_X, MvFormalGroup.adicEval_X]
    rfl
  have hval : φ g₀ = MvFormalGroup.adicEval J (x + z) f - MvFormalGroup.adicEval J x f
      - ∑ j, MvFormalGroup.adicEval J x (Df j) * z j := by
    simp only [g₀, map_sub, map_sum, map_mul, hadd, hinl]
    congr 1
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [hφ, MvFormalGroup.adicEval_X]
    rfl
  rw [← hval]
  exact hmem
