module
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Computability.Language
import Mathlib.Computability.PartrecCode
import Mathlib.Data.Finmap
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.Basic
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.Semiquot
import Mathlib.Data.WSeq.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.StructureGroupoid
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Types.Arithmetic
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Topology.Category.TopCat.Monoidal
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime.Timestamp
import Batteries.Control.Nondet.Basic
import Lean.Meta.Tactic.Rewrite
import Mathlib.Algebra.Group.Action.Pointwise.Set.Finite
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.AlgebraicGeometry.Morphisms.Smooth
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Convex.StrictConvexBetween
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Affine.Convex
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.Hall.Basic
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.Partrec
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.List.AList
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Ordering.Lemmas
import Mathlib.Data.Ordmap.Invariants
import Mathlib.Data.Seq.Basic
import Mathlib.Geometry.Euclidean.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.LinearAlgebra.Projectivization.Constructions
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.Order.Types.Defs
import Mathlib.RingTheory.Coalgebra.Basic
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.SetTheory.Ordinal.Principal
import Mathlib.SetTheory.ZFC.Ordinal
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Corecursion
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Majorized
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.MetricSpace.Cover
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
namespace P2MW.S_AlgebraicCurve_TwoChartIntegralModel_exists_ringHom_chartAlgFin_coe_eq_and_isIntegral_and_forall_exists_of_algHom

set_option autoImplicit false

universe u

open AlgebraicCurve AlgebraicCurve.TwoChartIntegralModel

