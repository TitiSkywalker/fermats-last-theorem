module
public import Mathlib.RingTheory.MvPowerSeries.Rename
public import Definitions.Def_DrinfeldCurve_LocalChart
import Mathlib.RingTheory.Valuation.ValuationSubring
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
import Std.Sync.Channel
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
import Std.Async.IO
import Aesop.Tree.Data
import Batteries.Tactic.OpenPrivate
import Std.Time.DateTime.PlainDateTime
import Std.Time.Zoned.TimeZone
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_DrinfeldCurve_LocalChart_ChartPresentation_exists_swap_ringEquiv

set_option autoImplicit false

open MvPowerSeries IsLocalRing DrinfeldCurve DrinfeldCurve.LocalChart

namespace S7Swap

variable {q : ℕ} {O : Type} [CommRing O]

abbrev sw : Fin 2 ≃ Fin 2 := Equiv.swap (0 : Fin 2) 1

lemma rename_X0 : rename (⇑sw) (X 0 : MvPowerSeries (Fin 2) O) = X 1 := by
  rw [rename_X]; simp [sw]

lemma rename_X1 : rename (⇑sw) (X 1 : MvPowerSeries (Fin 2) O) = X 0 := by
  rw [rename_X]; simp [sw]

variable (q) in
lemma rename_drinfeldForm :
    rename (⇑sw) (drinfeldForm q O) = -drinfeldForm q O := by
  unfold drinfeldForm
  rw [map_sub, map_mul, map_mul, map_pow, map_pow, rename_X0, rename_X1]
  ring

lemma map_span_X :
    Ideal.map (rename (R := O) (⇑sw)).toRingHom
      (Ideal.span {(X 0 : MvPowerSeries (Fin 2) O), X 1}) =
      Ideal.span {(X 0 : MvPowerSeries (Fin 2) O), X 1} := by
  rw [Ideal.map_span]
  have : (⇑(rename (R := O) (⇑sw)).toRingHom '' {(X 0 : MvPowerSeries (Fin 2) O), X 1}) =
      {(X 1 : MvPowerSeries (Fin 2) O), X 0} := by
    rw [Set.image_pair]
    simp only [AlgHom.toRingHom_eq_coe, RingHom.coe_coe, rename_X0, rename_X1]
  rw [this, Set.pair_comm]

lemma rename_mem_pow {g : MvPowerSeries (Fin 2) O} {n : ℕ}
    (hg : g ∈ (Ideal.span {(X 0 : MvPowerSeries (Fin 2) O), X 1}) ^ n) :
    rename (⇑sw) g ∈ (Ideal.span {(X 0 : MvPowerSeries (Fin 2) O), X 1}) ^ n := by
  have h := Ideal.mem_map_of_mem (rename (R := O) (⇑sw)).toRingHom hg
  rw [Ideal.map_pow, map_span_X] at h
  exact h

variable {ϖ : O}

noncomputable def swapPres (pr : ChartPresentation q O ϖ) : ChartPresentation q O ϖ where
  f := -rename (⇑sw) pr.f
  u := -rename (⇑sw) pr.u
  v := rename (⇑sw) pr.v
  isUnit_u := (pr.isUnit_u.map (rename (R := O) (⇑sw))).neg
  isUnit_v := pr.isUnit_v.map (rename (R := O) (⇑sw))
  f_sub_mem := by
    have h := rename_mem_pow pr.f_sub_mem (n := q + 2)
    rw [map_sub, rename_drinfeldForm q] at h
    have : -rename (⇑sw) pr.f - drinfeldForm q O = -(rename (⇑sw) pr.f - -drinfeldForm q O) := by ring
    rw [this]
    exact neg_mem h

lemma swapPres_rel (pr : ChartPresentation q O ϖ) :
    (swapPres pr).rel = rename (⇑sw) pr.rel := by
  simp only [ChartPresentation.rel, swapPres, map_sub, map_mul, rename_C]
  ring

noncomputable def swapEquiv (pr : ChartPresentation q O ϖ) : pr.Ring ≃+* (swapPres pr).Ring :=
  Ideal.quotientEquiv (Ideal.span {pr.rel}) (Ideal.span {(swapPres pr).rel})
    (renameEquiv O sw).toRingEquiv (by
      rw [Ideal.map_span, Set.image_singleton, swapPres_rel]
      congr 2
      )

lemma swapEquiv_mk (pr : ChartPresentation q O ϖ) (g : MvPowerSeries (Fin 2) O) :
    swapEquiv pr (Ideal.Quotient.mk _ g) = Ideal.Quotient.mk _ (rename (⇑sw) g) := by
  simp [swapEquiv]

end S7Swap

open S7Swap in
theorem solution
    (q : ℕ) [Fact q.Prime] (O : Type) [CommRing O] (ϖ : O) (pr : ChartPresentation q O ϖ) :
    ∃ (pr' : ChartPresentation q O ϖ) (e : pr.Ring ≃+* pr'.Ring),
      (∀ o : O, e (Ideal.Quotient.mk _ (C o)) = Ideal.Quotient.mk _ (C o)) ∧
      e (Ideal.Quotient.mk _ (X 0)) = Ideal.Quotient.mk _ (X 1) ∧
      e (Ideal.Quotient.mk _ (X 1)) = Ideal.Quotient.mk _ (X 0) ∧
      pr'.v = MvPowerSeries.rename (Equiv.swap (0 : Fin 2) 1) pr.v ∧
      pr'.u = -MvPowerSeries.rename (Equiv.swap (0 : Fin 2) 1) pr.u ∧
      pr'.f = -MvPowerSeries.rename (Equiv.swap (0 : Fin 2) 1) pr.f := by
  refine ⟨swapPres pr, swapEquiv pr, fun o => ?_, ?_, ?_, rfl, rfl, rfl⟩
  · rw [swapEquiv_mk, rename_C]
  · rw [swapEquiv_mk, rename_X0]
  · rw [swapEquiv_mk, rename_X1]
