module
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Submodule
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.Homology.Additive
import Mathlib.Algebra.Lie.Derivation.Basic
import Mathlib.Algebra.Lie.Free
import Mathlib.Algebra.Lie.Weights.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Subalgebra
import Mathlib.Algebra.Module.Submodule.Order
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Monoid.Prod
import Mathlib.Algebra.Order.PUnit
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Order.Ring.Ordering.Defs
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Order.UpperLower
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Star.Subsemiring
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.Jacobian.Point
import Mathlib.AlgebraicGeometry.EllipticCurve.Projective.Point
import Mathlib.AlgebraicGeometry.IdealSheaf.Basic
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.Topology
import Mathlib.AlgebraicGeometry.Sites.SmallAffineZariski
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.AlgebraicTopology.SimplicialSet.NonDegenerateSimplicesSubcomplex
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Convex.Body
import Mathlib.Analysis.Convex.Cone.Basic
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Field.UnitBall
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Normed.Module.MStructure
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Analysis.VonNeumannAlgebra.Basic
import Mathlib.CategoryTheory.Abelian.Pseudoelements
import Mathlib.CategoryTheory.DifferentialObject
import Mathlib.CategoryTheory.Groupoid.Subgroupoid
import Mathlib.CategoryTheory.Idempotents.Karoubi
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Comma
import Mathlib.CategoryTheory.Presentable.Directed
import Mathlib.CategoryTheory.Subfunctor.SubmonoidFunctor
import Mathlib.CategoryTheory.Triangulated.Basic
import Mathlib.Combinatorics.Colex
import Mathlib.Combinatorics.Digraph.Basic
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.Graph.Subgraph
import Mathlib.Combinatorics.Matroid.Minor.Order
import Mathlib.Combinatorics.SimpleGraph.Ends.Defs
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Young.YoungDiagram
import Mathlib.Computability.EpsilonNFA
import Mathlib.Computability.Reduce
import Mathlib.Computability.RegularExpressions
import Mathlib.Computability.TuringDegree
import Mathlib.Data.FP.Basic
import Mathlib.Data.FinEnum
import Mathlib.Data.Finsupp.MonomialOrder.DegLex
import Mathlib.Data.Holor
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Upto
import Mathlib.Data.PEquiv
import Mathlib.Data.PNat.Factors
import Mathlib.Data.PSigma.Order
import Mathlib.Data.Set.PowersetCard
import Mathlib.Data.Sigma.Order
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.Minpoly.ConjRootClass
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Diffeology.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Algebra.LeftInvariantDerivation
import Mathlib.Geometry.Manifold.Instances.Real
import Mathlib.Geometry.Manifold.VectorBundle.ContMDiffSection
import Mathlib.GroupTheory.Coprod.Basic
import Mathlib.GroupTheory.DivisibleHull
import Mathlib.GroupTheory.FiniteIndexNormalSubgroup
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.MonoidLocalization.GrothendieckGroup
import Mathlib.GroupTheory.MonoidLocalization.Order
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.BilinearForm.Isometry
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.Projectivization.Subspace
import Mathlib.LinearAlgebra.QuadraticForm.Isometry
import Mathlib.LinearAlgebra.TensorPower.Symmetric
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.ModelTheory.Algebra.Ring.Basic
import Mathlib.ModelTheory.Arithmetic.Presburger.Basic
import Mathlib.ModelTheory.PartialEquiv
import Mathlib.ModelTheory.Types
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.HeckeRing.Defs
public import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.Basic
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Booleanisation
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.CompleteSublattice
import Mathlib.Order.Concept
import Mathlib.Order.Heyting.Regular
import Mathlib.Order.Interval.Lex
import Mathlib.Order.NonemptyFiniteChains
import Mathlib.Order.PFilter
import Mathlib.Order.Partition.Basic
import Mathlib.Order.Shrink
import Mathlib.Order.Sublocale
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Defs
import Mathlib.Probability.Process.Filtration
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Rep.Basic
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.Homogeneous.Subsemiring
import Mathlib.RingTheory.GradedAlgebra.HomogeneousLocalization
import Mathlib.RingTheory.HahnSeries.Lex
public import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.LocalRing.LocalSubring
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.Truncated
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.SetTheory.ZFC.Basic
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Basic
import Mathlib.Tactic.ITauto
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.RestrictedProduct.Basic
import Mathlib.Topology.CWComplex.Classical.Basic
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.DiscreteQuotient
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.MetricSpace.BundledFun
import Mathlib.Topology.Order.Hom.Basic
import Mathlib.Topology.Sets.Order
import Mathlib.Topology.ShrinkingLemma
import Mathlib.Topology.Specialization
import Mathlib.Topology.WithTopology
import Std.Time.DateTime
import Batteries.Control.Nondet.Basic
import Lean.Meta.Tactic.Rewrite
import Mathlib.Algebra.Category.ModuleCat.Abelian
import Mathlib.Algebra.Category.ModuleCat.Presheaf.EpiMono
import Mathlib.Algebra.FreeNonUnitalNonAssocAlgebra
import Mathlib.Algebra.Group.Submonoid.Finsupp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.Single
import Mathlib.Algebra.Jordan.Basic
import Mathlib.Algebra.Lie.Engel
import Mathlib.Algebra.Lie.NonUnitalNonAssocAlgebra
import Mathlib.Algebra.Lie.UniversalEnveloping
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Module.Archimedean
import Mathlib.Algebra.Order.Monoid.PNat
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.Ring.Divisibility.Lemmas
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.Algebra.Star.LinearMap
import Mathlib.Algebra.Star.NonUnitalSubsemiring
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.EllipticCurve.Jacobian.Formula
import Mathlib.AlgebraicGeometry.EllipticCurve.Projective.Formula
import Mathlib.AlgebraicGeometry.Morphisms.QuasiCompact
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicGeometry.RelativeGluing
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Calculus.FDeriv.Star
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Complex.UpperHalfPlane.Manifold
import Mathlib.Analysis.Convex.Cone.Closure
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.Distribution.TemperateGrowth
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.EuclideanDist
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.Normed.Group.BallSphere
import Mathlib.Analysis.Normed.Group.ZeroAtInfty
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.Exact
import Mathlib.CategoryTheory.CofilteredSystem
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.Groupoid.Basic
import Mathlib.CategoryTheory.Groupoid.VertexGroup
import Mathlib.CategoryTheory.Idempotents.Basic
import Mathlib.CategoryTheory.MarkovCategory.Basic
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.MorphismProperty.HasCardinalLT
import Mathlib.CategoryTheory.ObjectProperty.HasCardinalLT
import Mathlib.CategoryTheory.Presentable.IsCardinalFiltered
import Mathlib.CategoryTheory.Sites.DenseSubsite.InducedTopology
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.Graph.Basic
import Mathlib.Combinatorics.Matroid.Minor.Contract
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.Halting
import Mathlib.Computability.NFA
import Mathlib.Computability.RecursiveIn
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Finset.Slice
import Mathlib.Data.Finsupp.MonomialOrder
import Mathlib.Data.List.ReduceOption
import Mathlib.Data.Nat.BitIndices
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Ordering.Lemmas
import Mathlib.Data.Semiquot
import Mathlib.Data.Vector3
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.IsManifold.InteriorBoundary
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.DoubleCoset
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.Eigenspace.Pi
import Mathlib.LinearAlgebra.PiTensorProduct.Basic
import Mathlib.MeasureTheory.Constructions.Cylinders
import Mathlib.MeasureTheory.Function.ConditionalExpectation.Real
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.MeasurableSpace.PreorderRestrict
import Mathlib.MeasureTheory.Measure.HasOuterApproxClosed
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
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.PellMatiyasevic
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Nucleus
import Mathlib.Order.Quotient
import Mathlib.Order.Types.Defs
import Mathlib.Order.UpperLower.Relative
import Mathlib.RepresentationTheory.Action
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Equiv
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Binomial
import Mathlib.RingTheory.DividedPowers.DPMorphism
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.FreeCommRing
import Mathlib.RingTheory.GradedAlgebra.FiniteType
import Mathlib.RingTheory.GradedAlgebra.RingHom
import Mathlib.RingTheory.HahnSeries.PowerSeries
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.Nilpotent.Exp
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.RingTheory.PowerSeries.Substitution
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.TensorProduct.DirectLimitFG
import Mathlib.RingTheory.WittVector.InitTail
import Mathlib.SetTheory.Ordinal.Principal
import Mathlib.SetTheory.ZFC.PSet
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Basis
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.Polynomial.Core
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Order.Module
import Mathlib.Topology.Algebra.Order.Support
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.TietzeExtension
import Mathlib.Util.AliasIn
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Std.Time.DateTime.PlainDateTime
import Std.Time.Zoned.ZoneRules
public import Definitions.Def_WeierstrassCurve_FormalGroupLaw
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
namespace P2MW.S_WeierstrassCurve_laurentFrame_wUnitFactor

