module
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Lie.Weights.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.Archimedean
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
import Mathlib.AlgebraicGeometry.Cover.Open
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.AlgebraicTopology.SimplicialObject.Split
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.Fourier.FiniteAbelian.Orthogonality
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Limits.FintypeCat
import Mathlib.CategoryTheory.Limits.Shapes.FiniteMultiequalizer
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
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
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.Language
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Computability.TuringMachine.ToPartrec
import Mathlib.Data.DFinsupp.FiniteInfinite
import Mathlib.Data.Fin.Fin2
import Mathlib.Data.FinEnum
import Mathlib.Data.Finsupp.MonomialOrder.DegLex
import Mathlib.Data.Fintype.Shrink
import Mathlib.Data.Fintype.WithTopBot
import Mathlib.Data.Holor
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.PNat.Factors
import Mathlib.Data.Set.Finite.Monad
import Mathlib.Data.Set.PowersetCard
import Mathlib.FieldTheory.Minpoly.ConjRootClass
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Circumcenter
import Mathlib.Geometry.Manifold.Algebra.SmoothFunctions
import Mathlib.GroupTheory.Abelianization.Finite
import Mathlib.GroupTheory.FreeGroup.Reduce
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.SpecificGroups.Alternating
import Mathlib.GroupTheory.SpecificGroups.Quaternion
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.FixedDetMatrices
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.TensorPower.Symmetric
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
public import Mathlib.NumberTheory.NumberField.ClassNumber
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.Order.Category.FinBoolAlg
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Defs
import Mathlib.RepresentationTheory.Intertwining
import Mathlib.RingTheory.Bialgebra.Equiv
public import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.Truncated
import Mathlib.SetTheory.Ordinal.Notation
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
import Mathlib.Topology.Algebra.PontryaginDual
import Mathlib.Topology.Algebra.RestrictedProduct.Basic
import Mathlib.Topology.Category.FinTopCat
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib.Topology.Category.Profinite.Nobeling.Span
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.Compactification.OnePoint.Basic
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.WithTopology
import Std.Time.DateTime.Timestamp
import Batteries.Control.Nondet.Basic
import Lean.Meta.Tactic.Rewrite
import Mathlib.Algebra.BigOperators.Ring.Nat
import Mathlib.Algebra.Category.AlgCat.Basic
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Jordan.Basic
import Mathlib.Algebra.Lie.Engel
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Archimedean.Class
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Pointwise.Stabilizer
import Mathlib.Algebra.Ring.Divisibility.Lemmas
import Mathlib.Algebra.Star.LinearMap
import Mathlib.AlgebraicGeometry.Cover.MorphismProperty
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup
import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps
import Mathlib.AlgebraicTopology.FundamentalGroupoid.PUnit
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.RCLike.Inner
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Limits.Shapes.Countable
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
import Mathlib.Data.Finsupp.MonomialOrder
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Ordering.Lemmas
import Mathlib.FieldTheory.Minpoly.IsConjRoot
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.Algebra.SMul
import Mathlib.Geometry.Manifold.Algebra.Structures
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commensurable
import Mathlib.GroupTheory.DoubleCoset
import Mathlib.GroupTheory.IndexNormal
import Mathlib.GroupTheory.Nilpotent
import Mathlib.GroupTheory.Perm.ConjAct
import Mathlib.GroupTheory.SpecificGroups.Dihedral
import Mathlib.LinearAlgebra.Eigenspace.Pi
import Mathlib.LinearAlgebra.Projectivization.Constructions
import Mathlib.LinearAlgebra.TensorAlgebra.ToTensorPower
import Mathlib.LinearAlgebra.TensorProduct.Decomposition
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
import Mathlib.NumberTheory.MulChar.Duality
import Mathlib.NumberTheory.NumberField.Discriminant.Basic
import Mathlib.NumberTheory.NumberField.ProductFormula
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
import Mathlib.RepresentationTheory.Subrepresentation
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.FreeCommRing
import Mathlib.RingTheory.GradedAlgebra.AlgHom
import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.PowerSeries.Substitution
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.TensorProduct.DirectLimitFG
import Mathlib.RingTheory.WittVector.InitTail
import Mathlib.SetTheory.Ordinal.Principal
import Mathlib.Tactic.Algebra.AlgebraNF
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
import Mathlib.Topology.Homotopy.Contractible
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.TietzeExtension
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Std.Time.DateTime.WallTime
public import Definitions.Def_MvFormalGroup_EndRingV2
import Definitions.Def_MvFormalGroup_BasicV2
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
namespace P2MW.S_MvFormalGroup_Hom_eq_of_forall_subst_curve_eq

