module
import Batteries.Data.NameSet
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.AddConstMap.Equiv
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.FGModuleCat.EssentiallySmall
import Mathlib.Algebra.Category.ModuleCat.FilteredColimits
import Mathlib.Algebra.Category.ModuleCat.Localization
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Homology.DerivedCategory.Ext.Linear
import Mathlib.Algebra.Homology.ShortComplex.Linear
import Mathlib.Algebra.Lie.Free
import Mathlib.Algebra.Lie.SemiDirect
import Mathlib.Algebra.Lie.Weights.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Subalgebra
import Mathlib.Algebra.Module.Presentation.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.StandardPart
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
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicGeometry.Group.Affine
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Complex.UnitDisc.Basic
import Mathlib.Analysis.Convex.Body
import Mathlib.Analysis.Convex.SimplicialComplex.Basic
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.Normed.Module.MStructure
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Pseudoelements
import Mathlib.CategoryTheory.DifferentialObject
import Mathlib.CategoryTheory.Groupoid.Subgroupoid
import Mathlib.CategoryTheory.Idempotents.Karoubi
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Comma
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.Hypergraph.Basic
import Mathlib.Combinatorics.Quiver.Subquiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Computability.EpsilonNFA
import Mathlib.Computability.PartrecCode
import Mathlib.Computability.RegularExpressions
import Mathlib.Data.BitVec
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.Holor
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.PEquiv
import Mathlib.Data.PNat.Factors
import Mathlib.Data.Semiquot
import Mathlib.Data.WSeq.Basic
import Mathlib.FieldTheory.Finite.Extension
import Mathlib.FieldTheory.IntermediateField.ExtendRight
import Mathlib.FieldTheory.Minpoly.ConjRootClass
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.FieldTheory.PurelyInseparable.AdjoinPthRoots
import Mathlib.FieldTheory.RatFunc.Valuation
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.Algebra.LeftInvariantDerivation
import Mathlib.Geometry.Manifold.Instances.Real
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.Geometry.Manifold.VectorBundle.ContMDiffSection
import Mathlib.GroupTheory.IsPerfect
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.BilinearForm.Isometry
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.ExteriorAlgebra.OfAlternating
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.RootSystem.RootPairingCat
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.LinearAlgebra.TensorPower.Symmetric
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.ModelTheory.Algebra.Ring.Basic
import Mathlib.ModelTheory.Arithmetic.Presburger.Basic
import Mathlib.ModelTheory.Definability
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.HeckeRing.Defs
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.Basic
public import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.Padics.Measure.Basic
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.RamificationInertia.Basic
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Booleanisation
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.Category.Semilat
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.CompleteSublattice
import Mathlib.Order.Heyting.Regular
import Mathlib.Order.Shrink
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Defs
import Mathlib.Probability.Process.Filtration
import Mathlib.RepresentationTheory.Coinvariants
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.GroupLike
import Mathlib.RingTheory.DedekindDomain.Instances
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Extension.Presentation.Core
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Binomial
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPolynomial
import Mathlib.RingTheory.MvPolynomial.IrreducibleQuadratic
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.Perfectoid.BDeRham
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.Valuation.AlgebraInstances
import Mathlib.RingTheory.Valuation.Extension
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
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.MetricSpace.BundledFun
import Mathlib.Topology.Sets.Order
import Mathlib.Topology.UniformSpace.CompareReals
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime.Timestamp
import Batteries.Control.Nondet.Basic
import Lean.Meta.Tactic.Rewrite
import Mathlib.Algebra.AddConstMap.Basic
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.FGModuleCat.Basic
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Colimits
import Mathlib.Algebra.DualNumber
import Mathlib.Algebra.FreeNonUnitalNonAssocAlgebra
import Mathlib.Algebra.Group.Action.Pointwise.Set.Finite
import Mathlib.Algebra.Group.PNatPowAssoc
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.DerivedCategory.Ext.Basic
import Mathlib.Algebra.Homology.DerivedCategory.Linear
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Jordan.Basic
import Mathlib.Algebra.Lie.Derivation.Basic
import Mathlib.Algebra.Lie.Engel
import Mathlib.Algebra.Lie.Extension
import Mathlib.Algebra.Lie.UniversalEnveloping
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.Module.LocalizedModule.Exact
import Mathlib.Algebra.MvPolynomial.NoZeroDivisors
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
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.FDeriv.Star
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Complex.Circle
import Mathlib.Analysis.Complex.UpperHalfPlane.Manifold
import Mathlib.Analysis.Convex.StrictConvexBetween
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.Distribution.TemperateGrowth
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Affine.Convex
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.Normed.Group.ZeroAtInfty
import Mathlib.Analysis.Normed.Module.Ball.Action
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.Groupoid.Basic
import Mathlib.CategoryTheory.Groupoid.VertexGroup
import Mathlib.CategoryTheory.Idempotents.Basic
import Mathlib.CategoryTheory.Limits.Shapes.Countable
import Mathlib.CategoryTheory.MarkovCategory.Basic
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.Hall.Basic
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.NFA
import Mathlib.Computability.Partrec
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.List.AList
import Mathlib.Data.List.ReduceOption
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Num.Lemmas
import Mathlib.Data.Ordering.Lemmas
import Mathlib.Data.Ordmap.Invariants
import Mathlib.Data.Vector3
import Mathlib.FieldTheory.RatFunc.Degree
import Mathlib.Geometry.Euclidean.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.IsManifold.InteriorBoundary
import Mathlib.Geometry.Manifold.Sheaf.Basic
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.DoubleCoset
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.CliffordAlgebra.Fold
import Mathlib.LinearAlgebra.CliffordAlgebra.Star
import Mathlib.LinearAlgebra.Eigenspace.Pi
import Mathlib.LinearAlgebra.ExteriorAlgebra.Basic
import Mathlib.LinearAlgebra.Projectivization.Constructions
import Mathlib.LinearAlgebra.QuadraticForm.Prod
import Mathlib.LinearAlgebra.RootSystem.Hom
import Mathlib.LinearAlgebra.TensorAlgebra.ToTensorPower
import Mathlib.LinearAlgebra.TensorProduct.Decomposition
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.MeasureTheory.Constructions.Cylinders
import Mathlib.MeasureTheory.Function.ConditionalExpectation.Real
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.MeasurableSpace.PreorderRestrict
import Mathlib.MeasureTheory.Measure.HasOuterApproxClosed
import Mathlib.ModelTheory.Semantics
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.BoundedAtCusp
import Mathlib.NumberTheory.ModularForms.SlashInvariantForms
import Mathlib.NumberTheory.NumberField.InfiniteAdeleRing
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.PellMatiyasevic
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Quotient
import Mathlib.Order.Types.Defs
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Rep.Res
import Mathlib.RingTheory.AdicCompletion.Topology
import Mathlib.RingTheory.Coalgebra.GroupLike
import Mathlib.RingTheory.DedekindDomain.FiniteAdeleRing
import Mathlib.RingTheory.DedekindDomain.PID
import Mathlib.RingTheory.DividedPowers.DPMorphism
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.FreeCommRing
import Mathlib.RingTheory.GradedAlgebra.AlgHom
import Mathlib.RingTheory.GradedAlgebra.HomogeneousLocalization
import Mathlib.RingTheory.HahnSeries.HEval
import Mathlib.RingTheory.HahnSeries.PowerSeries
import Mathlib.RingTheory.Perfectoid.FontaineTheta
import Mathlib.RingTheory.Polynomial.IsIntegral
import Mathlib.RingTheory.PowerSeries.Binomial
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.RingTheory.PowerSeries.Substitution
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RingHom.Injective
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
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.Order.Support
import Mathlib.Topology.Category.Profinite.AsLimit
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.ClopenBox
import Mathlib.Topology.MetricSpace.Cover
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.TietzeExtension
import Mathlib.Topology.UniformSpace.AbsoluteValue
import Mathlib.Topology.UniformSpace.ProdApproximation
import Std.Data.ExtHashMap.Basic
import Std.Data.ExtTreeMap.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Http.Data.Headers.Basic
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Std.Time.DateTime.WallTime
import Definitions.Def_MvFormalGroup_NegV2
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
namespace P2MW.S_MvFormalGroup_map_mkQ_adicEval_sumElim_tmul_eq_zero_iff_mem_span_image_subst

