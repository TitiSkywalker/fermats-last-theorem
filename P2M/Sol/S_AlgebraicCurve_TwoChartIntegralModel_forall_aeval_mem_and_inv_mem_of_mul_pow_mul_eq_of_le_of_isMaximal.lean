module
import Batteries.Data.NameSet
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.AddConstMap.Equiv
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Basic
import Mathlib.Algebra.Category.MonCat.Colimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Divisibility.Finite
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.LieRinehartAlgebra.Subalgebra
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Positive.Field
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Order.Ring.Ordering.Defs
import Mathlib.Algebra.PresentedMonoid.Basic
import Mathlib.Algebra.QuadraticAlgebra.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Star.Subsemiring
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.VariableChange
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Convex.Body
import Mathlib.Analysis.Convex.Cone.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Field.UnitBall
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Analysis.VonNeumannAlgebra.Basic
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Groupoid.Subgroupoid
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Sites.NonabelianCohomology.H1
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.Ends.Defs
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Combinatorics.Young.YoungDiagram
import Mathlib.Computability.Language
import Mathlib.Computability.PartrecCode
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.BitVec
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.Semiquot
import Mathlib.Data.Set.PowersetCard
import Mathlib.Data.WSeq.Basic
import Mathlib.Dynamics.Circle.RotationNumber.TranslationNumber
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.FiniteIndexNormalSubgroup
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.MonoidLocalization.GrothendieckGroup
import Mathlib.GroupTheory.PushoutI
import Mathlib.GroupTheory.RegularWreathProduct
import Mathlib.GroupTheory.SemidirectProduct
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.Projectivization.Subspace
import Mathlib.LinearAlgebra.RootSystem.Hom
import Mathlib.LinearAlgebra.SpecialLinearGroup
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.LinearAlgebra.SymplecticGroup
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.MeasureTheory.Measure.MeasuredSets
import Mathlib.ModelTheory.Types
import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.PFilter
import Mathlib.Order.Partition.Basic
import Mathlib.Order.Sublocale
import Mathlib.Order.SuccPred.Tree
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Composition.Comp
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.Extension.Presentation.Core
import Mathlib.RingTheory.GradedAlgebra.Homogeneous.Subsemiring
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Convolution
import Mathlib.RingTheory.HopfAlgebra.GroupLike
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPowerSeries.Inverse
import Mathlib.RingTheory.Perfection
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.Valuation.AlgebraInstances
import Mathlib.RingTheory.Valuation.LocalSubring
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
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.Sets.Order
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime.Timestamp
import Batteries.Control.Nondet.Basic
import Lean.Meta.Tactic.Rewrite
import Mathlib.Algebra.AddConstMap.Basic
import Mathlib.Algebra.CharP.Pi
import Mathlib.Algebra.CharP.Subring
import Mathlib.Algebra.Group.Action.Pointwise.Set.Finite
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Jordan.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.Algebra.Star.LinearMap
import Mathlib.Algebra.Star.NonUnitalSubsemiring
import Mathlib.AlgebraicGeometry.EllipticCurve.Weierstrass
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.AlgebraicGeometry.Morphisms.Smooth
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Convex.Cone.Closure
import Mathlib.Analysis.Convex.StrictConvexBetween
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Affine.Convex
import Mathlib.Analysis.Normed.Group.BallSphere
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Groupoid.Basic
import Mathlib.CategoryTheory.Groupoid.VertexGroup
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Linear
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.Hall.Basic
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.Partrec
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finite.Perm
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Finset.MulAntidiagonal
import Mathlib.Data.Finset.SMulAntidiagonal
import Mathlib.Data.List.AList
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Ordering.Lemmas
import Mathlib.Data.Ordmap.Invariants
import Mathlib.Data.Seq.Basic
import Mathlib.Geometry.Euclidean.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Coprod.Basic
import Mathlib.GroupTheory.CoprodI
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Constructions
import Mathlib.LinearAlgebra.RootSystem.Basic
import Mathlib.LinearAlgebra.TensorAlgebra.ToTensorPower
import Mathlib.LinearAlgebra.TensorProduct.Decomposition
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.SetSemiring
import Mathlib.ModelTheory.Satisfiability
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CompleteLattice.SetLike
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.Order.Nucleus
import Mathlib.Order.SemiconjSup
import Mathlib.Order.Types.Defs
import Mathlib.Order.UpperLower.Relative
import Mathlib.Probability.Kernel.MeasurableLIntegral
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Convolution
import Mathlib.RingTheory.Bialgebra.GroupLike
import Mathlib.RingTheory.DividedPowers.DPMorphism
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.GradedAlgebra.AlgHom
import Mathlib.RingTheory.HahnSeries.Addition
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalRing.LocalSubring
import Mathlib.RingTheory.LocalRing.Quotient
import Mathlib.RingTheory.MvPowerSeries.NoZeroDivisors
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Valuation.Integral
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.SetTheory.Ordinal.Principal
import Mathlib.SetTheory.ZFC.Ordinal
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Corecursion
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Majorized
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.Polynomial.Core
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.Order.Module
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.MetricSpace.Cover
import Mathlib.Util.AliasIn
import Std.Data.ExtHashMap.Basic
import Std.Data.ExtTreeMap.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Http.Data.Headers.Basic
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Std.Time.DateTime.WallTime
public import Definitions.Def_AlgebraicCurve_TwoChartIntegralModel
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
namespace P2MW.S_AlgebraicCurve_TwoChartIntegralModel_forall_aeval_mem_and_inv_mem_of_mul_pow_mul_eq_of_le_of_isMaximal

