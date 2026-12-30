module
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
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
import Std.Time.DateTime.Timestamp
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_RubinSilverberg_kleinVHom_atomsU

open RubinSilverberg

theorem solution {K : Type*} [Field K] [CharZero K] (α β s n d : K)
    (h1 : α * β = -s) (h2 : 2 * α ^ 2 = -5 - s) (h3 : 2 * β ^ 2 = s - 5) (h4 : s ^ 2 = 5) :
    kleinVHom (-α * n + β * d) (β * n + α * d) = s ^ 12 * kleinVHom n d := by

  have hAB : (-α * n + β * d) * (β * n + α * d) = s * (n ^ 2 + n * d - d ^ 2) := by
    linear_combination (d ^ 2 - n ^ 2) * h1 + (n * d / 2) * h3 - (n * d / 2) * h2
  have hA2 : (-α * n + β * d) ^ 2
      = ((-5 - s) * n ^ 2 + 4 * s * (n * d) + (s - 5) * d ^ 2) / 2 := by
    linear_combination (n ^ 2 / 2) * h2 - (2 * n * d) * h1 + (d ^ 2 / 2) * h3
  have hB2 : (β * n + α * d) ^ 2
      = ((s - 5) * n ^ 2 - 4 * s * (n * d) + (-5 - s) * d ^ 2) / 2 := by
    linear_combination (n ^ 2 / 2) * h3 + (2 * n * d) * h1 + (d ^ 2 / 2) * h2

  have key : ∀ x y : K,
      kleinVHom x y = (x * y) * ((x ^ 2) ^ 5 + 11 * (x * y) ^ 5 - (y ^ 2) ^ 5) := by
    intro x y; unfold kleinVHom; ring
  have hs12 : s ^ 12 = 15625 := by
    rw [show s ^ 12 = (s ^ 2) ^ 6 by ring, h4]; norm_num
  rw [key (-α * n + β * d) (β * n + α * d), hAB, hA2, hB2, hs12]
  unfold kleinVHom

  linear_combination
    ((175/16 : K)*s^4*n^12 + (1075/16 : K)*s^4*n^11*d + (725/8 : K)*s^4*n^10*d^2
      + (-1375/16 : K)*s^4*n^9*d^3 + (-5375/16 : K)*s^4*n^8*d^4 + (-225/8 : K)*s^4*n^7*d^5
      + (2175/4 : K)*s^4*n^6*d^6 + (225/8 : K)*s^4*n^5*d^7 + (-5375/16 : K)*s^4*n^4*d^8
      + (1375/16 : K)*s^4*n^3*d^9 + (725/8 : K)*s^4*n^2*d^10 + (-1075/16 : K)*s^4*n*d^11
      + (175/16 : K)*s^4*d^12 + (625/16 : K)*s^2*n^12 + (8125/16 : K)*s^2*n^11*d
      + (-625/8 : K)*s^2*n^10*d^2 + (-5625/16 : K)*s^2*n^9*d^3 + (-10625/16 : K)*s^2*n^8*d^4
      + (-1875/8 : K)*s^2*n^7*d^5 + (23125/4 : K)*s^2*n^6*d^6 + (1875/8 : K)*s^2*n^5*d^7
      + (-10625/16 : K)*s^2*n^4*d^8 + (5625/16 : K)*s^2*n^3*d^9 + (-625/8 : K)*s^2*n^2*d^10
      + (-8125/16 : K)*s^2*n*d^11 + (625/16 : K)*s^2*d^12 + (3125 : K)*n^11*d
      + (34375 : K)*n^6*d^6 + (-3125 : K)*n*d^11) * h4
