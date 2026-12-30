module
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.AddConstMap.Basic
import Mathlib.Algebra.Category.MonCat.Colimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Homology.Additive
import Mathlib.Algebra.Lie.Derivation.Basic
import Mathlib.Algebra.Lie.Free
import Mathlib.Algebra.Lie.Weights.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Subalgebra
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Order.UpperLower
import Mathlib.Algebra.PresentedMonoid.Basic
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.Jacobian.Point
import Mathlib.AlgebraicGeometry.EllipticCurve.Projective.Point
import Mathlib.AlgebraicGeometry.IdealSheaf.Basic
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Convex.Body
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Field.UnitBall
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Normed.Module.MStructure
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Pseudoelements
import Mathlib.CategoryTheory.DifferentialObject
import Mathlib.CategoryTheory.Idempotents.Karoubi
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Monoidal.Skeleton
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
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.Holor
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.Lemmas
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.Semiquot
import Mathlib.Data.WSeq.Basic
import Mathlib.Dynamics.Circle.RotationNumber.TranslationNumber
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.Minpoly.ConjRootClass
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.Algebra.LeftInvariantDerivation
import Mathlib.Geometry.Manifold.Instances.Real
import Mathlib.Geometry.Manifold.VectorBundle.ContMDiffSection
import Mathlib.GroupTheory.Nilpotent
import Mathlib.GroupTheory.PushoutI
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.BilinearForm.Isometry
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.QuadraticForm.Isometry
import Mathlib.LinearAlgebra.RootSystem.Hom
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.MeasureTheory.VectorMeasure.Decomposition.Jordan
import Mathlib.ModelTheory.Algebra.Ring.Basic
import Mathlib.ModelTheory.Arithmetic.Presburger.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.Basic
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Composition.Comp
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Convolution
import Mathlib.RingTheory.Bialgebra.GroupLike
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.AlgHom
import Mathlib.RingTheory.GradedAlgebra.HomogeneousLocalization
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Topology.Algebra.RestrictedProduct.Basic
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.Instances.ZMod
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.LocallyFinsupp
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime.Timestamp
import Batteries.Control.Nondet.Basic
import Lean.Meta.Tactic.Rewrite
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
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Archimedean.Class
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Divisibility.Lemmas
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.Algebra.Star.LinearMap
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.EllipticCurve.Jacobian.Formula
import Mathlib.AlgebraicGeometry.EllipticCurve.Projective.Formula
import Mathlib.AlgebraicGeometry.Morphisms.QuasiCompact
import Mathlib.AlgebraicGeometry.Properties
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
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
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
import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Nat.Size
import Mathlib.Data.Num.Bitwise
import Mathlib.Data.Ordering.Lemmas
import Mathlib.Data.Ordmap.Invariants
import Mathlib.Data.Vector3
import Mathlib.Geometry.Euclidean.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.IsManifold.InteriorBoundary
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.GroupTheory.Coprod.Basic
import Mathlib.GroupTheory.CoprodI
import Mathlib.LinearAlgebra.Eigenspace.Pi
import Mathlib.LinearAlgebra.Projectivization.Constructions
import Mathlib.LinearAlgebra.RootSystem.Basic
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
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.PellMatiyasevic
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.RamificationInertia.Galois
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.SemiconjSup
import Mathlib.Order.Types.Defs
import Mathlib.Probability.Kernel.MeasurableLIntegral
import Mathlib.RepresentationTheory.Rep.Basic
import Mathlib.RingTheory.Bialgebra.TensorProduct
import Mathlib.RingTheory.Coalgebra.GroupLike
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.FreeCommRing
import Mathlib.RingTheory.GradedAlgebra.FiniteType
import Mathlib.RingTheory.GradedAlgebra.RingHom
import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.RingTheory.Nilpotent.Exp
import Mathlib.RingTheory.PowerSeries.Substitution
import Mathlib.RingTheory.Radical.Basic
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
import Mathlib.Topology.MetricSpace.Cover
import Mathlib.Topology.TietzeExtension
import Std.Data.ExtHashMap.Basic
import Std.Data.ExtTreeMap.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Http.Data.Headers.Basic
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Std.Time.DateTime.WallTime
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
public import Definitions.Def_Compat_Mathlib430
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AddAut_exists_mem_apply_eq_of_addOrderOf_eq_of_transvection_mem

