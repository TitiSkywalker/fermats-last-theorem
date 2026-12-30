module
import Batteries.Data.NameSet
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.Category.AlgCat.Limits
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
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.Order.Sub.Prod
import Mathlib.Algebra.Order.UpperLower
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.Jacobian.Point
import Mathlib.AlgebraicGeometry.EllipticCurve.Projective.Point
import Mathlib.AlgebraicGeometry.IdealSheaf.Basic
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Field.UnitBall
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Normed.Module.MStructure
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Pseudoelements
import Mathlib.CategoryTheory.DifferentialObject
import Mathlib.CategoryTheory.Idempotents.Karoubi
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Comma
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.CategoryTheory.Triangulated.Basic
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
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
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.PNat.Factors
import Mathlib.Data.Semiquot
import Mathlib.Data.WSeq.Basic
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.Minpoly.ConjRootClass
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.Algebra.LeftInvariantDerivation
import Mathlib.Geometry.Manifold.Instances.Real
import Mathlib.Geometry.Manifold.VectorBundle.ContMDiffSection
import Mathlib.GroupTheory.IsPerfect
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.BilinearForm.Isometry
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.QuadraticForm.Isometry
import Mathlib.LinearAlgebra.TensorPower.Symmetric
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.MeasureTheory.VectorMeasure.Decomposition.Jordan
import Mathlib.ModelTheory.Algebra.Ring.Basic
import Mathlib.ModelTheory.Arithmetic.Presburger.Basic
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.HeckeRing.Defs
public import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.Basic
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Defs
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Rep.Basic
import Mathlib.RingTheory.Bialgebra.Equiv
public import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.HomogeneousLocalization
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPowerSeries.Rename
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Topology.Algebra.RestrictedProduct.Basic
import Mathlib.Topology.Category.LightProfinite.Basic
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
import Mathlib.Algebra.Category.AlgCat.Basic
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Abelian
import Mathlib.Algebra.Category.ModuleCat.Topology.Basic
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
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Archimedean.Class
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Divisibility.Lemmas
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Star.LinearMap
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.EllipticCurve.Jacobian.Formula
import Mathlib.AlgebraicGeometry.EllipticCurve.Projective.Formula
import Mathlib.AlgebraicGeometry.Morphisms.QuasiCompact
import Mathlib.AlgebraicGeometry.Properties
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
import Mathlib.CategoryTheory.Abelian.Exact
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.Idempotents.Basic
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Limits.Shapes.Countable
import Mathlib.CategoryTheory.MarkovCategory.Basic
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.Closed.Types
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.ExternalProduct.Basic
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Limits.Preserves
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.CategoryTheory.Products.Associator
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.Hall.Basic
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Computability.NFA
import Mathlib.Computability.Partrec
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Finsupp.MonomialOrder
import Mathlib.Data.List.AList
import Mathlib.Data.List.ReduceOption
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Ordering.Lemmas
import Mathlib.Data.Ordmap.Invariants
import Mathlib.Data.Vector3
import Mathlib.Geometry.Euclidean.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.IsManifold.InteriorBoundary
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.DoubleCoset
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.Eigenspace.Pi
import Mathlib.LinearAlgebra.Projectivization.Constructions
import Mathlib.LinearAlgebra.TensorAlgebra.ToTensorPower
import Mathlib.LinearAlgebra.TensorProduct.Decomposition
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.MeasureTheory.Measure.HasOuterApproxClosed
import Mathlib.MeasureTheory.VectorMeasure.Decomposition.Hahn
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.BoundedAtCusp
import Mathlib.NumberTheory.ModularForms.SlashInvariantForms
import Mathlib.NumberTheory.NumberField.Cyclotomic.Embeddings
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.NumberField.Units.Regulator
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.PellMatiyasevic
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Types.Defs
import Mathlib.RepresentationTheory.Action
import Mathlib.RepresentationTheory.Equiv
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.FreeCommRing
import Mathlib.RingTheory.GradedAlgebra.AlgHom
import Mathlib.RingTheory.GradedAlgebra.FiniteType
import Mathlib.RingTheory.HahnSeries.Multiplication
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
import Std.Data.ExtHashMap.Basic
import Std.Data.ExtTreeMap.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Http.Data.Headers.Basic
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
namespace P2MW.S_MvFormalGroup_natCast_mul_coeff_add_single_mem_span_pow_degree_of_subst_rescale_eq_add

set_option autoImplicit false

universe u

open MvPowerSeries

