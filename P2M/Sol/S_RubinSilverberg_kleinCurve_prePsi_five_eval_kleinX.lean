module
public import Mathlib.AlgebraicGeometry.EllipticCurve.DivisionPolynomial.Basic
public import Definitions.Def_EllipticCurve_RubinSilverbergFamily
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
import Std.Time.DateTime
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_RubinSilverberg_kleinCurve_prePsi_five_eval_kleinX

open Polynomial WeierstrassCurve RubinSilverberg

namespace M4cP4RS

section Cert

variable {K : Type*} [Field K]

theorem preΨ'_five {R : Type*} [CommRing R] (W : WeierstrassCurve R) :
    W.preΨ' 5 = W.preΨ₄ * W.Ψ₂Sq ^ 2 - W.Ψ₃ ^ 3 := by
  have h := W.preΨ'_odd 0
  simpa [preΨ'_four, preΨ'_one, preΨ'_three] using h

theorem eval_preΨ'_five_of_short {R : Type*} [CommRing R] (W : WeierstrassCurve R) (h₁ : W.a₁ = 0)
    (h₂ : W.a₂ = 0) (h₃ : W.a₃ = 0) (x : R) :
    (W.preΨ' 5).eval x =
      5 * x ^ 12 + 62 * W.a₄ * x ^ 10 + 380 * W.a₆ * x ^ 9 - 105 * W.a₄ ^ 2 * x ^ 8
        + 240 * W.a₄ * W.a₆ * x ^ 7 - (300 * W.a₄ ^ 3 + 240 * W.a₆ ^ 2) * x ^ 6
        - 696 * W.a₄ ^ 2 * W.a₆ * x ^ 5 - (125 * W.a₄ ^ 4 + 1920 * W.a₄ * W.a₆ ^ 2) * x ^ 4
        - (80 * W.a₄ ^ 3 * W.a₆ + 1600 * W.a₆ ^ 3) * x ^ 3
        - (50 * W.a₄ ^ 5 + 240 * W.a₄ ^ 2 * W.a₆ ^ 2) * x ^ 2
        - (100 * W.a₄ ^ 4 * W.a₆ + 640 * W.a₄ * W.a₆ ^ 3) * x
        + (W.a₄ ^ 6 - 32 * W.a₄ ^ 3 * W.a₆ ^ 2 - 256 * W.a₆ ^ 4) := by
  rw [preΨ'_five]
  simp only [eval_sub, eval_mul, eval_pow, eval_add, eval_C, eval_X, eval_ofNat, preΨ₄, Ψ₂Sq, Ψ₃,
    WeierstrassCurve.b₂, WeierstrassCurve.b₄, WeierstrassCurve.b₆, WeierstrassCurve.b₈, h₁, h₂, h₃]
  ring

theorem main [CharZero K] (u : K) :
    ((kleinCurve u).preΨ' 5).eval (kleinX u) = 0 := by
  rw [eval_preΨ'_five_of_short (kleinCurve u) rfl rfl rfl]
  show 5 * kleinX u ^ 12 + 62 * (-kleinH u / 48) * kleinX u ^ 10 + 380 * (kleinT u / 864) * kleinX u ^ 9
      - 105 * (-kleinH u / 48) ^ 2 * kleinX u ^ 8
      + 240 * (-kleinH u / 48) * (kleinT u / 864) * kleinX u ^ 7
      - (300 * (-kleinH u / 48) ^ 3 + 240 * (kleinT u / 864) ^ 2) * kleinX u ^ 6
      - 696 * (-kleinH u / 48) ^ 2 * (kleinT u / 864) * kleinX u ^ 5
      - (125 * (-kleinH u / 48) ^ 4 + 1920 * (-kleinH u / 48) * (kleinT u / 864) ^ 2) * kleinX u ^ 4
      - (80 * (-kleinH u / 48) ^ 3 * (kleinT u / 864) + 1600 * (kleinT u / 864) ^ 3) * kleinX u ^ 3
      - (50 * (-kleinH u / 48) ^ 5 + 240 * (-kleinH u / 48) ^ 2 * (kleinT u / 864) ^ 2) * kleinX u ^ 2
      - (100 * (-kleinH u / 48) ^ 4 * (kleinT u / 864) + 640 * (-kleinH u / 48) * (kleinT u / 864) ^ 3)
          * kleinX u
      + ((-kleinH u / 48) ^ 6 - 32 * (-kleinH u / 48) ^ 3 * (kleinT u / 864) ^ 2 - 256 * (kleinT u / 864) ^ 4)
      = 0
  unfold kleinX kleinH kleinT
  ring

end Cert

end M4cP4RS

theorem solution {K : Type*} [Field K] [CharZero K] (u : K) :
    ((kleinCurve u).preΨ' 5).eval (kleinX u) = 0 :=
  M4cP4RS.main u
