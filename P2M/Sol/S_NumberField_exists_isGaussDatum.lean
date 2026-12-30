module
import Batteries.Data.NameSet
import Batteries.Recycling.RBTree.Basic
public import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.BrauerGroup.Defs
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.FGModuleCat.EssentiallySmall
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.ModuleCat.Ext.Finite
import Mathlib.Algebra.Category.ModuleCat.Localization
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Field.Shrink
import Mathlib.Algebra.Field.ULift
import Mathlib.Algebra.Group.Action.Option
import Mathlib.Algebra.Group.Action.Sigma
import Mathlib.Algebra.Group.Action.Sum
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.GroupWithZero.Action.Pointwise.Finset
import Mathlib.Algebra.Lie.Derivation.Basic
import Mathlib.Algebra.Lie.UniversalEnveloping
import Mathlib.Algebra.Lie.Weights.Cartan
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.Module.Lattice
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Module.HahnEmbedding
import Mathlib.Algebra.QuadraticAlgebra.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewPolynomial.Basic
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicGeometry.Group.Affine
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Convex.SimplicialComplex.Basic
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.Real.Hyperreal
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Groupoid.Subgroupoid
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Digraph.Basic
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.Hypergraph.Basic
import Mathlib.Combinatorics.Quiver.Subquiver
import Mathlib.Combinatorics.SimpleGraph.Coloring.EdgeLabeling
import Mathlib.Combinatorics.SimpleGraph.Coloring.Vertex
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Computability.Language
import Mathlib.Computability.PartrecCode
import Mathlib.Data.BitVec
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.Finsupp.Pointwise
import Mathlib.Data.Int.Star
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.PEquiv
import Mathlib.Data.Semiquot
import Mathlib.Data.WSeq.Basic
import Mathlib.FieldTheory.Finite.Extension
import Mathlib.FieldTheory.IntermediateField.ExtendRight
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.FieldTheory.PurelyInseparable.AdjoinPthRoots
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.FreeGroup.Reduce
import Mathlib.GroupTheory.SpecificGroups.Quaternion
import Mathlib.GroupTheory.SpecificGroups.ZGroup
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.Basis.MulOpposite
import Mathlib.LinearAlgebra.CliffordAlgebra.Contraction
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.ExteriorPower.Basis
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.Multilinear.FiniteDimensional
import Mathlib.LinearAlgebra.PiTensorProduct.Finite
import Mathlib.LinearAlgebra.Projectivization.PSL.PSL2
import Mathlib.LinearAlgebra.RootSystem.Irreducible
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basis
import Mathlib.LinearAlgebra.TensorAlgebra.Basis
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.ModelTheory.Definability
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.FunctionField
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.NumberField.Discriminant.Different
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.RamificationInertia.Basic
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Booleanisation
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Heyting.Regular
import Mathlib.Order.Shrink
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Process.Filtration
import Mathlib.RepresentationTheory.Coinvariants
import Mathlib.RepresentationTheory.FDRep
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.Etale.Finite
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Finiteness.Lattice
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.Grassmannian
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.Kaehler.TensorProduct
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Perfectoid.BDeRham
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.Valuation.AlgebraInstances
import Mathlib.RingTheory.Valuation.Extension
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
import Mathlib.Topology.Category.Profinite.Nobeling.ZeroLimit
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.MetricSpace.BundledFun
import Mathlib.Topology.Sets.Order
import Mathlib.Topology.UniformSpace.CompareReals
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime.Timestamp
import Batteries.Control.Nondet.Basic
import Lean.Meta.Tactic.Rewrite
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.FGModuleCat.Colimits
import Mathlib.Algebra.Category.FGModuleCat.Limits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Ext.DimensionShifting
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Colimits
import Mathlib.Algebra.DualNumber
import Mathlib.Algebra.Group.Action.Pointwise.Set.Finite
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.GroupWithZero.Pointwise.Finset
import Mathlib.Algebra.Homology.DerivedCategory.Ext.Linear
import Mathlib.Algebra.Jordan.Basic
import Mathlib.Algebra.Lie.CartanSubalgebra
import Mathlib.Algebra.Lie.NonUnitalNonAssocAlgebra
import Mathlib.Algebra.Lie.Weights.Basic
import Mathlib.Algebra.Module.LocalizedModule.Exact
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.Module.Submodule.Order
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Module.Archimedean
import Mathlib.Algebra.Order.Module.Equiv
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.QuaternionBasis
import Mathlib.Algebra.SkewMonoidAlgebra.Single
import Mathlib.Algebra.SkewMonoidAlgebra.Support
import Mathlib.Algebra.Star.LinearMap
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Formula
import Mathlib.AlgebraicGeometry.Morphisms.Immersion
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.Topology
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Convex.StrictConvexBetween
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.Distribution.TemperateGrowth
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Affine.Convex
import Mathlib.Analysis.Normed.Group.ZeroAtInfty
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Groupoid.Basic
import Mathlib.CategoryTheory.Groupoid.VertexGroup
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Rigid.Braided
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Preadditive.Schur
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.Hall.Basic
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.Partrec
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Fintype.Units
import Mathlib.Data.List.AList
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Num.Lemmas
import Mathlib.Data.Ordering.Lemmas
import Mathlib.Data.Ordmap.Invariants
import Mathlib.Data.Seq.Basic
import Mathlib.Data.Vector3
import Mathlib.FieldTheory.RatFunc.IntermediateField
import Mathlib.FieldTheory.RatFunc.Valuation
import Mathlib.Geometry.Euclidean.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Algebra.SmoothFunctions
import Mathlib.Geometry.Manifold.Sheaf.Basic
import Mathlib.GroupTheory.Abelianization.Finite
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.GroupAction.Iwasawa
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.SchurZassenhaus
import Mathlib.GroupTheory.SemidirectProduct
import Mathlib.GroupTheory.SpecificGroups.Dihedral
import Mathlib.LinearAlgebra.CliffordAlgebra.Star
import Mathlib.LinearAlgebra.ExteriorPower.Pairing
import Mathlib.LinearAlgebra.FreeAlgebra
import Mathlib.LinearAlgebra.FreeModule.Norm
import Mathlib.LinearAlgebra.PiTensorProduct.Generators
import Mathlib.LinearAlgebra.Projectivization.Constructions
import Mathlib.LinearAlgebra.Projectivization.PSL.Stabilizer
import Mathlib.LinearAlgebra.QuadraticForm.Prod
import Mathlib.LinearAlgebra.RootSystem.WeylGroup
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.LinearAlgebra.TensorAlgebra.ToTensorPower
import Mathlib.LinearAlgebra.TensorProduct.Decomposition
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.MeasureTheory.Constructions.Cylinders
import Mathlib.MeasureTheory.Function.ConditionalExpectation.Real
import Mathlib.MeasureTheory.MeasurableSpace.PreorderRestrict
import Mathlib.ModelTheory.Semantics
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ClassNumber
import Mathlib.NumberTheory.NumberField.InfiniteAdeleRing
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.PellMatiyasevic
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Filter.FilterProduct
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.Order.Types.Defs
import Mathlib.RepresentationTheory.Rep.Res
import Mathlib.RepresentationTheory.Submodule
import Mathlib.RingTheory.Adjoin.Polynomial.Bivariate
import Mathlib.RingTheory.Binomial
import Mathlib.RingTheory.ClassGroup
import Mathlib.RingTheory.DedekindDomain.FiniteAdeleRing
import Mathlib.RingTheory.DedekindDomain.LinearDisjoint
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.DividedPowers.DPMorphism
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.FreeCommRing
import Mathlib.RingTheory.GradedAlgebra.AlgHom
import Mathlib.RingTheory.GradedAlgebra.HomogeneousLocalization
import Mathlib.RingTheory.HahnSeries.Lex
import Mathlib.RingTheory.HahnSeries.PowerSeries
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.Ideal.Norm.RelNorm
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Nilpotent.Exp
import Mathlib.RingTheory.Perfectoid.FontaineTheta
import Mathlib.RingTheory.Polynomial.IsIntegral
import Mathlib.RingTheory.Polynomial.Resultant.Basic
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.RingTheory.PowerSeries.Trunc
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RingHom.Injective
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.Valuation.LocalSubring
import Mathlib.SetTheory.Ordinal.Principal
import Mathlib.SetTheory.ZFC.Ordinal
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Corecursion
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Majorized
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.Polynomial.Core
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Order.Support
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Nobeling.Basic
import Mathlib.Topology.MetricSpace.Cover
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.UniformSpace.AbsoluteValue
import Std.Data.ExtHashMap.Basic
import Std.Data.ExtTreeMap.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Http.Data.Headers.Basic
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Std.Time.DateTime.WallTime
public import Definitions.Def_NumberField_RayCharacterData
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
namespace P2MW.S_NumberField_exists_isGaussDatum

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