set_option autoImplicit false
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false

namespace P2MKcIgusaGroup

variable {M : ℕ} [NeZero M]

theorem smul_eq_val_nsmul (a : ZMod M) (v : ZMod M × ZMod M) : a • v = a.val • v := by
  ext <;> simp [nsmul_eq_mul]

theorem map_smul' (h : AddAut (ZMod M × ZMod M)) (a : ZMod M) (v : ZMod M × ZMod M) :
    h (a • v) = a • h v := by
  rw [smul_eq_val_nsmul, map_nsmul, ← smul_eq_val_nsmul]

theorem decomp (v : ZMod M × ZMod M) :
    v = v.1 • ((1, 0) : ZMod M × ZMod M) + v.2 • ((0, 1) : ZMod M × ZMod M) := by
  ext <;> simp

theorem apply_eq (h : AddAut (ZMod M × ZMod M)) (v : ZMod M × ZMod M) :
    h v = v.1 • h (1, 0) + v.2 • h (0, 1) := by
  conv_lhs => rw [decomp v]
  rw [map_add, map_smul', map_smul']

theorem apply_mk (h : AddAut (ZMod M × ZMod M)) (x y : ZMod M) :
    h (x, y) = (x * (h (1, 0)).1 + y * (h (0, 1)).1, x * (h (1, 0)).2 + y * (h (0, 1)).2) := by
  rw [apply_eq]
  ext <;> simp

theorem mul_apply' (f g : AddAut (ZMod M × ZMod M)) (v : ZMod M × ZMod M) :
    (f * g) v = f (g v) := rfl

theorem intCast_smul (n : ℤ) (v : ZMod M × ZMod M) : (n : ZMod M) • v = n • v :=
  Int.cast_smul_eq_zsmul (ZMod M) n v

theorem natCast_nsmul_eq_zero (v : ZMod M × ZMod M) : M • v = 0 := by
  ext <;> simp [nsmul_eq_mul]

theorem addOrderOf_one_zero : addOrderOf ((1, 0) : ZMod M × ZMod M) = M := by
  rw [Prod.addOrderOf]
  simp [ZMod.addOrderOf_one]

theorem addOrderOf_zero_one : addOrderOf ((0, 1) : ZMod M × ZMod M) = M := by
  rw [Prod.addOrderOf]
  simp

