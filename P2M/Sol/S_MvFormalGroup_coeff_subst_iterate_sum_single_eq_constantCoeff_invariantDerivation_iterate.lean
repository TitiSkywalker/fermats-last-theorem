module
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Homology.Additive
import Mathlib.Algebra.Lie.Derivation.Basic
import Mathlib.Algebra.Lie.Free
import Mathlib.Algebra.Lie.Weights.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Subalgebra
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Order.Sub.Prod
import Mathlib.Algebra.Order.UpperLower
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.Jacobian.Point
import Mathlib.AlgebraicGeometry.EllipticCurve.Projective.Point
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicGeometry.Group.Affine
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialObject.Split
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.Fourier.FiniteAbelian.Orthogonality
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.Normed.Module.MStructure
import Mathlib.Analysis.Normed.Unbundled.RingSeminorm
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Pseudoelements
import Mathlib.CategoryTheory.DifferentialObject
import Mathlib.CategoryTheory.Idempotents.Karoubi
import Mathlib.CategoryTheory.Limits.FintypeCat
import Mathlib.CategoryTheory.Limits.Shapes.FiniteMultiequalizer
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
import Mathlib.Combinatorics.SimpleGraph.Coloring.EdgeLabeling
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Finite
import Mathlib.Combinatorics.SimpleGraph.Prod
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.Encoding
import Mathlib.Computability.EpsilonNFA
import Mathlib.Computability.RegularExpressions
import Mathlib.Computability.TuringMachine.ToPartrec
import Mathlib.Data.BitVec
import Mathlib.Data.DFinsupp.FiniteInfinite
import Mathlib.Data.FinEnum
import Mathlib.Data.Finsupp.MonomialOrder.DegLex
import Mathlib.Data.Fintype.Shrink
import Mathlib.Data.Fintype.WithTopBot
import Mathlib.Data.Holor
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.PNat.Factors
import Mathlib.Data.Set.Finite.Monad
import Mathlib.Data.Set.PowersetCard
import Mathlib.FieldTheory.Finite.Extension
import Mathlib.FieldTheory.IntermediateField.ExtendRight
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
import Mathlib.LinearAlgebra.TensorPower.Symmetric
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.MeasureTheory.VectorMeasure.Decomposition.Jordan
import Mathlib.ModelTheory.Algebra.Ring.Basic
import Mathlib.ModelTheory.Arithmetic.Presburger.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.ClassNumber.FunctionField
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.DirichletCharacter.Orthogonality
import Mathlib.NumberTheory.HeckeRing.Defs
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.Basic
import Mathlib.NumberTheory.NumberField.AdeleRing
public import Mathlib.NumberTheory.NumberField.ClassNumber
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.RamificationInertia.Basic
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Category.FinBoolAlg
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Defs
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Rep.Basic
import Mathlib.RingTheory.DedekindDomain.Instances
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Extension.Presentation.Core
public import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
public import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPowerSeries.Rename
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.Perfectoid.BDeRham
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.Valuation.AlgebraInstances
import Mathlib.RingTheory.Valuation.Extension
import Mathlib.SetTheory.Ordinal.Notation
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
import Mathlib.Topology.Algebra.PontryaginDual
import Mathlib.Topology.Category.FinTopCat
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib.Topology.Category.Profinite.Nobeling.Span
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.UniformSpace.CompareReals
import Mathlib.Topology.WithTopology
import Std.Time.DateTime.Timestamp
import Batteries.Control.Nondet.Basic
import Lean.Meta.Tactic.Rewrite
import Mathlib.Algebra.BigOperators.Ring.Nat
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Closed
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Topology.Basic
import Mathlib.Algebra.DualNumber
import Mathlib.Algebra.FreeNonUnitalNonAssocAlgebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.Single
import Mathlib.Algebra.Jordan.Basic
import Mathlib.Algebra.Lie.Engel
import Mathlib.Algebra.Lie.NonUnitalNonAssocAlgebra
import Mathlib.Algebra.Lie.UniversalEnveloping
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.QuaternionBasis
import Mathlib.Algebra.Ring.Divisibility.Lemmas
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.Algebra.Star.LinearMap
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.EllipticCurve.Jacobian.Formula
import Mathlib.AlgebraicGeometry.EllipticCurve.Projective.Formula
import Mathlib.AlgebraicGeometry.Morphisms.Immersion
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.Topology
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
import Mathlib.Analysis.Normed.Group.ZeroAtInfty
import Mathlib.Analysis.RCLike.Inner
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.CategoryTheory.Idempotents.Basic
import Mathlib.CategoryTheory.Limits.Shapes.Countable
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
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
import Mathlib.Data.Finsupp.MonomialOrder
import Mathlib.Data.List.ReduceOption
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Num.Lemmas
import Mathlib.Data.Ordering.Lemmas
import Mathlib.Data.Vector3
import Mathlib.FieldTheory.Minpoly.IsConjRoot
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.IsManifold.InteriorBoundary
import Mathlib.Geometry.Manifold.Sheaf.Basic
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.DoubleCoset
import Mathlib.GroupTheory.Nilpotent
import Mathlib.GroupTheory.SpecificGroups.Dihedral
import Mathlib.LinearAlgebra.CliffordAlgebra.Star
import Mathlib.LinearAlgebra.Eigenspace.Pi
import Mathlib.LinearAlgebra.Projectivization.Constructions
import Mathlib.LinearAlgebra.QuadraticForm.Prod
import Mathlib.LinearAlgebra.TensorAlgebra.ToTensorPower
import Mathlib.LinearAlgebra.TensorProduct.Decomposition
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.MeasureTheory.Measure.HasOuterApproxClosed
import Mathlib.MeasureTheory.VectorMeasure.Decomposition.Hahn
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
import Mathlib.NumberTheory.ModularForms.BoundedAtCusp
import Mathlib.NumberTheory.ModularForms.SlashInvariantForms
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Quotient
import Mathlib.Order.Types.Defs
import Mathlib.RepresentationTheory.Action
import Mathlib.RepresentationTheory.Equiv
import Mathlib.RingTheory.Binomial
import Mathlib.RingTheory.DedekindDomain.FiniteAdeleRing
import Mathlib.RingTheory.DedekindDomain.PID
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.FreeCommRing
import Mathlib.RingTheory.GradedAlgebra.AlgHom
import Mathlib.RingTheory.GradedAlgebra.HomogeneousLocalization
import Mathlib.RingTheory.HahnSeries.PowerSeries
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.Nilpotent.Exp
import Mathlib.RingTheory.Perfectoid.FontaineTheta
import Mathlib.RingTheory.Polynomial.IsIntegral
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.RingTheory.PowerSeries.Substitution
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RingHom.Injective
import Mathlib.RingTheory.Smooth.StandardSmoothCotangent
import Mathlib.RingTheory.TensorProduct.DirectLimitFG
import Mathlib.RingTheory.Valuation.LocalSubring
import Mathlib.SetTheory.Ordinal.Principal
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
import Mathlib.Topology.TietzeExtension
import Mathlib.Topology.UniformSpace.AbsoluteValue
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Std.Time.DateTime.WallTime
import Definitions.Def_MvFormalGroup_BasicV2
public import Definitions.Def_MvFormalGroup_EndRingV2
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
namespace P2MW.S_MvFormalGroup_coeff_subst_iterate_sum_single_eq_constantCoeff_invariantDerivation_iterate

