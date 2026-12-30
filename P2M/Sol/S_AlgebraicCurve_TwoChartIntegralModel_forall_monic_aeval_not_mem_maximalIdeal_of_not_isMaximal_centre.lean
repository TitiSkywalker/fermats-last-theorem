module
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Basic
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.LieRinehartAlgebra.Subalgebra
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Order.Ring.Ordering.Defs
import Mathlib.Algebra.PresentedMonoid.Basic
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Star.Subsemiring
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Convex.Cone.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Analysis.VonNeumannAlgebra.Basic
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Groupoid.Subgroupoid
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.Ends.Defs
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Combinatorics.Young.YoungDiagram
import Mathlib.Computability.Language
import Mathlib.Computability.PartrecCode
import Mathlib.Data.BitVec
import Mathlib.Data.Finmap
import Mathlib.Data.Holor
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.Semiquot
import Mathlib.Data.Set.PowersetCard
import Mathlib.Data.WSeq.Basic
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.GroupTheory.Coprod.Basic
import Mathlib.GroupTheory.FiniteIndexNormalSubgroup
import Mathlib.GroupTheory.Nilpotent
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.Projectivization.Subspace
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.MeasureTheory.Measure.MeasuredSets
import Mathlib.ModelTheory.Types
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Ideal
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.PFilter
import Mathlib.Order.Partition.Basic
import Mathlib.Order.Sublocale
import Mathlib.Order.SuccPred.Tree
import Mathlib.Order.Types.Arithmetic
import Mathlib.RepresentationTheory.Intertwining
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.Extension.Presentation.Core
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.Homogeneous.Ideal
import Mathlib.RingTheory.GradedAlgebra.Homogeneous.Subsemiring
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Perfection
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.Valuation.AlgebraInstances
import Mathlib.SetTheory.Descriptive.Tree
import Mathlib.SetTheory.Lists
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
import Mathlib.Topology.Algebra.RestrictedProduct.Basic
import Mathlib.Topology.CWComplex.Classical.Basic
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.Sets.Order
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Batteries.Control.Nondet.Basic
import Lean.Meta.Tactic.Rewrite
import Mathlib.Algebra.CharP.Pi
import Mathlib.Algebra.CharP.Subring
import Mathlib.Algebra.Group.Action.Pointwise.Set.Finite
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Jordan.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.Algebra.Star.LinearMap
import Mathlib.Algebra.Star.NonUnitalSubsemiring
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
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Groupoid.Basic
import Mathlib.CategoryTheory.Groupoid.VertexGroup
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Countable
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
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Finset.MulAntidiagonal
import Mathlib.Data.Finset.SMulAntidiagonal
import Mathlib.Data.List.AList
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Ordmap.Invariants
import Mathlib.Data.Seq.Basic
import Mathlib.Geometry.Euclidean.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Algebra.SmoothFunctions
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.LinearAlgebra.Projectivization.Constructions
import Mathlib.LinearAlgebra.TensorAlgebra.ToTensorPower
import Mathlib.LinearAlgebra.TensorProduct.Decomposition
import Mathlib.MeasureTheory.SetSemiring
import Mathlib.ModelTheory.Satisfiability
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.Cyclotomic.Basic
import Mathlib.NumberTheory.NumberField.Ideal.KummerDedekind
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CompleteLattice.SetLike
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.Order.Nucleus
import Mathlib.Order.Types.Defs
import Mathlib.Order.UpperLower.Relative
import Mathlib.RepresentationTheory.Subrepresentation
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.DividedPowers.DPMorphism
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.GradedAlgebra.AlgHom
import Mathlib.RingTheory.HahnSeries.Addition
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Polynomial.Cyclotomic.Factorization
import Mathlib.RingTheory.PowerSeries.Substitution
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RootsOfUnity.CyclotomicUnits
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.SetTheory.ZFC.Ordinal
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Corecursion
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Majorized
import Mathlib.Topology.Algebra.Order.Module
import Mathlib.Topology.Algebra.Order.Support
import Mathlib.Topology.Category.Profinite.AsLimit
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.ClopenBox
import Mathlib.Topology.MetricSpace.Cover
import Mathlib.Util.AliasIn
import Std.Data.ExtHashMap.Basic
import Std.Data.ExtTreeMap.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Http.Data.Headers.Basic
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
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
namespace P2MW.S_AlgebraicCurve_TwoChartIntegralModel_forall_monic_aeval_not_mem_maximalIdeal_of_not_isMaximal_centre