set_option autoImplicit false

universe u

open IsLocalRing AlgebraicCurve AlgebraicCurve.TwoChartIntegralModel

namespace BDescCS5

theorem isUnit_of_inv_mem {L : Type u} [Field L] (B : Subring L) (x : L) (hx : x ∈ B) (hxi : x⁻¹ ∈ B) (hx0 : x ≠ 0) :
    IsUnit (⟨x, hx⟩ : ↥B) :=
  ⟨⟨⟨x, hx⟩, ⟨x⁻¹, hxi⟩, Subtype.ext (mul_inv_cancel₀ hx0), Subtype.ext (inv_mul_cancel₀ hx0)⟩, rfl⟩

theorem inv_mem_of_isUnit {L : Type u} [Field L] (B : Subring L) (x : ↥B) (hx : IsUnit x) : ((x : L))⁻¹ ∈ B := by
  obtain ⟨u, rfl⟩ := hx
  have h : ((u : ↥B) : L) * (((u⁻¹ : (↥B)ˣ) : ↥B) : L) = 1 := by
    rw [← Subring.coe_mul, Units.mul_inv, Subring.coe_one]
  rw [inv_eq_of_mul_eq_one_right h]
  exact ((u⁻¹ : (↥B)ˣ) : ↥B).2

end BDescCS5

