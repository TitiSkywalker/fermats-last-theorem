import Definitions.Def_AlgebraicCurve_ChordalProximity
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Tactic.Monotonicity.Lemmas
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
namespace P2MW.S_AlgebraicCurve_prox_eq_neg_log_iSup_sub_of_chart

set_option Elab.async false
set_option autoImplicit false

open AlgebraicCurve

namespace SupplyLoc

variable {L : Type*} [Field L]

private lemma le_iSup_fin {ι : Type*} [Finite ι] (f : ι → ℝ) (i : ι) : f i ≤ ⨆ k, f k :=
  le_ciSup (Set.finite_range f).bddAbove i

private theorem iSup_eq_one_of_chart (ν : AbsoluteValue L ℝ) {r : ℕ} (x : Fin r → L) (j : Fin r)
    (hxj : x j = 1) (hx : ∀ i, ν (x i) ≤ 1) : (⨆ i, ν (x i)) = 1 := by
  haveI : Nonempty (Fin r) := ⟨j⟩
  refine le_antisymm (ciSup_le hx) ?_
  have h : ν (x j) ≤ ⨆ i, ν (x i) := le_iSup_fin (fun i => ν (x i)) j
  rwa [hxj, ν.map_one] at h

end SupplyLoc

theorem solution {L : Type*} [Field L]
    (ν : AbsoluteValue L ℝ) (hna : IsNonarchimedean ⇑ν) {r : ℕ}
    (x y : Fin r → L) (j : Fin r) (hxj : x j = 1) (hyj : y j = 1)
    (hx : ∀ i, ν (x i) ≤ 1) (hy : ∀ i, ν (y i) ≤ 1) :
    prox ν x y = -Real.log (⨆ i, ν (x i - y i)) := by
  haveI : Nonempty (Fin r) := ⟨j⟩
  have hX : (⨆ i, ν (x i)) = 1 := SupplyLoc.iSup_eq_one_of_chart ν x j hxj hx
  have hY : (⨆ i, ν (y i)) = 1 := SupplyLoc.iSup_eq_one_of_chart ν y j hyj hy
  have hM : (⨆ p : Fin r × Fin r, ν (x p.1 * y p.2 - x p.2 * y p.1)) = ⨆ i, ν (x i - y i) := by
    refine le_antisymm (ciSup_le fun p => ?_) (ciSup_le fun i => ?_)
    · have hid : x p.1 * y p.2 - x p.2 * y p.1
          = x p.1 * (y p.2 - x p.2) + x p.2 * (x p.1 - y p.1) := by ring
      rw [hid]
      refine (hna _ _).trans (max_le ?_ ?_)
      · rw [ν.map_mul]
        calc ν (x p.1) * ν (y p.2 - x p.2) ≤ 1 * ν (y p.2 - x p.2) :=
              mul_le_mul_of_nonneg_right (hx p.1) (ν.nonneg _)
          _ = ν (x p.2 - y p.2) := by rw [one_mul, ν.map_sub]
          _ ≤ ⨆ i, ν (x i - y i) := SupplyLoc.le_iSup_fin (fun i => ν (x i - y i)) p.2
      · rw [ν.map_mul]
        calc ν (x p.2) * ν (x p.1 - y p.1) ≤ 1 * ν (x p.1 - y p.1) :=
              mul_le_mul_of_nonneg_right (hx p.2) (ν.nonneg _)
          _ = ν (x p.1 - y p.1) := one_mul _
          _ ≤ ⨆ i, ν (x i - y i) := SupplyLoc.le_iSup_fin (fun i => ν (x i - y i)) p.1
    · have hid : x j * y i - x i * y j = -(x i - y i) := by rw [hxj, hyj]; ring
      calc ν (x i - y i) = ν (x j * y i - x i * y j) := by rw [hid, ν.map_neg]
        _ ≤ ⨆ p : Fin r × Fin r, ν (x p.1 * y p.2 - x p.2 * y p.1) :=
            SupplyLoc.le_iSup_fin (fun p : Fin r × Fin r => ν (x p.1 * y p.2 - x p.2 * y p.1)) (j, i)
  unfold prox
  rw [hX, hY, hM, Real.log_one]
  ring
