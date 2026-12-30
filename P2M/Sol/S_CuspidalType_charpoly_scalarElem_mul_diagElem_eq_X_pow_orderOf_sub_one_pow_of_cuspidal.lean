module
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.FGModuleCat.EssentiallySmall
import Mathlib.Algebra.Category.HopfAlgCat.Basic
import Mathlib.Algebra.Category.ModuleCat.FilteredColimits
import Mathlib.Algebra.Category.ModuleCat.Presheaf.ColimitFunctor
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Homology.DerivedCategory.Ext.Linear
import Mathlib.Algebra.Homology.ShortComplex.Linear
import Mathlib.Algebra.Lie.Free
import Mathlib.Algebra.Lie.SemiDirect
import Mathlib.Algebra.Lie.Weights.Basic
import Mathlib.Algebra.Module.GradedModule
import Mathlib.Algebra.Module.Presentation.Basic
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.Order.UpperLower
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewPolynomial.Basic
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.Modules.Tilde
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialObject.Split
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.Fourier.FiniteAbelian.Orthogonality
public import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.FreydMitchell
import Mathlib.CategoryTheory.Limits.FintypeCat
import Mathlib.CategoryTheory.Limits.Shapes.FiniteMultiequalizer
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.CategoryTheory.WithTerminal.FinCategory
import Mathlib.Combinatorics.Additive.VerySmallDoubling
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Derangements.Finite
import Mathlib.Combinatorics.Digraph.Basic
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.Coloring.EdgeLabeling
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Finite
import Mathlib.Combinatorics.SimpleGraph.Prod
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Computability.Language
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Computability.TuringMachine.ToPartrec
import Mathlib.Data.DFinsupp.FiniteInfinite
import Mathlib.Data.Fin.Fin2
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.Finsupp.Pointwise
import Mathlib.Data.Fintype.WithTopBot
import Mathlib.Data.Holor
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.PNat.Factors
import Mathlib.Data.Semiquot
import Mathlib.Data.Set.Finite.Monad
import Mathlib.Data.WSeq.Basic
import Mathlib.FieldTheory.Minpoly.ConjRootClass
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Circumcenter
import Mathlib.Geometry.Manifold.Algebra.LeftInvariantDerivation
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.Geometry.Manifold.VectorBundle.ContMDiffSection
import Mathlib.GroupTheory.Abelianization.Finite
import Mathlib.GroupTheory.DivisibleHull
import Mathlib.GroupTheory.FreeGroup.Reduce
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.SpecificGroups.Quaternion
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.ExteriorAlgebra.OfAlternating
import Mathlib.LinearAlgebra.FreeModule.ModN
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.FixedDetMatrices
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.RootSystem.RootPairingCat
import Mathlib.LinearAlgebra.TensorPower.Symmetric
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.MeasureTheory.VectorMeasure.Basic
import Mathlib.ModelTheory.Algebra.Ring.Basic
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.ClassNumber.FunctionField
import Mathlib.NumberTheory.DirichletCharacter.Orthogonality
import Mathlib.NumberTheory.HeckeRing.Defs
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.Basic
import Mathlib.NumberTheory.NumberField.ClassNumber
import Mathlib.NumberTheory.Padics.Measure.Basic
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.Order.Category.FinBoolAlg
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Defs
import Mathlib.RepresentationTheory.Coinvariants
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.IdealFilter.Topology
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPolynomial
import Mathlib.RingTheory.MvPolynomial.IrreducibleQuadratic
import Mathlib.RingTheory.Perfection
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.WittVector.Isocrystal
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
import Mathlib.Topology.Category.FinTopCat
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib.Topology.Category.Profinite.Nobeling.Span
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.WithTopology
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime.Timestamp
import Batteries.Control.Nondet.Basic
import Lean.Meta.Tactic.Rewrite
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.BigOperators.Ring.Nat
import Mathlib.Algebra.Category.BialgCat.Basic
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.FGModuleCat.Basic
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Localization
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Quasicoherent
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.CharP.Pi
import Mathlib.Algebra.CharP.Subring
import Mathlib.Algebra.FreeNonUnitalNonAssocAlgebra
import Mathlib.Algebra.Group.Action.Pointwise.Set.Finite
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.DerivedCategory.Ext.Basic
import Mathlib.Algebra.Homology.DerivedCategory.Linear
import Mathlib.Algebra.Jordan.Basic
import Mathlib.Algebra.Lie.Derivation.Basic
import Mathlib.Algebra.Lie.Engel
import Mathlib.Algebra.Lie.Extension
import Mathlib.Algebra.Lie.UniversalEnveloping
import Mathlib.Algebra.Module.LocalizedModule.Away
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.NoZeroDivisors
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Module.Archimedean
import Mathlib.Algebra.Order.Monoid.PNat
import Mathlib.Algebra.Ring.Divisibility.Lemmas
import Mathlib.Algebra.SkewMonoidAlgebra.Single
import Mathlib.Algebra.SkewMonoidAlgebra.Support
import Mathlib.Algebra.Star.LinearMap
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.FDeriv.Star
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Complex.UpperHalfPlane.Manifold
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.Distribution.TemperateGrowth
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Group.ZeroAtInfty
import Mathlib.Analysis.RCLike.Inner
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.CategoryTheory.Abelian.GrothendieckAxioms.Indization
import Mathlib.CategoryTheory.Abelian.GrothendieckCategory.ModuleEmbedding.Opposite
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.Filtered.FinallySmall
import Mathlib.CategoryTheory.MarkovCategory.Basic
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Limits.Colimits
import Mathlib.CategoryTheory.Monoidal.Skeleton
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
import Mathlib.Computability.TuringMachine.Config
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.List.AList
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Ordering.Lemmas
import Mathlib.Data.Ordmap.Invariants
import Mathlib.Data.Seq.Basic
import Mathlib.FieldTheory.Minpoly.IsConjRoot
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.Sheaf.Basic
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.DoubleCoset
import Mathlib.GroupTheory.Nilpotent
import Mathlib.GroupTheory.SpecificGroups.Dihedral
import Mathlib.LinearAlgebra.CliffordAlgebra.Fold
import Mathlib.LinearAlgebra.Eigenspace.Pi
import Mathlib.LinearAlgebra.ExteriorAlgebra.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Cardinality
import Mathlib.LinearAlgebra.Projectivization.Constructions
import Mathlib.LinearAlgebra.RootSystem.Hom
import Mathlib.LinearAlgebra.TensorAlgebra.ToTensorPower
import Mathlib.LinearAlgebra.TensorProduct.Decomposition
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.MeasureTheory.Measure.HasOuterApproxClosed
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
import Mathlib.NumberTheory.NumberField.Discriminant.Basic
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNorm
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.RamificationInertia.Galois
import Mathlib.NumberTheory.Real.GoldenRatio
import Mathlib.Order.Category.BoolAlg
import Mathlib.Order.Category.FinBddDistLat
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Types.Defs
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Rep.Res
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.FreeCommRing
import Mathlib.RingTheory.GradedAlgebra.AlgHom
import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.IdealFilter.Basic
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.PowerSeries.Substitution
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.TensorProduct.DirectLimitFG
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.FrobeniusFractionField
import Mathlib.SetTheory.Ordinal.Principal
import Mathlib.SetTheory.ZFC.Ordinal
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Corecursion
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Majorized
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
import Mathlib.Topology.UniformSpace.ProdApproximation
import Std.Data.ExtHashMap.Basic
import Std.Data.ExtTreeMap.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Http.Data.Headers.Basic
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Std.Time.DateTime.WallTime
public import Definitions.Def_CuspidalType_IsCuspidalOfType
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
namespace P2MW.S_CuspidalType_charpoly_scalarElem_mul_diagElem_eq_X_pow_orderOf_sub_one_pow_of_cuspidal

