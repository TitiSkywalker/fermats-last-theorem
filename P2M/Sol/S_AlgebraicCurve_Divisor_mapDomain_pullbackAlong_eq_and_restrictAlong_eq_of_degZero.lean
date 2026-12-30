module
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Field.Shrink
import Mathlib.Algebra.Field.ULift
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
import Mathlib.Algebra.Order.UpperLower
import Mathlib.Algebra.QuadraticAlgebra.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.Jacobian.Point
import Mathlib.AlgebraicGeometry.EllipticCurve.Projective.Point
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicGeometry.Group.Affine
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Convex.Body
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Field.UnitBall
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.Normed.Module.MStructure
import Mathlib.Analysis.Real.Hyperreal
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Pseudoelements
import Mathlib.CategoryTheory.DifferentialObject
import Mathlib.CategoryTheory.Idempotents.Karoubi
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Comma
import Mathlib.CategoryTheory.Triangulated.Basic
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Computability.EpsilonNFA
import Mathlib.Computability.PartrecCode
import Mathlib.Computability.RegularExpressions
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.Finsupp.MonomialOrder.DegLex
import Mathlib.Data.Finsupp.Pointwise
import Mathlib.Data.Holor
import Mathlib.Data.Int.Star
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Ordmap.Ordset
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
import Mathlib.Geometry.Manifold.VectorBundle.ContMDiffSection
import Mathlib.GroupTheory.IsPerfect
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.BilinearForm.Isometry
import Mathlib.LinearAlgebra.CliffordAlgebra.Basic
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.TensorPower.Symmetric
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.MeasureTheory.VectorMeasure.Decomposition.Jordan
import Mathlib.ModelTheory.Algebra.Ring.Basic
import Mathlib.ModelTheory.Arithmetic.Presburger.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.HeckeRing.Defs
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.Basic
import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.RamificationInertia.Basic
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Defs
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Rep.Basic
import Mathlib.RingTheory.AdicCompletion.Algebra
import Mathlib.RingTheory.DedekindDomain.Instances
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Extension.Presentation.Core
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.HomogeneousLocalization
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.Perfection
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.Valuation.AlgebraInstances
import Mathlib.RingTheory.Valuation.Extension
import Mathlib.RingTheory.WittVector.Truncated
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
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.LocallyFinsupp
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime.Timestamp
import Batteries.Control.Nondet.Basic
import Lean.Meta.Tactic.Rewrite
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Abelian
import Mathlib.Algebra.CharP.Pi
import Mathlib.Algebra.CharP.Subring
import Mathlib.Algebra.FreeNonUnitalNonAssocAlgebra
import Mathlib.Algebra.Group.Action.Pointwise.Set.Finite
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
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Ring.Divisibility.Lemmas
import Mathlib.Algebra.Star.LinearMap
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.EllipticCurve.Jacobian.Formula
import Mathlib.AlgebraicGeometry.EllipticCurve.Projective.Formula
import Mathlib.AlgebraicGeometry.Morphisms.Immersion
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.FDeriv.Star
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Complex.UpperHalfPlane.Manifold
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
import Mathlib.CategoryTheory.Abelian.Exact
import Mathlib.CategoryTheory.Idempotents.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.Hall.Basic
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.Encoding
import Mathlib.Computability.NFA
import Mathlib.Computability.Partrec
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Finsupp.MonomialOrder
import Mathlib.Data.List.AList
import Mathlib.Data.List.ReduceOption
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Ordering.Lemmas
import Mathlib.Data.Ordmap.Invariants
import Mathlib.Data.Vector3
import Mathlib.FieldTheory.RatFunc.Degree
import Mathlib.Geometry.Euclidean.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.IsManifold.InteriorBoundary
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.DoubleCoset
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.Eigenspace.Pi
import Mathlib.LinearAlgebra.Projectivization.Constructions
import Mathlib.LinearAlgebra.QuadraticForm.IsometryEquiv
import Mathlib.LinearAlgebra.TensorAlgebra.ToTensorPower
import Mathlib.LinearAlgebra.TensorProduct.Decomposition
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.HasOuterApproxClosed
import Mathlib.MeasureTheory.VectorMeasure.Decomposition.Hahn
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
import Mathlib.Order.Filter.FilterProduct
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Types.Defs
import Mathlib.RepresentationTheory.Action
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Equiv
import Mathlib.RingTheory.Binomial
import Mathlib.RingTheory.DedekindDomain.FiniteAdeleRing
import Mathlib.RingTheory.DedekindDomain.PID
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.FreeCommRing
import Mathlib.RingTheory.GradedAlgebra.AlgHom
import Mathlib.RingTheory.GradedAlgebra.FiniteType
import Mathlib.RingTheory.HahnSeries.PowerSeries
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.Nilpotent.Exp
import Mathlib.RingTheory.Polynomial.IsIntegral
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.RingTheory.PowerSeries.Substitution
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RingHom.Injective
import Mathlib.RingTheory.Smooth.StandardSmoothCotangent
import Mathlib.RingTheory.TensorProduct.DirectLimitFG
import Mathlib.RingTheory.Valuation.Discrete.IsDiscreteValuationRing
import Mathlib.RingTheory.Valuation.LocalSubring
import Mathlib.RingTheory.WittVector.InitTail
import Mathlib.SetTheory.Ordinal.Principal
import Mathlib.SetTheory.ZFC.Ordinal
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Basis
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.Polynomial.Core
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.Order.Support
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.MetricSpace.Cover
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.TietzeExtension
import Std.Data.ExtHashMap.Basic
import Std.Data.ExtTreeMap.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Http.Data.Headers.Basic
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Std.Time.DateTime.WallTime
public import Definitions.Def_AlgebraicCurve_Correspondence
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
namespace P2MW.S_AlgebraicCurve_Divisor_mapDomain_pullbackAlong_eq_and_restrictAlong_eq_of_degZero