noncomputable section

open NumberField IsDedekindDomain Deep.NTSupply
open scoped Classical nonZeroDivisors

namespace HeckeGaussDatum

variable {K : Type*} [Field K] [NumberField K]

theorem le_count_coe_iff_dvd (v : HeightOneSpectrum (𝓞 K)) {J : Ideal (𝓞 K)} (hJ : J ≠ ⊥)
    (k : ℕ) :
    (k : ℤ) ≤ FractionalIdeal.count K v (J : FractionalIdeal (𝓞 K)⁰ K) ↔ v.asIdeal ^ k ∣ J := by
  have hJ0 : J ≠ 0 := hJ
  rw [FractionalIdeal.count_coe K v hJ0, Nat.cast_le,
    ← Associates.prime_pow_dvd_iff_le (Associates.mk_ne_zero.mpr hJ0) v.associates_irreducible,
    ← Associates.mk_pow, Associates.mk_le_mk_iff_dvd]

theorem count_coe_eq_of_dvd_not_dvd (v : HeightOneSpectrum (𝓞 K)) {J : Ideal (𝓞 K)}
    (hJ : J ≠ ⊥) (n : ℕ) (h1 : v.asIdeal ^ n ∣ J) (h2 : ¬ v.asIdeal ^ (n + 1) ∣ J) :
    FractionalIdeal.count K v (J : FractionalIdeal (𝓞 K)⁰ K) = n := by
  have h1' := (le_count_coe_iff_dvd v hJ n).mpr h1
  have h2' : ¬ ((n + 1 : ℕ) : ℤ) ≤ FractionalIdeal.count K v (J : FractionalIdeal (𝓞 K)⁰ K) :=
    fun h => h2 ((le_count_coe_iff_dvd v hJ (n + 1)).mp h)
  push_cast at h2'
  omega