set_option autoImplicit false

open Polynomial CuspidalType

namespace Ws23Split

theorem charmatrix_blockDiagonal {R : Type*} [CommRing R] {m o : Type*} [Fintype m] [DecidableEq m]
    [Fintype o] [DecidableEq o] (M : o → Matrix m m R) :
    (Matrix.blockDiagonal M).charmatrix = Matrix.blockDiagonal fun k => (M k).charmatrix := by
  ext ⟨i, k⟩ ⟨j, k'⟩
  simp only [Matrix.charmatrix_apply, Matrix.blockDiagonal_apply, Matrix.diagonal_apply, Prod.mk.injEq]
  by_cases hk : k = k'
  · subst hk
    by_cases hij : i = j
    · subst hij; simp
    · simp
  · simp [hk]

theorem charpoly_blockDiagonal {R : Type*} [CommRing R] {m o : Type*} [Fintype m] [DecidableEq m]
    [Fintype o] [DecidableEq o] (M : o → Matrix m m R) :
    (Matrix.blockDiagonal M).charpoly = ∏ k, (M k).charpoly := by
  rw [Matrix.charpoly, charmatrix_blockDiagonal, Matrix.det_blockDiagonal]
  rfl

section Perm

variable {L : Type*} [Field L] {G : Type*} [Group G] [Fintype G] [DecidableEq G]