theorem isUnit_of_addOrderOf_smul (c : ZMod M) (v : ZMod M × ZMod M)
    (h : addOrderOf (c • v) = M) : IsUnit c := by
  have hM : M ≠ 0 := NeZero.ne M
  rw [← ZMod.natCast_zmod_val c, ZMod.isUnit_iff_coprime]
  by_contra hcop
  set g := Nat.gcd c.val M with hg
  have hg1 : g ≠ 1 := hcop
  have hgM : g ∣ M := Nat.gcd_dvd_right _ _
  have hgc : g ∣ c.val := Nat.gcd_dvd_left _ _
  have hgpos : 0 < g := Nat.pos_of_ne_zero (by
    intro h0
    rw [hg, Nat.gcd_eq_zero_iff] at h0
    exact hM h0.2)
  obtain ⟨m, hm⟩ := hgM
  obtain ⟨d, hd⟩ := hgc
  have hmpos : 0 < m := by
    rcases Nat.eq_zero_or_pos m with h0 | h0
    · rw [h0, mul_zero] at hm; exact absurd hm hM
    · exact h0
  have hmlt : m < M := by
    have h2 : 2 ≤ g := by omega
    calc m < 2 * m := by omega
      _ ≤ g * m := Nat.mul_le_mul_right m h2
      _ = M := hm.symm

  have hkill : m • (c • v) = 0 := by
    rw [smul_eq_val_nsmul, ← mul_nsmul', hd, show m * (g * d) = d * (g * m) by ring, ← hm,
      mul_nsmul', natCast_nsmul_eq_zero, nsmul_zero]
  have hle : addOrderOf (c • v) ≤ m := addOrderOf_le_of_nsmul_eq_zero hmpos hkill
  omega

section Main

variable (H : Subgroup (AddAut (ZMod M × ZMod M)))

def R (x : ZMod M × ZMod M) : Prop := ∃ g ∈ H, g (1, 0) = x

variable {H}

theorem R_one : R H (1, 0) := ⟨1, one_mem H, rfl⟩

theorem R_apply {x : ZMod M × ZMod M} (hx : R H x) {g : AddAut (ZMod M × ZMod M)} (hg : g ∈ H) :
    R H (g x) := by
  obtain ⟨g', hg', rfl⟩ := hx
  exact ⟨g * g', mul_mem hg hg', rfl⟩

theorem exists_of_R {v w : ZMod M × ZMod M} (hv : R H v) (hw : R H w) : ∃ h ∈ H, h v = w := by
  obtain ⟨g, hg, rfl⟩ := hv
  obtain ⟨g', hg', rfl⟩ := hw
  refine ⟨g' * g⁻¹, mul_mem hg' (inv_mem hg), ?_⟩
  rw [mul_apply', AddAut.inv_def', AddEquiv.symm_apply_apply]

structure Frame (H : Subgroup (AddAut (ZMod M × ZMod M))) where
  t : AddAut (ZMod M × ZMod M)
  ht : t ∈ H
  e : ZMod M
  he : e = 1 ∨ e = -1
  t_apply : ∀ x y : ZMod M, t (x, y) = (e * (x + y), e * y)
  ℓ : AddAut (ZMod M × ZMod M)
  hℓ : ℓ ∈ H
  z : ZMod M
  hz : IsUnit z
  ℓ_apply : ∀ x y : ZMod M, ℓ (x, y) = (e * x, e * (z * x + y))

theorem exists_frame
    (htrans : ∀ v w : ZMod M × ZMod M, addOrderOf v = M → addOrderOf w = M →
      ∃ h ∈ H, ∃ n : ℤ, h v = n • w)
    (ht : ∃ t ∈ H, ∃ ε : ℤ, (ε = 1 ∨ ε = -1) ∧
      t (1, 0) = ε • ((1, 0) : ZMod M × ZMod M) ∧ t (0, 1) = ε • ((1, 1) : ZMod M × ZMod M)) :
    Nonempty (Frame H) := by
  obtain ⟨t, htH, ε, hε, ht1, ht2⟩ := ht
  set e : ZMod M := (ε : ZMod M) with he_def
  have he : e = 1 ∨ e = -1 := by
    rcases hε with h | h
    · left; rw [he_def, h, Int.cast_one]
    · right; rw [he_def, h, Int.cast_neg, Int.cast_one]
  have ht1' : t (1, 0) = (e, 0) := by
    rw [ht1, ← intCast_smul]; ext <;> simp [he_def]
  have ht2' : t (0, 1) = (e, e) := by
    rw [ht2, ← intCast_smul]; ext <;> simp [he_def]
  have t_apply : ∀ x y : ZMod M, t (x, y) = (e * (x + y), e * y) := by
    intro x y
    rw [apply_mk, ht1', ht2']
    ext <;> simp <;> ring

  obtain ⟨h₀, hh₀, n₀, hn₀⟩ := htrans (1, 0) (0, 1) addOrderOf_one_zero addOrderOf_zero_one
  set a : ZMod M := (n₀ : ZMod M) with ha_def
  have h01 : h₀ (1, 0) = (0, a) := by
    rw [hn₀, ← intCast_smul]; ext <;> simp [ha_def]
  set β : ZMod M := (h₀ (0, 1)).1 with hβ
  set γ : ZMod M := (h₀ (0, 1)).2 with hγ
  have h02 : h₀ (0, 1) = (β, γ) := Prod.ext rfl rfl
  have h0_apply : ∀ x y : ZMod M, h₀ (x, y) = (y * β, x * a + y * γ) := by
    intro x y
    rw [apply_mk, h01, h02]
    ext <;> simp

  set x₀ := (h₀.symm (1, 0)).1
  set y₀ := (h₀.symm (1, 0)).2
  set x₁ := (h₀.symm (0, 1)).1
  set y₁ := (h₀.symm (0, 1)).2
  have hs1 : h₀.symm (1, 0) = (x₀, y₀) := Prod.ext rfl rfl
  have hs2 : h₀.symm (0, 1) = (x₁, y₁) := Prod.ext rfl rfl
  have E1 : ((1, 0) : ZMod M × ZMod M) = (y₀ * β, x₀ * a + y₀ * γ) := by
    rw [← h0_apply, ← hs1, AddEquiv.apply_symm_apply]
  have E2 : ((0, 1) : ZMod M × ZMod M) = (y₁ * β, x₁ * a + y₁ * γ) := by
    rw [← h0_apply, ← hs2, AddEquiv.apply_symm_apply]
  have hy₀β : y₀ * β = 1 := ((Prod.ext_iff.mp E1).1).symm
  have hx₀ : x₀ * a + y₀ * γ = 0 := ((Prod.ext_iff.mp E1).2).symm
  have hy₁β : y₁ * β = 0 := ((Prod.ext_iff.mp E2).1).symm
  have hx₁' : x₁ * a + y₁ * γ = 1 := ((Prod.ext_iff.mp E2).2).symm
  have hy₁ : y₁ = 0 := by
    calc y₁ = y₁ * (y₀ * β) := by rw [hy₀β, mul_one]
      _ = y₀ * (y₁ * β) := by ring
      _ = 0 := by rw [hy₁β, mul_zero]
  have hx₁ : x₁ * a = 1 := by rw [hy₁, zero_mul, add_zero] at hx₁'; exact hx₁'

  set ℓ := h₀ * t * h₀⁻¹ with hℓ_def
  have hℓH : ℓ ∈ H := mul_mem (mul_mem hh₀ htH) (inv_mem hh₀)
  have hℓ1 : ℓ (1, 0) = (e, e * (y₀ * a)) := by
    rw [hℓ_def, mul_apply', mul_apply', AddAut.inv_def', hs1, t_apply, h0_apply]
    ext
    · show e * y₀ * β = e
      rw [mul_assoc, hy₀β, mul_one]
    · show e * (x₀ + y₀) * a + e * y₀ * γ = e * (y₀ * a)
      linear_combination e * hx₀
  have hℓ2 : ℓ (0, 1) = (0, e) := by
    rw [hℓ_def, mul_apply', mul_apply', AddAut.inv_def', hs2, t_apply, h0_apply, hy₁]
    ext
    · show e * 0 * β = 0
      ring
    · show e * (x₁ + 0) * a + e * 0 * γ = e
      linear_combination e * hx₁
  have ℓ_apply : ∀ x y : ZMod M, ℓ (x, y) = (e * x, e * (y₀ * a * x + y)) := by
    intro x y
    rw [apply_mk, hℓ1, hℓ2]
    ext <;> simp <;> ring
  have hz : IsUnit (y₀ * a) :=
    (IsUnit.of_mul_eq_one β hy₀β).mul (IsUnit.of_mul_eq_one_right x₁ hx₁)
  exact ⟨⟨t, htH, e, he, t_apply, ℓ, hℓH, y₀ * a, hz, ℓ_apply⟩⟩

namespace Frame

variable (Fr : Frame H)

theorem e_sq : Fr.e * Fr.e = 1 := by
  rcases Fr.he with h | h <;> rw [h] <;> ring

theorem e_pow_two_mul (n : ℕ) : Fr.e ^ (2 * n) = 1 := by
  rw [pow_mul, sq, e_sq, one_pow]

theorem t_pow_apply (n : ℕ) (x y : ZMod M) :
    (Fr.t ^ n) (x, y) = (Fr.e ^ n * (x + n * y), Fr.e ^ n * y) := by
  induction n generalizing x y with
  | zero => ext <;> simp
  | succ n ih =>
    rw [pow_succ, mul_apply', Fr.t_apply, ih]
    ext <;> push_cast <;> ring

def kk : ℕ := (-(Fr.z⁻¹) : ZMod M).val

theorem kk_mul_z : (Fr.kk : ZMod M) * Fr.z = -1 := by
  rw [kk, ZMod.natCast_zmod_val, neg_mul, ZMod.inv_mul_of_unit _ Fr.hz]

def gS : AddAut (ZMod M × ZMod M) := Fr.t ^ Fr.kk * Fr.ℓ * Fr.t ^ Fr.kk

theorem gS_mem : Fr.gS ∈ H :=
  mul_mem (mul_mem (pow_mem Fr.ht _) Fr.hℓ) (pow_mem Fr.ht _)

theorem gS_apply_one_zero : Fr.gS (1, 0) = (0, Fr.e * Fr.z) := by
  rw [gS, mul_apply', mul_apply', t_pow_apply, Fr.ℓ_apply, t_pow_apply]
  have h1 := Fr.kk_mul_z
  have h2 := Fr.e_pow_two_mul Fr.kk
  ext
  · show Fr.e ^ Fr.kk * (Fr.e * (Fr.e ^ Fr.kk * (1 + Fr.kk * 0)) +
        Fr.kk * (Fr.e * (Fr.z * (Fr.e ^ Fr.kk * (1 + Fr.kk * 0)) + Fr.e ^ Fr.kk * 0))) = 0
    have : Fr.e ^ Fr.kk * (Fr.e * (Fr.e ^ Fr.kk * (1 + Fr.kk * 0)) +
        Fr.kk * (Fr.e * (Fr.z * (Fr.e ^ Fr.kk * (1 + Fr.kk * 0)) + Fr.e ^ Fr.kk * 0))) =
        Fr.e ^ (2 * Fr.kk) * Fr.e * (1 + Fr.kk * Fr.z) := by ring
    rw [this, h1]; ring
  · show Fr.e ^ Fr.kk * (Fr.e * (Fr.z * (Fr.e ^ Fr.kk * (1 + ↑Fr.kk * 0)) + Fr.e ^ Fr.kk * 0)) =
        Fr.e * Fr.z
    have : Fr.e ^ Fr.kk * (Fr.e * (Fr.z * (Fr.e ^ Fr.kk * (1 + ↑Fr.kk * 0)) + Fr.e ^ Fr.kk * 0)) =
        Fr.e ^ (2 * Fr.kk) * (Fr.e * Fr.z) := by ring
    rw [this, h2, one_mul]

theorem gS_apply_zero_one : Fr.gS (0, 1) = (Fr.e * Fr.kk, 0) := by
  rw [gS, mul_apply', mul_apply', t_pow_apply, Fr.ℓ_apply, t_pow_apply]
  have h1 := Fr.kk_mul_z
  have h2 := Fr.e_pow_two_mul Fr.kk
  ext
  · show Fr.e ^ Fr.kk * (Fr.e * (Fr.e ^ Fr.kk * (0 + Fr.kk * 1)) +
        Fr.kk * (Fr.e * (Fr.z * (Fr.e ^ Fr.kk * (0 + Fr.kk * 1)) + Fr.e ^ Fr.kk * 1))) =
        Fr.e * Fr.kk
    have : Fr.e ^ Fr.kk * (Fr.e * (Fr.e ^ Fr.kk * (0 + Fr.kk * 1)) +
        Fr.kk * (Fr.e * (Fr.z * (Fr.e ^ Fr.kk * (0 + Fr.kk * 1)) + Fr.e ^ Fr.kk * 1))) =
        Fr.e ^ (2 * Fr.kk) * Fr.e * Fr.kk * (1 + (Fr.kk * Fr.z + 1)) := by ring
    rw [this, h1, h2]; ring
  · show Fr.e ^ Fr.kk * (Fr.e * (Fr.z * (Fr.e ^ Fr.kk * (0 + ↑Fr.kk * 1)) + Fr.e ^ Fr.kk * 1)) = 0
    have : Fr.e ^ Fr.kk * (Fr.e * (Fr.z * (Fr.e ^ Fr.kk * (0 + ↑Fr.kk * 1)) + Fr.e ^ Fr.kk * 1)) =
        Fr.e ^ (2 * Fr.kk) * Fr.e * (Fr.kk * Fr.z + 1) := by ring
    rw [this, h1]; ring

theorem gS_apply (x y : ZMod M) : Fr.gS (x, y) = (Fr.e * Fr.kk * y, Fr.e * Fr.z * x) := by
  rw [apply_mk, gS_apply_one_zero, gS_apply_zero_one]
  ext <;> simp <;> ring

theorem gS_sq_apply (v : ZMod M × ZMod M) : (Fr.gS * Fr.gS) v = -v := by
  obtain ⟨x, y⟩ := v
  rw [mul_apply', gS_apply, gS_apply]
  have h1 := Fr.kk_mul_z
  have h2 := Fr.e_sq
  ext
  · show Fr.e * Fr.kk * (Fr.e * Fr.z * x) = -x
    have : Fr.e * Fr.kk * (Fr.e * Fr.z * x) = (Fr.e * Fr.e) * (Fr.kk * Fr.z) * x := by ring
    rw [this, h1, h2]; ring
  · show Fr.e * Fr.z * (Fr.e * Fr.kk * y) = -y
    have : Fr.e * Fr.z * (Fr.e * Fr.kk * y) = (Fr.e * Fr.e) * (Fr.kk * Fr.z) * y := by ring
    rw [this, h1, h2]; ring

include Fr

theorem R_neg {x : ZMod M × ZMod M} (hx : R H x) : R H (-x) := by
  have := R_apply hx (mul_mem Fr.gS_mem Fr.gS_mem)
  rwa [gS_sq_apply] at this

theorem R_of_R_e {x y : ZMod M} (h : R H (Fr.e * x, Fr.e * y)) : R H (x, y) := by
  rcases Fr.he with h1 | h1
  · rw [h1, one_mul, one_mul] at h; exact h
  · have := Fr.R_neg h
    rw [h1] at this
    convert this using 1
    ext <;> simp

theorem R_tstep {x y : ZMod M} (h : R H (x, y)) : R H (x + y, y) := by
  have h' := R_apply h Fr.ht
  rw [Fr.t_apply] at h'
  exact Fr.R_of_R_e h'

theorem R_lstep {x y : ZMod M} (h : R H (x, y)) : R H (x, Fr.z * x + y) := by
  have h' := R_apply h Fr.hℓ
  rw [Fr.ℓ_apply] at h'
  exact Fr.R_of_R_e h'

theorem R_one_nat (n : ℕ) : R H (1, n * Fr.z) := by
  induction n with
  | zero => simpa using (R_one (H := H))
  | succ n ih =>
    have := Fr.R_lstep ih
    convert this using 2
    push_cast; ring

theorem R_one_all (y : ZMod M) : R H (1, y) := by
  have h := Fr.R_one_nat (y * Fr.z⁻¹).val
  rw [ZMod.natCast_zmod_val, mul_assoc, ZMod.inv_mul_of_unit _ Fr.hz, mul_one] at h
  exact h

theorem R_unit_aux (u : ZMod M) (n : ℕ) : R H (u, n * (Fr.z * u) + (u - 1)) := by
  induction n with
  | zero =>
    have := Fr.R_tstep (Fr.R_one_all (u - 1))
    convert this using 2 <;> push_cast <;> ring
  | succ n ih =>
    have := Fr.R_lstep ih
    convert this using 2
    push_cast; ring

theorem R_unit {u : ZMod M} (hu : IsUnit u) : R H (u, 0) := by
  have hzu : IsUnit (Fr.z * u) := Fr.hz.mul hu
  have h := Fr.R_unit_aux u ((1 - u) * (Fr.z * u)⁻¹).val
  rw [ZMod.natCast_zmod_val, mul_assoc, ZMod.inv_mul_of_unit _ hzu, mul_one] at h
  convert h using 2
  ring

theorem R_smul {x : ZMod M × ZMod M} (hx : R H x) {u : ZMod M} (hu : IsUnit u) : R H (u • x) := by
  obtain ⟨g, hg, rfl⟩ := hx
  obtain ⟨g', hg', hg'1⟩ := Fr.R_unit hu
  refine ⟨g * g', mul_mem hg hg', ?_⟩
  rw [mul_apply', hg'1, ← map_smul']
  congr 1
  ext <;> simp

theorem R_of_addOrderOf_eq
    (htrans : ∀ v w : ZMod M × ZMod M, addOrderOf v = M → addOrderOf w = M →
      ∃ h ∈ H, ∃ n : ℤ, h v = n • w)
    {v : ZMod M × ZMod M} (hv : addOrderOf v = M) : R H v := by
  obtain ⟨h, hh, n, hn⟩ := htrans (1, 0) v addOrderOf_one_zero hv
  rw [← intCast_smul] at hn
  have hord : addOrderOf ((n : ZMod M) • v) = M := by
    rw [← hn, AddEquiv.addOrderOf_eq, addOrderOf_one_zero]
  have hu : IsUnit (n : ZMod M) := isUnit_of_addOrderOf_smul _ _ hord
  have hR : R H ((n : ZMod M) • v) := ⟨h, hh, hn⟩
  have hR' := Fr.R_smul hR (u := (n : ZMod M)⁻¹) (IsUnit.of_mul_eq_one _ (ZMod.inv_mul_of_unit _ hu))
  rwa [smul_smul, ZMod.inv_mul_of_unit _ hu, one_smul] at hR'

end Frame

end Main

theorem main (M : ℕ) [NeZero M] (H : Subgroup (AddAut (ZMod M × ZMod M)))
    (htrans : ∀ v w : ZMod M × ZMod M, addOrderOf v = M → addOrderOf w = M →
      ∃ h ∈ H, ∃ n : ℤ, h v = n • w)
    (ht : ∃ t ∈ H, ∃ ε : ℤ, (ε = 1 ∨ ε = -1) ∧
      t (1, 0) = ε • ((1, 0) : ZMod M × ZMod M) ∧ t (0, 1) = ε • ((1, 1) : ZMod M × ZMod M))
    (v w : ZMod M × ZMod M) (hv : addOrderOf v = M) (hw : addOrderOf w = M) :
    ∃ h ∈ H, h v = w := by
  obtain ⟨Fr⟩ := exists_frame htrans ht
  exact exists_of_R (Fr.R_of_addOrderOf_eq htrans hv) (Fr.R_of_addOrderOf_eq htrans hw)

end P2MKcIgusaGroup

theorem solution (M : ℕ) [NeZero M] (H : Subgroup (AddAut (ZMod M × ZMod M)))
    (htrans : ∀ v w : ZMod M × ZMod M, addOrderOf v = M → addOrderOf w = M →
      ∃ h ∈ H, ∃ n : ℤ, h v = n • w)
    (ht : ∃ t ∈ H, ∃ ε : ℤ, (ε = 1 ∨ ε = -1) ∧
      t (1, 0) = ε • ((1, 0) : ZMod M × ZMod M) ∧ t (0, 1) = ε • ((1, 1) : ZMod M × ZMod M))
    (v w : ZMod M × ZMod M) (hv : addOrderOf v = M) (hw : addOrderOf w = M) :
    ∃ h ∈ H, h v = w :=
  P2MKcIgusaGroup.main M H htrans ht v w hv hw