set_option autoImplicit false

open scoped TensorProduct

namespace TensorTruncSol

section Trunc

variable {σ : Type} [DecidableEq σ] {R : Type} [CommRing R]

theorem mem_span_X_pow_of_coeff_eq_zero (N : ℕ) (s : Finset σ) :
    ∀ G : MvPowerSeries σ R, (∀ d : σ →₀ ℕ, (∀ j ∈ s, d j < N) → MvPowerSeries.coeff d G = 0) →
      G ∈ Ideal.span (Set.range fun j : σ => (MvPowerSeries.X j : MvPowerSeries σ R) ^ N) := by
  induction s using Finset.induction_on with
  | empty =>
    intro G hG
    have : G = 0 := MvPowerSeries.ext fun d => by
      rw [hG d (fun j hj => absurd hj (Finset.notMem_empty j)), map_zero]
    rw [this]; exact Ideal.zero_mem _
  | insert j s hjs ih =>
    intro G hG

    let G₁ : MvPowerSeries σ R := fun d => if d j < N then MvPowerSeries.coeff d G else 0
    have hG₁ : ∀ d, MvPowerSeries.coeff d G₁ = if d j < N then MvPowerSeries.coeff d G else 0 := fun d => rfl
    have h1 : G₁ ∈ Ideal.span (Set.range fun j : σ => (MvPowerSeries.X j : MvPowerSeries σ R) ^ N) := by
      apply ih
      intro d hd
      rw [hG₁]
      split_ifs with hdj
      · exact hG d (fun j' hj' => by
          rcases Finset.mem_insert.mp hj' with rfl | hj'
          · exact hdj
          · exact hd j' hj')
      · rfl
    have h2 : G - G₁ ∈ Ideal.span (Set.range fun j : σ => (MvPowerSeries.X j : MvPowerSeries σ R) ^ N) := by
      have hdvd : (MvPowerSeries.X j : MvPowerSeries σ R) ^ N ∣ G - G₁ := by
        rw [MvPowerSeries.X_pow_dvd_iff]
        intro m hm
        rw [map_sub, hG₁, if_pos hm, sub_self]
      obtain ⟨q, hq⟩ := hdvd
      rw [hq]
      exact Ideal.mul_mem_right _ _ (Ideal.subset_span ⟨j, rfl⟩)
    have : G = G₁ + (G - G₁) := by abel
    rw [this]
    exact Ideal.add_mem _ h1 h2

