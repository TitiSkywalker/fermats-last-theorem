import Mathlib
import Definitions.Def_FormalGroup_NSeries
import Definitions.Def_FormalGroup_DrinfeldBasis

import Definitions.Def_MvFormalGroup_PointsV2
import Definitions.Def_MvFormalGroup_OfFormalGroupV2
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
namespace P2MW.S_FormalGroup_linCombAdic_zero_right

set_option autoImplicit false

open MvPowerSeries MvFormalGroup

namespace LinCombZeroRightAsm

variable {T : Type*} [CommRing T] (I : Ideal T) [IsAdicComplete I T]

theorem adicEval_rename {σ τ : Type*} [Finite σ] [Finite τ] {w : τ → T} (hw : ∀ t, w t ∈ I.radical)
    (e : σ ↪ τ) (f : MvPowerSeries σ T) :
    adicEval (R := T) I w (rename e f) = adicEval (R := T) I (fun s => w (e s)) f := by
  rw [rename_eq_subst, adicEval_subst (R := T) I hw (HasSubst.X_comp e)]
  congr 1
  funext s
  exact adicEval_X (R := T) I w (e s)

theorem eval_eq_adicEval (F : FormalGroup T) (a b : T) :
    (letI : WithIdeal T := ⟨I⟩; F.eval a b) = adicEval (R := T) I ![a, b] F.toPowerSeries := rfl

theorem val_add_zero_eq_eval (F : FormalGroup T) (Q Q' : Points (ofFormalGroup F) T I) :
    (Q + Q').val 0 = (letI : WithIdeal T := ⟨I⟩; F.eval (Q.val 0) (Q'.val 0)) := by
  letI : WithIdeal T := ⟨I⟩
  rw [Points.val_add, eval_eq_adicEval I]
  show adicEval (R := T) I (Sum.elim Q.val Q'.val) (rename e2 F.toPowerSeries) = _
  have hw : ∀ t, Sum.elim Q.val Q'.val t ∈ I.radical := by
    rintro (j | j)
    · exact Q.mem_radical j
    · exact Q'.mem_radical j
  rw [adicEval_rename I hw e2]
  congr 1
  funext s
  fin_cases s
  · show Sum.elim Q.val Q'.val (e2 0) = Q.val 0
    rw [e2_zero, Sum.elim_inl]
  · show Sum.elim Q.val Q'.val (e2 1) = Q'.val 0
    rw [e2_one, Sum.elim_inr]

theorem val_nsmul_zero_eq_evalNSMul (F : FormalGroup T) (n : ℕ) (P : Points (ofFormalGroup F) T I) :
    (n • P).val 0 = (letI : WithIdeal T := ⟨I⟩; F.evalNSMul n (P.val 0)) := by
  letI : WithIdeal T := ⟨I⟩
  induction n with
  | zero =>
    rw [zero_nsmul, FormalGroup.evalNSMul_zero]
    rfl
  | succ n ih =>
    rw [succ_nsmul, FormalGroup.evalNSMul_succ, val_add_zero_eq_eval I, ih]

end LinCombZeroRightAsm

theorem solution
    {T : Type} [CommRing T] (I : Ideal T) [IsAdicComplete I T] (F : FormalGroup T)
    (x y : T) (hx : x ∈ I) (a : ℕ) :
    F.linCombAdic I x y a 0 = (letI : WithIdeal T := ⟨I⟩; F.evalNSMul a x) := by
  letI : WithIdeal T := ⟨I⟩
  let P : Points (ofFormalGroup F) T I := ⟨fun _ => x, fun _ => Ideal.le_radical hx⟩
  have hB := LinCombZeroRightAsm.val_nsmul_zero_eq_evalNSMul I F a P

  show F.eval (F.evalNSMul a x) (F.evalNSMul 0 y) = F.evalNSMul a x
  rw [FormalGroup.evalNSMul_zero, ← hB]
  have h := LinCombZeroRightAsm.val_add_zero_eq_eval I F (a • P) 0
  rw [add_zero, Points.val_zero] at h
  exact h.symm