set_option autoImplicit false

universe u

namespace HomExtSol

open MvPowerSeries Finsupp

variable {R : Type u} [CommRing R] {d : ℕ}

def deg (β : Fin d →₀ ℕ) : ℕ := ∑ j, β j
def wt (K : ℕ) (β : Fin d →₀ ℕ) : ℕ := ∑ j, β j * K ^ (j : ℕ)

theorem le_deg (β : Fin d →₀ ℕ) (j : Fin d) : β j ≤ deg β :=
  Finset.single_le_sum (f := fun j => β j) (fun _ _ => Nat.zero_le _) (Finset.mem_univ j)

theorem eq_of_wt_eq {K : ℕ} {α β : Fin d →₀ ℕ} (hα : ∀ j, α j < K) (hβ : ∀ j, β j < K)
    (h : wt K α = wt K β) : α = β := by
  have hinj := (finFunctionFinEquiv (m := K) (n := d)).injective
  have e : finFunctionFinEquiv (fun j => (⟨α j, hα j⟩ : Fin K)) = finFunctionFinEquiv (fun j => (⟨β j, hβ j⟩ : Fin K)) := by
    apply Fin.ext
    rw [finFunctionFinEquiv_apply, finFunctionFinEquiv_apply]
    exact h
  have := hinj e
  ext j
  have := congrFun this j
  simpa using this

