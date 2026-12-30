module
import Batteries.Data.ByteArray
import Batteries.Recycling.RBTree.Basic
import Batteries.Tactic.OpenPrivate
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Grp.EpiMono
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.Free
import Mathlib.Algebra.Group.Equiv.Finite
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Tropical.Basic
import Mathlib.Algebra.WithConv
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.AlgebraicTopology.SimplicialSet.NerveCodiscrete
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Bicategory.LocallyDiscrete
import Mathlib.CategoryTheory.Limits.Shapes.Reflexive
import Mathlib.CategoryTheory.Limits.Shapes.WideEqualizers
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Computability.ContextFreeGrammar
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Computability.TuringMachine.ToPartrec
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.Int.Star
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.Rat.Star
import Mathlib.Data.Semiquot
import Mathlib.Data.TwoPointing
import Mathlib.Data.WSeq.Basic
import Mathlib.FieldTheory.Minpoly.ConjRootClass
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.CoprodI
import Mathlib.GroupTheory.FreeGroup.Reduce
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.SemidirectProduct
import Mathlib.GroupTheory.SpecificGroups.Quaternion
import Mathlib.InformationTheory.Hamming
import Mathlib.Lean.Thunk
import Mathlib.ModelTheory.Algebra.Ring.Basic
import Mathlib.ModelTheory.Arithmetic.Presburger.Basic
import Mathlib.ModelTheory.Graph
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.Order.Booleanisation
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Types.Arithmetic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.Spectrum.Prime.ConstructibleSet
import Mathlib.SetTheory.Lists
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.SetTheory.ZFC.Class
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Defs
import Mathlib.Tactic.ITauto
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
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.WithTopology
import Std.Async.Process
import Std.Async.Signal
import Std.Async.System
import Std.Http.Data.Chunk
import Std.Http.Data.Method
import Std.Sync.Broadcast
import Std.Sync.Channel
import Batteries.Control.Nondet.Basic
import Lean.Meta.Tactic.Rewrite
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.EquivalenceGroupAddGroup
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.Group.Action.Pointwise.Set.Finite
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Formula
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Convex.StrictConvexBetween
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Affine.Convex
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.CodiscreteCategory
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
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
import Mathlib.Computability.Halting
import Mathlib.Computability.Language
import Mathlib.Computability.TuringMachine.Config
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.List.AList
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Ordering.Lemmas
import Mathlib.Data.Ordmap.Invariants
import Mathlib.Data.Seq.Basic
import Mathlib.FieldTheory.Minpoly.IsConjRoot
import Mathlib.Geometry.Euclidean.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.Geometry.RingedSpace.OpenImmersion
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.FreeGroup.IsFreeGroup
import Mathlib.GroupTheory.Nilpotent
import Mathlib.GroupTheory.SpecificGroups.Dihedral
import Mathlib.LinearAlgebra.FreeModule.Norm
import Mathlib.LinearAlgebra.Projectivization.Constructions
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.Order.Types.Defs
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.ClassGroup.Basic
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Valuation.Discrete.IsDiscreteValuationRing
import Mathlib.SetTheory.Ordinal.Principal
import Mathlib.SetTheory.ZFC.Ordinal
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Corecursion
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Majorized
import Mathlib.Topology.MetricSpace.Cover
import Std.Async.IO
import Std.Data
import Std.Http.Data.Headers
import Std.Internal.Do
import Std.Internal.UV.Signal
import Std.Internal.UV.System
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Std.Time
public import Definitions.Def_AlgebraicCurve_GluedPic0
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
import Lean.Linter.EnvLinter.Frontend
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
import Lean.Linter.EnvLinter.Basic
import Lean.Linter.MissingDocs
import Lean.Meta.CheckTactic
import Lean.Meta.Tactic
import Lean.Meta.Tactic.Cbv.CbvSimproc
import Lean.Server.CodeActions.Attr
import Aesop.Tree.Data
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicCurve_carrier_hypotheses_of_endSlopes_of_nodePairs

set_option autoImplicit false

open AlgebraicCurve

namespace PinCoreH
open IsLocalRing
variable {K F : Type*} [Field K] [Field F] [Algebra K F]

