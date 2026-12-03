import Definitions.Def_LanglandsTunnell_RankinSelbergEuler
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
namespace P2MW.S_LanglandsTunnell_RankinSelberg_rsEulerPoly_contragredient_twist_eq

set_option autoImplicit false

open Polynomial LanglandsTunnell.RankinSelberg

theorem solution
    (a b t : ℂ) (hb : b ≠ 0) (ht : t ≠ 0) :
    rsEulerPoly ((t * a) / (t ^ 2 * b)) (t ^ 2 * b)⁻¹ (t * a) (t ^ 2 * b) 0 =
      rsEulerPoly (a / b) b⁻¹ a b 0 := by
  have hb2 : t ^ 2 * b ≠ 0 := mul_ne_zero (pow_ne_zero 2 ht) hb
  unfold rsEulerPoly
  have h1 : -((t * a) / (t ^ 2 * b) * (t * a)) = -(a / b * a) := by
    congr 1; field_simp
  have h2 : ((t * a) / (t ^ 2 * b)) ^ 2 * (t ^ 2 * b) + (t ^ 2 * b)⁻¹ * (t * a) ^ 2 - 2 * (t ^ 2 * b)⁻¹ * (t ^ 2 * b) =
      (a / b) ^ 2 * b + b⁻¹ * a ^ 2 - 2 * b⁻¹ * b := by
    field_simp
  have h3 : -(((t * a) / (t ^ 2 * b)) ^ 3 * 0) - (t * a) / (t ^ 2 * b) * (t ^ 2 * b)⁻¹ * (t * a) * (t ^ 2 * b) +
        3 * ((t * a) / (t ^ 2 * b)) * (t ^ 2 * b)⁻¹ * 0 =
      -((a / b) ^ 3 * 0) - a / b * b⁻¹ * a * b + 3 * (a / b) * b⁻¹ * 0 := by
    simp only [mul_zero, neg_zero, zero_sub, add_zero]
    congr 1; field_simp
  have h4 : ((t * a) / (t ^ 2 * b)) ^ 2 * (t ^ 2 * b)⁻¹ * (t * a) * 0 - 2 * (t ^ 2 * b)⁻¹ ^ 2 * (t * a) * 0 +
        (t ^ 2 * b)⁻¹ ^ 2 * (t ^ 2 * b) ^ 2 =
      (a / b) ^ 2 * b⁻¹ * a * 0 - 2 * b⁻¹ ^ 2 * a * 0 + b⁻¹ ^ 2 * b ^ 2 := by
    simp only [mul_zero, sub_zero, zero_add]
    field_simp
  have h5 : -((t * a) / (t ^ 2 * b) * (t ^ 2 * b)⁻¹ ^ 2 * (t ^ 2 * b) * 0) = -(a / b * b⁻¹ ^ 2 * b * 0) := by
    simp
  have h6 : (t ^ 2 * b)⁻¹ ^ 3 * (0 : ℂ) ^ 2 = b⁻¹ ^ 3 * (0 : ℂ) ^ 2 := by simp
  rw [h1, h2, h3, h4, h5, h6]