open AlgebraicCurve

set_option autoImplicit false
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false

noncomputable section

namespace P2mSolDeuringCriterion

open Finsupp

section Finsupp

variable {X Y : Type*}

theorem mapDomain_apply_eq_sum [DecidableEq Y] (r : X → Y) (D : X →₀ ℤ) (y : Y) :
    mapDomain r D y = ∑ x ∈ D.support, if r x = y then D x else 0 := by
  simp only [Finsupp.mapDomain, Finsupp.sum, Finsupp.finsetSum_apply, Finsupp.single_apply]

theorem mapDomain_nonneg (r : X → Y) {D : X →₀ ℤ} (hD : ∀ x, 0 ≤ D x) (y : Y) :
    0 ≤ mapDomain r D y := by
  classical
  rw [mapDomain_apply_eq_sum]
  refine Finset.sum_nonneg fun x _ => ?_
  split_ifs
  · exact hD x
  · exact le_rfl

theorem le_mapDomain_apply_self (r : X → Y) {D : X →₀ ℤ} (hD : ∀ x, 0 ≤ D x) (x : X) :
    D x ≤ mapDomain r D (r x) := by
  classical
  by_cases hx : x ∈ D.support
  · rw [mapDomain_apply_eq_sum]
    have := Finset.single_le_sum (f := fun x' => if r x' = r x then D x' else 0)
      (fun x' _ => by
        split_ifs
        · exact hD x'
        · exact le_rfl) hx
    simpa using this
  · rw [Finsupp.notMem_support_iff.mp hx]
    exact mapDomain_nonneg r hD _

end Finsupp

section Rational

variable {K F : Type*} [Field K] [Field F] [Algebra K F]

theorem degree_eq_sum (h1 : ∀ v : Place K F, v.deg = 1) (D : Divisor K F) :
    Divisor.degree D = ∑ v ∈ D.support, D v := by
  rw [Divisor.degree, Finsupp.liftAddHom_apply, Finsupp.sum]
  refine Finset.sum_congr rfl fun v _ => ?_
  simp [h1 v]

theorem degree_nonneg (h1 : ∀ v : Place K F, v.deg = 1) {D : Divisor K F}
    (hD : ∀ v, 0 ≤ D v) : 0 ≤ Divisor.degree D := by
  rw [degree_eq_sum h1]
  exact Finset.sum_nonneg fun v _ => hD v

theorem eq_zero_of_nonneg_of_degree_eq_zero (h1 : ∀ v : Place K F, v.deg = 1)
    {D : Divisor K F} (hD : ∀ v, 0 ≤ D v) (hdeg : Divisor.degree D = 0) : D = 0 := by
  rw [degree_eq_sum h1] at hdeg
  have hall := (Finset.sum_eq_zero_iff_of_nonneg (fun v _ => hD v)).mp hdeg
  ext v
  by_cases hv : v ∈ D.support
  · exact hall v hv
  · exact Finsupp.notMem_support_iff.mp hv

theorem degree_mapDomain_eq {K' F' : Type*} [Field K'] [Field F'] [Algebra K' F']
    (h1 : ∀ v : Place K F, v.deg = 1) (h1' : ∀ w : Place K' F', w.deg = 1)
    (r : Place K F → Place K' F') (D : Divisor K F) :
    Divisor.degree (mapDomain r D) = Divisor.degree D := by
  induction D using Finsupp.induction with
  | zero => simp
  | single_add v n D _ _ ih =>
    rw [Finsupp.mapDomain_add, map_add, map_add, ih, Finsupp.mapDomain_single,
      Divisor.degree_single, Divisor.degree_single, h1, h1']

end Rational

section Along

variable {K F F' : Type*} [Field K] [Field F] [Field F'] [Algebra K F] [Algebra K F']
  [HasPrincipalDivisors K F'] (φ : F →ₐ[K] F') (hφ : φ.toRingHom.IsIntegral)

include hφ in
theorem ramificationIndexAlong_pos (w : Place K F') : 0 < Place.ramificationIndexAlong φ w := by
  letI := algebraAlong φ
  haveI := isScalarTower_along φ
  haveI := isIntegral_along φ hφ
  exact w.ramificationIndex_pos (F := F)

theorem pullbackAlong_nonneg {D : Divisor K F} (hD : ∀ v, 0 ≤ D v) (w : Place K F') :
    0 ≤ Divisor.pullbackAlong φ hφ D w := by
  rw [Divisor.pullbackAlong_apply]
  exact mul_nonneg (Int.natCast_nonneg _) (hD _)

theorem single_one_nonneg {X : Type*} (x : X) : ∀ x', 0 ≤ (single x (1 : ℤ)) x' := by
  classical
  intro x'
  rw [Finsupp.single_apply]
  split_ifs <;> norm_num

theorem pullbackAlong_single_nonneg (v : Place K F) (w : Place K F') :
    0 ≤ Divisor.pullbackAlong φ hφ (single v 1) w :=
  pullbackAlong_nonneg φ hφ (single_one_nonneg v) w

theorem pullbackAlong_single_apply_of_ne {v : Place K F} {w : Place K F'}
    (h : w.restrictAlong φ hφ ≠ v) : Divisor.pullbackAlong φ hφ (single v 1) w = 0 := by
  classical
  rw [Divisor.pullbackAlong_apply, Finsupp.single_apply, if_neg (Ne.symm h), mul_zero]

theorem pullbackAlong_single_apply_self (w : Place K F') :
    Divisor.pullbackAlong φ hφ (single (w.restrictAlong φ hφ) 1) w
      = Place.ramificationIndexAlong φ w := by
  rw [Divisor.pullbackAlong_apply, Finsupp.single_eq_same, mul_one]

theorem inertiaDegAlong_eq_one (h1F : ∀ v : Place K F, v.deg = 1)
    (h1F' : ∀ w : Place K F', w.deg = 1) (w : Place K F') :
    (w.inertiaDegAlong φ hφ : ℤ) = 1 := by
  have h := Divisor.degree_pushforwardAlong φ hφ (Finsupp.single w 1)
  rw [Divisor.pushforwardAlong_single, Divisor.degree_single, Divisor.degree_single, h1F, h1F']
    at h
  push_cast at h
  linarith

theorem pushforwardAlong_single_one (h1F : ∀ v : Place K F, v.deg = 1)
    (h1F' : ∀ w : Place K F', w.deg = 1) (w : Place K F') :
    Divisor.pushforwardAlong φ hφ (single w 1) = single (w.restrictAlong φ hφ) 1 := by
  rw [Divisor.pushforwardAlong_single, one_mul, inertiaDegAlong_eq_one φ hφ h1F h1F' w]

end Along

section Engine

variable {K F₁ F₂ : Type*} [Field K] [Field F₁] [Field F₂] [Algebra K F₁] [Algebra K F₂]
variable {k C₁ C₂ : Type*} [Field k] [Field C₁] [Field C₂] [Algebra k C₁] [Algebra k C₂]
variable [HasPrincipalDivisors K F₂] [HasPrincipalDivisors k C₂]
variable (φ : F₁ →ₐ[K] F₂) (hφ : φ.toRingHom.IsIntegral)
variable (φb : C₁ →ₐ[k] C₂) (hφb : φb.toRingHom.IsIntegral)
variable (r₁ : Place K F₁ → Place k C₁) (r : Place K F₂ → Place k C₂)

def defect (v : Place K F₁) : Divisor k C₂ :=
  mapDomain r (Divisor.pullbackAlong φ hφ (single v 1))
    - Divisor.pullbackAlong φb hφb (single (r₁ v) 1)

theorem defect_eq
    (h1F₁ : ∀ v : Place K F₁, v.deg = 1)
    (hcompat : ∀ D : Divisor K F₁, D ∈ Divisor.degZero (K := K) (F := F₁) →
      mapDomain r (Divisor.pullbackAlong φ hφ D) =
        Divisor.pullbackAlong φb hφb (mapDomain r₁ D))
    (v v' : Place K F₁) :
    defect φ hφ φb hφb r₁ r v = defect φ hφ φb hφb r₁ r v' := by
  have hD : single v (1 : ℤ) - single v' 1 ∈ Divisor.degZero (K := K) (F := F₁) := by
    rw [Divisor.mem_degZero, map_sub, Divisor.degree_single, Divisor.degree_single, h1F₁, h1F₁,
      sub_self]
  have h := hcompat _ hD
  rw [map_sub, Finsupp.mapDomain_sub, Finsupp.mapDomain_sub, Finsupp.mapDomain_single,
    Finsupp.mapDomain_single, map_sub] at h
  exact sub_eq_sub_iff_sub_eq_sub.mp h

theorem defect_nonneg
    (h1F₁ : ∀ v : Place K F₁, v.deg = 1)
    (hcompat : ∀ D : Divisor K F₁, D ∈ Divisor.degZero (K := K) (F := F₁) →
      mapDomain r (Divisor.pullbackAlong φ hφ D) =
        Divisor.pullbackAlong φb hφb (mapDomain r₁ D))
    (hnc : ∀ v : Place K F₁, ∃ v' : Place K F₁, r₁ v' ≠ r₁ v)
    (v : Place K F₁) (Y : Place k C₂) : 0 ≤ defect φ hφ φb hφb r₁ r v Y := by
  obtain ⟨v', hv'⟩ := hnc v
  by_cases hY : Y.restrictAlong φb hφb = r₁ v
  · have hY' : Y.restrictAlong φb hφb ≠ r₁ v' := by rw [hY]; exact Ne.symm hv'
    rw [defect_eq φ hφ φb hφb r₁ r h1F₁ hcompat v v', defect, Finsupp.sub_apply,
      pullbackAlong_single_apply_of_ne φb hφb hY', sub_zero]
    exact mapDomain_nonneg r (pullbackAlong_single_nonneg φ hφ v') Y
  · rw [defect, Finsupp.sub_apply, pullbackAlong_single_apply_of_ne φb hφb hY, sub_zero]
    exact mapDomain_nonneg r (pullbackAlong_single_nonneg φ hφ v) Y

theorem defect_eq_zero
    (h1F₁ : ∀ v : Place K F₁, v.deg = 1) (h1F₂ : ∀ W : Place K F₂, W.deg = 1)
    (h1C₂ : ∀ Y : Place k C₂, Y.deg = 1)
    (hcompat : ∀ D : Divisor K F₁, D ∈ Divisor.degZero (K := K) (F := F₁) →
      mapDomain r (Divisor.pullbackAlong φ hφ D) =
        Divisor.pullbackAlong φb hφb (mapDomain r₁ D))
    (hdeg : ∀ v : Place K F₁,
      Divisor.degree (Divisor.pullbackAlong φ hφ (single v 1)) ≤
        Divisor.degree (Divisor.pullbackAlong φb hφb (single (r₁ v) 1)))
    (hnc : ∀ v : Place K F₁, ∃ v' : Place K F₁, r₁ v' ≠ r₁ v)
    (v : Place K F₁) : defect φ hφ φb hφb r₁ r v = 0 := by
  have hnonneg : ∀ Y, 0 ≤ defect φ hφ φb hφb r₁ r v Y :=
    defect_nonneg φ hφ φb hφb r₁ r h1F₁ hcompat hnc v
  have hle : Divisor.degree (defect φ hφ φb hφb r₁ r v) ≤ 0 := by
    rw [defect, map_sub, degree_mapDomain_eq h1F₂ h1C₂, sub_nonpos]
    exact hdeg v
  have hge : 0 ≤ Divisor.degree (defect φ hφ φb hφb r₁ r v) := degree_nonneg h1C₂ hnonneg
  exact eq_zero_of_nonneg_of_degree_eq_zero h1C₂ hnonneg (le_antisymm hle hge)

theorem engine
    (h1F₁ : ∀ v : Place K F₁, v.deg = 1) (h1F₂ : ∀ W : Place K F₂, W.deg = 1)
    (h1C₁ : ∀ Q : Place k C₁, Q.deg = 1) (h1C₂ : ∀ Y : Place k C₂, Y.deg = 1)
    (hcompat : ∀ D : Divisor K F₁, D ∈ Divisor.degZero (K := K) (F := F₁) →
      mapDomain r (Divisor.pullbackAlong φ hφ D) =
        Divisor.pullbackAlong φb hφb (mapDomain r₁ D))
    (hdeg : ∀ v : Place K F₁,
      Divisor.degree (Divisor.pullbackAlong φ hφ (single v 1)) ≤
        Divisor.degree (Divisor.pullbackAlong φb hφb (single (r₁ v) 1)))
    (hnc : ∀ v : Place K F₁, ∃ v' : Place K F₁, r₁ v' ≠ r₁ v) :
    (∀ D : Divisor K F₁, mapDomain r (Divisor.pullbackAlong φ hφ D) =
        Divisor.pullbackAlong φb hφb (mapDomain r₁ D)) ∧
    (∀ W : Place K F₂, (r W).restrictAlong φb hφb = r₁ (W.restrictAlong φ hφ)) ∧
    (∀ D : Divisor K F₂, mapDomain r₁ (Divisor.pushforwardAlong φ hφ D) =
        Divisor.pushforwardAlong φb hφb (mapDomain r D)) := by

  have hzero : ∀ v, mapDomain r (Divisor.pullbackAlong φ hφ (single v 1))
      = Divisor.pullbackAlong φb hφb (single (r₁ v) 1) := fun v =>
    sub_eq_zero.mp (defect_eq_zero φ hφ φb hφb r₁ r h1F₁ h1F₂ h1C₂ hcompat hdeg hnc v)

  have hpull : ∀ D : Divisor K F₁, mapDomain r (Divisor.pullbackAlong φ hφ D) =
      Divisor.pullbackAlong φb hφb (mapDomain r₁ D) := by
    intro D
    have hfg : (Finsupp.mapDomain.addMonoidHom r).comp (Divisor.pullbackAlong φ hφ) =
        (Divisor.pullbackAlong φb hφb).comp (Finsupp.mapDomain.addMonoidHom r₁) := by
      refine Finsupp.addHom_ext' fun v => AddMonoidHom.ext_int ?_
      simp only [AddMonoidHom.coe_comp, Function.comp_apply, Finsupp.singleAddHom_apply,
        Finsupp.mapDomain.addMonoidHom_apply, Finsupp.mapDomain_single]
      exact hzero v
    have := congrArg (fun Φ => Φ D) hfg
    simpa only [AddMonoidHom.coe_comp, Function.comp_apply,
      Finsupp.mapDomain.addMonoidHom_apply] using this

  have hplace : ∀ W : Place K F₂, (r W).restrictAlong φb hφb = r₁ (W.restrictAlong φ hφ) := by
    intro W
    by_contra hne
    have heq := congrArg (fun E : Divisor k C₂ => E (r W)) (hzero (W.restrictAlong φ hφ))
    rw [pullbackAlong_single_apply_of_ne φb hφb hne] at heq
    have hle := le_mapDomain_apply_self r
      (pullbackAlong_single_nonneg φ hφ (W.restrictAlong φ hφ)) W
    rw [heq, pullbackAlong_single_apply_self] at hle
    have hpos := ramificationIndexAlong_pos φ hφ W
    omega
  refine ⟨hpull, hplace, fun D => ?_⟩

  have hfg : (Finsupp.mapDomain.addMonoidHom r₁).comp (Divisor.pushforwardAlong φ hφ) =
      (Divisor.pushforwardAlong φb hφb).comp (Finsupp.mapDomain.addMonoidHom r) := by
    refine Finsupp.addHom_ext' fun W => AddMonoidHom.ext_int ?_
    simp only [AddMonoidHom.coe_comp, Function.comp_apply, Finsupp.singleAddHom_apply,
      Finsupp.mapDomain.addMonoidHom_apply, Finsupp.mapDomain_single]
    rw [pushforwardAlong_single_one φ hφ h1F₁ h1F₂, pushforwardAlong_single_one φb hφb h1C₁ h1C₂,
      Finsupp.mapDomain_single, hplace W]
  have := congrArg (fun Φ => Φ D) hfg
  simpa only [AddMonoidHom.coe_comp, Function.comp_apply,
    Finsupp.mapDomain.addMonoidHom_apply] using this

end Engine

end P2mSolDeuringCriterion

end

open P2mSolDeuringCriterion in
theorem solution
    {K F₁ F₂ : Type*} [Field K] [Field F₁] [Field F₂] [Algebra K F₁] [Algebra K F₂]
    {k C₁ C₂ : Type*} [Field k] [Field C₁] [Field C₂] [Algebra k C₁] [Algebra k C₂]
    [HasPrincipalDivisors K F₂] [HasPrincipalDivisors k C₂]
    (φ : F₁ →ₐ[K] F₂) (hφ : φ.toRingHom.IsIntegral)
    (φb : C₁ →ₐ[k] C₂) (hφb : φb.toRingHom.IsIntegral)
    (r₁ : Place K F₁ → Place k C₁) (r : Place K F₂ → Place k C₂)
    (h1F₁ : ∀ v : Place K F₁, v.deg = 1) (h1F₂ : ∀ W : Place K F₂, W.deg = 1)
    (h1C₁ : ∀ Q : Place k C₁, Q.deg = 1) (h1C₂ : ∀ Y : Place k C₂, Y.deg = 1)
    (hcompat : ∀ D : Divisor K F₁, D ∈ Divisor.degZero (K := K) (F := F₁) →
      Finsupp.mapDomain r (Divisor.pullbackAlong φ hφ D) =
        Divisor.pullbackAlong φb hφb (Finsupp.mapDomain r₁ D))
    (hdeg : ∀ v : Place K F₁,
      Divisor.degree (Divisor.pullbackAlong φ hφ (Finsupp.single v 1)) ≤
        Divisor.degree (Divisor.pullbackAlong φb hφb (Finsupp.single (r₁ v) 1)))
    (hnc : ∀ v : Place K F₁, ∃ v' : Place K F₁, r₁ v' ≠ r₁ v) :
    (∀ D : Divisor K F₁, Finsupp.mapDomain r (Divisor.pullbackAlong φ hφ D) =
        Divisor.pullbackAlong φb hφb (Finsupp.mapDomain r₁ D)) ∧
    (∀ W : Place K F₂, (r W).restrictAlong φb hφb = r₁ (W.restrictAlong φ hφ)) ∧
    (∀ D : Divisor K F₂, Finsupp.mapDomain r₁ (Divisor.pushforwardAlong φ hφ D) =
        Divisor.pushforwardAlong φb hφb (Finsupp.mapDomain r D)) :=
  engine φ hφ φb hφb r₁ r h1F₁ h1F₂ h1C₁ h1C₂ hcompat hdeg hnc
