module
import Batteries.Data.NameSet
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.FGModuleCat.EssentiallySmall
import Mathlib.Algebra.Category.ModuleCat.FilteredColimits
import Mathlib.Algebra.Category.ModuleCat.Localization
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.Homology.DerivedCategory.Ext.Linear
import Mathlib.Algebra.Homology.ShortComplex.Linear
import Mathlib.Algebra.Lie.Free
import Mathlib.Algebra.Lie.Quotient
import Mathlib.Algebra.Lie.SemiDirect
import Mathlib.Algebra.LieRinehartAlgebra.Subalgebra
import Mathlib.Algebra.Module.Presentation.Basic
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Order.Ring.Ordering.Defs
import Mathlib.Algebra.Order.UpperLower
import Mathlib.Algebra.PresentedMonoid.Basic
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
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Convex.Body
import Mathlib.Analysis.Convex.Cone.Basic
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Field.UnitBall
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Analysis.VonNeumannAlgebra.Basic
import Mathlib.CategoryTheory.Groupoid.Subgroupoid
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.Ends.Defs
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Combinatorics.Young.YoungDiagram
import Mathlib.Computability.Language
import Mathlib.Computability.PartrecCode
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.Holor
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.PNat.Factors
import Mathlib.Data.Semiquot
import Mathlib.Data.UInt
import Mathlib.Data.WSeq.Basic
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.Algebra.LeftInvariantDerivation
import Mathlib.Geometry.Manifold.VectorBundle.ContMDiffSection
import Mathlib.GroupTheory.Coprod.Basic
import Mathlib.GroupTheory.FiniteIndexNormalSubgroup
import Mathlib.GroupTheory.IsPerfect
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.ExteriorAlgebra.OfAlternating
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.Nonsingular
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.Projectivization.Subspace
import Mathlib.LinearAlgebra.RootSystem.RootPairingCat
import Mathlib.LinearAlgebra.TensorPower.Symmetric
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.MeasureTheory.Measure.MeasuredSets
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.MeasureTheory.VectorMeasure.Basic
import Mathlib.ModelTheory.Types
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.HeckeRing.Defs
public import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.SlashInvariantForms
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.Padics.Measure.Basic
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Extension.Well
import Mathlib.Order.Grade
import Mathlib.Order.PFilter
import Mathlib.Order.Partition.Basic
import Mathlib.Order.Sublocale
import Mathlib.Order.SuccPred.Tree
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Defs
import Mathlib.RepresentationTheory.Coinvariants
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.Convolution
import Mathlib.RingTheory.Bialgebra.GroupLike
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.Homogeneous.Subsemiring
import Mathlib.RingTheory.GradedAlgebra.HomogeneousLocalization
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPolynomial
import Mathlib.RingTheory.MvPolynomial.IrreducibleQuadratic
import Mathlib.RingTheory.Perfection
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.SetTheory.Descriptive.Tree
import Mathlib.SetTheory.Lists
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.SetTheory.ZFC.Class
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Defs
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.RestrictedProduct.Basic
import Mathlib.Topology.Algebra.Ring.Compact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.CWComplex.Classical.Basic
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.Sets.Order
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime.Timestamp
import Batteries.Control.Nondet.Basic
import Lean.Meta.Tactic.Rewrite
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.CharP.Pi
import Mathlib.Algebra.CharP.Subring
import Mathlib.Algebra.FreeNonUnitalNonAssocAlgebra
import Mathlib.Algebra.Group.Action.Pointwise.Set.Finite
import Mathlib.Algebra.Group.Submonoid.Finsupp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.DerivedCategory.Ext.Basic
import Mathlib.Algebra.Homology.DerivedCategory.Linear
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Jordan.Basic
import Mathlib.Algebra.Lie.Derivation.Basic
import Mathlib.Algebra.Lie.Extension
import Mathlib.Algebra.Lie.UniversalEnveloping
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.Module.LocalizedModule.Exact
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.MvPolynomial.NoZeroDivisors
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Archimedean.Class
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.Algebra.Star.LinearMap
import Mathlib.Algebra.Star.NonUnitalSubsemiring
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Convex.Cone.Closure
import Mathlib.Analysis.Convex.StrictConvexBetween
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.Distribution.TemperateGrowth
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Affine.Convex
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.Normed.Group.BallSphere
import Mathlib.Analysis.Normed.Group.ZeroAtInfty
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Groupoid.Basic
import Mathlib.CategoryTheory.Groupoid.VertexGroup
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.Hall.Basic
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.Partrec
import Mathlib.Data.BitVec
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.List.AList
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Ordering.Lemmas
import Mathlib.Data.Ordmap.Invariants
import Mathlib.Data.Seq.Basic
import Mathlib.Geometry.Euclidean.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.DoubleCoset
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.CliffordAlgebra.Fold
import Mathlib.LinearAlgebra.ExteriorAlgebra.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Constructions
import Mathlib.LinearAlgebra.RootSystem.Hom
import Mathlib.LinearAlgebra.TensorAlgebra.ToTensorPower
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.MeasureTheory.SetSemiring
import Mathlib.ModelTheory.Satisfiability
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.ArithmeticSubgroups
import Mathlib.NumberTheory.ModularForms.SlashActions
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CompleteLattice.SetLike
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Nucleus
import Mathlib.Order.Types.Defs
import Mathlib.Order.UpperLower.Relative
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.TensorProduct
import Mathlib.RingTheory.Coalgebra.GroupLike
import Mathlib.RingTheory.DividedPowers.DPMorphism
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.FreeCommRing
import Mathlib.RingTheory.GradedAlgebra.FiniteType
import Mathlib.RingTheory.GradedAlgebra.RingHom
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.LocalRing.Quotient
import Mathlib.RingTheory.PowerSeries.Substitution
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.TensorProduct.DirectLimitFG
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.SetTheory.Ordinal.Principal
import Mathlib.SetTheory.ZFC.Ordinal
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Corecursion
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Majorized
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.Polynomial.Core
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.Order.Module
import Mathlib.Topology.Algebra.Order.Support
import Mathlib.Topology.MetricSpace.Cover
import Mathlib.Topology.UniformSpace.ProdApproximation
import Mathlib.Util.AliasIn
import Std.Data.ExtHashMap.Basic
import Std.Data.ExtTreeMap.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Http.Data.Headers.Basic
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Std.Time.DateTime.WallTime
public import Definitions.Def_ModularCurve_LaurentCoeff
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
namespace P2MW.S_ValuationSubring_exists_fractionRing_tensorProduct_quotient_algEquiv_apply_tmul_eq_coeffMap_of_residueField_ringEquiv

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 1600000
set_option maxHeartbeats 32000000