theorem wt_lt_pow {K : ℕ} {α : Fin d →₀ ℕ} (hK : deg α < K) : wt K α < K ^ d := by
  rcases Nat.eq_zero_or_pos d with hd | hd
  · subst hd
    simp [wt]
  · calc wt K α ≤ ∑ j, α j * K ^ (d - 1) := by
          unfold wt
          refine Finset.sum_le_sum fun j _ => Nat.mul_le_mul_left _ ?_
          exact Nat.pow_le_pow_right (by omega) (by omega)
      _ = deg α * K ^ (d - 1) := by rw [deg, Finset.sum_mul]
      _ < K * K ^ (d - 1) := Nat.mul_lt_mul_of_lt_of_le hK le_rfl (Nat.pow_pos (by omega))
      _ = K ^ d := by rw [← pow_succ']; congr 1; omega

theorem weight_eq (K : ℕ) (β : Fin d →₀ ℕ) :
    (∑ j : Fin d, (K ^ d + K ^ (j : ℕ)) * β j) = K ^ d * deg β + wt K β := by
  simp only [add_mul, Finset.sum_add_distrib, deg, Finset.mul_sum]
  congr 1
  exact Finset.sum_congr rfl fun j _ => mul_comm _ _

theorem eq_zero_of_forall_subst_X_pow (D : MvPowerSeries (Fin d) R)
    (h : ∀ n : Fin d → ℕ, (∀ j, 0 < n j) →
      subst (fun j => (X () : MvPowerSeries Unit R) ^ (n j)) D = 0) : D = 0 := by
  classical
  by_contra hD

  have hex : ∃ m, ∃ β : Fin d →₀ ℕ, coeff β D ≠ 0 ∧ deg β = m := by
    obtain ⟨β, hβ⟩ : ∃ β, coeff β D ≠ 0 := by
      by_contra hall
      push Not at hall
      exact hD (MvPowerSeries.ext fun β => by rw [hall β, map_zero])
    exact ⟨_, β, hβ, rfl⟩
  let m := Nat.find hex
  obtain ⟨α, hα, hαm⟩ := Nat.find_spec hex
  have hmin : ∀ β : Fin d →₀ ℕ, coeff β D ≠ 0 → m ≤ deg β := fun β hβ =>
    Nat.find_min' hex ⟨β, hβ, rfl⟩

  set K := m + 1 with hK
  let n : Fin d → ℕ := fun j => K ^ d + K ^ (j : ℕ)
  have hn : ∀ j, 0 < n j := fun j => Nat.add_pos_left (Nat.pow_pos (by omega)) _
  have hγ : HasSubst (fun j => (X () : MvPowerSeries Unit R) ^ (n j)) :=
    hasSubst_of_constantCoeff_zero fun j => by
      rw [map_pow, constantCoeff_X, zero_pow (hn j).ne']

  set M : ℕ := K ^ d * m + wt K α with hM
  have key : ∀ β : Fin d →₀ ℕ, coeff β D ≠ 0 → (∑ j : Fin d, (K ^ d + K ^ (j : ℕ)) * β j) = M → β = α := by
    intro β hβ hw
    rw [weight_eq] at hw
    have hdeg : deg β = m := by
      have h1 := hmin β hβ
      by_contra hne
      have h2 : m + 1 ≤ deg β := by omega
      have : K ^ d * (m + 1) ≤ K ^ d * deg β := Nat.mul_le_mul_left _ h2
      have hlt := wt_lt_pow (K := K) (α := α) (by rw [hαm]; omega)
      rw [mul_add, mul_one] at this
      omega
    rw [hdeg] at hw
    have hwt : wt K β = wt K α := by omega
    exact eq_of_wt_eq (fun j => by have := le_deg β j; omega) (fun j => by have := le_deg α j; omega) hwt
  have hcoeff : coeff (single () M) (subst (fun j => (X () : MvPowerSeries Unit R) ^ (n j)) D) = coeff α D := by
    rw [coeff_subst hγ]
    have hterm : ∀ β : Fin d →₀ ℕ,
        coeff β D • coeff (single () M) (β.prod fun j e => ((X () : MvPowerSeries Unit R) ^ n j) ^ e) =
          if β = α then coeff α D else 0 := by
      intro β
      rw [Finsupp.prod_pow]
      simp_rw [← pow_mul]
      rw [Finset.prod_pow_eq_pow_sum, coeff_X_pow]
      by_cases hβ : coeff β D = 0
      · by_cases hβα : β = α
        · subst hβα; simp [hβ]
        · simp [hβ, hβα]
      · by_cases hw : (∑ j, n j * β j) = M
        · have := key β hβ hw
          subst this
          simp [hw]
        · have hne : β ≠ α := by
            rintro rfl
            apply hw
            rw [weight_eq, hαm]
          rw [if_neg, if_neg hne, smul_zero]
          intro hs
          exact hw ((Finsupp.single_injective ()) hs).symm
    simp_rw [hterm]
    rw [finsum_eq_single _ α (fun β hβ => if_neg hβ), if_pos rfl]
  rw [h n hn, map_zero] at hcoeff
  exact hα hcoeff.symm

end HomExtSol

open HomExtSol in
theorem solution
    {R : Type u} [CommRing R] {d d' : ℕ} (Φ : MvFormalGroup d R) (Φ' : MvFormalGroup d' R)
    (φ ψ : Φ.Hom Φ')
    (h : ∀ γ : Fin d → PowerSeries R, (∀ j, PowerSeries.constantCoeff (γ j) = 0) →
      ∀ k, MvPowerSeries.subst γ (φ.toPowerSeries k) = MvPowerSeries.subst γ (ψ.toPowerSeries k)) :
    φ = ψ := by
  ext k : 2

  have hD : φ.toPowerSeries k - ψ.toPowerSeries k = 0 := by
    refine eq_zero_of_forall_subst_X_pow _ fun n hn => ?_
    have hγ : MvPowerSeries.HasSubst (fun j => (MvPowerSeries.X () : MvPowerSeries Unit R) ^ (n j)) :=
      MvPowerSeries.hasSubst_of_constantCoeff_zero fun j => by
        rw [map_pow, MvPowerSeries.constantCoeff_X, zero_pow (hn j).ne']
    have := h (fun j => (PowerSeries.X : PowerSeries R) ^ (n j)) (fun j => by
      rw [map_pow, PowerSeries.constantCoeff_X, zero_pow (hn j).ne']) k
    rw [← MvPowerSeries.coe_substAlgHom hγ, map_sub, sub_eq_zero, MvPowerSeries.coe_substAlgHom hγ]
    exact this
  exact sub_eq_zero.mp hD