theorem mem_of_ord_nonneg' (v : Place K F) {f : F} (hf : f ≠ 0) (h : 0 ≤ v.ord f) :
    f ∈ v.toValuationSubring := by
  obtain ⟨π, hπ⟩ := IsDiscreteValuationRing.exists_irreducible v.toValuationSubring
  obtain ⟨u, hu⟩ := v.exists_unit_mul_zpow hf hπ
  rw [hu, show v.ord f = (((v.ord f).toNat : ℕ) : ℤ) from (Int.toNat_of_nonneg h).symm,
    zpow_natCast]
  exact mul_mem (u : v.toValuationSubring).2 (pow_mem (π : v.toValuationSubring).2 _)

theorem hasValue_zero_of_ord_pos (v : Place K F) {g : F} (hg : g ≠ 0) (h : 0 < v.ord g) : v.HasValue g 0 := by
  have hmem : g ∈ v.toValuationSubring := mem_of_ord_nonneg' v hg h.le
  refine ⟨hmem, ?_⟩
  rw [map_zero]
  have : (⟨g, hmem⟩ : v.toValuationSubring) ∈ IsLocalRing.maximalIdeal v.toValuationSubring := by
    rw [IsLocalRing.mem_maximalIdeal]
    intro hu
    have h0 := v.ord_coe_unit hu.unit
    rw [IsUnit.unit_spec] at h0
    change v.ord g = 0 at h0
    omega
  rwa [← IsLocalRing.residue_eq_zero_iff] at this

theorem eq_zero_of_hasValue_algebraMap_zero (v : Place K F) {c : K} (h : v.HasValue (algebraMap K F c) 0) : c = 0 :=
  (v.hasValue_algebraMap c).unique h

end PinCoreH

open Classical in