def permMat (L : Type*) [Field L] (g : G) : Matrix G G L := Matrix.of fun i j => if i = g * j then 1 else 0

omit [Fintype G] in
theorem permMat_apply (g i j : G) : permMat L g i j = if i = g * j then 1 else 0 := rfl

omit [Fintype G] in
theorem permMat_one : permMat L (1 : G) = 1 := by
  ext i j
  simp [permMat_apply, Matrix.one_apply]

theorem permMat_mul (g g' : G) : permMat L (g * g') = permMat L g * permMat L g' := by
  ext i j
  rw [Matrix.mul_apply, permMat_apply, Finset.sum_eq_single (g' * j)]
  · simp only [permMat_apply, mul_assoc, if_true]
    split_ifs <;> simp
  · intro b _ hb
    simp [permMat_apply, hb]
  · intro h; exact absurd (Finset.mem_univ _) h

theorem permMat_pow (g : G) (n : ℕ) : permMat L g ^ n = permMat L (g ^ n) := by
  induction n with
  | zero => rw [pow_zero, pow_zero, permMat_one]
  | succ n ih => rw [pow_succ, ih, pow_succ, permMat_mul]

theorem charpoly_permMat (g : G) (hg : orderOf g = Fintype.card G) :
    (permMat L g).charpoly = X ^ Fintype.card G - 1 := by
  set m := Fintype.card G with hm
  set P := permMat L g with hP
  have hmpos : 0 < m := Fintype.card_pos
  have hPm : P ^ m = 1 := by rw [hP, permMat_pow, ← hg, pow_orderOf_eq_one, permMat_one]
  have h1 : aeval P (X ^ m - 1 : L[X]) = 0 := by
    rw [map_sub, map_pow, aeval_X, hPm, map_one, sub_self]
  set r := P.charpoly - (X ^ m - 1) with hr
  have hr0 : aeval P r = 0 := by rw [hr, map_sub, Matrix.aeval_self_charpoly, h1, sub_zero]
  have hmon : (X ^ m - 1 : L[X]).Monic := monic_X_pow_sub_C (1 : L) hmpos.ne'
  have hdeg : r.natDegree < m := by
    by_cases hz : r = 0
    · rw [hz, natDegree_zero]; exact hmpos
    · rw [natDegree_lt_iff_degree_lt hz]
      have hPd : P.charpoly.degree = (m : WithBot ℕ) := by
        rw [degree_eq_natDegree (Matrix.charpoly_monic P).ne_zero, Matrix.charpoly_natDegree_eq_dim]
      calc r.degree < P.charpoly.degree := by
            apply degree_sub_lt
            · rw [hPd, ← C_1, degree_X_pow_sub_C hmpos]
            · exact (Matrix.charpoly_monic P).ne_zero
            · rw [(Matrix.charpoly_monic P).leadingCoeff, hmon.leadingCoeff]
        _ = m := hPd
  have hcoeff : ∀ i, i < m → r.coeff i = 0 := by
    intro i hi
    have h := congrFun (congrFun hr0 (g ^ i)) 1
    rw [aeval_eq_sum_range' hdeg, Matrix.sum_apply, Matrix.zero_apply,
      Finset.sum_eq_single i] at h
    · simpa [hP, permMat_pow, permMat_apply] using h
    · intro k hk hki
      rw [Finset.mem_range] at hk
      have hne : g ^ i ≠ g ^ k := by
        intro hgk
        exact hki ((pow_injOn_Iio_orderOf (hg ▸ hk) (hg ▸ hi)) hgk.symm)
      simp [hP, permMat_pow, permMat_apply, hne]
    · intro h; exact absurd (Finset.mem_range.mpr hi) h
  have hrz : r = 0 := by
    ext i
    rw [coeff_zero]
    by_cases hi : i < m
    · exact hcoeff i hi
    · exact coeff_eq_zero_of_natDegree_lt (lt_of_lt_of_le hdeg (not_lt.mp hi))
  have := hr
  rw [hrz, eq_comm, sub_eq_zero] at this
  exact this

end Perm

section Group

variable {q : ℕ} [Fact q.Prime]

theorem unipotent_add (s t : ZMod q) : unipotent q (s + t) = unipotent q s * unipotent q t := by
  apply Units.ext
  simp [add_comm]

theorem unipotent_zero : unipotent q 0 = 1 := by
  apply Units.ext
  simp [Matrix.one_fin_two]

theorem unipotent_natCast (n : ℕ) : unipotent q (n : ZMod q) = unipotent q 1 ^ n := by
  induction n with
  | zero => rw [Nat.cast_zero, unipotent_zero, pow_zero]
  | succ n ih => rw [Nat.cast_succ, unipotent_add, ih, pow_succ]

theorem diagElem_mul (b b' : (ZMod q)ˣ) : diagElem q (b * b') = diagElem q b * diagElem q b' := by
  apply Units.ext
  simp

theorem diagElem_one : diagElem q 1 = 1 := by
  apply Units.ext
  simp [Matrix.one_fin_two]

theorem diagElem_mul_unipotent (b : (ZMod q)ˣ) (t : ZMod q) :
    diagElem q b * unipotent q t = unipotent q ((b : ZMod q) * t) * diagElem q b := by
  apply Units.ext
  simp

end Group

section Core

variable {q : ℕ} [Fact q.Prime] {L : Type*} [Field L] [IsAlgClosed L]
  {W : Type*} [AddCommGroup W] [Module L W] [FiniteDimensional L W]

omit [IsAlgClosed L] [FiniteDimensional L W] in
theorem pow_apply_of_mem_eigenspace {f : Module.End L W} {c : L} {v : W} (hv : v ∈ f.eigenspace c) (n : ℕ) :
    (f ^ n) v = c ^ n • v := by
  by_cases h0 : v = 0
  · simp [h0]
  · exact Module.End.HasEigenvector.pow_apply ⟨hv, h0⟩ n

theorem core (R : Representation L (GL2 q) W) (hfin : Module.finrank L W = q - 1)
    (hker : ∀ v : W, R (unipotent q 1) v = v → v = 0) (a : (ZMod q)ˣ) :
    (R (diagElem q a)).charpoly = (X ^ orderOf a - 1) ^ ((q - 1) / orderOf a) := by
  classical
  have hq : q.Prime := Fact.out
  haveI : Fact (1 < q) := ⟨hq.one_lt⟩
  haveI : NeZero q := ⟨hq.ne_zero⟩

  set A : Module.End L W := R (unipotent q 1) with hA
  set D : (ZMod q)ˣ → Module.End L W := fun b => R (diagElem q b) with hD
  have hDD : ∀ b b', D (b * b') = D b * D b' := by
    intro b b'; simp only [hD, diagElem_mul, map_mul]
  have hD1 : D 1 = 1 := by simp only [hD, diagElem_one, map_one]
  have hDinj : ∀ b, Function.Injective (D b) := by
    intro b
    refine Function.LeftInverse.injective (g := D b⁻¹) fun v => ?_
    rw [← Module.End.mul_apply, ← hDD, inv_mul_cancel, hD1, Module.End.one_apply]
  have hAn : ∀ n : ℕ, A ^ n = R (unipotent q (n : ZMod q)) := by
    intro n; rw [hA, ← map_pow, ← unipotent_natCast]
  have hAq : A ^ q = 1 := by rw [hAn, ZMod.natCast_self, unipotent_zero, map_one]
  have hAD : ∀ b : (ZMod q)ˣ, A * D b = D b * A ^ ((b⁻¹ : (ZMod q)ˣ) : ZMod q).val := by
    intro b
    rw [hAn, ZMod.natCast_zmod_val, hD, hA, ← map_mul, ← map_mul, diagElem_mul_unipotent,
      Units.mul_inv]

  haveI : Nontrivial W := Module.nontrivial_of_finrank_pos (R := L) (by rw [hfin]; have := hq.two_le; omega)
  obtain ⟨μ, hμ⟩ := Module.End.exists_eigenvalue A
  obtain ⟨e₀, he₀⟩ := hμ.exists_hasEigenvector
  have hμq : μ ^ q = 1 := by
    have h := he₀.pow_apply q
    rw [hAq, Module.End.one_apply] at h
    have h' : (μ ^ q - 1) • e₀ = 0 := by rw [sub_smul, one_smul, ← h, sub_self]
    rwa [smul_eq_zero, or_iff_left he₀.2, sub_eq_zero] at h'
  have hμ1 : μ ≠ 1 := by
    intro h1
    apply he₀.2 (hker e₀ _)
    have := he₀.apply_eq_smul
    rwa [h1, one_smul] at this
  have hord : orderOf μ = q := by
    rcases hq.eq_one_or_self_of_dvd _ (orderOf_dvd_of_pow_eq_one hμq) with h | h
    · exact absurd (orderOf_eq_one_iff.mp h) hμ1
    · exact h
  have hprim : IsPrimitiveRoot μ q := hord ▸ IsPrimitiveRoot.orderOf μ

  let E : (ZMod q)ˣ → Submodule L W := fun k => A.eigenspace (μ ^ (k : ZMod q).val)
  have hED : ∀ (b k : (ZMod q)ˣ) (v : W), v ∈ E k → D b v ∈ E (k * b⁻¹) := by
    intro b k v hv
    have hv' := pow_apply_of_mem_eigenspace hv ((b⁻¹ : (ZMod q)ˣ) : ZMod q).val
    show D b v ∈ A.eigenspace _
    rw [Module.End.mem_eigenspace_iff, ← Module.End.mul_apply, hAD, Module.End.mul_apply, hv', map_smul, ← pow_mul]
    congr 1
    rw [← pow_mod_orderOf μ ((k : ZMod q).val * _), hord, Units.val_mul, ZMod.val_mul]
  have he₀E : e₀ ∈ E 1 := by
    change e₀ ∈ A.eigenspace _
    rw [Units.val_one, ZMod.val_one, pow_one]
    exact he₀.1

  set H : Subgroup (ZMod q)ˣ := Subgroup.zpowers a with hH
  haveI : Fintype H := Fintype.ofFinite _
  haveI : Fintype ((ZMod q)ˣ ⧸ H) := Fintype.ofFinite _
  have hcardH : Fintype.card H = orderOf a := by rw [← Nat.card_eq_fintype_card, hH, Nat.card_zpowers]
  have hcardHQ : Fintype.card H * Fintype.card ((ZMod q)ˣ ⧸ H) = q - 1 := by
    rw [← Nat.card_eq_fintype_card, ← Nat.card_eq_fintype_card, ← Subgroup.index_eq_card,
      Subgroup.card_mul_index, Nat.card_eq_fintype_card, ZMod.card_units]

  let e : (ZMod q)ˣ ⧸ H → W := fun c => D (c.out)⁻¹ e₀
  let w : H × ((ZMod q)ˣ ⧸ H) → W := fun p => D (p.1 : (ZMod q)ˣ) (e p.2)
  let idx : H × ((ZMod q)ˣ ⧸ H) → (ZMod q)ˣ := fun p => p.2.out * (p.1 : (ZMod q)ˣ)⁻¹
  have heE : ∀ c, e c ∈ E c.out := by
    intro c
    have := hED (c.out)⁻¹ 1 e₀ he₀E
    rwa [inv_inv, one_mul] at this
  have hwE : ∀ p, w p ∈ E (idx p) := fun p => hED _ _ _ (heE p.2)
  have hw0 : ∀ p, w p ≠ 0 := by
    intro p h
    apply he₀.2
    apply hDinj (p.2.out)⁻¹
    apply hDinj (p.1 : (ZMod q)ˣ)
    rw [map_zero, map_zero]
    exact h
  have hidx : Function.Injective idx := by
    rintro ⟨h, c⟩ ⟨h', c'⟩ hpp
    simp only [idx] at hpp
    have hc : c = c' := by
      rw [← QuotientGroup.out_eq' c, ← QuotientGroup.out_eq' c',
        ← QuotientGroup.mk_mul_of_mem c.out (H.inv_mem h.2),
        ← QuotientGroup.mk_mul_of_mem c'.out (H.inv_mem h'.2), hpp]
    subst hc
    have hh : (h : (ZMod q)ˣ) = h' := inv_injective (mul_left_cancel hpp)
    rw [Subtype.ext hh]
  have hev : Function.Injective fun p => μ ^ ((idx p : (ZMod q)ˣ) : ZMod q).val := by
    intro p p' hpp
    apply hidx
    apply Units.ext
    apply ZMod.val_injective q
    exact hprim.pow_inj (ZMod.val_lt _) (ZMod.val_lt _) hpp
  have hli : LinearIndependent L w :=
    Module.End.eigenvectors_linearIndependent' A _ hev w fun p => ⟨hwE p, hw0 p⟩
  have hcard : Fintype.card (H × ((ZMod q)ˣ ⧸ H)) = Module.finrank L W := by
    rw [Fintype.card_prod, hcardHQ, hfin]
  haveI : Nonempty (H × ((ZMod q)ˣ ⧸ H)) := ⟨(1, (1 : (ZMod q)ˣ))⟩
  let B := basisOfLinearIndependentOfCardEqFinrank hli hcard
  have hB : ∀ p, B p = w p := fun p => congrFun (coe_basisOfLinearIndependentOfCardEqFinrank hli hcard) p

  let ah : H := ⟨a, Subgroup.mem_zpowers a⟩
  have hDw : ∀ p : H × ((ZMod q)ˣ ⧸ H), D a (w p) = w (ah * p.1, p.2) := by
    intro p
    change D a (D _ (e p.2)) = D (a * _) (e p.2)
    rw [hDD, Module.End.mul_apply]
  have hmat : LinearMap.toMatrix B B (D a) = Matrix.blockDiagonal fun _ => permMat L ah := by
    ext ⟨i, c⟩ ⟨j, c'⟩
    rw [LinearMap.toMatrix_apply, hB, hDw, ← hB, B.repr_self, Matrix.blockDiagonal_apply, permMat_apply,
      Finsupp.single_apply]
    by_cases hc : c = c'
    · subst hc
      by_cases hij : i = ah * j
      · subst hij; simp
      · have hji : ¬ (ah * j = i) := fun h => hij h.symm
        simp [hij, hji]
    · have hc' : ¬ (c' = c) := fun h => hc h.symm
      simp [hc, hc']
  have horda : orderOf ah = Fintype.card H := by
    rw [← Subgroup.orderOf_coe ah, hcardH]

  change (D a).charpoly = _
  rw [← LinearMap.charpoly_toMatrix (D a) B, hmat, charpoly_blockDiagonal, Finset.prod_const, Finset.card_univ,
    charpoly_permMat ah horda, hcardH]
  congr 1
  rw [← hcardH]
  exact (Nat.div_eq_of_eq_mul_left Fintype.card_pos (hcardHQ.symm.trans (mul_comm _ _))).symm

end Core

theorem main {q : ℕ} [Fact q.Prime] {K : Type*} [Field K]
    {V : Type*} [AddCommGroup V] [Module K V] [FiniteDimensional K V]
    (ρ : Representation K (GL2 q) V)
    (hfin : Module.finrank K V = q - 1)
    (hcusp : ∀ v : V, (∀ t : ZMod q, ρ (unipotent q t) v = v) → v = 0)
    (hcent : ∀ c : (ZMod q)ˣ, ρ (scalarElem q c) = LinearMap.id)
    (z a : (ZMod q)ˣ) :
    LinearMap.charpoly (ρ (scalarElem q z * diagElem q a)) = (X ^ orderOf a - 1) ^ ((q - 1) / orderOf a) := by
  rw [map_mul, hcent, ← Module.End.one_eq_id, one_mul]
  let L := AlgebraicClosure K
  open scoped TensorProduct in
  let R : Representation L (GL2 q) (L ⊗[K] V) :=
    { toFun := fun g => (ρ g).baseChange L
      map_one' := by simp only [map_one, LinearMap.baseChange_one]
      map_mul' := fun g h => by simp only [map_mul, LinearMap.baseChange_mul] }
  have hR : ∀ g, R g = (ρ g).baseChange L := fun g => rfl

  have hinjK : Function.Injective ⇑(ρ (unipotent q 1) - (1 : Module.End K V)) := by
    rw [injective_iff_map_eq_zero]
    intro v hv
    rw [LinearMap.sub_apply, Module.End.one_apply, sub_eq_zero] at hv
    apply hcusp v
    intro t
    rw [← ZMod.natCast_zmod_val t, unipotent_natCast, map_pow]
    induction t.val with
    | zero => rw [pow_zero, Module.End.one_apply]
    | succ n ih => rw [pow_succ, Module.End.mul_apply, hv, ih]
  have hker : ∀ v, R (unipotent q 1) v = v → v = 0 := by
    intro v hv
    have hinj : Function.Injective ⇑((ρ (unipotent q 1) - (1 : Module.End K V)).baseChange L) := by
      rw [LinearMap.baseChange_eq_ltensor]
      exact Module.Flat.lTensor_preserves_injective_linearMap _ hinjK
    apply hinj
    rw [map_zero, LinearMap.baseChange_sub, LinearMap.sub_apply, LinearMap.baseChange_one, ← hR,
      Module.End.one_apply, hv, sub_self]
  have hfinL : Module.finrank L (L ⊗[K] V) = q - 1 := by rw [Module.finrank_baseChange, hfin]
  have hcore := core R hfinL hker a
  rw [hR, LinearMap.charpoly_baseChange] at hcore
  apply Polynomial.map_injective (algebraMap K L) (algebraMap K L).injective
  rw [hcore, Polynomial.map_pow, Polynomial.map_sub, Polynomial.map_pow, map_X, Polynomial.map_one]

end Ws23Split

theorem solution
    {q : ℕ} [Fact q.Prime] {K : Type*} [Field K]
    {V : Type*} [AddCommGroup V] [Module K V] [FiniteDimensional K V]
    (ρ : Representation K (GL2 q) V)
    (hfin : Module.finrank K V = q - 1)
    (hcusp : ∀ v : V, (∀ t : ZMod q, ρ (unipotent q t) v = v) → v = 0)
    (hcent : ∀ c : (ZMod q)ˣ, ρ (scalarElem q c) = LinearMap.id)
    (z a : (ZMod q)ˣ) (ha : a ≠ 1) :
    LinearMap.charpoly (ρ (scalarElem q z * diagElem q a)) = (X ^ orderOf a - 1) ^ ((q - 1) / orderOf a) :=
  Ws23Split.main ρ hfin hcusp hcent z a