namespace L2aLogIntegrality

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

section Rescale

variable {p : ℕ} {F : MvFormalGroup d R} {Fp : Fin d → MvPowerSeries (Fin d ⊕ Fin d) R}

private theorem coeff_Fp (hp : (p : R) ∈ nonZeroDivisors R)
    (hFp : ∀ (i : Fin d) (m : (Fin d ⊕ Fin d) →₀ ℕ), m ≠ 0 →
      (Fp i).coeff m * (p : R) = (p : R) ^ m.degree * (F.toPowerSeries i).coeff m)
    (k : Fin d) {E : (Fin d ⊕ Fin d) →₀ ℕ} (hE : E ≠ 0) :
    coeff E (Fp k) = (p : R) ^ (E.degree - 1) * coeff E (F.toPowerSeries k) := by
  have hdeg : E.degree ≠ 0 := fun h => hE ((Finsupp.degree_eq_zero_iff E).mp h)
  obtain ⟨r, hr⟩ := Nat.exists_eq_succ_of_ne_zero hdeg
  have h := hFp k E hE
  rw [hr, pow_succ] at h
  have h2 : (coeff E (Fp k) - (p : R) ^ r * coeff E (F.toPowerSeries k)) * p = 0 := by
    rw [sub_mul, h]
    ring
  rw [hr, Nat.succ_sub_one]
  exact sub_eq_zero.mp ((mem_nonZeroDivisors_iff.mp hp).2 _ h2)

private theorem P0_F (F : MvFormalGroup d R) (k : Fin d) : P0 d R (F.toPowerSeries k) = X k := by
  rw [P0_apply]
  exact MvFormalGroup.subst_elim_X_zero F k

private theorem P0_Fp (hp : (p : R) ∈ nonZeroDivisors R)
    (hFp : ∀ (i : Fin d) (m : (Fin d ⊕ Fin d) →₀ ℕ), m ≠ 0 →
      (Fp i).coeff m * (p : R) = (p : R) ^ m.degree * (F.toPowerSeries i).coeff m)
    (hFp0 : ∀ i, (Fp i).constantCoeff = 0) (k : Fin d) :
    P0 d R (Fp k) = X k := by
  classical
  ext m
  rw [coeff_P0]
  by_cases hm : m = 0
  · subst hm
    rw [Finsupp.sumElim_zero_zero, coeff_zero_eq_constantCoeff_apply, hFp0, coeff_zero_X]
  · have hE : m.sumElim (0 : Fin d →₀ ℕ) ≠ 0 := by
      intro h
      apply hm
      ext l
      have := DFunLike.congr_fun h (Sum.inl l)
      exact this
    rw [coeff_Fp hp hFp k hE, ← coeff_P0, P0_F, coeff_X, degree_sumElim, map_zero, add_zero]
    split_ifs with h
    · subst h
      simp
    · simp

private theorem coeff_linB_Fp (hp : (p : R) ∈ nonZeroDivisors R)
    (hFp : ∀ (i : Fin d) (m : (Fin d ⊕ Fin d) →₀ ℕ), m ≠ 0 →
      (Fp i).coeff m * (p : R) = (p : R) ^ m.degree * (F.toPowerSeries i).coeff m)
    (j k : Fin d) (m : Fin d →₀ ℕ) :
    coeff m (linB j (Fp k)) =
      (p : R) ^ m.degree * coeff (m.sumElim (Finsupp.single j 1)) (F.toPowerSeries k) := by
  have hE : m.sumElim (Finsupp.single j 1) ≠ 0 := by
    intro h
    have := DFunLike.congr_fun h (Sum.inr j)
    simp at this
  rw [coeff_linB, coeff_Fp hp hFp k hE, degree_sumElim, Finsupp.degree_single, Nat.add_sub_cancel]

private theorem coeff_zero_linB_Fp (hp : (p : R) ∈ nonZeroDivisors R)
    (hFp : ∀ (i : Fin d) (m : (Fin d ⊕ Fin d) →₀ ℕ), m ≠ 0 →
      (Fp i).coeff m * (p : R) = (p : R) ^ m.degree * (F.toPowerSeries i).coeff m)
    (j k : Fin d) :
    coeff (0 : Fin d →₀ ℕ) (linB j (Fp k)) = if k = j then 1 else 0 := by
  rw [coeff_linB_Fp hp hFp, map_zero, pow_zero, one_mul, Finsupp.sumElim_zero_single,
    F.coeff_single_inr k j]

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