open BDescCS5 in
theorem solution
    (R : Type u) [CommRing R] [IsDomain R] [IsDiscreteValuationRing R]
    (ϖ : R) (hϖ : maximalIdeal R = Ideal.span {ϖ})
    (K₀ : Type u) [Field K₀] [Algebra R K₀] [IsFractionRing R K₀]
    (F : Type u) [Field F] [Algebra R F] [Algebra K₀ F] [IsScalarTower R K₀ F]
    (f : F) [Fact (f ≠ 0)]
    (𝔮 : Ideal ↥(chartAlgFin R F f)) [𝔮.IsPrime] (hϖ𝔮 : algebraMap R ↥(chartAlgFin R F f) ϖ ∈ 𝔮)
    (𝔪 : Ideal ↥(chartAlgFin R F f)) (h𝔪 : 𝔪.IsMaximal) (h𝔮𝔪 : 𝔮 ≤ 𝔪)
    (t : ↥(chartAlgFin R F f)) (ht : t ∈ 𝔪) (ht𝔮 : t ∉ 𝔮)
    (n : ℕ) (hn : 1 ≤ n) (g : F)
    (hg : ∃ b c : ↥(chartAlgFin R F f), c ∉ 𝔮 ∧ g * (c : F) = (b : F))
    (h3 : ∃ b c : ↥(chartAlgFin R F f), b ∉ 𝔪 ∧ c ∉ 𝔪 ∧ g * (t : F) ^ n * (c : F) = (b : F))
    (O : ValuationSubring F)
    (hO : ∀ y : F, y ∈ O ↔ ∃ b c : ↥(chartAlgFin R F f), c ∉ 𝔮 ∧ y * (c : F) = (b : F)) :
    ∀ P : Polynomial R, ¬ (Polynomial.C ϖ ∣ P) → Polynomial.aeval g P ∈ O ∧ (Polynomial.aeval g P)⁻¹ ∈ O := by
  classical
  intro P hP
  haveI h𝔪p : 𝔪.IsPrime := h𝔪.isPrime
  have h𝔮top : 𝔮 ≠ ⊤ := Ideal.IsPrime.ne_top inferInstance

  have hRF : Function.Injective (algebraMap R F) := by
    rw [IsScalarTower.algebraMap_eq R K₀ F]
    exact (algebraMap K₀ F).injective.comp (IsFractionRing.injective R K₀)
  have hAinj : Function.Injective (algebraMap R ↥(chartAlgFin R F f)) := by
    intro x y h
    apply hRF
    have := congrArg (fun z : ↥(chartAlgFin R F f) => (z : F)) h
    simpa only [Subalgebra.coe_algebraMap] using this

  have hAO : ∀ a : ↥(chartAlgFin R F f), (a : F) ∈ O := fun a =>
    (hO a).mpr ⟨a, 1, fun h => h𝔮top ((Ideal.eq_top_iff_one _).mpr h), by rw [OneMemClass.coe_one, mul_one]⟩
  have hne0 : ∀ a : ↥(chartAlgFin R F f), a ∉ 𝔮 → (a : F) ≠ 0 := by
    intro a ha h0
    apply ha
    have : a = 0 := Subtype.ext h0
    rw [this]; exact Ideal.zero_mem _
  have hinvO : ∀ a : ↥(chartAlgFin R F f), a ∉ 𝔮 → ((a : F))⁻¹ ∈ O := fun a ha =>
    (hO _).mpr ⟨1, a, ha, by rw [inv_mul_cancel₀ (hne0 a ha), OneMemClass.coe_one]⟩
  have hmaxO : ∀ a : ↥(chartAlgFin R F f), a ∈ 𝔮 → (⟨(a : F), hAO a⟩ : ↥O) ∈ maximalIdeal ↥O := by
    intro a ha
    rw [IsLocalRing.mem_maximalIdeal, mem_nonunits_iff]
    intro hu
    by_cases ha0 : (a : F) = 0
    · apply hu.ne_zero
      exact Subtype.ext ha0
    have hi : ((a : F))⁻¹ ∈ O := inv_mem_of_isUnit O.toSubring ⟨(a : F), hAO a⟩ hu
    obtain ⟨b, c, hc, hbc⟩ := (hO _).mp hi
    apply hc
    have hcab : (c : F) = (a : F) * (b : F) := by
      rw [← hbc, ← mul_assoc, mul_inv_cancel₀ ha0, one_mul]
    have : c = a * b := Subtype.ext (by rw [Subalgebra.coe_mul]; exact hcab)
    rw [this]
    exact Ideal.mul_mem_right _ _ ha

  have hgO : g ∈ O := (hO g).mpr hg
  let gO : ↥O := ⟨g, hgO⟩
  let φR : R →+* ↥O := (algebraMap R F).codRestrict O.toSubring (fun r => by
    have := hAO (algebraMap R ↥(chartAlgFin R F f) r)
    rwa [Subalgebra.coe_algebraMap] at this)
  have hφR : ∀ r : R, ((φR r : ↥O) : F) = algebraMap R F r := fun r => rfl
  have hPgO : Polynomial.aeval g P = ((P.eval₂ φR gO : ↥O) : F) := by
    rw [Polynomial.aeval_def]
    show P.eval₂ (algebraMap R F) g = O.subtype (P.eval₂ φR gO)
    rw [Polynomial.hom_eval₂]
    rfl
  refine ⟨by rw [hPgO]; exact (P.eval₂ φR gO).2, ?_⟩
  suffices hunit : IsUnit (P.eval₂ φR gO) by
    rw [hPgO]; exact inv_mem_of_isUnit O.toSubring _ hunit
  by_contra hnu
  have hzero : IsLocalRing.residue ↥O (P.eval₂ φR gO) = 0 := by
    rw [IsLocalRing.residue_eq_zero_iff, IsLocalRing.mem_maximalIdeal]
    exact hnu
  rw [Polynomial.hom_eval₂] at hzero

  let φA : ↥(chartAlgFin R F f) →+* ResidueField ↥O :=
    (IsLocalRing.residue ↥O).comp
      { toFun := fun a => ⟨(a : F), hAO a⟩
        map_one' := Subtype.ext (by rw [OneMemClass.coe_one]; rfl)
        map_mul' := fun x y => Subtype.ext (by rw [Subalgebra.coe_mul]; rfl)
        map_zero' := Subtype.ext (by rw [ZeroMemClass.coe_zero]; rfl)
        map_add' := fun x y => Subtype.ext (by rw [Subalgebra.coe_add]; rfl) }
  have hφA : ∀ a, φA a = IsLocalRing.residue ↥O ⟨(a : F), hAO a⟩ := fun a => rfl
  have hφA0 : ∀ a, a ∈ 𝔮 → φA a = 0 := fun a ha => by
    rw [hφA, IsLocalRing.residue_eq_zero_iff]; exact hmaxO a ha
  have hφAne : ∀ a, a ∉ 𝔮 → φA a ≠ 0 := by
    intro a ha h
    rw [hφA, IsLocalRing.residue_eq_zero_iff, IsLocalRing.mem_maximalIdeal, mem_nonunits_iff] at h
    exact h (isUnit_of_inv_mem O.toSubring (a : F) (hAO a) (hinvO a ha) (hne0 a ha))
  have hφR_A : ∀ r : R, (IsLocalRing.residue ↥O).comp φR r = φA (algebraMap R ↥(chartAlgFin R F f) r) := by
    intro r
    rw [RingHom.comp_apply, hφA]
    congr 1

  have hunitsκ : ∀ y : 𝔪.primeCompl, IsUnit (φA y) := fun y =>
    IsUnit.mk0 _ (hφAne y (fun h => y.2 (h𝔮𝔪 h)))
  let fL : Localization.AtPrime 𝔪 →+* ResidueField ↥O :=
    IsLocalization.lift (M := 𝔪.primeCompl) (S := Localization.AtPrime 𝔪) hunitsκ
  have hfL : ∀ a, fL (algebraMap _ (Localization.AtPrime 𝔪) a) = φA a := fun a =>
    IsLocalization.lift_eq hunitsκ a
  obtain ⟨W, hW, hWloc⟩ := IsLocalRing.exists_factor_valuationRing fL
  have hφAW : ∀ a, φA a ∈ W := fun a => by
    have := hW (algebraMap _ (Localization.AtPrime 𝔪) a)
    rw [hfL] at this
    exact this
  have hunitW : ∀ a, a ∉ 𝔪 → IsUnit (⟨φA a, hφAW a⟩ : ↥W) := by
    intro a ha
    have hu : IsUnit (algebraMap _ (Localization.AtPrime 𝔪) a) :=
      IsLocalization.map_units (Localization.AtPrime 𝔪) (⟨a, ha⟩ : 𝔪.primeCompl)
    have hu' := hu.map (fL.codRestrict W.toSubring hW)
    have heq : (fL.codRestrict W.toSubring hW) (algebraMap _ (Localization.AtPrime 𝔪) a) = ⟨φA a, hφAW a⟩ :=
      Subtype.ext (hfL a)
    rw [heq] at hu'
    exact hu'
  have hnonunitW : ∀ a, a ∈ 𝔪 → ¬ IsUnit (⟨φA a, hφAW a⟩ : ↥W) := by
    intro a ha hu
    have heq : (fL.codRestrict W.toSubring hW) (algebraMap _ (Localization.AtPrime 𝔪) a) = ⟨φA a, hφAW a⟩ :=
      Subtype.ext (hfL a)
    rw [← heq] at hu
    have := hWloc.map_nonunit _ hu
    rw [IsLocalization.AtPrime.isUnit_to_map_iff (Localization.AtPrime 𝔪) 𝔪 a] at this
    exact this ha

  set gbar : ResidueField ↥O := IsLocalRing.residue ↥O gO with hgbar
  obtain ⟨b, c, hb, hc, hgtc⟩ := h3
  have hgbartc : gbar * (φA t) ^ n * φA c = φA b := by
    have h1 : gO * (⟨(t : F), hAO t⟩ : ↥O) ^ n * ⟨(c : F), hAO c⟩ = ⟨(b : F), hAO b⟩ :=
      Subtype.ext (by simp only [Subring.coe_pow] at hgtc ⊢; exact hgtc)
    have h2 := congrArg (IsLocalRing.residue ↥O) h1
    rw [map_mul, map_mul, map_pow] at h2
    rw [hgbar, hφA, hφA, hφA]
    exact h2
  have hgbarW : gbar ∉ W := by
    intro hgbarW
    apply hnonunitW t ht
    have hprod : (⟨gbar, hgbarW⟩ : ↥W) * ⟨φA t, hφAW t⟩ ^ n * ⟨φA c, hφAW c⟩ = ⟨φA b, hφAW b⟩ :=
      Subtype.ext (by simp only [Subring.coe_mul] at hgbartc ⊢; exact hgbartc)
    have hub : IsUnit ((⟨gbar, hgbarW⟩ : ↥W) * ⟨φA t, hφAW t⟩ ^ n * ⟨φA c, hφAW c⟩) := by
      rw [hprod]; exact hunitW b hb
    have hn0 : n ≠ 0 := by omega
    exact (isUnit_pow_iff hn0).mp (isUnit_of_mul_isUnit_right (isUnit_of_mul_isUnit_left hub))

  have hvg : 1 < W.valuation gbar := by
    rw [← not_le, W.valuation_le_one_iff]; exact hgbarW
  have hcoef0 : ∀ i, ϖ ∣ P.coeff i → (IsLocalRing.residue ↥O).comp φR (P.coeff i) = 0 := by
    rintro i ⟨r, hr⟩
    rw [hr, map_mul, hφR_A ϖ, hφA0 _ hϖ𝔮, zero_mul]
  have hcoef1 : ∀ i, ¬ ϖ ∣ P.coeff i → W.valuation ((IsLocalRing.residue ↥O).comp φR (P.coeff i)) = 1 := by
    intro i hi
    have hu : IsUnit (P.coeff i) := by
      by_contra hnu'
      apply hi
      have : P.coeff i ∈ maximalIdeal R := hnu'
      rw [hϖ, Ideal.mem_span_singleton] at this
      exact this
    rw [hφR_A]
    have hu' : IsUnit (⟨φA (algebraMap R _ (P.coeff i)), hφAW _⟩ : ↥W) := by
      obtain ⟨w, hw⟩ := hu
      refine ⟨⟨⟨φA (algebraMap R _ (P.coeff i)), hφAW _⟩, ⟨φA (algebraMap R _ (w⁻¹ : Rˣ)), hφAW _⟩,
        Subtype.ext ?_, Subtype.ext ?_⟩, rfl⟩
      · show φA _ * φA _ = 1
        rw [← map_mul, ← map_mul, ← hw, Units.mul_inv, map_one, map_one]
      · show φA _ * φA _ = 1
        rw [← map_mul, ← map_mul, ← hw, Units.inv_mul, map_one, map_one]
    exact (W.valuation_eq_one_iff _).mp hu'

  have hex : ((Finset.range (P.natDegree + 1)).filter (fun i => ¬ ϖ ∣ P.coeff i)).Nonempty := by
    by_contra hempty
    rw [Finset.not_nonempty_iff_eq_empty, Finset.filter_eq_empty_iff] at hempty
    apply hP
    rw [Polynomial.C_dvd_iff_dvd_coeff]
    intro i
    by_cases hi : i < P.natDegree + 1
    · exact not_not.mp (hempty (Finset.mem_range.mpr hi))
    · rw [Polynomial.coeff_eq_zero_of_natDegree_lt (by omega)]; exact dvd_zero _
  set m := ((Finset.range (P.natDegree + 1)).filter (fun i => ¬ ϖ ∣ P.coeff i)).max' hex with hm
  have hmmem := Finset.max'_mem _ hex
  rw [← hm, Finset.mem_filter] at hmmem
  obtain ⟨hmrange, hmunit⟩ := hmmem
  rw [Polynomial.eval₂_eq_sum_range] at hzero
  have key := Valuation.map_sum_eq_of_lt W.valuation (s := Finset.range (P.natDegree + 1))
    (f := fun i => (IsLocalRing.residue ↥O).comp φR (P.coeff i) * gbar ^ i) (j := m) hmrange ?_
  · rw [hzero, map_zero, map_mul, map_pow, hcoef1 m hmunit, one_mul] at key
    exact absurd key.symm (pow_ne_zero _ (ne_of_gt (lt_trans zero_lt_one hvg)))
  · intro i hi
    rw [Finset.mem_sdiff, Finset.mem_singleton] at hi
    obtain ⟨hirange, hine⟩ := hi
    rw [map_mul, map_mul, map_pow, map_pow, hcoef1 m hmunit, one_mul]
    by_cases hdiv : ϖ ∣ P.coeff i
    · rw [hcoef0 i hdiv, map_zero, zero_mul]
      exact pow_pos (lt_trans zero_lt_one hvg) _
    · rw [hcoef1 i hdiv, one_mul]
      have hile : i ≤ m := by
        rw [hm]; exact Finset.le_max' _ _ (Finset.mem_filter.mpr ⟨hirange, hdiv⟩)
      exact pow_lt_pow_right₀ hvg (lt_of_le_of_ne hile hine)