set_option autoImplicit false

open MvPowerSeries

universe u

namespace IterDeriv

variable {R : Type u} [CommRing R] {d : ℕ}

section Split

variable {α : Type*} [Finite α]

private theorem coeff_sumElim_rename_inl (g : MvPowerSeries α R) (m : α →₀ ℕ) (n : Fin d →₀ ℕ) :
    coeff (m.sumElim n) (rename (Sum.inl : α → α ⊕ Fin d) g) = if n = 0 then coeff m g else 0 := by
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

omit [Finite α] in
private theorem prod_X_inr_pow (b : Fin d →₀ ℕ) :
    (b.prod fun j e => (X (Sum.inr j) : MvPowerSeries (α ⊕ Fin d) R) ^ e) =
      monomial ((0 : α →₀ ℕ).sumElim b) 1 := by
  classical
  rw [MvPowerSeries.monomial_one_eq, ← Finsupp.embDomain_inr, Finsupp.embDomain_eq_mapDomain,
    Finsupp.prod_mapDomain_index_inj Function.Embedding.inr.injective]
  rfl

private noncomputable abbrev inlPart (E : (Fin d ⊕ Fin d) →₀ ℕ) : Fin d →₀ ℕ :=
  Finsupp.comapDomain Sum.inl E Sum.inl_injective.injOn