set_option autoImplicit false

open IsLocalRing AlgebraicCurve AlgebraicCurve.TwoChartIntegralModel

set_option maxHeartbeats 0

open Polynomial

theorem solution
    (R F : Type) [CommRing R] [IsLocalRing R] [Field F] [Algebra R F] (j : F)
    (V : ValuationSubring F)
    (hVR : ∀ a : R, algebraMap R F a ∈ V)
    (hVm : ∀ a : R, a ∈ maximalIdeal R → (⟨algebraMap R F a, hVR a⟩ : ↥V) ∈ maximalIdeal ↥V)
    (hVC : ∀ c : ↥(chartAlgFin R F j), (c : F) ∈ V)
    (y : Ideal ↥(chartAlgFin R F j))
    (hy : ∀ c : ↥(chartAlgFin R F j), c ∈ y ↔ ∀ hc : (c : F) ∈ V, (⟨(c : F), hc⟩ : ↥V) ∈ maximalIdeal ↥V)
    (hny : ¬ y.IsMaximal) :
    ∀ hjV : j ∈ V, ∀ p : Polynomial R, p.Monic → ∀ hp : Polynomial.aeval j (p.map (algebraMap R F)) ∈ V,
      (⟨_, hp⟩ : ↥V) ∉ maximalIdeal ↥V := by
  classical
  intro hjV p hpm hp hpmem

  let toV : ↥(chartAlgFin R F j) →+* ↥V :=
    { toFun := fun c => ⟨(c : F), hVC c⟩
      map_one' := rfl, map_mul' := fun _ _ => rfl, map_zero' := rfl, map_add' := fun _ _ => rfl }
  have hyeq : y = (maximalIdeal ↥V).comap toV := by
    ext c; rw [Ideal.mem_comap]; exact (hy c).trans ⟨fun h => h (hVC c), fun h _ => h⟩
  haveI hyprime : y.IsPrime := by rw [hyeq]; exact Ideal.comap_isPrime _ _

  let jC : ↥(chartAlgFin R F j) := jChartFin R F j
  have hjC : (jC : F) = j := rfl
  let Cval : ↥(chartAlgFin R F j) →+* F := (chartAlgFin R F j).val.toRingHom
  have hCval : ∀ c, Cval c = (c : F) := fun _ => rfl
  have hCvalR : Cval.comp (algebraMap R ↥(chartAlgFin R F j)) = algebraMap R F := RingHom.ext (fun _ => rfl)
  have hpjC : ((Polynomial.aeval jC p : ↥(chartAlgFin R F j)) : F) = Polynomial.aeval j (p.map (algebraMap R F)) := by
    rw [Polynomial.aeval_def, Polynomial.aeval_def, Polynomial.eval₂_map, Algebra.algebraMap_self, RingHom.id_comp,
      ← hCval, Polynomial.hom_eval₂, hCvalR, hCval, hjC]
  have hpy : Polynomial.aeval jC p ∈ y := by
    rw [hy]; intro hc
    have : (⟨((Polynomial.aeval jC p : ↥(chartAlgFin R F j)) : F), hc⟩ : ↥V) = ⟨_, hp⟩ := Subtype.ext hpjC
    rw [this]; exact hpmem

  have hmy : ∀ a : R, a ∈ maximalIdeal R → algebraMap R ↥(chartAlgFin R F j) a ∈ y := by
    intro a ha
    rw [hy]; intro hc
    have : (⟨((algebraMap R ↥(chartAlgFin R F j) a : ↥(chartAlgFin R F j)) : F), hc⟩ : ↥V) = ⟨algebraMap R F a, hVR a⟩ :=
      Subtype.ext rfl
    rw [this]; exact hVm a ha

  haveI : IsDomain (↥(chartAlgFin R F j) ⧸ y) := Ideal.Quotient.isDomain y
  let πₐ : ↥(chartAlgFin R F j) →ₐ[R] (↥(chartAlgFin R F j) ⧸ y) := Ideal.Quotient.mkₐ R y
  let π : ↥(chartAlgFin R F j) →+* (↥(chartAlgFin R F j) ⧸ y) := Ideal.Quotient.mk y
  have hππ : ∀ c, πₐ c = π c := fun _ => rfl
  have hπp : Polynomial.aeval (πₐ jC) p = 0 := by
    rw [Polynomial.aeval_algHom_apply πₐ jC p, hππ]
    exact Ideal.Quotient.eq_zero_iff_mem.mpr hpy
  have hπp' : p.eval₂ (algebraMap R (↥(chartAlgFin R F j) ⧸ y)) (πₐ jC) = 0 := by
    rw [← Polynomial.aeval_def]; exact hπp
  let S := AdjoinRoot p
  haveI : Module.Finite R S := Module.Finite.of_basis (AdjoinRoot.powerBasis' hpm).basis
  haveI : Algebra.IsIntegral R S := Algebra.IsIntegral.of_finite R S
  let φ : S →+* (↥(chartAlgFin R F j) ⧸ y) := AdjoinRoot.lift (algebraMap R _) (πₐ jC) hπp'
  have hφmk : ∀ g : Polynomial R, φ (AdjoinRoot.mk p g) = g.eval₂ (algebraMap R _) (πₐ jC) := fun g => AdjoinRoot.lift_mk _ g
  have hφR : ∀ r : R, φ (algebraMap R S r) = algebraMap R _ r := by
    intro r
    have : algebraMap R S r = AdjoinRoot.mk p (Polynomial.C r) := (AdjoinRoot.algebraMap_eq p ▸ rfl)
    rw [this, hφmk, Polynomial.eval₂_C]
  letI algS : Algebra S (↥(chartAlgFin R F j) ⧸ y) := φ.toAlgebra
  haveI : IsScalarTower R S (↥(chartAlgFin R F j) ⧸ y) := IsScalarTower.of_algebraMap_eq (fun r => (hφR r).symm)

  have hint : Algebra.IsIntegral S (↥(chartAlgFin R F j) ⧸ y) := by
    refine ⟨fun d => ?_⟩
    obtain ⟨c, rfl⟩ := Ideal.Quotient.mk_surjective d
    have hc : IsIntegral ↥(Algebra.adjoin R ({j} : Set F)) (c : F) := c.2
    let fr : Polynomial R →ₐ[R] ↥(Algebra.adjoin R ({j} : Set F)) :=
      (Polynomial.aeval j : Polynomial R →ₐ[R] F).codRestrict (Algebra.adjoin R ({j} : Set F))
        (fun g => Polynomial.aeval_mem_adjoin_singleton R j)
    have hfrsurj : Function.Surjective fr := by
      intro r
      have : (r : F) ∈ (Polynomial.aeval j : Polynomial R →ₐ[R] F).range := by
        rw [← Algebra.adjoin_singleton_eq_range_aeval]; exact r.2
      obtain ⟨g, hg⟩ := this
      exact ⟨g, Subtype.ext hg⟩
    obtain ⟨Q, hQm, hQ⟩ := hc
    obtain ⟨Qg, hQg, -, hQgm⟩ := Polynomial.lifts_and_degree_eq_and_monic
      ((Polynomial.lifts_iff_coeff_lifts Q).mpr (fun n => hfrsurj (Q.coeff n))) hQm
    let f : Polynomial R →+* F := (Polynomial.aeval j : Polynomial R →ₐ[R] F).toRingHom
    have hrelF : Qg.eval₂ f (c : F) = 0 := by
      have h1 : Polynomial.aeval (c : F) Q = 0 := hQ
      rw [← hQg, Polynomial.aeval_def, Polynomial.eval₂_map] at h1
      convert h1 using 2
      rfl
    let fC : Polynomial R →+* ↥(chartAlgFin R F j) := (Polynomial.aeval jC : Polynomial R →ₐ[R] ↥(chartAlgFin R F j)).toRingHom
    have hfC : Cval.comp fC = f := by
      apply Polynomial.ringHom_ext
      · intro r
        change Cval (Polynomial.aeval jC (Polynomial.C r : Polynomial R)) = Polynomial.aeval j (Polynomial.C r : Polynomial R)
        rw [Polynomial.aeval_C, Polynomial.aeval_C]; rfl
      · change Cval (Polynomial.aeval jC (Polynomial.X : Polynomial R)) = Polynomial.aeval j (Polynomial.X : Polynomial R)
        rw [Polynomial.aeval_X, Polynomial.aeval_X]; rfl
    have hrelC : Qg.eval₂ fC c = 0 := by
      apply Subtype.ext
      rw [← hCval, Polynomial.hom_eval₂, hfC, hCval]
      exact hrelF
    let fD : Polynomial R →+* (↥(chartAlgFin R F j) ⧸ y) := π.comp fC
    have hrelD : Qg.eval₂ fD (π c) = 0 := by
      change Qg.eval₂ (π.comp fC) (π c) = 0
      rw [← Polynomial.hom_eval₂, hrelC, map_zero]
    letI alg1 : Algebra (Polynomial R) (↥(chartAlgFin R F j) ⧸ y) := fD.toAlgebra
    have hI1 : @IsIntegral (Polynomial R) (↥(chartAlgFin R F j) ⧸ y) _ _ alg1 (π c) :=
      ⟨Qg, hQgm, by rw [Polynomial.eval₂_eq_eval_map] at hrelD ⊢; exact hrelD⟩
    letI alg2 : Algebra (Polynomial R) S := (AdjoinRoot.mk p).toAlgebra
    haveI tow : IsScalarTower (Polynomial R) S (↥(chartAlgFin R F j) ⧸ y) := by
      refine IsScalarTower.of_algebraMap_eq (fun g => ?_)
      change fD g = φ (AdjoinRoot.mk p g)
      rw [hφmk]
      change π (Polynomial.aeval jC g) = Polynomial.eval₂ (algebraMap R _) (πₐ jC) g
      rw [← Polynomial.aeval_def, Polynomial.aeval_algHom_apply πₐ jC g, hππ]
    exact hI1.tower_top

  let P : Ideal S := RingHom.ker φ
  haveI hPprime : P.IsPrime := RingHom.ker_isPrime φ
  have hPcomap : P.comap (algebraMap R S) = maximalIdeal R := by
    apply le_antisymm
    · exact IsLocalRing.le_maximalIdeal (Ideal.IsPrime.ne_top (Ideal.comap_isPrime _ _))
    · intro a ha
      rw [Ideal.mem_comap, RingHom.mem_ker, hφR]
      change π (algebraMap R ↥(chartAlgFin R F j) a) = 0
      exact Ideal.Quotient.eq_zero_iff_mem.mpr (hmy a ha)
  have hPmax : P.IsMaximal :=
    Ideal.isMaximal_of_isIntegral_of_isMaximal_comap (R := R) P (by rw [hPcomap]; exact IsLocalRing.maximalIdeal.isMaximal R)

  have hbot : (⊥ : Ideal (↥(chartAlgFin R F j) ⧸ y)).IsMaximal := by
    haveI := hint
    refine Ideal.isMaximal_of_isIntegral_of_isMaximal_comap (R := S) (⊥ : Ideal (↥(chartAlgFin R F j) ⧸ y)) ?_
    have : (⊥ : Ideal (↥(chartAlgFin R F j) ⧸ y)).comap (algebraMap S (↥(chartAlgFin R F j) ⧸ y)) = P := by
      ext s; rw [Ideal.mem_comap, Ideal.mem_bot, RingHom.mem_ker]; rfl
    rw [this]; exact hPmax

  apply hny
  rw [Ideal.Quotient.maximal_ideal_iff_isField_quotient]
  have hF : IsField ((↥(chartAlgFin R F j) ⧸ y) ⧸ (⊥ : Ideal (↥(chartAlgFin R F j) ⧸ y))) :=
    (Ideal.Quotient.maximal_ideal_iff_isField_quotient ⊥).mp hbot
  exact MulEquiv.isField hF (RingEquiv.quotientBot (↥(chartAlgFin R F j) ⧸ y)).symm.toMulEquiv