private theorem coeff_linB_prod_pow (hp : (p : R) ∈ nonZeroDivisors R)
    (hFp : ∀ (i : Fin d) (m : (Fin d ⊕ Fin d) →₀ ℕ), m ≠ 0 →
      (Fp i).coeff m * (p : R) = (p : R) ^ m.degree * (F.toPowerSeries i).coeff m)
    (hFp0 : ∀ i, (Fp i).constantCoeff = 0) (j : Fin d) (n m : Fin d →₀ ℕ) :
    coeff m (linB j (n.prod fun l e => Fp l ^ e)) =
      ∑ k : Fin d, (n k : R) * (if n - Finsupp.single k 1 ≤ m then
        coeff (m - (n - Finsupp.single k 1)) (linB j (Fp k)) else 0) := by
  classical
  rw [Finsupp.prod_pow, linB_prod, map_sum]
  refine Finset.sum_congr rfl fun k _ => ?_
  have hP : ∀ l, P0 d R (Fp l ^ n l) = (X l : MvPowerSeries (Fin d) R) ^ n l := fun l => by
    rw [map_pow, P0_Fp hp hFp hFp0]
  simp only [hP]
  rcases hnk : n k with _ | c
  · rw [pow_zero, linB_one, mul_zero, map_zero, Nat.cast_zero, zero_mul]
  · rw [linB_pow_succ, P0_Fp hp hFp hFp0,
      show (∏ l ∈ Finset.univ.erase k, (X l : MvPowerSeries (Fin d) R) ^ n l) *
          (((c + 1 : ℕ) : MvPowerSeries (Fin d) R) * (X k ^ c * linB j (Fp k)))
        = (c + 1 : ℕ) • (((∏ l ∈ Finset.univ.erase k, (X l : MvPowerSeries (Fin d) R) ^ n l)
            * X k ^ c) * linB j (Fp k)) by rw [nsmul_eq_mul]; ring,
      prod_erase_X_pow_mul n k hnk, map_nsmul, coeff_monomial_mul, one_mul, nsmul_eq_mul]

variable (φ : Fin d → MvPowerSeries (Fin d) R)