set_option autoImplicit false

open FormalGroup

theorem solution
    {R : Type*} [CommRing R] (W : WeierstrassCurve R) :
    (-(HahnSeries.single (-3 : ℤ) (1 : R) * HahnSeries.ofPowerSeries ℤ R W.wUnitFactor)) ^ 2 + HahnSeries.C W.a₁ * (HahnSeries.single (-2 : ℤ) (1 : R) * HahnSeries.ofPowerSeries ℤ R W.wUnitFactor) * (-(HahnSeries.single (-3 : ℤ) (1 : R) * HahnSeries.ofPowerSeries ℤ R W.wUnitFactor)) + HahnSeries.C W.a₃ * (-(HahnSeries.single (-3 : ℤ) (1 : R) * HahnSeries.ofPowerSeries ℤ R W.wUnitFactor))
        = (HahnSeries.single (-2 : ℤ) (1 : R) * HahnSeries.ofPowerSeries ℤ R W.wUnitFactor) ^ 3 + HahnSeries.C W.a₂ * (HahnSeries.single (-2 : ℤ) (1 : R) * HahnSeries.ofPowerSeries ℤ R W.wUnitFactor) ^ 2 + HahnSeries.C W.a₄ * (HahnSeries.single (-2 : ℤ) (1 : R) * HahnSeries.ofPowerSeries ℤ R W.wUnitFactor) + HahnSeries.C W.a₆ ∧
    (HahnSeries.single (-2 : ℤ) (1 : R) * HahnSeries.ofPowerSeries ℤ R W.wUnitFactor).coeff (-2) = 1 ∧ (∀ n < -2, (HahnSeries.single (-2 : ℤ) (1 : R) * HahnSeries.ofPowerSeries ℤ R W.wUnitFactor).coeff n = 0) ∧
    (-(HahnSeries.single (-3 : ℤ) (1 : R) * HahnSeries.ofPowerSeries ℤ R W.wUnitFactor)).coeff (-3) = -1 ∧ (∀ n < -3, (-(HahnSeries.single (-3 : ℤ) (1 : R) * HahnSeries.ofPowerSeries ℤ R W.wUnitFactor)).coeff n = 0) := by

  set U : LaurentSeries R := HahnSeries.ofPowerSeries ℤ R W.wUnitFactor with hU
  set S : LaurentSeries R := HahnSeries.single (-1 : ℤ) (1 : R) with hS
  set Z : LaurentSeries R := HahnSeries.single (1 : ℤ) (1 : R) with hZ
  have hS2 : HahnSeries.single (-2 : ℤ) (1 : R) = S ^ 2 := by
    rw [hS, HahnSeries.single_pow]; norm_num
  have hS3 : HahnSeries.single (-3 : ℤ) (1 : R) = S ^ 3 := by
    rw [hS, HahnSeries.single_pow]; norm_num
  have hZS : Z * S = 1 := by rw [hZ, hS, HahnSeries.single_mul_single]; norm_num

  have hu : W.wUnitFactor = 1 - (PowerSeries.C W.a₁ * PowerSeries.X + PowerSeries.C W.a₂ * PowerSeries.X ^ 2
      + PowerSeries.C W.a₃ * W.formalW + PowerSeries.C W.a₄ * (PowerSeries.X * W.formalW)
      + PowerSeries.C W.a₆ * W.formalW ^ 2) := rfl
  have hwu := W.formalW_mul_wUnitFactor
  have star : W.wUnitFactor ^ 2 - PowerSeries.C W.a₁ * PowerSeries.X * W.wUnitFactor ^ 2
      - PowerSeries.C W.a₃ * PowerSeries.X ^ 3 * W.wUnitFactor
      = W.wUnitFactor ^ 3 + PowerSeries.C W.a₂ * PowerSeries.X ^ 2 * W.wUnitFactor ^ 2
        + PowerSeries.C W.a₄ * PowerSeries.X ^ 4 * W.wUnitFactor + PowerSeries.C W.a₆ * PowerSeries.X ^ 6 := by
    linear_combination (-(W.wUnitFactor ^ 2)) * hu
      + (PowerSeries.C W.a₃ * W.wUnitFactor + PowerSeries.C W.a₄ * PowerSeries.X * W.wUnitFactor
          + PowerSeries.C W.a₆ * (W.formalW * W.wUnitFactor + PowerSeries.X ^ 3)) * hwu

  have starL := congrArg (HahnSeries.ofPowerSeries ℤ R) star
  simp only [map_sub, map_add, map_mul, map_pow, HahnSeries.ofPowerSeries_C, HahnSeries.ofPowerSeries_X] at starL
  rw [← hU, ← hZ] at starL
  have hZu : IsUnit (Z ^ 6) := (IsUnit.of_mul_eq_one S hZS).pow 6
  have h6 : Z ^ 6 * S ^ 6 = 1 := by rw [← mul_pow, hZS, one_pow]
  have h5 : Z ^ 6 * S ^ 5 = Z := by rw [show Z ^ 6 * S ^ 5 = Z * (Z * S) ^ 5 by ring, hZS, one_pow, mul_one]
  have h4 : Z ^ 6 * S ^ 4 = Z ^ 2 := by rw [show Z ^ 6 * S ^ 4 = Z ^ 2 * (Z * S) ^ 4 by ring, hZS, one_pow, mul_one]
  have h3 : Z ^ 6 * S ^ 3 = Z ^ 3 := by rw [show Z ^ 6 * S ^ 3 = Z ^ 3 * (Z * S) ^ 3 by ring, hZS, one_pow, mul_one]
  have h2 : Z ^ 6 * S ^ 2 = Z ^ 4 := by rw [show Z ^ 6 * S ^ 2 = Z ^ 4 * (Z * S) ^ 2 by ring, hZS, one_pow, mul_one]
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · rw [hS2, hS3]
    refine hZu.mul_left_cancel ?_
    linear_combination starL + (U ^ 2 - U ^ 3) * h6 - HahnSeries.C W.a₁ * U ^ 2 * h5
      - HahnSeries.C W.a₃ * U * h3 - HahnSeries.C W.a₂ * U ^ 2 * h4 - HahnSeries.C W.a₄ * U * h2
  · rw [HahnSeries.coeff_single_mul, one_mul, hU, show ((-2 : ℤ) - -2) = ((0 : ℕ) : ℤ) by norm_num,
      HahnSeries.ofPowerSeries_apply_coeff, PowerSeries.coeff_zero_eq_constantCoeff, W.constantCoeff_wUnitFactor]
  · intro n hn
    rw [HahnSeries.coeff_single_mul, one_mul, hU]
    show ((W.wUnitFactor : PowerSeries R) : LaurentSeries R).coeff (n - -2) = 0
    rw [PowerSeries.coeff_coe, if_pos (by omega)]
  · rw [HahnSeries.coeff_neg, HahnSeries.coeff_single_mul, one_mul, hU, show ((-3 : ℤ) - -3) = ((0 : ℕ) : ℤ) by norm_num,
      HahnSeries.ofPowerSeries_apply_coeff, PowerSeries.coeff_zero_eq_constantCoeff, W.constantCoeff_wUnitFactor]
  · intro n hn
    rw [HahnSeries.coeff_neg, HahnSeries.coeff_single_mul, one_mul, hU, neg_eq_zero]
    show ((W.wUnitFactor : PowerSeries R) : LaurentSeries R).coeff (n - -3) = 0
    rw [PowerSeries.coeff_coe, if_pos (by omega)]