theorem count_span_of_congr (v : HeightOneSpectrum (𝓞 K)) (n : ℕ) {t β : 𝓞 K}
    (ht1 : t ∈ v.asIdeal ^ n) (ht2 : t ∉ v.asIdeal ^ (n + 1)) (hβ : β - t ∈ v.asIdeal ^ (n + 1)) :
    β ≠ 0 ∧ FractionalIdeal.count K v
      ((Ideal.span {β} : Ideal (𝓞 K)) : FractionalIdeal (𝓞 K)⁰ K) = n := by
  have hle : v.asIdeal ^ (n + 1) ≤ v.asIdeal ^ n := Ideal.pow_le_pow_right (Nat.le_succ n)
  have hβn : β ∈ v.asIdeal ^ n := by
    have : β = (β - t) + t := by ring
    rw [this]
    exact add_mem (hle hβ) ht1
  have hβn1 : β ∉ v.asIdeal ^ (n + 1) := by
    intro h
    apply ht2
    have : t = β - (β - t) := by ring
    rw [this]
    exact sub_mem h hβ
  have hβ0 : β ≠ 0 := by
    rintro rfl
    exact hβn1 (zero_mem _)
  refine ⟨hβ0, count_coe_eq_of_dvd_not_dvd v ?_ n ?_ ?_⟩
  · rw [Ne, Ideal.span_singleton_eq_bot]
    exact hβ0
  · rw [Ideal.dvd_span_singleton]
    exact hβn
  · rw [Ideal.dvd_span_singleton]
    exact hβn1