private noncomputable abbrev inrPart (E : (Fin d ⊕ Fin d) →₀ ℕ) : Fin d →₀ ℕ :=
  Finsupp.comapDomain Sum.inr E Sum.inr_injective.injOn

private theorem inlPart_sumElim (a b : Fin d →₀ ℕ) : inlPart (a.sumElim b) = a := by
  ext t; rw [Finsupp.comapDomain_apply, Finsupp.sumElim_inl]

private theorem inrPart_sumElim (a b : Fin d →₀ ℕ) : inrPart (a.sumElim b) = b := by
  ext t; rw [Finsupp.comapDomain_apply, Finsupp.sumElim_inr]

private noncomputable def θfam (g : Fin d → MvPowerSeries α R) :
    Fin d ⊕ Fin d → MvPowerSeries (α ⊕ Fin d) R :=
  Sum.elim (fun j => rename (Sum.inl : α → α ⊕ Fin d) (g j)) fun j => X (Sum.inr j)

variable (g : Fin d → MvPowerSeries α R)

private theorem constantCoeff_θfam (hg : ∀ j, (g j).constantCoeff = 0) (s : Fin d ⊕ Fin d) :
    (θfam g s).constantCoeff = 0 := by
  rcases s with j | j
  · show (rename Sum.inl (g j)).constantCoeff = 0
    rw [constantCoeff_rename, hg]
  · exact constantCoeff_X _

private theorem coeff_sumElim_prod_θfam (μ : α →₀ ℕ) (ν : Fin d →₀ ℕ) (E : (Fin d ⊕ Fin d) →₀ ℕ) :
    coeff (μ.sumElim ν) (E.prod fun s e => θfam g s ^ e) =
      if inrPart E = ν then coeff μ ((inlPart E).prod fun j e => g j ^ e) else 0 := by
  classical
  obtain ⟨a, b, rfl⟩ : ∃ a b : Fin d →₀ ℕ, E = a.sumElim b :=
    ⟨_, _, (Finsupp.comapDomain_sumElim_comapDomain E).symm⟩
  rw [inlPart_sumElim, inrPart_sumElim, Finsupp.prod_sumElim]
  have h1 : (a.prod fun l e => ((fun s e => θfam g s ^ e) ∘ Sum.inl) l e) =
      rename (Sum.inl : α → α ⊕ Fin d) (a.prod fun l e => g l ^ e) := by
    rw [map_finsuppProd]
    refine Finset.prod_congr rfl fun l _ => ?_
    simp only [Function.comp_apply, map_pow]
    rfl
  have h2 : (b.prod fun l e => ((fun s e => θfam g s ^ e) ∘ Sum.inr) l e) =
      monomial ((0 : α →₀ ℕ).sumElim b) 1 := by
    rw [← prod_X_inr_pow]
    rfl
  rw [h1, h2, coeff_mul_monomial, mul_one]
  by_cases hb : b ≤ ν
  · have hle : (0 : α →₀ ℕ).sumElim b ≤ μ.sumElim ν := by
      intro s; rcases s with t | t
      · rw [Finsupp.sumElim_inl, Finsupp.sumElim_inl]; exact Nat.zero_le _
      · rw [Finsupp.sumElim_inr, Finsupp.sumElim_inr]; exact hb t
    have hsub : μ.sumElim ν - (0 : α →₀ ℕ).sumElim b = μ.sumElim (ν - b) := by
      ext s; rcases s with t | t
      · rw [Finsupp.tsub_apply, Finsupp.sumElim_inl, Finsupp.sumElim_inl, Finsupp.sumElim_inl,
          Finsupp.zero_apply, Nat.sub_zero]
      · rw [Finsupp.tsub_apply, Finsupp.sumElim_inr, Finsupp.sumElim_inr, Finsupp.sumElim_inr,
          Finsupp.tsub_apply]
    rw [if_pos hle, hsub, coeff_sumElim_rename_inl]
    by_cases hbe : b = ν
    · subst hbe; rw [tsub_self, if_pos rfl, if_pos rfl]
    · rw [if_neg, if_neg hbe]
      intro h
      exact hbe (le_antisymm hb (tsub_eq_zero_iff_le.mp h))
  · rw [if_neg, if_neg]
    · intro h; exact hb (le_of_eq h)
    · intro h; exact hb fun t => h (Sum.inr t)

