import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib
import Definitions.Def_AlgebraicCurve_PlaceEvaluation
import Lean.Compiler.LCNF.Main
import Lean.Elab.BinderPredicates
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
import Lean.Elab.CheckTactic
import Lean.Elab.Command.WithWeakNamespace
import Lean.Elab.ConfigEval.Builtins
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
import Lean.Elab.Tactic.Cbv
import Lean.Elab.Tactic.CbvSimproc
import Lean.Elab.Tactic.Congr
import Lean.Elab.Tactic.Conv.Cbv
import Lean.Elab.Tactic.Conv.Change
import Lean.Elab.Tactic.Conv.Congr
import Lean.Elab.Tactic.Conv.Delta
import Lean.Elab.Tactic.Conv.Lets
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
import Lean.Elab.Tactic.Repeat
import Lean.Elab.Tactic.Rewrites
import Lean.Elab.Tactic.Rfl
import Lean.Elab.Tactic.Show
import Lean.Elab.Tactic.ShowTerm
import Lean.Elab.Tactic.SimpArith
import Lean.Elab.Tactic.Simpa
import Lean.Elab.Tactic.Simproc
import Lean.Elab.Tactic.Symm
import Lean.Elab.Time
import Lean.Compiler.LCNF.CompilerM
import Lean.Elab.BuiltinDo.Basic
import Lean.Elab.BuiltinDo.Forward
import Lean.Elab.Notation
import Lean.Elab.StructInstHint
import Lean.Elab.Tactic.BVDecide.BVCheck
import Lean.Elab.Tactic.Change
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
import Lean.Elab.Tactic.Lets
import Lean.Elab.Tactic.Unfold
import Lean.Linter.MissingDocs
import Lean.Meta.CheckTactic
import Lean.Meta.Tactic
import Lean.Meta.Tactic.Cbv.CbvSimproc
namespace P2MW.S_AlgebraicCurve_Place_evalAt_map_eq_of_comap_eq

set_option autoImplicit false

open AlgebraicCurve

theorem solution {K F K' F' : Type*}
    [Field K] [Field F] [Field K'] [Field F'] [Algebra K F] [Algebra K' F']
    (τ : K →+* K') (φ : F →+* F') (hφ : ∀ c : K, φ (algebraMap K F c) = algebraMap K' F' (τ c))
    (v : Place K F) (v' : Place K' F') (h : v'.toValuationSubring.comap φ = v.toValuationSubring)
    (hv : v.IsRational) {x : F} (hx : x ∈ v.toValuationSubring) :
    v'.evalAt (φ x) = τ (v.evalAt x) := by

  have hmem : ∀ y : F, y ∈ v.toValuationSubring ↔ φ y ∈ v'.toValuationSubring := fun y ↦ by
    rw [← h, ValuationSubring.mem_comap]

  have hmax : ∀ (y : F) (hy : y ∈ v.toValuationSubring),
      (⟨y, hy⟩ : v.toValuationSubring) ∈ IsLocalRing.maximalIdeal v.toValuationSubring →
      (⟨φ y, (hmem y).1 hy⟩ : v'.toValuationSubring) ∈ IsLocalRing.maximalIdeal v'.toValuationSubring := by
    intro y hy hyM
    rw [IsLocalRing.mem_maximalIdeal, mem_nonunits_iff] at hyM ⊢
    intro hu
    apply hyM
    obtain ⟨u, hu⟩ := hu

    have hy0 : φ y ≠ 0 := by
      intro h0
      have : (u : v'.toValuationSubring) = 0 := Subtype.ext (by rw [hu]; exact h0)
      exact u.ne_zero this
    have hinv' : (φ y)⁻¹ ∈ v'.toValuationSubring := by
      have e : ((u⁻¹ : (v'.toValuationSubring)ˣ) : v'.toValuationSubring).1 = (φ y)⁻¹ := by
        apply eq_inv_of_mul_eq_one_left
        have := congrArg (fun z : v'.toValuationSubring ↦ (z : F')) u.inv_mul
        simpa [hu] using this
      exact e ▸ ((u⁻¹ : (v'.toValuationSubring)ˣ) : v'.toValuationSubring).2
    have hinv : y⁻¹ ∈ v.toValuationSubring := (hmem _).2 (by rwa [map_inv₀])
    have hy0' : y ≠ 0 := fun h0 ↦ hy0 (by rw [h0, map_zero])
    refine ⟨⟨⟨y, hy⟩, ⟨y⁻¹, hinv⟩, Subtype.ext (mul_inv_cancel₀ hy0'), Subtype.ext (inv_mul_cancel₀ hy0')⟩, rfl⟩

  set a : K := v.evalAt x with ha
  have hres : IsLocalRing.residue v.toValuationSubring ⟨x, hx⟩
      = algebraMap K v.ResidueField a := (v.algebraMap_evalAt hv hx).symm
  have hdiff : (⟨x, hx⟩ - algebraMap K v.toValuationSubring a : v.toValuationSubring)
      ∈ IsLocalRing.maximalIdeal v.toValuationSubring := by
    rw [← IsLocalRing.residue_eq_zero_iff, map_sub, hres, sub_eq_zero]
    rfl

  have hxa : x - algebraMap K F a ∈ v.toValuationSubring :=
    sub_mem hx (v.algebraMap_mem' a)
  have hdiff1 : (⟨x - algebraMap K F a, hxa⟩ : v.toValuationSubring)
      ∈ IsLocalRing.maximalIdeal v.toValuationSubring := by
    convert hdiff using 1
    rfl
  have hdiff' := hmax _ hxa hdiff1
  have hφx : φ x ∈ v'.toValuationSubring := (hmem x).1 hx
  have hφxa : (⟨φ x, hφx⟩ - algebraMap K' v'.toValuationSubring (τ a) : v'.toValuationSubring)
      ∈ IsLocalRing.maximalIdeal v'.toValuationSubring := by
    convert hdiff' using 1
    apply Subtype.ext
    simp [map_sub, hφ]

  have hres' : IsLocalRing.residue v'.toValuationSubring ⟨φ x, hφx⟩
      = algebraMap K' v'.ResidueField (τ a) := by
    rw [← sub_eq_zero, IsScalarTower.algebraMap_apply K' v'.toValuationSubring v'.ResidueField,
      IsLocalRing.ResidueField.algebraMap_eq, ← map_sub, IsLocalRing.residue_eq_zero_iff]
    exact hφxa
  rw [v'.evalAt_of_mem hφx, hres', v'.residueInv_algebraMap]