variable (K)

theorem exists_mul_integral_coprime (𝔣 J : Ideal (𝓞 K)) (h𝔣 : 𝔣 ≠ ⊥) (hJ : J ≠ ⊥) :
    ∃ y : K, y ≠ 0 ∧
      (∀ v : HeightOneSpectrum (𝓞 K), 0 ≤ FractionalIdeal.count K v
        (FractionalIdeal.spanSingleton (𝓞 K)⁰ y * (J : FractionalIdeal (𝓞 K)⁰ K))) ∧
      (∀ v : HeightOneSpectrum (𝓞 K), v.asIdeal ∣ 𝔣 → FractionalIdeal.count K v
        (FractionalIdeal.spanSingleton (𝓞 K)⁰ y * (J : FractionalIdeal (𝓞 K)⁰ K)) = 0) := by

  obtain ⟨a, haJ, ha0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot hJ
  have hdvd : J ∣ Ideal.span {a} := by
    rw [Ideal.dvd_iff_le, Ideal.span_singleton_le_iff_mem]
    exact haJ
  obtain ⟨J', hJ'⟩ := hdvd
  have hspan0 : (Ideal.span {a} : Ideal (𝓞 K)) ≠ ⊥ := by
    rw [Ne, Ideal.span_singleton_eq_bot]
    exact ha0
  have hJ'0 : J' ≠ ⊥ := by
    rintro rfl
    apply hspan0
    rw [hJ', Ideal.mul_bot]

  have h𝔣J' : 𝔣 * J' ≠ ⊥ := mul_ne_zero h𝔣 hJ'0
  set T : Finset (HeightOneSpectrum (𝓞 K)) := (Ideal.finite_factors h𝔣J').toFinset with hT
  have hmemT : ∀ v : HeightOneSpectrum (𝓞 K), v ∈ T ↔ v.asIdeal ∣ 𝔣 * J' := fun v => by
    rw [hT, Set.Finite.mem_toFinset, Set.mem_setOf_eq]

  set n : HeightOneSpectrum (𝓞 K) → ℕ := fun v =>
    (FractionalIdeal.count K v (J' : FractionalIdeal (𝓞 K)⁰ K)).toNat with hn
  have hncast : ∀ v : HeightOneSpectrum (𝓞 K),
      ((n v : ℕ) : ℤ) = FractionalIdeal.count K v (J' : FractionalIdeal (𝓞 K)⁰ K) := fun v =>
    Int.toNat_of_nonneg (FractionalIdeal.count_coe_nonneg K v J')
  have ht : ∀ v : HeightOneSpectrum (𝓞 K), ∃ t : 𝓞 K, t ∈ v.asIdeal ^ n v ∧
      t ∉ v.asIdeal ^ (n v + 1) := fun v =>
    Ideal.exists_mem_pow_notMem_pow_succ v.asIdeal v.ne_bot v.isPrime.ne_top (n v)
  choose t ht1 ht2 using ht

  obtain ⟨β₀, hβ₀⟩ := IsDedekindDomain.exists_forall_sub_mem_ideal (s := T)
    (fun v : HeightOneSpectrum (𝓞 K) => v.asIdeal) (fun v => n v + 1) (fun v _ => v.prime)
    (fun i _ j _ hij h => hij (HeightOneSpectrum.ext h)) (fun v => t v.1)

  set β : 𝓞 K := if β₀ = 0 then 1 else β₀ with hβdef
  have hβT : ∀ v ∈ T, β - t v ∈ v.asIdeal ^ (n v + 1) := by
    intro v hv
    by_cases h0 : β₀ = 0
    · exfalso
      have h := hβ₀ v hv
      rw [h0, zero_sub, neg_mem_iff] at h
      exact ht2 v h
    · rw [hβdef, if_neg h0]
      exact hβ₀ v hv
  have hβ0 : β ≠ 0 := by
    rw [hβdef]
    split_ifs with h
    · exact one_ne_zero
    · exact h
  have hβspan0 : (Ideal.span {β} : Ideal (𝓞 K)) ≠ ⊥ := by
    rw [Ne, Ideal.span_singleton_eq_bot]
    exact hβ0

  have hcountT : ∀ v ∈ T, FractionalIdeal.count K v
      ((Ideal.span {β} : Ideal (𝓞 K)) : FractionalIdeal (𝓞 K)⁰ K) = n v := fun v hv =>
    (count_span_of_congr v (n v) (ht1 v) (ht2 v) (hβT v hv)).2
  have hcount_ge : ∀ v : HeightOneSpectrum (𝓞 K),
      FractionalIdeal.count K v (J' : FractionalIdeal (𝓞 K)⁰ K) ≤ FractionalIdeal.count K v
        ((Ideal.span {β} : Ideal (𝓞 K)) : FractionalIdeal (𝓞 K)⁰ K) := by
    intro v
    by_cases hv : v ∈ T
    · rw [hcountT v hv, hncast]
    · have hndvd : ¬ v.asIdeal ∣ J' := fun h => hv ((hmemT v).mpr (dvd_mul_of_dvd_right h _))
      have h0 : FractionalIdeal.count K v (J' : FractionalIdeal (𝓞 K)⁰ K) = 0 := by
        have h1 : ¬ (1 : ℤ) ≤ FractionalIdeal.count K v (J' : FractionalIdeal (𝓞 K)⁰ K) := by
          intro h
          apply hndvd
          have := (le_count_coe_iff_dvd v hJ'0 1).mp (by exact_mod_cast h)
          rwa [pow_one] at this
        have h2 := FractionalIdeal.count_coe_nonneg K v J'
        omega
      rw [h0]
      exact FractionalIdeal.count_coe_nonneg K v _

  have haK : (algebraMap (𝓞 K) K a) ≠ 0 :=
    (map_ne_zero_iff _ (IsFractionRing.injective (𝓞 K) K)).mpr ha0
  have hβK : (algebraMap (𝓞 K) K β) ≠ 0 :=
    (map_ne_zero_iff _ (IsFractionRing.injective (𝓞 K) K)).mpr hβ0
  refine ⟨algebraMap (𝓞 K) K β / algebraMap (𝓞 K) K a, div_ne_zero hβK haK, ?_⟩

  have hJ0 : (J : FractionalIdeal (𝓞 K)⁰ K) ≠ 0 := FractionalIdeal.coeIdeal_ne_zero.mpr hJ
  have hJ'0' : (J' : FractionalIdeal (𝓞 K)⁰ K) ≠ 0 := FractionalIdeal.coeIdeal_ne_zero.mpr hJ'0
  have hβ0' : ((Ideal.span {β} : Ideal (𝓞 K)) : FractionalIdeal (𝓞 K)⁰ K) ≠ 0 :=
    FractionalIdeal.coeIdeal_ne_zero.mpr hβspan0
  have hprod : FractionalIdeal.spanSingleton (𝓞 K)⁰ (algebraMap (𝓞 K) K β / algebraMap (𝓞 K) K a)
      * (J : FractionalIdeal (𝓞 K)⁰ K) =
      ((Ideal.span {β} : Ideal (𝓞 K)) : FractionalIdeal (𝓞 K)⁰ K) *
        (J' : FractionalIdeal (𝓞 K)⁰ K)⁻¹ := by
    have ha : FractionalIdeal.spanSingleton (𝓞 K)⁰ (algebraMap (𝓞 K) K a) =
        (J : FractionalIdeal (𝓞 K)⁰ K) * (J' : FractionalIdeal (𝓞 K)⁰ K) := by
      rw [← FractionalIdeal.coeIdeal_span_singleton, hJ', FractionalIdeal.coeIdeal_mul]
    rw [div_eq_mul_inv, ← FractionalIdeal.spanSingleton_mul_spanSingleton,
      ← FractionalIdeal.spanSingleton_inv, ha, FractionalIdeal.coeIdeal_span_singleton,
      mul_inv, mul_assoc, mul_assoc, mul_comm ((J' : FractionalIdeal (𝓞 K)⁰ K)⁻¹),
      inv_mul_cancel_left₀ hJ0]
  have hcount : ∀ v : HeightOneSpectrum (𝓞 K), FractionalIdeal.count K v
      (FractionalIdeal.spanSingleton (𝓞 K)⁰ (algebraMap (𝓞 K) K β / algebraMap (𝓞 K) K a) *
        (J : FractionalIdeal (𝓞 K)⁰ K)) =
      FractionalIdeal.count K v ((Ideal.span {β} : Ideal (𝓞 K)) : FractionalIdeal (𝓞 K)⁰ K) -
        FractionalIdeal.count K v (J' : FractionalIdeal (𝓞 K)⁰ K) := by
    intro v
    rw [hprod, FractionalIdeal.count_mul K v hβ0' (inv_ne_zero hJ'0'), FractionalIdeal.count_inv,
      sub_eq_add_neg]
  refine ⟨fun v => ?_, fun v hv => ?_⟩
  · rw [hcount]
    linarith [hcount_ge v]
  · have hvT : v ∈ T := (hmemT v).mpr (dvd_mul_of_dvd_left hv _)
    rw [hcount, hcountT v hvT, hncast, sub_self]

theorem trace_mem_of_mem_dual {z : K}
    (hz : z ∈ FractionalIdeal.dual ℤ ℚ (1 : FractionalIdeal (𝓞 K)⁰ K)) :
    (Algebra.trace ℚ K z : ℚ) ∈ (algebraMap ℤ ℚ).range := by
  rw [FractionalIdeal.mem_dual (one_ne_zero : (1 : FractionalIdeal (𝓞 K)⁰ K) ≠ 0)] at hz
  have h := hz 1 (FractionalIdeal.one_mem_one _)
  rwa [Algebra.traceForm_apply, mul_one] at h

theorem coeIdeal_differentIdeal_eq :
    ((differentIdeal ℤ (𝓞 K) : Ideal (𝓞 K)) : FractionalIdeal (𝓞 K)⁰ K) =
      (FractionalIdeal.dual ℤ ℚ (1 : FractionalIdeal (𝓞 K)⁰ K))⁻¹ :=
  coeIdeal_differentIdeal (A := ℤ) (K := ℚ) (B := 𝓞 K) (L := K)

theorem differentIdeal_ne_bot' : (differentIdeal ℤ (𝓞 K) : Ideal (𝓞 K)) ≠ ⊥ := by
  intro h
  have h1 := NumberField.absNorm_differentIdeal K (𝓞 K)
  rw [h, Ideal.absNorm_bot] at h1
  exact (Int.natAbs_ne_zero.mpr (discr_ne_zero K)) h1.symm

end HeckeGaussDatum

end

open scoped nonZeroDivisors in
open NumberField Deep.NTSupply HeckeGaussDatum in
theorem solution
    (K : Type) [Field K] [NumberField K] (𝔣 : Ideal (𝓞 K)) (h𝔣 : 𝔣 ≠ ⊥)
    (χ : NarrowRayClassGroup K 𝔣 →* ℂ) :
    ∃ y : K, M4aP2.IsGaussDatum K 𝔣 χ y := by
  classical
  set D : Ideal (𝓞 K) := differentIdeal ℤ (𝓞 K) with hD
  have hD0 : D ≠ ⊥ := differentIdeal_ne_bot' K
  have hJ : 𝔣 * D ≠ ⊥ := mul_ne_zero h𝔣 hD0
  obtain ⟨y, hy0, hnonneg, hzero⟩ := exists_mul_integral_coprime K 𝔣 (𝔣 * D) h𝔣 hJ
  set I : FractionalIdeal (𝓞 K)⁰ K := FractionalIdeal.spanSingleton (𝓞 K)⁰ y *
    (𝔣 : FractionalIdeal (𝓞 K)⁰ K) * (D : FractionalIdeal (𝓞 K)⁰ K) with hI
  have hIeq : I = FractionalIdeal.spanSingleton (𝓞 K)⁰ y *
      ((𝔣 * D : Ideal (𝓞 K)) : FractionalIdeal (𝓞 K)⁰ K) := by
    rw [hI, FractionalIdeal.coeIdeal_mul, mul_assoc]
  have hI0 : I ≠ 0 := by
    rw [hIeq]
    exact mul_ne_zero (FractionalIdeal.spanSingleton_ne_zero_iff.mpr hy0)
      (FractionalIdeal.coeIdeal_ne_zero.mpr hJ)

  have hIle : I ≤ 1 := by
    refine le_one_of_forall_count_nonneg K hI0 fun v => ?_
    rw [hIeq]
    exact hnonneg v

  have hD0' : (D : FractionalIdeal (𝓞 K)⁰ K) ≠ 0 := FractionalIdeal.coeIdeal_ne_zero.mpr hD0
  have hle : FractionalIdeal.spanSingleton (𝓞 K)⁰ y * (𝔣 : FractionalIdeal (𝓞 K)⁰ K) ≤
      FractionalIdeal.dual ℤ ℚ (1 : FractionalIdeal (𝓞 K)⁰ K) := by
    have h1 : FractionalIdeal.spanSingleton (𝓞 K)⁰ y * (𝔣 : FractionalIdeal (𝓞 K)⁰ K) =
        I * (D : FractionalIdeal (𝓞 K)⁰ K)⁻¹ := by
      rw [hI, mul_assoc _ (D : FractionalIdeal (𝓞 K)⁰ K), mul_inv_cancel₀ hD0', mul_one]
    have h2 : (D : FractionalIdeal (𝓞 K)⁰ K)⁻¹ =
        FractionalIdeal.dual ℤ ℚ (1 : FractionalIdeal (𝓞 K)⁰ K) := by
      rw [hD, coeIdeal_differentIdeal_eq, inv_inv]
    rw [h1, ← h2]
    calc I * (D : FractionalIdeal (𝓞 K)⁰ K)⁻¹ ≤ 1 * (D : FractionalIdeal (𝓞 K)⁰ K)⁻¹ :=
          mul_le_mul_left hIle _
      _ = _ := one_mul _
  refine ⟨y, hy0, fun α hα => ?_, ?_⟩
  ·
    refine trace_mem_of_mem_dual K (hle ?_)
    have hcomm : (α : K) * y = y * algebraMap (𝓞 K) K α := mul_comm _ _
    rw [hcomm]
    exact FractionalIdeal.mul_mem_mul (FractionalIdeal.mem_spanSingleton_self _ _)
      (FractionalIdeal.mem_coeIdeal_of_mem _ hα)
  ·
    have hcop : Units.mk0 I hI0 ∈ coprimeToModulus K 𝔣 := by
      rw [mem_coprimeToModulus_iff]
      intro v hv
      rw [Units.val_mk0, hIeq]
      exact hzero v hv
    show M4aP2.chiIdeal K 𝔣 χ I ≠ 0
    rw [M4aP2.chiIdeal, dif_pos hI0, dif_pos hcop]
    have h : ∀ g : NarrowRayClassGroup K 𝔣, χ g ≠ 0 := fun g => by
      have h : χ g * χ g⁻¹ = 1 := by rw [← map_mul, mul_inv_cancel, map_one]
      exact left_ne_zero_of_mul_eq_one h
    exact h _