private theorem key_identity (hp : (p : R) ∈ nonZeroDivisors R)
    (hFp : ∀ (i : Fin d) (m : (Fin d ⊕ Fin d) →₀ ℕ), m ≠ 0 →
      (Fp i).coeff m * (p : R) = (p : R) ^ m.degree * (F.toPowerSeries i).coeff m)
    (hFp0 : ∀ i, (Fp i).constantCoeff = 0)
    (hφF : ∀ i, subst Fp (φ i) =
      subst (fun j => (X (Sum.inl j) : MvPowerSeries (Fin d ⊕ Fin d) R)) (φ i) +
        subst (fun j => (X (Sum.inr j) : MvPowerSeries (Fin d ⊕ Fin d) R)) (φ i))
    (i j : Fin d) {m : Fin d →₀ ℕ} (hm : m ≠ 0) :
    ∑ k : Fin d, ∑ x ∈ Finset.HasAntidiagonal.antidiagonal m,
      coeff (x.1 + Finsupp.single k 1) (φ i) *
        (((x.1 k + 1 : ℕ) : R) * coeff x.2 (linB j (Fp k))) = 0 := by
  classical
  have hFs : HasSubst Fp := hasSubst_of_constantCoeff_zero hFp0

  have hR : coeff (m.sumElim (Finsupp.single j 1)) (subst Fp (φ i)) = 0 := by
    rw [hφF i, map_add]
    have h1 : subst (fun l => (X (Sum.inl l) : MvPowerSeries (Fin d ⊕ Fin d) R)) (φ i)
        = rename Sum.inl (φ i) := (rename_eq_subst Sum.inl (φ i)).symm
    have h2 : subst (fun l => (X (Sum.inr l) : MvPowerSeries (Fin d ⊕ Fin d) R)) (φ i)
        = rename Sum.inr (φ i) := (rename_eq_subst Sum.inr (φ i)).symm
    rw [h1, h2, coeff_rename_eq_zero, coeff_rename_eq_zero, add_zero]
    · rintro ⟨x, hx⟩
      obtain ⟨l, hl⟩ : ∃ l, m l ≠ 0 := by
        by_contra h
        push Not at h
        exact hm (Finsupp.ext h)
      have := DFunLike.congr_fun hx (Sum.inl l)
      rw [Finsupp.mapDomain_notin_range _ _ (by simp), Finsupp.sumElim_inl] at this
      exact hl this.symm
    · rintro ⟨x, hx⟩
      have := DFunLike.congr_fun hx (Sum.inr j)
      rw [Finsupp.mapDomain_notin_range _ _ (by simp), Finsupp.sumElim_inr,
        Finsupp.single_eq_same] at this
      exact zero_ne_one this

  rw [coeff_subst hFs] at hR
  have hsummand : ∀ n : Fin d →₀ ℕ,
      coeff n (φ i) • coeff (m.sumElim (Finsupp.single j 1)) (n.prod fun l e => Fp l ^ e)
        = ∑ k : Fin d, coeff n (φ i) * ((n k : R) * (if n - Finsupp.single k 1 ≤ m then
            coeff (m - (n - Finsupp.single k 1)) (linB j (Fp k)) else 0)) := by
    intro n
    rw [← coeff_linB, coeff_linB_prod_pow hp hFp hFp0, smul_eq_mul, Finset.mul_sum]
  rw [finsum_congr hsummand] at hR

  let Sk : Fin d → Finset (Fin d →₀ ℕ) := fun k =>
    (Finset.HasAntidiagonal.antidiagonal m).image fun x => x.1 + Finsupp.single k 1
  have hvan : ∀ (k : Fin d) (n : Fin d →₀ ℕ), n ∉ Sk k →
      coeff n (φ i) * ((n k : R) * (if n - Finsupp.single k 1 ≤ m then
        coeff (m - (n - Finsupp.single k 1)) (linB j (Fp k)) else 0)) = 0 := by
    intro k n hn
    by_cases hk : n k = 0
    · rw [hk, Nat.cast_zero, zero_mul, mul_zero]
    · rw [if_neg, mul_zero, mul_zero]
      intro hle
      apply hn
      rw [Finset.mem_image]
      refine ⟨(n - Finsupp.single k 1, m - (n - Finsupp.single k 1)), ?_, ?_⟩
      · rw [Finset.HasAntidiagonal.mem_antidiagonal]
        exact add_tsub_cancel_of_le hle
      · exact tsub_add_cancel_of_le
          (Finsupp.single_le_iff.mpr (Nat.one_le_iff_ne_zero.mpr hk))
  have hsupp : (Function.support fun n : Fin d →₀ ℕ =>
      ∑ k : Fin d, coeff n (φ i) * ((n k : R) * (if n - Finsupp.single k 1 ≤ m then
        coeff (m - (n - Finsupp.single k 1)) (linB j (Fp k)) else 0)))
      ⊆ ((Finset.univ.biUnion Sk : Finset (Fin d →₀ ℕ)) : Set (Fin d →₀ ℕ)) := by
    intro n hn
    rw [Function.mem_support] at hn
    obtain ⟨k, -, hk⟩ := Finset.exists_ne_zero_of_sum_ne_zero hn
    rw [Finset.mem_coe, Finset.mem_biUnion]
    exact ⟨k, Finset.mem_univ k, by_contra fun h => hk (hvan k n h)⟩
  rw [finsum_eq_sum_of_support_subset _ hsupp, Finset.sum_comm] at hR
  rw [← hR]
  refine Finset.sum_congr rfl fun k _ => ?_
  have hsub : Sk k ⊆ Finset.univ.biUnion Sk := Finset.subset_biUnion_of_mem Sk (Finset.mem_univ k)
  rw [← Finset.sum_subset hsub fun n _ hn => hvan k n hn]
  rw [Finset.sum_image]
  · refine Finset.sum_congr rfl fun x hx => ?_
    rw [Finset.HasAntidiagonal.mem_antidiagonal] at hx
    have hle : x.1 ≤ m := le_iff_exists_add.mpr ⟨x.2, hx.symm⟩
    rw [add_tsub_cancel_right, if_pos hle, Finsupp.add_apply, Finsupp.single_eq_same,
      show m - x.1 = x.2 by rw [← hx, add_tsub_cancel_left]]
  · intro x hx y hy hxy
    have h1 : x.1 = y.1 := add_right_cancel hxy
    rw [Finset.mem_coe, Finset.HasAntidiagonal.mem_antidiagonal] at hx hy
    have h2 : x.2 = y.2 := by
      apply add_left_cancel (a := x.1)
      rw [hx, h1, hy]
    exact Prod.ext h1 h2

end Rescale

end L2aLogIntegrality

