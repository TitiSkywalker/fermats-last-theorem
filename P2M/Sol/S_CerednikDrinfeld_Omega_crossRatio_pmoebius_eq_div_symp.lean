import Definitions.Def_CerednikDrinfeld_DrinfeldUpperHalfPlane
import Mathlib.Tactic.Polynomial.Basic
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
namespace P2MW.S_CerednikDrinfeld_Omega_crossRatio_pmoebius_eq_div_symp

set_option autoImplicit false

open scoped MatrixGroups
open CerednikDrinfeld.Omega

theorem solution
    {K₀ : Type*} [Field K₀] {K : Type*} [Field K] [Algebra K₀ K] [DecidableEq K]
    (g₁ g₂ g₃ g₄ : GL (Fin 2) K₀) {w₁ w₂ w₃ w₄ : K}
    (hw₁ : w₁ ∈ upperHalfPlane K₀ K) (hw₂ : w₂ ∈ upperHalfPlane K₀ K)
    (hw₃ : w₃ ∈ upperHalfPlane K₀ K) (hw₄ : w₄ ∈ upperHalfPlane K₀ K) :
    let P : GL (Fin 2) K₀ → K → Fin 2 → K := fun g w =>
      ![algebraMap K₀ K (g 0 0) * w + algebraMap K₀ K (g 0 1), algebraMap K₀ K (g 1 0) * w + algebraMap K₀ K (g 1 1)]
    crossRatio (pmoebius K₀ (Matrix.ProjGenLinGroup.mk g₁) w₁) (pmoebius K₀ (Matrix.ProjGenLinGroup.mk g₂) w₂)
        (pmoebius K₀ (Matrix.ProjGenLinGroup.mk g₃) w₃) (pmoebius K₀ (Matrix.ProjGenLinGroup.mk g₄) w₄) =
      ((P g₁ w₁ 0 * P g₃ w₃ 1 - P g₁ w₁ 1 * P g₃ w₃ 0) * (P g₂ w₂ 0 * P g₄ w₄ 1 - P g₂ w₂ 1 * P g₄ w₄ 0)) /
      ((P g₁ w₁ 0 * P g₄ w₄ 1 - P g₁ w₁ 1 * P g₄ w₄ 0) * (P g₂ w₂ 0 * P g₃ w₃ 1 - P g₂ w₂ 1 * P g₃ w₃ 0)) := by
  intro P
  have h₁ := moebius_denom_ne_zero_of_mem K₀ hw₁ g₁
  have h₂ := moebius_denom_ne_zero_of_mem K₀ hw₂ g₂
  have h₃ := moebius_denom_ne_zero_of_mem K₀ hw₃ g₃
  have h₄ := moebius_denom_ne_zero_of_mem K₀ hw₄ g₄
  rw [pmoebius_mk K₀ g₁ w₁ h₁, pmoebius_mk K₀ g₂ w₂ h₂, pmoebius_mk K₀ g₃ w₃ h₃, pmoebius_mk K₀ g₄ w₄ h₄]
  simp only [moebius, crossRatio, P, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.head_cons]

  set n₁ := algebraMap K₀ K (g₁ 0 0) * w₁ + algebraMap K₀ K (g₁ 0 1)
  set d₁ := algebraMap K₀ K (g₁ 1 0) * w₁ + algebraMap K₀ K (g₁ 1 1)
  set n₂ := algebraMap K₀ K (g₂ 0 0) * w₂ + algebraMap K₀ K (g₂ 0 1)
  set d₂ := algebraMap K₀ K (g₂ 1 0) * w₂ + algebraMap K₀ K (g₂ 1 1)
  set n₃ := algebraMap K₀ K (g₃ 0 0) * w₃ + algebraMap K₀ K (g₃ 0 1)
  set d₃ := algebraMap K₀ K (g₃ 1 0) * w₃ + algebraMap K₀ K (g₃ 1 1)
  set n₄ := algebraMap K₀ K (g₄ 0 0) * w₄ + algebraMap K₀ K (g₄ 0 1)
  set d₄ := algebraMap K₀ K (g₄ 1 0) * w₄ + algebraMap K₀ K (g₄ 1 1)
  have e13 : n₁ / d₁ - n₃ / d₃ = (n₁ * d₃ - d₁ * n₃) / (d₁ * d₃) := by field_simp
  have e24 : n₂ / d₂ - n₄ / d₄ = (n₂ * d₄ - d₂ * n₄) / (d₂ * d₄) := by field_simp
  have e14 : n₁ / d₁ - n₄ / d₄ = (n₁ * d₄ - d₁ * n₄) / (d₁ * d₄) := by field_simp
  have e23 : n₂ / d₂ - n₃ / d₃ = (n₂ * d₃ - d₂ * n₃) / (d₂ * d₃) := by field_simp
  rw [e13, e24, e14, e23, div_mul_div_comm, div_mul_div_comm,
    show d₁ * d₃ * (d₂ * d₄) = d₁ * d₄ * (d₂ * d₃) by ring]
  rw [div_div_div_cancel_right₀ (mul_ne_zero (mul_ne_zero h₁ h₄) (mul_ne_zero h₂ h₃))]