open Polynomial in
theorem solution
    (R : Type u) [CommRing R]
    (F'' : Type u) [Field F''] [Algebra R F''] (F : Type u) [Field F] [Algebra R F]
    (φ : F'' →ₐ[R] F)
    (j'' : F'') [Fact (j'' ≠ 0)] (j : F) [Fact (j ≠ 0)] (hφj : φ j'' = j) :
    ∃ ι : ↥(chartAlgFin R F'' j'') →+* ↥(chartAlgFin R F j),
      (∀ x : ↥(chartAlgFin R F'' j''), ((ι x : ↥(chartAlgFin R F j)) : F) = φ (x : F'')) ∧
      ι.IsIntegral ∧
      (∀ y : ↥(chartAlgFin R F j), (y : F) ∈ Set.range φ → ∃ x : ↥(chartAlgFin R F'' j''), ι x = y) := by
  classical
  have hφinj : Function.Injective φ := (φ : F'' →+* F).injective

  have hSmap : (Algebra.adjoin R ({j''} : Set F'')).map φ = Algebra.adjoin R ({j} : Set F) := by
    rw [← Algebra.adjoin_image, Set.image_singleton, hφj]
  have hθmem : ∀ x : ↥(Algebra.adjoin R ({j''} : Set F'')), φ (x : F'') ∈ Algebra.adjoin R ({j} : Set F) := by
    intro x
    rw [← hSmap]
    exact Subalgebra.mem_map.mpr ⟨x, x.2, rfl⟩
  let θ : ↥(Algebra.adjoin R ({j''} : Set F'')) →ₐ[R] ↥(Algebra.adjoin R ({j} : Set F)) :=
    (φ.comp (Algebra.adjoin R ({j''} : Set F'')).val).codRestrict (Algebra.adjoin R ({j} : Set F)) hθmem
  have hθcoe : ∀ x : ↥(Algebra.adjoin R ({j''} : Set F'')), ((θ x : ↥(Algebra.adjoin R ({j} : Set F))) : F) = φ (x : F'') :=
    fun _ => rfl
  have hθsurj : Function.Surjective θ := by
    rintro ⟨y, hy⟩
    rw [← hSmap] at hy
    obtain ⟨x, hx, rfl⟩ := Subalgebra.mem_map.mp hy
    exact ⟨⟨x, hx⟩, Subtype.ext rfl⟩
  have hcomp : (algebraMap ↥(Algebra.adjoin R ({j} : Set F)) F).comp (θ : ↥(Algebra.adjoin R ({j''} : Set F'')) →+* ↥(Algebra.adjoin R ({j} : Set F))) =
      (φ : F'' →+* F).comp (algebraMap ↥(Algebra.adjoin R ({j''} : Set F'')) F'') := by
    ext x
    rfl

  have hιmem : ∀ x : ↥(chartAlgFin R F'' j''), φ (x : F'') ∈ chartAlgFin R F j := by
    intro x
    have hx : IsIntegral ↥(Algebra.adjoin R ({j''} : Set F'')) (x : F'') := x.2
    show IsIntegral ↥(Algebra.adjoin R ({j} : Set F)) (φ (x : F''))
    exact hx.map_of_comp_eq (θ : ↥(Algebra.adjoin R ({j''} : Set F'')) →+* ↥(Algebra.adjoin R ({j} : Set F)))
      (φ : F'' →+* F) hcomp
  let ι : ↥(chartAlgFin R F'' j'') →+* ↥(chartAlgFin R F j) :=
    ((φ : F'' →+* F).comp ((chartAlgFin R F'' j'').val : ↥(chartAlgFin R F'' j'') →+* F'')).codRestrict
      (chartAlgFin R F j) hιmem
  have hιcoe : ∀ x : ↥(chartAlgFin R F'' j''), ((ι x : ↥(chartAlgFin R F j)) : F) = φ (x : F'') := fun _ => rfl

  have hlift : ∀ p : Polynomial ↥(Algebra.adjoin R ({j} : Set F)), p.Monic →
      ∃ q : Polynomial ↥(Algebra.adjoin R ({j''} : Set F'')),
        q.map (θ : ↥(Algebra.adjoin R ({j''} : Set F'')) →+* ↥(Algebra.adjoin R ({j} : Set F))) = p ∧ q.Monic := by
    intro p hp
    have hl : p ∈ Polynomial.lifts (θ : ↥(Algebra.adjoin R ({j''} : Set F'')) →+* ↥(Algebra.adjoin R ({j} : Set F))) := by
      rw [Polynomial.lifts_iff_coeff_lifts]
      intro n
      exact hθsurj (p.coeff n)
    obtain ⟨q, hq, -, hqm⟩ := Polynomial.lifts_and_natDegree_eq_and_monic hl hp
    exact ⟨q, hq, hqm⟩
  refine ⟨ι, hιcoe, ?_, ?_⟩
  ·
    intro y
    obtain ⟨p, hpm, hpy⟩ : IsIntegral ↥(Algebra.adjoin R ({j} : Set F)) (y : F) := y.2
    obtain ⟨q, hq, hqm⟩ := hlift p hpm
    let incl : ↥(Algebra.adjoin R ({j''} : Set F'')) →+* ↥(chartAlgFin R F'' j'') :=
      (Subalgebra.inclusion (adjoin_le_chartAlg R F'' ({j''} : Set F''))).toRingHom
    refine ⟨q.map incl, hqm.map incl, ?_⟩
    apply Subtype.ext
    show ((chartAlgFin R F j).val : ↥(chartAlgFin R F j) →+* F) (eval₂ ι y (q.map incl)) = 0
    rw [hom_eval₂, eval₂_map]
    have hc : (((chartAlgFin R F j).val : ↥(chartAlgFin R F j) →+* F).comp ι).comp incl =
        (algebraMap ↥(Algebra.adjoin R ({j} : Set F)) F).comp
          (θ : ↥(Algebra.adjoin R ({j''} : Set F'')) →+* ↥(Algebra.adjoin R ({j} : Set F))) := by
      ext x
      rfl
    rw [hc, ← eval₂_map, hq]
    exact hpy
  ·
    intro y hy
    obtain ⟨x₀, hx₀⟩ := hy
    obtain ⟨p, hpm, hpy⟩ : IsIntegral ↥(Algebra.adjoin R ({j} : Set F)) (y : F) := y.2
    obtain ⟨q, hq, hqm⟩ := hlift p hpm
    have hx₀int : IsIntegral ↥(Algebra.adjoin R ({j''} : Set F'')) x₀ := by
      refine ⟨q, hqm, ?_⟩
      apply hφinj
      rw [map_zero]
      show (φ : F'' →+* F) (eval₂ (algebraMap ↥(Algebra.adjoin R ({j''} : Set F'')) F'') x₀ q) = 0
      rw [hom_eval₂, ← hcomp, ← eval₂_map, hq]
      show eval₂ (algebraMap ↥(Algebra.adjoin R ({j} : Set F)) F) (φ x₀) p = 0
      rw [hx₀]
      exact hpy
    refine ⟨⟨x₀, hx₀int⟩, Subtype.ext ?_⟩
    rw [hιcoe]
    exact hx₀