open L2aLogIntegrality in
theorem solution
    {𝓞 : Type u} [CommRing 𝓞] (p : ℕ) [Fact p.Prime] (hp : (p : 𝓞) ∈ nonZeroDivisors 𝓞)
    {d : ℕ} (F : MvFormalGroup d 𝓞) [F.IsComm]
    (Fp : Fin d → MvPowerSeries (Fin d ⊕ Fin d) 𝓞)
    (hFp : ∀ (i : Fin d) (m : (Fin d ⊕ Fin d) →₀ ℕ), m ≠ 0 →
      (Fp i).coeff m * (p : 𝓞) = (p : 𝓞) ^ m.degree * (F.toPowerSeries i).coeff m)
    (hFp0 : ∀ i, (Fp i).constantCoeff = 0)
    (φ : Fin d → MvPowerSeries (Fin d) 𝓞)
    (hφ0 : ∀ i, (φ i).constantCoeff = 0)
    (hφ1 : MvFormalGroup.linearPart φ = 1)
    (hφF : ∀ i, subst Fp (φ i) =
      subst (fun j => (X (Sum.inl j) : MvPowerSeries (Fin d ⊕ Fin d) 𝓞)) (φ i) +
        subst (fun j => (X (Sum.inr j) : MvPowerSeries (Fin d ⊕ Fin d) 𝓞)) (φ i))
    (i j : Fin d) (m : Fin d →₀ ℕ) :
    ((m j + 1 : ℕ) : 𝓞) * (φ i).coeff (m + Finsupp.single j 1) ∈ Ideal.span {(p : 𝓞) ^ m.degree} := by
  classical
  suffices H : ∀ N : ℕ, ∀ u : Fin d →₀ ℕ, u.degree = N → ∀ k : Fin d,
      (φ i).coeff (u + Finsupp.single k 1) * ((u k + 1 : ℕ) : 𝓞) ∈
        Ideal.span {(p : 𝓞) ^ N} by
    rw [mul_comm]
    exact H m.degree m rfl j
  intro N
  induction N using Nat.strong_induction_on with
  | _ N IH =>
    intro u hu k
    by_cases hu0 : u = 0
    · subst hu0
      rw [map_zero] at hu
      subst hu
      simp
    · have hkey := key_identity (R := 𝓞) φ hp hFp hFp0 hφF i k hu0
      rw [Finset.sum_comm, ← Finset.add_sum_erase _ _
        (Finset.HasAntidiagonal.mem_antidiagonal.mpr (add_zero u) : (u, (0 : Fin d →₀ ℕ)) ∈ Finset.HasAntidiagonal.antidiagonal u)]
        at hkey
      have hdiag : ∑ k' : Fin d, (φ i).coeff (u + Finsupp.single k' 1) *
          (((u k' + 1 : ℕ) : 𝓞) * coeff (0 : Fin d →₀ ℕ) (linB k (Fp k')))
          = (φ i).coeff (u + Finsupp.single k 1) * ((u k + 1 : ℕ) : 𝓞) := by
        simp only [coeff_zero_linB_Fp hp hFp, mul_ite, mul_one, mul_zero]
        rw [Finset.sum_ite_eq' Finset.univ k, if_pos (Finset.mem_univ k)]
      rw [hdiag] at hkey
      rw [eq_neg_of_add_eq_zero_left hkey]
      refine neg_mem (Ideal.sum_mem _ fun x hx => Ideal.sum_mem _ fun k' _ => ?_)
      obtain ⟨hx0, hx⟩ := Finset.mem_erase.mp hx
      rw [Finset.HasAntidiagonal.mem_antidiagonal] at hx
      have hx2 : x.2 ≠ 0 := by
        intro h
        apply hx0
        have h1 : x.1 = u := by rw [← hx, h, add_zero]
        exact Prod.ext h1 h
      have hdeg : x.1.degree + x.2.degree = N := by rw [← map_add, hx, hu]
      have hdeg2 : x.2.degree ≠ 0 := fun h => hx2 ((Finsupp.degree_eq_zero_iff x.2).mp h)
      have hlt : x.1.degree < N := by omega
      obtain ⟨c, hc⟩ := Ideal.mem_span_singleton'.mp (IH x.1.degree hlt x.1 rfl k')
      rw [← mul_assoc, ← hc, coeff_linB_Fp hp hFp, ← hdeg, pow_add]
      exact Ideal.mem_span_singleton'.mpr ⟨c *
        (F.toPowerSeries k').coeff (x.2.sumElim (Finsupp.single k 1)), by ring⟩