open scoped TensorProduct

theorem solution
    (A : Type) [CommRing A] [IsLocalRing A]
    (k : Type) [Field k] [Algebra A k] (hk : ∀ a ∈ IsLocalRing.maximalIdeal A, algebraMap A k a = 0)
    [Algebra (IsLocalRing.ResidueField A) k]
    (hκk : ∀ a : A, algebraMap (IsLocalRing.ResidueField A) k (IsLocalRing.residue A a) = algebraMap A k a)
    {K : Type} [Field K] [Algebra A K]
    (V : ValuationSubring K) (hVA : ∀ a : A, algebraMap A K a ∈ V)
    [Algebra A ↥V] (halgV : ∀ a : A, ((algebraMap A ↥V a : ↥V) : K) = algebraMap A K a)
    (ϖ : A) (hϖ : IsLocalRing.maximalIdeal A = Ideal.span {ϖ})
    (hunif : ∀ f : K, f ∈ V.nonunits → ∃ g : K, g ∈ V ∧ f = algebraMap A K ϖ * g)
    (E : IntermediateField (IsLocalRing.ResidueField A) (LaurentSeries (IsLocalRing.ResidueField A)))
    (θ : IsLocalRing.ResidueField ↥V ≃+* ↥E)
    (hθ : ∀ a : A, θ (IsLocalRing.residue ↥V ⟨algebraMap A K a, hVA a⟩) =
      algebraMap (IsLocalRing.ResidueField A) ↥E (IsLocalRing.residue A a))
    (hLD : ∀ (n : ℕ) (f : Fin n → LaurentSeries (IsLocalRing.ResidueField A)),
      LinearIndependent (IsLocalRing.ResidueField A) f →
      LinearIndependent k (⇑(ModularCurve.coeffMap (algebraMap (IsLocalRing.ResidueField A) k)) ∘ f))
    (E' : IntermediateField k (LaurentSeries k))
    (hE' : IntermediateField.adjoin k
      (⇑(ModularCurve.coeffMap (algebraMap (IsLocalRing.ResidueField A) k)) '' ((E : Set (LaurentSeries (IsLocalRing.ResidueField A))))) = E')
    (𝔮 : Ideal (k ⊗[A] ↥V)) (h𝔮 : 𝔮 ∈ minimalPrimes (k ⊗[A] ↥V)) :
    ∃ Φ : FractionRing ((k ⊗[A] ↥V) ⧸ 𝔮) ≃ₐ[k] ↥E',
      ∀ v : ↥V,
        (((Φ (Localization.mk (Ideal.Quotient.mk 𝔮 ((1 : k) ⊗ₜ[A] v)) 1)) : ↥E') : LaurentSeries k)
          = ModularCurve.coeffMap (algebraMap (IsLocalRing.ResidueField A) k)
              ((θ (IsLocalRing.residue ↥V v) : ↥E) : LaurentSeries (IsLocalRing.ResidueField A)) := by
  classical

  subst hE'
  set S : Set (LaurentSeries k) :=
    ⇑(ModularCurve.coeffMap (algebraMap (IsLocalRing.ResidueField A) k)) '' ((E : Set (LaurentSeries (IsLocalRing.ResidueField A)))) with hSdef
  set E' : IntermediateField k (LaurentSeries k) := IntermediateField.adjoin k S with hE'def

  have hϖ0 : algebraMap A k ϖ = 0 := hk ϖ (hϖ ▸ Ideal.mem_span_singleton_self ϖ)
  have htmul_nonunit : ∀ v : ↥V, (v : K) ∈ V.nonunits → (1 : k) ⊗ₜ[A] v = 0 := by
    intro v hv
    obtain ⟨g, hg, hvg⟩ := hunif v hv
    have hv' : v = algebraMap A ↥V ϖ * ⟨g, hg⟩ := Subtype.ext (by rw [Subring.coe_mul, halgV]; exact hvg)
    rw [hv', Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul, ← TensorProduct.smul_tmul, Algebra.smul_def,
      hϖ0, zero_mul, TensorProduct.zero_tmul]
  have htmul_maximal : ∀ v : ↥V, v ∈ IsLocalRing.maximalIdeal ↥V → (1 : k) ⊗ₜ[A] v = 0 := fun v hv =>
    htmul_nonunit v (ValuationSubring.coe_mem_nonunits_iff.mpr hv)

  let ψL : ↥V →+* LaurentSeries k :=
    (ModularCurve.coeffMap (algebraMap (IsLocalRing.ResidueField A) k)).comp ((algebraMap ↥E (LaurentSeries (IsLocalRing.ResidueField A))).comp
      ((θ : IsLocalRing.ResidueField ↥V →+* ↥E).comp (IsLocalRing.residue ↥V)))
  have hψL_mem : ∀ v : ↥V, ψL v ∈ E' := fun v =>
    IntermediateField.subset_adjoin k S ⟨_, (θ (IsLocalRing.residue ↥V v)).2, rfl⟩
  let ψ₀ : ↥V →+* ↥E' := ψL.codRestrict E' hψL_mem
  letI algAF : Algebra A ↥E' := ((algebraMap k ↥E').comp (algebraMap A k)).toAlgebra
  haveI : IsScalarTower A k ↥E' := IsScalarTower.of_algebraMap_eq (fun a => rfl)

  have hC : ∀ (F : Type) [Field F] (x : F), algebraMap F (LaurentSeries F) x = HahnSeries.C x := fun F _ x => by
    simp [HahnSeries.algebraMap_apply']
  have hmapC : ∀ x : IsLocalRing.ResidueField A, ModularCurve.coeffMap (algebraMap (IsLocalRing.ResidueField A) k) (HahnSeries.C x)
      = HahnSeries.C (algebraMap (IsLocalRing.ResidueField A) k x) := fun x => by
    ext n
    by_cases hn : n = 0
    · subst hn; simp
    · simp [hn]
  have hψ₀A : ∀ a : A, ψ₀ (algebraMap A ↥V a) = algebraMap A ↥E' a := by
    intro a
    apply Subtype.ext
    have h1 : algebraMap A ↥V a = ⟨algebraMap A K a, hVA a⟩ := Subtype.ext (halgV a)
    show ψL (algebraMap A ↥V a) = ((algebraMap k ↥E' (algebraMap A k a) : ↥E') : LaurentSeries k)
    rw [h1]
    show ModularCurve.coeffMap (algebraMap (IsLocalRing.ResidueField A) k)
        (((θ (IsLocalRing.residue ↥V ⟨algebraMap A K a, hVA a⟩)) : ↥E) : LaurentSeries (IsLocalRing.ResidueField A))
      = algebraMap k (LaurentSeries k) (algebraMap A k a)
    rw [hθ a, show (((algebraMap (IsLocalRing.ResidueField A) ↥E) (IsLocalRing.residue A a) : ↥E) : LaurentSeries (IsLocalRing.ResidueField A))
        = algebraMap (IsLocalRing.ResidueField A) (LaurentSeries (IsLocalRing.ResidueField A)) (IsLocalRing.residue A a) from rfl,
      hC, hmapC, hκk, hC]
  let ψ : ↥V →ₐ[A] ↥E' := { ψ₀ with commutes' := hψ₀A }
  let Φ : TensorProduct A k ↥V →ₐ[k] ↥E' :=
    Algebra.TensorProduct.lift (Algebra.ofId k ↥E') ψ (fun _ _ => Commute.all _ _)

  have hΦtmul : ∀ (a : k) (v : ↥V), Φ (a ⊗ₜ[A] v) = a • ψ₀ v := fun a v => by
    show Algebra.TensorProduct.lift _ _ _ (a ⊗ₜ[A] v) = _
    rw [Algebra.TensorProduct.lift_tmul, Algebra.ofId_apply, Algebra.smul_def]
    rfl
  have hΦinj : Function.Injective Φ := by
    by_cases hunitϖ : IsUnit (algebraMap A ↥V ϖ)
    ·
      have h10 : (1 : TensorProduct A k ↥V) = 0 := by
        obtain ⟨u, hu⟩ := hunitϖ
        have h : (1 : k) ⊗ₜ[A] (1 : ↥V) = 0 := by
          have h1 : (1 : ↥V) = algebraMap A ↥V ϖ * ↑u⁻¹ := by rw [← hu, Units.mul_inv]
          rw [h1, Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul, ← TensorProduct.smul_tmul,
            Algebra.smul_def, hϖ0, zero_mul, TensorProduct.zero_tmul]
        exact h
      haveI : Subsingleton (TensorProduct A k ↥V) := subsingleton_of_zero_eq_one h10.symm
      exact fun x y _ => Subsingleton.elim x y

    have hloc : ∀ a ∈ IsLocalRing.maximalIdeal A, algebraMap A ↥V a ∈ IsLocalRing.maximalIdeal ↥V := by
      intro a ha
      rw [hϖ, Ideal.mem_span_singleton] at ha
      obtain ⟨c, rfl⟩ := ha
      rw [map_mul]
      exact Ideal.mul_mem_right _ _ ((IsLocalRing.mem_maximalIdeal _).mpr hunitϖ)
    let fκ : (IsLocalRing.ResidueField A) →+* IsLocalRing.ResidueField ↥V :=
      Ideal.Quotient.lift (IsLocalRing.maximalIdeal A) ((IsLocalRing.residue ↥V).comp (algebraMap A ↥V))
        (fun a ha => Ideal.Quotient.eq_zero_iff_mem.mpr (hloc a ha))
    letI algκV : Algebra (IsLocalRing.ResidueField A) (IsLocalRing.ResidueField ↥V) := fκ.toAlgebra
    have halgκV : ∀ a : A, algebraMap (IsLocalRing.ResidueField A) (IsLocalRing.ResidueField ↥V) (IsLocalRing.residue A a)
        = IsLocalRing.residue ↥V (algebraMap A ↥V a) := fun a => rfl

    letI algκF : Algebra (IsLocalRing.ResidueField A) ↥E' := ((algebraMap k ↥E').comp (algebraMap (IsLocalRing.ResidueField A) k)).toAlgebra
    haveI : IsScalarTower (IsLocalRing.ResidueField A) k ↥E' := IsScalarTower.of_algebraMap_eq (fun a => rfl)

    let ψκL : IsLocalRing.ResidueField ↥V →+* LaurentSeries k :=
      (ModularCurve.coeffMap (algebraMap (IsLocalRing.ResidueField A) k)).comp ((algebraMap ↥E (LaurentSeries (IsLocalRing.ResidueField A))).comp
        (θ : IsLocalRing.ResidueField ↥V →+* ↥E))
    have hψκL_mem : ∀ r, ψκL r ∈ E' := fun r => IntermediateField.subset_adjoin k S ⟨_, (θ r).2, rfl⟩
    let ψκ₀ : IsLocalRing.ResidueField ↥V →+* ↥E' := ψκL.codRestrict E' hψκL_mem
    have hψκ₀ψ₀ : ∀ v : ↥V, ψκ₀ (IsLocalRing.residue ↥V v) = ψ₀ v := fun v => rfl
    have hψκ₀κ : ∀ r : IsLocalRing.ResidueField A, ψκ₀ (algebraMap (IsLocalRing.ResidueField A) _ r) = algebraMap (IsLocalRing.ResidueField A) ↥E' r := by
      intro r
      obtain ⟨a, rfl⟩ := IsLocalRing.residue_surjective (R := A) r
      rw [halgκV, hψκ₀ψ₀, hψ₀A]
      apply Subtype.ext
      show ((algebraMap k ↥E' (algebraMap A k a) : ↥E') : LaurentSeries k)
        = ((algebraMap k ↥E' (algebraMap (IsLocalRing.ResidueField A) k (IsLocalRing.residue A a)) : ↥E') : LaurentSeries k)
      rw [hκk]
    let ψκ : IsLocalRing.ResidueField ↥V →ₐ[IsLocalRing.ResidueField A] ↥E' := { ψκ₀ with commutes' := hψκ₀κ }
    let Φκ : TensorProduct (IsLocalRing.ResidueField A) k (IsLocalRing.ResidueField ↥V) →ₐ[k] ↥E' :=
      Algebra.TensorProduct.lift (Algebra.ofId k ↥E') ψκ (fun _ _ => Commute.all _ _)

    let ρ₀ : ↥V →+* TensorProduct (IsLocalRing.ResidueField A) k (IsLocalRing.ResidueField ↥V) :=
      (Algebra.TensorProduct.includeRight.toRingHom : IsLocalRing.ResidueField ↥V →+* _).comp (IsLocalRing.residue ↥V)
    have hρ₀A : ∀ a : A, ρ₀ (algebraMap A ↥V a) = algebraMap A _ a := by
      intro a
      rw [IsScalarTower.algebraMap_apply A k (TensorProduct (IsLocalRing.ResidueField A) k (IsLocalRing.ResidueField ↥V))]
      show (1 : k) ⊗ₜ[IsLocalRing.ResidueField A] (IsLocalRing.residue ↥V (algebraMap A ↥V a))
        = algebraMap k (TensorProduct (IsLocalRing.ResidueField A) k (IsLocalRing.ResidueField ↥V)) (algebraMap A k a)
      rw [← halgκV, ← hκk, Algebra.TensorProduct.algebraMap_apply, Algebra.algebraMap_self, RingHom.id_apply]
      rw [Algebra.algebraMap_eq_smul_one, Algebra.algebraMap_eq_smul_one, TensorProduct.smul_tmul]
    let ρ : ↥V →ₐ[A] TensorProduct (IsLocalRing.ResidueField A) k (IsLocalRing.ResidueField ↥V) := { ρ₀ with commutes' := hρ₀A }
    let π : TensorProduct A k ↥V →ₐ[k] TensorProduct (IsLocalRing.ResidueField A) k (IsLocalRing.ResidueField ↥V) :=
      Algebra.TensorProduct.lift Algebra.TensorProduct.includeLeft ρ (fun _ _ => Commute.all _ _)
    have hπtmul : ∀ (a : k) (v : ↥V), π (a ⊗ₜ[A] v) = a ⊗ₜ[IsLocalRing.ResidueField A] IsLocalRing.residue ↥V v := fun a v => by
      show Algebra.TensorProduct.lift _ _ _ (a ⊗ₜ[A] v) = _
      rw [Algebra.TensorProduct.lift_tmul, Algebra.TensorProduct.includeLeft_apply]
      show (a ⊗ₜ[IsLocalRing.ResidueField A] (1 : IsLocalRing.ResidueField ↥V)) * ((1 : k) ⊗ₜ[IsLocalRing.ResidueField A] IsLocalRing.residue ↥V v) = _
      rw [Algebra.TensorProduct.tmul_mul_tmul, mul_one, one_mul]

    have hfac : ∀ x, Φ x = Φκ (π x) := by
      intro x
      induction x using TensorProduct.induction_on with
      | zero => simp
      | tmul a v =>
        rw [hΦtmul, hπtmul]
        show _ = Algebra.TensorProduct.lift _ _ _ (a ⊗ₜ[IsLocalRing.ResidueField A] _)
        rw [Algebra.TensorProduct.lift_tmul, Algebra.ofId_apply, Algebra.smul_def]
        rfl
      | add x y hx hy => rw [map_add, map_add, map_add, hx, hy]

    let σV : IsLocalRing.ResidueField ↥V →+* TensorProduct A k ↥V :=
      Ideal.Quotient.lift (IsLocalRing.maximalIdeal ↥V)
        (Algebra.TensorProduct.includeRight.toRingHom : ↥V →+* TensorProduct A k ↥V)
        (fun v hv => htmul_maximal v hv)
    have hσV : ∀ v : ↥V, σV (IsLocalRing.residue ↥V v) = (1 : k) ⊗ₜ[A] v := fun v => rfl
    have hπinj : Function.Injective π := by

      have hσVκ : ∀ r : IsLocalRing.ResidueField A, σV (algebraMap (IsLocalRing.ResidueField A) _ r) = algebraMap (IsLocalRing.ResidueField A) (TensorProduct A k ↥V) r := by
        intro r
        obtain ⟨b, rfl⟩ := IsLocalRing.residue_surjective (R := A) r
        rw [halgκV, hσV, IsScalarTower.algebraMap_apply (IsLocalRing.ResidueField A) k (TensorProduct A k ↥V), hκk,
          Algebra.TensorProduct.algebraMap_apply, Algebra.algebraMap_self, RingHom.id_apply,
          Algebra.algebraMap_eq_smul_one, Algebra.algebraMap_eq_smul_one, TensorProduct.smul_tmul]
      let σVa : IsLocalRing.ResidueField ↥V →ₐ[IsLocalRing.ResidueField A] TensorProduct A k ↥V := { σV with commutes' := hσVκ }
      let σ : TensorProduct (IsLocalRing.ResidueField A) k (IsLocalRing.ResidueField ↥V) →ₐ[k] TensorProduct A k ↥V :=
        Algebra.TensorProduct.lift Algebra.TensorProduct.includeLeft σVa (fun _ _ => Commute.all _ _)
      have hσπ : ∀ x, σ (π x) = x := by
        intro x
        induction x using TensorProduct.induction_on with
        | zero => simp
        | tmul a v =>
          rw [hπtmul]
          show Algebra.TensorProduct.lift _ _ _ (a ⊗ₜ[IsLocalRing.ResidueField A] _) = _
          rw [Algebra.TensorProduct.lift_tmul, Algebra.TensorProduct.includeLeft_apply]
          show (a ⊗ₜ[A] (1 : ↥V)) * σV (IsLocalRing.residue ↥V v) = _
          rw [hσV, Algebra.TensorProduct.tmul_mul_tmul, mul_one, one_mul]
        | add x y hx hy => rw [map_add, map_add, hx, hy]
      exact fun x y hxy => by rw [← hσπ x, ← hσπ y, hxy]

    have hΦκinj : Function.Injective Φκ := by
      let B := Module.Free.chooseBasis (IsLocalRing.ResidueField A) (IsLocalRing.ResidueField ↥V)
      let BT := Algebra.TensorProduct.basis k B
      have hBT : ∀ i, Φκ (BT i) = ψκ₀ (B i) := fun i => by
        rw [Algebra.TensorProduct.basis_apply]
        show Algebra.TensorProduct.lift _ _ _ _ = _
        rw [Algebra.TensorProduct.lift_tmul, map_one, one_mul]
        rfl

      have hθκ : ∀ (c : IsLocalRing.ResidueField A) (r : IsLocalRing.ResidueField ↥V),
          ((θ (c • r) : ↥E) : LaurentSeries (IsLocalRing.ResidueField A)) = c • ((θ r : ↥E) : LaurentSeries (IsLocalRing.ResidueField A)) := by
        intro c r
        obtain ⟨a, rfl⟩ := IsLocalRing.residue_surjective (R := A) c
        have h1 : algebraMap A ↥V a = ⟨algebraMap A K a, hVA a⟩ := Subtype.ext (halgV a)
        rw [Algebra.smul_def, map_mul, halgκV, h1, hθ a, ← HahnSeries.C_mul_eq_smul, ← hC]
        rfl

      let θL : IsLocalRing.ResidueField ↥V →ₗ[IsLocalRing.ResidueField A] LaurentSeries (IsLocalRing.ResidueField A) :=
        { toFun := fun r => ((θ r : ↥E) : LaurentSeries (IsLocalRing.ResidueField A))
          map_add' := fun x y => by simp only [map_add]; rfl
          map_smul' := fun c r => hθκ c r }
      have hθLinj : LinearMap.ker θL = ⊥ := LinearMap.ker_eq_bot.mpr (fun x y hxy =>
        θ.injective (Subtype.ext hxy))
      have hBθ : LinearIndependent (IsLocalRing.ResidueField A) (fun i => ((θ (B i) : ↥E) : LaurentSeries (IsLocalRing.ResidueField A))) :=
        B.linearIndependent.map' θL hθLinj
      have hli : LinearIndependent k (fun i => Φκ (BT i)) := by
        rw [linearIndependent_iff']
        intro s g hsum i hi

        have hval : ∀ j, ((Φκ (BT j) : ↥E') : LaurentSeries k)
            = ModularCurve.coeffMap (algebraMap (IsLocalRing.ResidueField A) k) ((θ (B j) : ↥E) : LaurentSeries (IsLocalRing.ResidueField A)) := fun j => by
          rw [hBT]; rfl
        have hsum' : ∑ j ∈ s, g j • ModularCurve.coeffMap (algebraMap (IsLocalRing.ResidueField A) k)
            ((θ (B j) : ↥E) : LaurentSeries (IsLocalRing.ResidueField A)) = 0 := by
          have h := congrArg (fun y : ↥E' => (y : LaurentSeries k)) hsum
          rw [AddSubmonoidClass.coe_finset_sum, ZeroMemClass.coe_zero] at h
          rw [← h]
          refine Finset.sum_congr rfl (fun j _ => ?_)
          rw [IntermediateField.coe_smul, Algebra.smul_def, hC, HahnSeries.C_mul_eq_smul, hval]

        let e : Fin s.card ≃ ↥s := s.equivFin.symm
        have hf : LinearIndependent (IsLocalRing.ResidueField A) (fun j : Fin s.card => ((θ (B (e j)) : ↥E) : LaurentSeries (IsLocalRing.ResidueField A))) :=
          hBθ.comp (fun j => ((e j) : _)) (fun j₁ j₂ h => e.injective (Subtype.ext h))
        have hk' := hLD s.card _ hf
        rw [Fintype.linearIndependent_iff] at hk'
        have hz := hk' (fun j => g (e j)) (by
          rw [← hsum']
          rw [← Finset.sum_coe_sort s]
          exact (Equiv.sum_comp e (fun x : ↥s => g x • ModularCurve.coeffMap (algebraMap (IsLocalRing.ResidueField A) k)
            ((θ (B x) : ↥E) : LaurentSeries (IsLocalRing.ResidueField A)))))
          (e.symm ⟨i, hi⟩)
        simpa using hz

      intro x y hxy
      have hrepr : ∀ z, Φκ z = Finsupp.linearCombination k (fun i => Φκ (BT i)) (BT.repr z) := by
        intro z
        conv_lhs => rw [← BT.linearCombination_repr z]
        rw [Finsupp.linearCombination_apply, Finsupp.linearCombination_apply, map_finsuppSum]
        simp only [map_smul]
      rw [hrepr, hrepr] at hxy
      exact BT.repr.injective (hli hxy)
    intro x y hxy
    apply hπinj
    apply hΦκinj
    rw [← hfac, ← hfac, hxy]

  haveI : IsDomain (TensorProduct A k ↥V) := hΦinj.isDomain Φ.toRingHom
  have h𝔮bot : 𝔮 = ⊥ := by
    have hb : (⊥ : Ideal (TensorProduct A k ↥V)).IsPrime := Ideal.isPrime_bot
    exact le_bot_iff.mp (h𝔮.2 ⟨hb, le_rfl⟩ bot_le)

  have hrange_frac : IsFractionRing ↥Φ.range ↥E' := by

    have hS_sub : S ⊆ ((Φ.range).map (IntermediateField.val E') : Set (LaurentSeries k)) := by
      rintro _ ⟨e, he, rfl⟩
      obtain ⟨r, hr⟩ := θ.surjective ⟨e, he⟩
      obtain ⟨v, rfl⟩ := IsLocalRing.residue_surjective (R := ↥V) r
      refine ⟨Φ ((1 : k) ⊗ₜ[A] v), ⟨(1 : k) ⊗ₜ[A] v, rfl⟩, ?_⟩
      show ((Φ ((1 : k) ⊗ₜ[A] v) : ↥E') : LaurentSeries k) = _
      rw [Algebra.TensorProduct.lift_tmul, map_one, one_mul]
      show ModularCurve.coeffMap (algebraMap (IsLocalRing.ResidueField A) k)
          (((θ (IsLocalRing.residue ↥V v)) : ↥E) : LaurentSeries (IsLocalRing.ResidueField A)) = _
      rw [hr]
    have hadj_le : Algebra.adjoin k S ≤ (Φ.range).map (IntermediateField.val E') := Algebra.adjoin_le hS_sub
    haveI : FaithfulSMul ↥Φ.range ↥E' := (faithfulSMul_iff_algebraMap_injective _ _).mpr Subtype.val_injective
    refine IsFractionRing.of_field ↥Φ.range ↥E' (fun z => ?_)
    obtain ⟨r, hr, s, hs, hz⟩ := IntermediateField.mem_adjoin_iff_div.mp z.2
    obtain ⟨x, hx, hxr⟩ := Subalgebra.mem_map.mp (hadj_le hr)
    obtain ⟨y, hy, hys⟩ := Subalgebra.mem_map.mp (hadj_le hs)
    refine ⟨⟨x, hx⟩, ⟨y, hy⟩, Subtype.ext ?_⟩
    show (z : LaurentSeries k) = ((x / y : ↥E') : LaurentSeries k)
    rw [IntermediateField.coe_div]
    show (z : LaurentSeries k) = (IntermediateField.val E' x) / (IntermediateField.val E' y)
    rw [hxr, hys]
    exact hz

  let e₁ : (TensorProduct A k ↥V ⧸ 𝔮) ≃ₐ[k] TensorProduct A k ↥V :=
    (Ideal.quotientEquivAlgOfEq k h𝔮bot).trans (AlgEquiv.quotientBot k _)
  let e₂ : TensorProduct A k ↥V ≃ₐ[k] ↥Φ.range := AlgEquiv.ofInjective Φ hΦinj
  haveI := hrange_frac
  let Ψ : FractionRing (TensorProduct A k ↥V ⧸ 𝔮) ≃ₐ[k] ↥E' :=
    IsFractionRing.algEquivOfAlgEquiv
      (A := TensorProduct A k ↥V ⧸ 𝔮) (B := ↥Φ.range)
      (K := FractionRing (TensorProduct A k ↥V ⧸ 𝔮)) (L := ↥E') (e₁.trans e₂)
  refine ⟨Ψ, fun v => ?_⟩
  rw [Localization.mk_eq_mk', IsLocalization.mk'_one]
  show ((Ψ (algebraMap _ _ (Ideal.Quotient.mk 𝔮 ((1 : k) ⊗ₜ[A] v))) : ↥E') : LaurentSeries k) = _
  rw [IsFractionRing.algEquivOfAlgEquiv_algebraMap]
  have he : (e₁.trans e₂) (Ideal.Quotient.mk 𝔮 ((1 : k) ⊗ₜ[A] v)) = ⟨Φ ((1 : k) ⊗ₜ[A] v), ⟨(1 : k) ⊗ₜ[A] v, rfl⟩⟩ := by
    apply Subtype.ext
    show ((e₂ (e₁ (Ideal.Quotient.mk 𝔮 ((1 : k) ⊗ₜ[A] v))) : ↥Φ.range) : ↥E') = Φ ((1 : k) ⊗ₜ[A] v)
    have h1 : e₁ (Ideal.Quotient.mk 𝔮 ((1 : k) ⊗ₜ[A] v)) = (1 : k) ⊗ₜ[A] v := rfl
    rw [h1]
    rfl
  rw [he]
  show ((Φ ((1 : k) ⊗ₜ[A] v) : ↥E') : LaurentSeries k) = _
  rw [Algebra.TensorProduct.lift_tmul, map_one, one_mul]
  rfl