theorem solution
    {k F : Type*} [Field k] [Field F] [Algebra k F]
    (S : Finset (Place k F × Place k F)) (hSne : S.Nonempty)
    (hS₁₂ : ∀ s ∈ S, ∃ t ∈ S, t.2 = s.1) (hS₂₁ : ∀ s ∈ S, ∃ t ∈ S, t.1 = s.2)
    (Fx : Place k F → Prop) (hFx : ∀ s ∈ S, Fx s.1 ∧ Fx s.2)
    (T₁ T₂ : Finset (Place k F)) (hT₁ : ∀ v ∈ T₁, ¬ Fx v) (hT₂ : ∀ v ∈ T₂, ¬ Fx v)
    (Ebar₁ Ebar₂ EE₁ EE₂ : Place k F → ℤ)
    (hEbar₁ : ∀ v, Ebar₁ v = if v ∈ T₁ then 1 else 0) (hEbar₂ : ∀ v, Ebar₂ v = if v ∈ T₂ then 1 else 0)
    (hEE₁ : ∀ v, 0 ≤ EE₁ v) (hEE₂ : ∀ v, 0 ≤ EE₂ v)
    (u₁ u₂ : F) (hu₁ : u₁ ≠ 0) (hu₂ : u₂ ≠ 0)
    (O1₁ : ∀ v, ¬ Fx v → (v.ord u₁ : ℤ) = EE₁ v - Ebar₁ v)
    (O1₂ : ∀ v, ¬ Fx v → (v.ord u₂ : ℤ) = EE₂ v - Ebar₂ v)
    (O2₁ : ∀ v, Fx v → (∀ s ∈ S, v ≠ s.1) → 0 ≤ v.ord u₁)
    (O2₂ : ∀ v, Fx v → (∀ s ∈ S, v ≠ s.2) → 0 ≤ v.ord u₂)
    (e : Place k F × Place k F → ℕ) (he : ∀ s ∈ S, 1 ≤ e s) (δ : ℚ)
    (A₁ : ∀ s ∈ S, δ ≤ (e s : ℚ) * ((s.1.ord u₁ : ℤ) : ℚ))
    (A₂ : ∀ s ∈ S, -((e s : ℚ) * ((s.2.ord u₂ : ℤ) : ℚ)) ≤ δ)
    (B : ∀ s ∈ S, δ = 0 → s.2.ord u₂ = 0 → s.1.ord u₁ = 0 ∧ ∃ c : k, s.1.HasValue u₁ c ∧ s.2.HasValue u₂ c)
    (hgp₁ : ∀ h : F, (∀ v, v ∉ T₁ → 0 ≤ v.ord h) → (∀ v ∈ T₁, -1 ≤ v.ord h) → (∀ w ∈ S.image Prod.fst, w.HasValue h 0) → h = 0)
    (hgp₂ : ∀ h : F, (∀ v, v ∉ T₂ → 0 ≤ v.ord h) → (∀ v ∈ T₂, -1 ≤ v.ord h) → ∃ c : k, h = algebraMap k F c) :
    (∀ v, v ∉ T₁ → 0 ≤ v.ord u₁) ∧ (∀ v ∈ T₁, -1 ≤ v.ord u₁) ∧
    (∀ v, v ∉ T₂ → 0 ≤ v.ord u₂) ∧ (∀ v ∈ T₂, -1 ≤ v.ord u₂) ∧
    (∀ s ∈ S, ∃ c : k, s.1.HasValue u₁ c ∧ s.2.HasValue u₂ c) := by
  classical

  have hfst_notT₁ : ∀ v, (∃ s ∈ S, v = s.1) → v ∉ T₁ := fun v ⟨s, hs, hv⟩ h => hT₁ v h (hv ▸ (hFx s hs).1)
  have hsnd_notT₂ : ∀ v, (∃ s ∈ S, v = s.2) → v ∉ T₂ := fun v ⟨s, hs, hv⟩ h => hT₂ v h (hv ▸ (hFx s hs).2)
  have he' : ∀ s ∈ S, (0 : ℚ) < e s := fun s hs => by exact_mod_cast he s hs

  have B₁ : ∀ v, (¬ ∃ s ∈ S, v = s.1) → (v ∉ T₁ → 0 ≤ v.ord u₁) ∧ (v ∈ T₁ → -1 ≤ v.ord u₁) := by
    intro v hvW
    have hvW' : ∀ s ∈ S, v ≠ s.1 := fun s hs hv => hvW ⟨s, hs, hv⟩
    by_cases hv : Fx v
    · exact ⟨fun _ => O2₁ v hv hvW', fun h => absurd hv (hT₁ v h)⟩
    · have h := O1₁ v hv
      constructor
      · intro hvT; rw [hEbar₁, if_neg hvT] at h; have := hEE₁ v; omega
      · intro hvT; rw [hEbar₁, if_pos hvT] at h; have := hEE₁ v; omega
  have B₂ : ∀ v, (¬ ∃ s ∈ S, v = s.2) → (v ∉ T₂ → 0 ≤ v.ord u₂) ∧ (v ∈ T₂ → -1 ≤ v.ord u₂) := by
    intro v hvW
    have hvW' : ∀ s ∈ S, v ≠ s.2 := fun s hs hv => hvW ⟨s, hs, hv⟩
    by_cases hv : Fx v
    · exact ⟨fun _ => O2₂ v hv hvW', fun h => absurd hv (hT₂ v h)⟩
    · have h := O1₂ v hv
      constructor
      · intro hvT; rw [hEbar₂, if_neg hvT] at h; have := hEE₂ v; omega
      · intro hvT; rw [hEbar₂, if_pos hvT] at h; have := hEE₂ v; omega

  have hi : ¬ 0 < δ := by
    intro hlt
    have hpos : ∀ s ∈ S, 1 ≤ s.1.ord u₁ := fun s hs => by
      have h1 := A₁ s hs
      have h2 : (0 : ℚ) < (e s : ℚ) * ((s.1.ord u₁ : ℤ) : ℚ) := lt_of_lt_of_le hlt h1
      have h3 : (0 : ℚ) < ((s.1.ord u₁ : ℤ) : ℚ) := (pos_iff_pos_of_mul_pos h2).mp (he' s hs)
      have h4 : (0 : ℤ) < s.1.ord u₁ := by exact_mod_cast h3
      omega
    have hb : ∀ v, v ∉ T₁ → 0 ≤ v.ord u₁ := fun v hvT => by
      by_cases hvW : ∃ s ∈ S, v = s.1
      · obtain ⟨s, hs, rfl⟩ := hvW; exact le_trans (by norm_num) (hpos s hs)
      · exact (B₁ v hvW).1 hvT
    have hb' : ∀ v ∈ T₁, -1 ≤ v.ord u₁ := fun v hvT => (B₁ v (fun h => hfst_notT₁ v h hvT)).2 hvT
    have hz : ∀ w ∈ S.image Prod.fst, w.HasValue u₁ 0 := fun w hw => by
      obtain ⟨s, hs, rfl⟩ := Finset.mem_image.mp hw
      exact PinCoreH.hasValue_zero_of_ord_pos s.1 hu₁ (by have := hpos s hs; omega)
    exact hu₁ (hgp₁ u₁ hb hb' hz)

  have hii : ¬ δ < 0 := by
    intro hlt
    have hpos : ∀ s ∈ S, 1 ≤ s.2.ord u₂ := fun s hs => by
      have h1 := A₂ s hs
      have h2 : -((e s : ℚ) * ((s.2.ord u₂ : ℤ) : ℚ)) < 0 := lt_of_le_of_lt h1 hlt
      have h3 : (0 : ℚ) < (e s : ℚ) * ((s.2.ord u₂ : ℤ) : ℚ) := by linarith
      have h4 : (0 : ℚ) < ((s.2.ord u₂ : ℤ) : ℚ) := (pos_iff_pos_of_mul_pos h3).mp (he' s hs)
      have h5 : (0 : ℤ) < s.2.ord u₂ := by exact_mod_cast h4
      omega
    have hb : ∀ v, v ∉ T₂ → 0 ≤ v.ord u₂ := fun v hvT => by
      by_cases hvW : ∃ s ∈ S, v = s.2
      · obtain ⟨s, hs, rfl⟩ := hvW; exact le_trans (by norm_num) (hpos s hs)
      · exact (B₂ v hvW).1 hvT
    have hb' : ∀ v ∈ T₂, -1 ≤ v.ord u₂ := fun v hvT => (B₂ v (fun h => hsnd_notT₂ v h hvT)).2 hvT
    obtain ⟨c, hc⟩ := hgp₂ u₂ hb hb'
    obtain ⟨s₀, hs₀⟩ := hSne
    have hval0 : s₀.2.HasValue u₂ 0 := PinCoreH.hasValue_zero_of_ord_pos s₀.2 hu₂ (by have := hpos s₀ hs₀; omega)
    rw [hc] at hval0
    have hc0 := PinCoreH.eq_zero_of_hasValue_algebraMap_zero s₀.2 hval0
    apply hu₂; rw [hc, hc0, map_zero]
  have hδ : δ = 0 := le_antisymm (not_lt.mp hi) (not_lt.mp hii)

  have hn₁ : ∀ s ∈ S, 0 ≤ s.1.ord u₁ := fun s hs => by
    have h1 := A₁ s hs; rw [hδ] at h1
    have h2 : (0 : ℚ) ≤ ((s.1.ord u₁ : ℤ) : ℚ) := (mul_nonneg_iff_of_pos_left (he' s hs)).mp h1
    exact_mod_cast h2
  have hn₂ : ∀ s ∈ S, 0 ≤ s.2.ord u₂ := fun s hs => by
    have h1 := A₂ s hs; rw [hδ] at h1
    have h2 : (0 : ℚ) ≤ (e s : ℚ) * ((s.2.ord u₂ : ℤ) : ℚ) := by linarith
    have h3 : (0 : ℚ) ≤ ((s.2.ord u₂ : ℤ) : ℚ) := (mul_nonneg_iff_of_pos_left (he' s hs)).mp h2
    exact_mod_cast h3
  have C₁ : ∀ v, v ∉ T₁ → 0 ≤ v.ord u₁ := fun v hvT => by
    by_cases hvW : ∃ s ∈ S, v = s.1
    · obtain ⟨s, hs, rfl⟩ := hvW; exact hn₁ s hs
    · exact (B₁ v hvW).1 hvT
  have C₁' : ∀ v ∈ T₁, -1 ≤ v.ord u₁ := fun v hvT => (B₁ v (fun h => hfst_notT₁ v h hvT)).2 hvT
  have C₂ : ∀ v, v ∉ T₂ → 0 ≤ v.ord u₂ := fun v hvT => by
    by_cases hvW : ∃ s ∈ S, v = s.2
    · obtain ⟨s, hs, rfl⟩ := hvW; exact hn₂ s hs
    · exact (B₂ v hvW).1 hvT
  have C₂' : ∀ v ∈ T₂, -1 ≤ v.ord u₂ := fun v hvT => (B₂ v (fun h => hsnd_notT₂ v h hvT)).2 hvT

  obtain ⟨c₂, hc₂⟩ := hgp₂ u₂ C₂ C₂'
  have hc₂0 : c₂ ≠ 0 := by rintro rfl; apply hu₂; rw [hc₂, map_zero]
  have hord₂ : ∀ v : Place k F, v.ord u₂ = 0 := fun v => by
    rw [hc₂]; exact (v.hasValue_algebraMap c₂).ord_eq_zero hc₂0

  exact ⟨C₁, C₁', C₂, C₂', fun s hs => (B s hs hδ (hord₂ s.2)).2⟩