private noncomputable def linB (i : Fin d) (K : MvPowerSeries (Fin d ⊕ Fin d) R) :
    MvPowerSeries (Fin d) R :=
  fun a => coeff (a.sumElim (Finsupp.single i 1)) K

private theorem coeff_linB (i : Fin d) (K : MvPowerSeries (Fin d ⊕ Fin d) R) (a : Fin d →₀ ℕ) :
    coeff a (linB i K) = coeff (a.sumElim (Finsupp.single i 1)) K := rfl

private theorem coeff_sumElim_single_subst_θfam (hg : ∀ j, (g j).constantCoeff = 0) (i : Fin d)
    (K : MvPowerSeries (Fin d ⊕ Fin d) R) (μ : α →₀ ℕ) :
    coeff (μ.sumElim (Finsupp.single i 1)) (subst (θfam g) K) = coeff μ (subst g (linB i K)) := by
  classical
  have hθ : HasSubst (θfam g) := hasSubst_of_constantCoeff_zero (constantCoeff_θfam g hg)
  have hgS : HasSubst g := hasSubst_of_constantCoeff_zero hg
  rw [coeff_subst hθ, coeff_subst hgS]

  let emb : (Fin d →₀ ℕ) → (Fin d ⊕ Fin d) →₀ ℕ := fun a => a.sumElim (Finsupp.single i 1)
  have hemb : Function.Injective emb := fun a a' h => by
    have := congrArg inlPart h
    rwa [inlPart_sumElim, inlPart_sumElim] at this
  let f' : ((Fin d ⊕ Fin d) →₀ ℕ) → R := fun E =>
    coeff (inlPart E) (linB i K) • coeff μ ((inlPart E).prod fun j e => g j ^ e)
  have hterm : ∀ E, coeff E K • coeff (μ.sumElim (Finsupp.single i 1)) (E.prod fun s e => θfam g s ^ e)
      = (Set.range emb).indicator f' E := by
    intro E
    rw [coeff_sumElim_prod_θfam, Set.indicator_apply]
    by_cases hE : inrPart E = Finsupp.single i 1
    · have hEeq : E = emb (inlPart E) := by
        show E = (inlPart E).sumElim (Finsupp.single i 1)
        rw [← hE]; exact (Finsupp.comapDomain_sumElim_comapDomain E).symm
      rw [if_pos hE, if_pos ⟨_, hEeq.symm⟩]
      show _ = coeff (inlPart E) (linB i K) • _
      rw [coeff_linB]
      congr 1
      rw [← hE, Finsupp.comapDomain_sumElim_comapDomain]
    · rw [if_neg hE, smul_zero, if_neg]
      rintro ⟨a, rfl⟩
      exact hE (inrPart_sumElim _ _)
  simp_rw [hterm]
  rw [← finsum_mem_def, finsum_mem_range hemb]
  refine finsum_congr fun a => ?_
  simp only [f', emb, inlPart_sumElim]

end Split

section Blocks

variable (n d : ℕ)

private def blockEquiv : (Fin n × Fin d) ⊕ Fin d ≃ Fin (n + 1) × Fin d where
  toFun := Sum.elim (fun sj => (Fin.castSucc sj.1, sj.2)) fun j => (Fin.last n, j)
  invFun sj := if h : sj.1 = Fin.last n then Sum.inr sj.2 else Sum.inl (sj.1.castPred h, sj.2)
  left_inv s := by
    rcases s with ⟨s, j⟩ | j
    · simp only [Sum.elim_inl, Fin.castSucc_ne_last, ↓reduceDIte, Fin.castPred_castSucc]
    · simp only [Sum.elim_inr, ↓reduceDIte]
  right_inv sj := by
    obtain ⟨s, j⟩ := sj
    by_cases h : s = Fin.last n
    · subst h; simp
    · simp only [h, ↓reduceDIte, Sum.elim_inl, Fin.castSucc_castPred]

private theorem blockEquiv_inl (sj : Fin n × Fin d) :
    blockEquiv n d (Sum.inl sj) = (Fin.castSucc sj.1, sj.2) := rfl

private theorem blockEquiv_inr (j : Fin d) : blockEquiv n d (Sum.inr j) = (Fin.last n, j) := rfl

end Blocks

private theorem rename_subst {σ τ τ' : Type*} [Finite σ] (f : τ → τ') [Filter.TendstoCofinite f]
    {a : σ → MvPowerSeries τ R} (ha : ∀ s, (a s).constantCoeff = 0) (K : MvPowerSeries σ R) :
    rename f (subst a K) = subst (fun s => rename f (a s)) K := by
  rw [rename_eq_subst, subst_comp_subst_apply (hasSubst_of_constantCoeff_zero ha) (HasSubst.X_comp f)]
  congr 1
  funext s
  rw [rename_eq_subst]

end IterDeriv

open IterDeriv in
theorem solution
    {𝓞 : Type u} [CommRing 𝓞] {d : ℕ} (F : MvFormalGroup d 𝓞)
    (G : (n : ℕ) → Fin d → MvPowerSeries (Fin n × Fin d) 𝓞)
    (hG1 : ∀ k, G 1 k = X ((0 : Fin 1), k))
    (hGsucc : ∀ (n : ℕ) (k : Fin d), G (n + 1) k =
      subst (Sum.elim
        (fun j => subst (fun sj : Fin n × Fin d => (X (Fin.castSucc sj.1, sj.2) :
          MvPowerSeries (Fin (n + 1) × Fin d) 𝓞)) (G n j))
        (fun j => (X (Fin.last n, j) : MvPowerSeries (Fin (n + 1) × Fin d) 𝓞)))
        (F.toPowerSeries k))
    (i : Fin d) (L : MvPowerSeries (Fin d) 𝓞 → MvPowerSeries (Fin d) 𝓞)
    (hL : ∀ (H : MvPowerSeries (Fin d) 𝓞) (a : Fin d →₀ ℕ),
      (L H).coeff a = (subst F.toPowerSeries H).coeff (a.sumElim (Finsupp.single i 1)))
    (n : ℕ) (hn : 1 ≤ n) (H : MvPowerSeries (Fin d) 𝓞) :
    (subst (G n) H).coeff (∑ s : Fin n, Finsupp.single (s, i) 1) = (L^[n] H).constantCoeff := by
  classical
  have hFS : HasSubst F.toPowerSeries := hasSubst_of_constantCoeff_zero F.constantCoeff_eq_zero

  have hLeq : ∀ H' : MvPowerSeries (Fin d) 𝓞, L H' = IterDeriv.linB i (subst F.toPowerSeries H') :=
    fun H' => by ext a; rw [hL, IterDeriv.coeff_linB]

  have hG0 : ∀ n : ℕ, 1 ≤ n → ∀ k, (G n k).constantCoeff = 0 := by
    intro n hn
    induction n, hn using Nat.le_induction with
    | base => intro k; rw [hG1]; exact constantCoeff_X _
    | succ n hn IH =>
      intro k
      rw [hGsucc]
      refine constantCoeff_subst_eq_zero (hasSubst_of_constantCoeff_zero ?_) ?_ (F.constantCoeff_eq_zero k)
      all_goals
        rintro (j | j)
        · show (subst _ (G n j)).constantCoeff = 0
          exact constantCoeff_subst_eq_zero (hasSubst_of_constantCoeff_zero fun _ => constantCoeff_X _)
            (fun _ => constantCoeff_X _) (IH j)
        · exact constantCoeff_X _

  induction n, hn using Nat.le_induction generalizing H with
  | base =>

    have hemb : Function.Injective (fun k : Fin d => ((0 : Fin 1), k)) := fun a b h => (Prod.mk.inj h).2
    let emb0 : Fin d ↪ Fin 1 × Fin d := ⟨_, hemb⟩
    have hG1' : G 1 = X ∘ emb0 := funext hG1
    rw [Function.iterate_one, Fin.sum_univ_one, hG1', ← rename_eq_subst,
      ← coeff_zero_eq_constantCoeff_apply, hL]
    have e1 : (Finsupp.single ((0 : Fin 1), i) 1 : Fin 1 × Fin d →₀ ℕ) =
        Finsupp.embDomain emb0 (Finsupp.single i 1) := by
      rw [Finsupp.embDomain_single]; rfl
    rw [e1, coeff_embDomain_rename emb0 H (Finsupp.single i 1)]
    have e2 : ((0 : Fin d →₀ ℕ).sumElim (Finsupp.single i 1) : (Fin d ⊕ Fin d) →₀ ℕ) =
        Finsupp.single (Sum.inr i) 1 := by
      rw [← Finsupp.embDomain_inr, Finsupp.embDomain_single]; rfl
    rw [e2, MvFormalGroup.coeff_single_subst F.constantCoeff_eq_zero H (Sum.inr i)]
    simp only [F.coeff_single_inr, mul_ite, mul_one, mul_zero, Finset.sum_ite_eq', Finset.mem_univ,
      if_true]
  | succ n hn IH =>

    have hGn0 : ∀ k, (G n k).constantCoeff = 0 := hG0 n hn
    set θ := IterDeriv.θfam (G n) with hθdef
    have hθ0 : ∀ s, (θ s).constantCoeff = 0 := IterDeriv.constantCoeff_θfam (G n) hGn0
    set e := IterDeriv.blockEquiv n d with hedef

    have hτ : (Sum.elim
        (fun j => subst (fun sj : Fin n × Fin d => (X (Fin.castSucc sj.1, sj.2) :
          MvPowerSeries (Fin (n + 1) × Fin d) 𝓞)) (G n j))
        (fun j => (X (Fin.last n, j) : MvPowerSeries (Fin (n + 1) × Fin d) 𝓞))) =
        fun s => rename e (θ s) := by
      funext s
      rcases s with j | j
      · show subst _ (G n j) = rename e (rename Sum.inl (G n j))
        rw [rename_rename, rename_eq_subst]
        rfl
      · show (X (Fin.last n, j) : MvPowerSeries (Fin (n + 1) × Fin d) 𝓞) = rename e (X (Sum.inr j))
        rw [rename_X]
        rfl
    have hGs : ∀ k, G (n + 1) k = rename e (subst θ (F.toPowerSeries k)) := fun k => by
      rw [hGsucc, hτ, IterDeriv.rename_subst e hθ0]
    have hGfun : G (n + 1) = fun k => rename e (subst θ (F.toPowerSeries k)) := funext hGs

    have hθS : HasSubst θ := hasSubst_of_constantCoeff_zero hθ0
    have hcomp : subst (G (n + 1)) H = rename e (subst θ (subst F.toPowerSeries H)) := by
      rw [hGfun, ← IterDeriv.rename_subst e (fun k => constantCoeff_subst_eq_zero hθS hθ0
        (F.constantCoeff_eq_zero k)), subst_comp_subst_apply hFS hθS]

    have hexp : (∑ s : Fin (n + 1), Finsupp.single (s, i) 1 : Fin (n + 1) × Fin d →₀ ℕ) =
        Finsupp.embDomain e.toEmbedding
          ((∑ s : Fin n, Finsupp.single (s, i) 1 : Fin n × Fin d →₀ ℕ).sumElim (Finsupp.single i 1)) := by
      rw [Finsupp.embDomain_eq_mapDomain, Finsupp.sumElim_eq_add, Finsupp.mapDomain_add,
        ← Finsupp.mapDomain_comp, ← Finsupp.mapDomain_comp, Finsupp.mapDomain_finsetSum,
        Fin.sum_univ_castSucc, Finsupp.mapDomain_single]
      simp only [Finsupp.mapDomain_single, Equiv.coe_toEmbedding]
      rfl
    have key := coeff_embDomain_rename e.toEmbedding (subst θ (subst F.toPowerSeries H))
      ((∑ s : Fin n, Finsupp.single (s, i) 1 : Fin n × Fin d →₀ ℕ).sumElim (Finsupp.single i 1))
    simp only [Equiv.coe_toEmbedding] at key
    rw [hcomp, hexp, key, IterDeriv.coeff_sumElim_single_subst_θfam (G n) hGn0 i, ← hLeq, IH (L H),
      ← Function.iterate_succ_apply L n H]
