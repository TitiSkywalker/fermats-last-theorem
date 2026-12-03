import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.EllipticCurve.NormalForms
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ReduceModChar
import Mathlib
import Definitions.Def_WeierstrassCurve_RationalEnd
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
namespace P2MW.S_WeierstrassCurve_neg_mem_rationalHomSet

set_option autoImplicit false

open Polynomial
open scoped Polynomial.Bivariate

namespace RationalHomSetNeg

universe u v

variable {F : Type u} [Field F] (k : Type v) [Field k] [Algebra F k]

theorem evalEvalBC_eq (p : F[X][Y]) (x y : k) :
    WeierstrassCurve.evalEvalBC k p x y =
      ((evalEvalRingHom x y).comp (mapRingHom (mapRingHom (algebraMap F k)))) p := by
  rfl

theorem evalEvalBC_mul (p q : F[X][Y]) (x y : k) :
    WeierstrassCurve.evalEvalBC k (p * q) x y =
      WeierstrassCurve.evalEvalBC k p x y * WeierstrassCurve.evalEvalBC k q x y := by
  simp only [evalEvalBC_eq, map_mul]

theorem evalEvalBC_sub (p q : F[X][Y]) (x y : k) :
    WeierstrassCurve.evalEvalBC k (p - q) x y =
      WeierstrassCurve.evalEvalBC k p x y - WeierstrassCurve.evalEvalBC k q x y := by
  simp only [evalEvalBC_eq, map_sub]

theorem evalEvalBC_neg (p : F[X][Y]) (x y : k) :
    WeierstrassCurve.evalEvalBC k (-p) x y = -WeierstrassCurve.evalEvalBC k p x y := by
  simp only [evalEvalBC_eq, map_neg]

theorem evalEvalBC_C_C (c : F) (x y : k) :
    WeierstrassCurve.evalEvalBC k (C (C c)) x y = algebraMap F k c := by
  simp [WeierstrassCurve.evalEvalBC, Polynomial.evalEval]

theorem some_congr_y {W : WeierstrassCurve.Affine k} {x y₁ y₂ : k} (h₁ : W.Nonsingular x y₁)
    (hy : y₁ = y₂) :
    ∃ h₂ : W.Nonsingular x y₂, WeierstrassCurve.Affine.Point.some x y₁ h₁ = .some x y₂ h₂ := by
  subst hy; exact ⟨h₁, rfl⟩

variable [DecidableEq k]

theorem isRationallyRepresented_neg (W₁ W₂ : WeierstrassCurve F)
    (α : (W₁.baseChange k).toAffine.Point →+ (W₂.baseChange k).toAffine.Point)
    (hα : WeierstrassCurve.IsRationallyRepresented k W₁ W₂ α) :
    WeierstrassCurve.IsRationallyRepresented k W₁ W₂ (-α) := by
  obtain ⟨nX, dX, nY, dY, B, hB, hrep⟩ := hα
  refine ⟨nX, dX, -(nY * dX) - C (C W₂.a₁) * nX * dY - C (C W₂.a₃) * dX * dY, dY * dX, B, hB,
    fun x y h hx => ?_⟩
  obtain ⟨hdX, hdY, h', hαP⟩ := hrep x y h hx
  refine ⟨hdX, ?_, ?_⟩
  · rw [evalEvalBC_mul]; exact mul_ne_zero hdY hdX
  · have hneg : (-α) (.some x y h) = -(α (.some x y h)) := rfl
    rw [hneg, hαP, WeierstrassCurve.Affine.Point.neg_some]
    apply some_congr_y
    simp only [WeierstrassCurve.Affine.negY, evalEvalBC_sub, evalEvalBC_neg, evalEvalBC_mul,
      evalEvalBC_C_C]
    have ha₁ : (W₂.baseChange k).toAffine.a₁ = algebraMap F k W₂.a₁ := rfl
    have ha₃ : (W₂.baseChange k).toAffine.a₃ = algebraMap F k W₂.a₃ := rfl
    rw [ha₁, ha₃]
    field_simp

end RationalHomSetNeg

theorem solution
    {F : Type*} [Field F] (k : Type*) [Field k] [Algebra F k] [DecidableEq k]
    (W₁ W₂ : WeierstrassCurve F)
    {α : (W₁.baseChange k).toAffine.Point →+ (W₂.baseChange k).toAffine.Point}
    (hα : α ∈ WeierstrassCurve.rationalHomSet k W₁ W₂) :
    -α ∈ WeierstrassCurve.rationalHomSet k W₁ W₂ := by
  rcases hα with rfl | hα
  · rw [neg_zero]; exact WeierstrassCurve.zero_mem_rationalHomSet k W₁ W₂
  · exact Or.inr (RationalHomSetNeg.isRationallyRepresented_neg k W₁ W₂ α hα)