theorem exists_sub_coe_mem_span_X_pow [Fintype σ] (N : ℕ) (hN : 0 < N) (G : MvPowerSeries σ R) :
    ∃ P : MvPolynomial σ R,
      G - ↑P ∈ Ideal.span (Set.range fun j : σ => (MvPowerSeries.X j : MvPowerSeries σ R) ^ N) := by
  let n : σ →₀ ℕ := Finsupp.equivFunOnFinite.symm (fun _ => N - 1)
  have hn : ∀ j, n j = N - 1 := fun j => by simp [n]
  refine ⟨MvPowerSeries.trunc' R n G, mem_span_X_pow_of_coeff_eq_zero N Finset.univ _ fun d hd => ?_⟩
  have hle : d ≤ n := fun j => by rw [hn]; have := hd j (Finset.mem_univ j); omega
  rw [map_sub, MvPolynomial.coeff_coe, MvPowerSeries.coeff_trunc', if_pos hle, sub_self]

end Trunc

section ProductMap

variable {S : Type} [CommRing S] {τ : Type}

theorem coe_mem_range_productMap {σ₁ σ₂ : Type} (sL : MvPowerSeries σ₁ S →ₐ[S] MvPowerSeries τ S)
    (sR : MvPowerSeries σ₂ S →ₐ[S] MvPowerSeries τ S)
    (hX : ∀ j : τ, (∃ i, sL (MvPowerSeries.X i) = MvPowerSeries.X j) ∨ (∃ i, sR (MvPowerSeries.X i) = MvPowerSeries.X j))
    (P : MvPolynomial τ S) :
    ∃ p : MvPowerSeries σ₁ S ⊗[S] MvPowerSeries σ₂ S,
      Algebra.TensorProduct.productMap sL sR p = (↑P : MvPowerSeries τ S) := by
  induction P using MvPolynomial.induction_on with
  | C a =>
    refine ⟨algebraMap S _ a, ?_⟩
    rw [AlgHom.commutes, MvPolynomial.coe_C]
    rfl
  | add p q hp hq =>
    obtain ⟨p', hp'⟩ := hp
    obtain ⟨q', hq'⟩ := hq
    exact ⟨p' + q', by rw [map_add, hp', hq', MvPolynomial.coe_add]⟩
  | mul_X p j hp =>
    obtain ⟨p', hp'⟩ := hp
    rcases hX j with ⟨i, hi⟩ | ⟨i, hi⟩
    · refine ⟨p' * (MvPowerSeries.X i ⊗ₜ[S] 1), ?_⟩
      rw [map_mul, hp', Algebra.TensorProduct.productMap_apply_tmul, hi, map_one, mul_one, MvPolynomial.coe_mul,
        MvPolynomial.coe_X]
    · refine ⟨p' * (1 ⊗ₜ[S] MvPowerSeries.X i), ?_⟩
      rw [map_mul, hp', Algebra.TensorProduct.productMap_apply_tmul, hi, map_one, one_mul, MvPolynomial.coe_mul,
        MvPolynomial.coe_X]

end ProductMap

end TensorTruncSol

open TensorTruncSol in
theorem solution
    {S : Type} [CommRing S] {C : Type} [CommRing C] [Algebra S C]
    (θ : MvPowerSeries (Fin 2) S →ₐ[S] C) (hθ : Function.Surjective θ)
    (hX : ∀ i, IsNilpotent (θ (MvPowerSeries.X i)))
    (hev : ∀ G, θ G = MvFormalGroup.adicEval (⊥ : Ideal C) (fun i => θ (MvPowerSeries.X i)) G)
    (I : Ideal (MvPowerSeries (Fin 2) S)) (hI : RingHom.ker θ ≤ I)
    (G : MvPowerSeries (Fin 2 ⊕ Fin 2) S) :
    TensorProduct.map ((I.map θ).restrictScalars S).mkQ ((I.map θ).restrictScalars S).mkQ
        (MvFormalGroup.adicEval (⊥ : Ideal (C ⊗[S] C))
          (Sum.elim (fun j => θ (MvPowerSeries.X j) ⊗ₜ[S] (1 : C)) (fun j => (1 : C) ⊗ₜ[S] θ (MvPowerSeries.X j))) G) = 0 ↔
      G ∈ Ideal.span
        ((MvPowerSeries.subst (fun l => (MvPowerSeries.X (Sum.inl l) : MvPowerSeries (Fin 2 ⊕ Fin 2) S))) ''
            (I : Set (MvPowerSeries (Fin 2) S)) ∪
         (MvPowerSeries.subst (fun l => (MvPowerSeries.X (Sum.inr l) : MvPowerSeries (Fin 2 ⊕ Fin 2) S))) ''
            (I : Set (MvPowerSeries (Fin 2) S))) := by
  classical

  set c : Fin 2 → C := fun i => θ (MvPowerSeries.X i) with hc_def
  set c₄ : Fin 2 ⊕ Fin 2 → C ⊗[S] C :=
    Sum.elim (fun j => θ (MvPowerSeries.X j) ⊗ₜ[S] (1 : C)) (fun j => (1 : C) ⊗ₜ[S] θ (MvPowerSeries.X j)) with hc₄_def
  let aL : Fin 2 → MvPowerSeries (Fin 2 ⊕ Fin 2) S := fun l => MvPowerSeries.X (Sum.inl l)
  let aR : Fin 2 → MvPowerSeries (Fin 2 ⊕ Fin 2) S := fun l => MvPowerSeries.X (Sum.inr l)
  set J : Ideal (MvPowerSeries (Fin 2 ⊕ Fin 2) S) :=
    Ideal.span (MvPowerSeries.subst aL '' (I : Set (MvPowerSeries (Fin 2) S)) ∪
      MvPowerSeries.subst aR '' (I : Set (MvPowerSeries (Fin 2) S))) with hJ_def
  have hL : MvPowerSeries.HasSubst aL :=
    MvPowerSeries.hasSubst_of_constantCoeff_zero fun _ => MvPowerSeries.constantCoeff_X _
  have hR : MvPowerSeries.HasSubst aR :=
    MvPowerSeries.hasSubst_of_constantCoeff_zero fun _ => MvPowerSeries.constantCoeff_X _
  let sL : MvPowerSeries (Fin 2) S →ₐ[S] MvPowerSeries (Fin 2 ⊕ Fin 2) S := MvPowerSeries.substAlgHom hL
  let sR : MvPowerSeries (Fin 2) S →ₐ[S] MvPowerSeries (Fin 2 ⊕ Fin 2) S := MvPowerSeries.substAlgHom hR
  have hsL : ∀ f, sL f = MvPowerSeries.subst aL f := fun f => congrFun (MvPowerSeries.coe_substAlgHom hL) f
  have hsR : ∀ f, sR f = MvPowerSeries.subst aR f := fun f => congrFun (MvPowerSeries.coe_substAlgHom hR) f

  obtain ⟨n₀, hn₀⟩ := hX 0
  obtain ⟨n₁, hn₁⟩ := hX 1
  set N : ℕ := n₀ + n₁ + 1 with hN_def
  have hNpos : 0 < N := by omega
  have hcN : ∀ i, c i ^ N = 0 := by
    intro i
    fin_cases i
    · exact pow_eq_zero_of_le (by omega) hn₀
    · exact pow_eq_zero_of_le (by omega) hn₁
  have hc : ∀ i, c i ∈ (⊥ : Ideal C).radical := fun i => ⟨N, by rw [hcN i]; exact Ideal.zero_mem _⟩
  have hc₄N : ∀ j, c₄ j ^ N = 0 := by
    rintro (j | j)
    · show (θ (MvPowerSeries.X j) ⊗ₜ[S] (1 : C)) ^ N = 0
      rw [Algebra.TensorProduct.tmul_pow, one_pow, show θ (MvPowerSeries.X j) ^ N = 0 from hcN j,
        TensorProduct.zero_tmul]
    · show ((1 : C) ⊗ₜ[S] θ (MvPowerSeries.X j)) ^ N = 0
      rw [Algebra.TensorProduct.tmul_pow, one_pow, show θ (MvPowerSeries.X j) ^ N = 0 from hcN j,
        TensorProduct.tmul_zero]
  have hc₄ : ∀ j, c₄ j ∈ (⊥ : Ideal (C ⊗[S] C)).radical := fun j => ⟨N, by rw [hc₄N j]; exact Ideal.zero_mem _⟩

  let Ψ : MvPowerSeries (Fin 2 ⊕ Fin 2) S →ₐ[S] C ⊗[S] C := MvFormalGroup.adicEvalAlgHom (R := S) ⊥ hc₄
  have hΨ : ∀ G, Ψ G = MvFormalGroup.adicEval (⊥ : Ideal (C ⊗[S] C)) c₄ G :=
    fun G => congrFun (MvFormalGroup.coe_adicEvalAlgHom (R := S) ⊥ hc₄) G
  have hΨX : ∀ j, Ψ (MvPowerSeries.X j) = c₄ j := fun j => by rw [hΨ, MvFormalGroup.adicEval_X]

  have hbotC : ∀ s ∈ (⊥ : Ideal C), (Algebra.TensorProduct.includeLeft : C →ₐ[S] C ⊗[S] C) s ∈
      (⊥ : Ideal (C ⊗[S] C)).radical := by
    intro s hs
    rw [(Submodule.mem_bot S).mp hs, map_zero]
    exact Ideal.zero_mem _
  have hbotC' : ∀ s ∈ (⊥ : Ideal C), (Algebra.TensorProduct.includeRight : C →ₐ[S] C ⊗[S] C) s ∈
      (⊥ : Ideal (C ⊗[S] C)).radical := by
    intro s hs
    rw [(Submodule.mem_bot S).mp hs, map_zero]
    exact Ideal.zero_mem _
  have hΨL : ∀ f, Ψ (sL f) = θ f ⊗ₜ[S] (1 : C) := by
    intro f
    rw [hsL, hΨ, MvFormalGroup.adicEval_subst ⊥ hc₄ hL f]
    have h1 : (fun t => MvFormalGroup.adicEval (⊥ : Ideal (C ⊗[S] C)) c₄ (aL t)) = fun t => c t ⊗ₜ[S] (1 : C) := by
      funext t
      exact MvFormalGroup.adicEval_X _ _ _
    rw [h1]
    have h2 : θ f ⊗ₜ[S] (1 : C) = (Algebra.TensorProduct.includeLeft : C →ₐ[S] C ⊗[S] C) (θ f) := rfl
    rw [h2, hev f, MvFormalGroup.map_adicEval ⊥ ⊥ _ (Submodule.fg_bot) hbotC hc f]
    rfl
  have hΨR : ∀ f, Ψ (sR f) = (1 : C) ⊗ₜ[S] θ f := by
    intro f
    rw [hsR, hΨ, MvFormalGroup.adicEval_subst ⊥ hc₄ hR f]
    have h1 : (fun t => MvFormalGroup.adicEval (⊥ : Ideal (C ⊗[S] C)) c₄ (aR t)) = fun t => (1 : C) ⊗ₜ[S] c t := by
      funext t
      exact MvFormalGroup.adicEval_X _ _ _
    rw [h1]
    have h2 : (1 : C) ⊗ₜ[S] θ f = (Algebra.TensorProduct.includeRight : C →ₐ[S] C ⊗[S] C) (θ f) := rfl
    rw [h2, hev f, MvFormalGroup.map_adicEval ⊥ ⊥ _ (Submodule.fg_bot) hbotC' hc f]
    rfl

  let ρ : C →ₐ[S] C ⧸ I.map θ := Ideal.Quotient.mkₐ S (I.map θ)
  have hρ : Function.Surjective ρ := Ideal.Quotient.mkₐ_surjective S _
  let Λ : MvPowerSeries (Fin 2 ⊕ Fin 2) S →ₐ[S] (C ⧸ I.map θ) ⊗[S] (C ⧸ I.map θ) :=
    (Algebra.TensorProduct.map ρ ρ).comp Ψ

  have h0 : TensorProduct.map ((I.map θ).restrictScalars S).mkQ ((I.map θ).restrictScalars S).mkQ
        (MvFormalGroup.adicEval (⊥ : Ideal (C ⊗[S] C)) c₄ G) = 0 ↔ Λ G = 0 := by
    rw [← hΨ G]
    exact Iff.rfl
  rw [h0]

  have hJΛ : ∀ g ∈ J, Λ g = 0 := by
    have : J ≤ RingHom.ker Λ := by
      rw [hJ_def, Ideal.span_le]
      rintro g (⟨f, hf, rfl⟩ | ⟨f, hf, rfl⟩)
      · show Λ (MvPowerSeries.subst aL f) = 0
        rw [← hsL, show Λ (sL f) = Algebra.TensorProduct.map ρ ρ (Ψ (sL f)) from rfl, hΨL,
          Algebra.TensorProduct.map_tmul, map_one,
          show ρ (θ f) = 0 from Ideal.Quotient.eq_zero_iff_mem.mpr (Ideal.mem_map_of_mem _ hf),
          TensorProduct.zero_tmul]
      · show Λ (MvPowerSeries.subst aR f) = 0
        rw [← hsR, show Λ (sR f) = Algebra.TensorProduct.map ρ ρ (Ψ (sR f)) from rfl, hΨR,
          Algebra.TensorProduct.map_tmul, map_one,
          show ρ (θ f) = 0 from Ideal.Quotient.eq_zero_iff_mem.mpr (Ideal.mem_map_of_mem _ hf),
          TensorProduct.tmul_zero]
    intro g hg
    exact (RingHom.mem_ker).mp (this hg)

  set 𝔫 : Ideal (MvPowerSeries (Fin 2 ⊕ Fin 2) S) :=
    Ideal.span (Set.range fun j : Fin 2 ⊕ Fin 2 => (MvPowerSeries.X j : MvPowerSeries (Fin 2 ⊕ Fin 2) S) ^ N)
    with h𝔫_def
  have hXI : ∀ i, (MvPowerSeries.X i : MvPowerSeries (Fin 2) S) ^ N ∈ I := by
    intro i
    apply hI
    rw [RingHom.mem_ker]
    show θ (MvPowerSeries.X i ^ N) = 0
    rw [map_pow]; exact hcN i
  have h𝔫J : 𝔫 ≤ J := by
    rw [h𝔫_def, Ideal.span_le]
    rintro _ ⟨j, rfl⟩
    rcases j with i | i
    · have : (MvPowerSeries.X (Sum.inl i) : MvPowerSeries (Fin 2 ⊕ Fin 2) S) ^ N = MvPowerSeries.subst aL ((MvPowerSeries.X i : MvPowerSeries (Fin 2) S) ^ N) := by
        rw [← hsL, map_pow, hsL, MvPowerSeries.subst_X hL]
      show (MvPowerSeries.X (Sum.inl i) : MvPowerSeries (Fin 2 ⊕ Fin 2) S) ^ N ∈ J
      rw [this]
      exact Ideal.subset_span (Or.inl ⟨_, hXI i, rfl⟩)
    · have : (MvPowerSeries.X (Sum.inr i) : MvPowerSeries (Fin 2 ⊕ Fin 2) S) ^ N = MvPowerSeries.subst aR ((MvPowerSeries.X i : MvPowerSeries (Fin 2) S) ^ N) := by
        rw [← hsR, map_pow, hsR, MvPowerSeries.subst_X hR]
      show (MvPowerSeries.X (Sum.inr i) : MvPowerSeries (Fin 2 ⊕ Fin 2) S) ^ N ∈ J
      rw [this]
      exact Ideal.subset_span (Or.inr ⟨_, hXI i, rfl⟩)
  have h𝔫Λ : ∀ g ∈ 𝔫, Λ g = 0 := by
    have : 𝔫 ≤ RingHom.ker Λ := by
      rw [h𝔫_def, Ideal.span_le]
      rintro _ ⟨j, rfl⟩
      show Λ (MvPowerSeries.X j ^ N) = 0
      rw [map_pow, show Λ (MvPowerSeries.X j) = Algebra.TensorProduct.map ρ ρ (Ψ (MvPowerSeries.X j)) from rfl,
        hΨX, ← map_pow, hc₄N, map_zero]
    intro g hg
    exact (RingHom.mem_ker).mp (this hg)

  obtain ⟨P, hP⟩ := exists_sub_coe_mem_span_X_pow N hNpos G
  have hGP : G = (↑P : MvPowerSeries (Fin 2 ⊕ Fin 2) S) + (G - ↑P) := by abel
  constructor
  swap
  · exact hJΛ G
  intro hΛG
  rw [hGP]
  refine Ideal.add_mem _ ?_ (h𝔫J hP)
  have hΛP : Λ ↑P = 0 := by
    have : Λ ↑P = Λ G - Λ (G - ↑P) := by rw [map_sub, sub_sub_cancel]
    rw [this, hΛG, h𝔫Λ _ hP, sub_zero]

  let ι : MvPowerSeries (Fin 2) S ⊗[S] MvPowerSeries (Fin 2) S →ₐ[S] MvPowerSeries (Fin 2 ⊕ Fin 2) S :=
    Algebra.TensorProduct.productMap sL sR
  obtain ⟨p, hp⟩ := coe_mem_range_productMap sL sR (fun j => by
      rcases j with i | i
      · exact Or.inl ⟨i, by rw [hsL, MvPowerSeries.subst_X hL]⟩
      · exact Or.inr ⟨i, by rw [hsR, MvPowerSeries.subst_X hR]⟩) P
  rw [← hp]

  have hρθ : Function.Surjective (ρ.comp θ) := hρ.comp hθ
  have hker : RingHom.ker (ρ.comp θ) = I := by
    ext x
    rw [RingHom.mem_ker]
    constructor
    · intro hx
      have hx' : θ x ∈ I.map θ := Ideal.Quotient.eq_zero_iff_mem.mp hx
      obtain ⟨y, hy, hyx⟩ := (Ideal.mem_map_iff_of_surjective θ hθ).mp hx'
      have : x - y ∈ I := hI (by rw [RingHom.mem_ker, map_sub]; exact sub_eq_zero.mpr hyx.symm)
      have hx2 : x = (x - y) + y := by abel
      rw [hx2]
      exact Ideal.add_mem _ this hy
    · intro hx
      exact Ideal.Quotient.eq_zero_iff_mem.mpr (Ideal.mem_map_of_mem _ hx)

  have hcomp : Λ.comp ι = Algebra.TensorProduct.map (ρ.comp θ) (ρ.comp θ) := by
    apply Algebra.TensorProduct.ext
    · ext a
      show Λ (ι (a ⊗ₜ[S] 1)) = Algebra.TensorProduct.map (ρ.comp θ) (ρ.comp θ) (a ⊗ₜ[S] 1)
      rw [Algebra.TensorProduct.map_tmul, show ι (a ⊗ₜ[S] 1) = sL a * sR 1 from
        Algebra.TensorProduct.productMap_apply_tmul sL sR a 1, map_one, mul_one,
        show Λ (sL a) = Algebra.TensorProduct.map ρ ρ (Ψ (sL a)) from rfl, hΨL, Algebra.TensorProduct.map_tmul]
      simp only [AlgHom.comp_apply, map_one]
    · ext b
      show Λ (ι (1 ⊗ₜ[S] b)) = Algebra.TensorProduct.map (ρ.comp θ) (ρ.comp θ) (1 ⊗ₜ[S] b)
      rw [Algebra.TensorProduct.map_tmul, show ι (1 ⊗ₜ[S] b) = sL 1 * sR b from
        Algebra.TensorProduct.productMap_apply_tmul sL sR 1 b, map_one, one_mul,
        show Λ (sR b) = Algebra.TensorProduct.map ρ ρ (Ψ (sR b)) from rfl, hΨR, Algebra.TensorProduct.map_tmul]
      simp only [AlgHom.comp_apply, map_one]
  have hpker : p ∈ RingHom.ker (Algebra.TensorProduct.map (ρ.comp θ) (ρ.comp θ)) := by
    rw [RingHom.mem_ker, ← hcomp]
    show Λ (ι p) = 0
    rw [hp]; exact hΛP
  rw [Algebra.TensorProduct.map_ker _ _ hρθ hρθ, hker] at hpker

  have hιJ : Ideal.map (Algebra.TensorProduct.includeLeft :
        MvPowerSeries (Fin 2) S →ₐ[S] MvPowerSeries (Fin 2) S ⊗[S] MvPowerSeries (Fin 2) S) I ⊔
      Ideal.map (Algebra.TensorProduct.includeRight :
        MvPowerSeries (Fin 2) S →ₐ[S] MvPowerSeries (Fin 2) S ⊗[S] MvPowerSeries (Fin 2) S) I ≤
      J.comap ι := by
    apply sup_le
    · rw [Ideal.map_le_iff_le_comap]
      intro f hf
      show ι (f ⊗ₜ[S] 1) ∈ J
      rw [show ι (f ⊗ₜ[S] 1) = sL f * sR 1 from Algebra.TensorProduct.productMap_apply_tmul sL sR f 1, map_one,
        mul_one, hsL]
      exact Ideal.subset_span (Or.inl ⟨f, hf, rfl⟩)
    · rw [Ideal.map_le_iff_le_comap]
      intro f hf
      show ι (1 ⊗ₜ[S] f) ∈ J
      rw [show ι (1 ⊗ₜ[S] f) = sL 1 * sR f from Algebra.TensorProduct.productMap_apply_tmul sL sR 1 f, map_one,
        one_mul, hsR]
      exact Ideal.subset_span (Or.inr ⟨f, hf, rfl⟩)
  exact hιJ hpker
